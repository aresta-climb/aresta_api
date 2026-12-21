# SPDX-License-Identifier: MPL-2.0
# Copyright (C) 2026 Aresta Climb Contributors

"""
Biblioteca compartilhada de autenticação downscoped do `Aresta Climb Triagem`,
controle de fila anti-reprocessamento e máquina de estados por labels `ia:*`
para as Scheduled Automations no Google Antigravity Remote Agents.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from collections.abc import Callable, Mapping, Sequence
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Any, Protocol

import jwt

URL_BASE_GITHUB_API_PADRAO = "https://api.github.com"
NOME_BOT_ARESTA = "aresta-climb-triagem[bot]"
ASSOCIACOES_MANTENEDOR_AUTORIZADAS: frozenset[str] = frozenset({"OWNER", "MEMBER", "COLLABORATOR"})
PERMISSOES_DOWNSCOPING_PADRAO: dict[str, str] = {
    "contents": "write",
    "pull_requests": "write",
    "issues": "write",
}
PALETA_LABELS_IA: dict[str, tuple[str, str]] = {
    "ia:pr-aberta": ("0E8A16", "Pull Request aberta ou atualizada automaticamente pela IA"),
    "ia:investigado": ("1D76DB", "Issue pré-investigada pela IA (aguardando revisão humana)"),
    "ia:aguardando-humano": ("FBCA04", "Aguardando esclarecimento ou confirmação via /ai-fix"),
}
LABELS_ESTADO_IA: frozenset[str] = frozenset(PALETA_LABELS_IA.keys())
MOTIVOS_FECHAMENTO_VALIDOS: frozenset[str] = frozenset({"completed", "not_planned"})
LABELS_ORIGEM_EXCLUIDAS_PRODUCAO: frozenset[str] = frozenset({"origem:dev", "origem:teste"})
REPOSITORIOS_PRODUCAO_PADRAO: tuple[str, ...] = (
    "aresta-climb/aresta_app",
    "aresta-climb/aresta_db",
    "aresta-climb/fixalog",
    "aresta-climb/aresta_backend",
    "aresta-climb/arestaclimb.com",
    "aresta-climb/umami",
)
LIMITE_FILA_PRODUCAO_PADRAO = 5
_REGEX_AI_FIX = re.compile(r"/ai-fix(?:\s+(.*))?$", re.IGNORECASE | re.DOTALL)
_REGEX_VERSAO_APP = re.compile(r"\*\*Vers[aã]o do App:\*\*\s*`([^`]+)`", re.IGNORECASE)


class ErroAutenticacaoBotGithub(RuntimeError):
    """Exceção lançada quando credenciais ou emissão de token do GitHub App falham."""


class ErroComunicacaoGithubTriagem(RuntimeError):
    """Exceção lançada quando a comunicação HTTP com a API REST do GitHub falha."""


@dataclass(frozen=True)
class CredenciaisBotGithub:
    """Credenciais mínimas do GitHub App `Aresta Climb Triagem` lidas do ambiente seguro."""

    client_id: str
    private_key_pem: str
    installation_id: str


@dataclass(frozen=True)
class ComentarioGithub:
    """Representação de um comentário em uma Issue ou Pull Request do GitHub."""

    id_comentario: int
    autor_login: str
    associacao_autor: str
    corpo: str
    criado_em: str


@dataclass(frozen=True)
class IssueResumoGithub:
    """Metadados essenciais de uma Issue ou Pull Request aberta no GitHub."""

    repositorio: str
    numero: int
    titulo: str
    corpo: str
    labels: tuple[str, ...]
    eh_pull_request: bool
    criado_em: str
    url_html: str


@dataclass(frozen=True)
class ItemFilaTriagem:
    """Item selecionado e priorizado para atendimento em uma rodada de Automation."""

    repositorio: str
    numero: int
    titulo: str
    url_html: str
    eh_pull_request: bool
    motivo_entrada: str
    prioridade_ordenacao: int
    instrucao_ai_fix: str | None
    labels: tuple[str, ...]


class InterfaceClienteGithubTriagem(Protocol):
    """Contrato comum entre o cliente HTTP real e o `ClienteGithubTriagemFake`."""

    def listar_issues_abertas(self, repositorio: str) -> list[IssueResumoGithub]: ...

    def listar_comentarios(self, repositorio: str, numero: int) -> list[ComentarioGithub]: ...

    def garantir_label(
        self,
        repositorio: str,
        nome: str,
        cor_hex: str,
        descricao: str,
    ) -> None: ...

    def aplicar_label_estado_ia(
        self,
        repositorio: str,
        numero: int,
        label_alvo: str,
    ) -> None: ...

    def publicar_comentario(self, repositorio: str, numero: int, corpo: str) -> None: ...

    def fechar_issue(
        self,
        repositorio: str,
        numero: int,
        motivo: str = "completed",
    ) -> None: ...

    def obter_identidade_git_bot(self) -> tuple[str, str]: ...


def extrair_credenciais_bot_ambiente(ambiente: Mapping[str, str]) -> CredenciaisBotGithub:
    """Extrai e valida as 3 variáveis obrigatórias do `Aresta Climb Bot` do ambiente."""
    chaves = (
        "ARESTA_CLIMB_BOT_GITHUB_APP_CLIENT_ID",
        "ARESTA_CLIMB_BOT_GITHUB_APP_PRIVATE_KEY",
        "ARESTA_CLIMB_BOT_GITHUB_APP_INSTALLATION_ID",
    )
    valores: dict[str, str] = {}
    for chave in chaves:
        bruto = ambiente.get(chave, "").strip()
        if not bruto:
            raise ErroAutenticacaoBotGithub(
                f"Variável de ambiente obrigatória ausente para o Aresta Climb Bot: {chave}"
            )
        valores[chave] = bruto

    pem_normalizada = valores["ARESTA_CLIMB_BOT_GITHUB_APP_PRIVATE_KEY"].replace("\\n", "\n")
    return CredenciaisBotGithub(
        client_id=valores["ARESTA_CLIMB_BOT_GITHUB_APP_CLIENT_ID"],
        private_key_pem=pem_normalizada,
        installation_id=valores["ARESTA_CLIMB_BOT_GITHUB_APP_INSTALLATION_ID"],
    )


def gerar_jwt_github_app(
    client_id: str,
    private_key_pem: str,
    agora_epoch: int | None = None,
) -> str:
    """Assina um JWT RS256 de curta duração para autenticar o GitHub App."""
    agora = int(time.time()) if agora_epoch is None else agora_epoch
    payload = {
        "iat": agora - 60,
        "exp": agora + 540,
        "iss": client_id,
    }
    return str(jwt.encode(payload, private_key_pem, algorithm="RS256"))


def emitir_token_instalacao_downscoped(
    credenciais: CredenciaisBotGithub,
    repositorio_completo: str,
    permissoes: Mapping[str, str] | None = None,
    url_base_api: str = URL_BASE_GITHUB_API_PADRAO,
    timeout_segundos: int = 30,
) -> str:
    """
    Emite um Installation Token efêmero restrito exclusivamente ao repositório alvo
    e às permissões mínimas necessárias (`contents`, `pull_requests`, `issues`).
    """
    if "/" not in repositorio_completo:
        raise ValueError(
            f"Repositório deve estar no formato 'dono/repositorio', recebido: '{repositorio_completo}'."
        )
    nome_repo = repositorio_completo.split("/", 1)[1].strip()
    token_jwt = gerar_jwt_github_app(credenciais.client_id, credenciais.private_key_pem)
    url = (
        f"{url_base_api.rstrip('/')}/app/installations/{credenciais.installation_id}/access_tokens"
    )
    corpo = {
        "repositories": [nome_repo],
        "permissions": dict(PERMISSOES_DOWNSCOPING_PADRAO if permissoes is None else permissoes),
    }
    req = urllib.request.Request(
        url=url,
        data=json.dumps(corpo).encode("utf-8"),
        headers={
            "Authorization": f"Bearer {token_jwt}",
            "Accept": "application/vnd.github+json",
            "Content-Type": "application/json",
            "User-Agent": "Aresta-Climb-Bot-Triagem",
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=timeout_segundos) as resp:
            dados: dict[str, Any] = json.loads(resp.read().decode("utf-8"))
    except urllib.error.HTTPError as erro:
        detalhe = erro.read().decode("utf-8", errors="replace")
        raise ErroAutenticacaoBotGithub(
            f"Falha ao emitir Installation Token downscoped (HTTP {erro.code}): {detalhe}"
        ) from erro
    return str(dados["token"])


def extrair_comando_ai_fix_pendente(
    comentarios: Sequence[ComentarioGithub],
    login_bot: str = NOME_BOT_ARESTA,
) -> str | None:
    """
    Retorna a instrução do último comentário `/ai-fix` publicado por mantenedor autorizado
    estritamente após a última mensagem enviada por `login_bot`.
    """
    ultimo_indice_bot = -1
    for idx, comentario in enumerate(comentarios):
        if comentario.autor_login == login_bot:
            ultimo_indice_bot = idx

    instrucao_encontrada: str | None = None
    for comentario in comentarios[ultimo_indice_bot + 1 :]:
        if comentario.associacao_autor not in ASSOCIACOES_MANTENEDOR_AUTORIZADAS:
            continue
        match = _REGEX_AI_FIX.search(comentario.corpo.strip())
        if match is not None:
            texto = (match.group(1) or "").strip()
            instrucao_encontrada = (
                texto if texto else "(reexecução solicitada sem instrução adicional)"
            )
    return instrucao_encontrada


def eh_feedback_build_dev(corpo: str) -> bool:
    """Retorna True se o corpo do in-app feedback indicar build de desenvolvimento (`-dev`/`debug`)."""
    match = _REGEX_VERSAO_APP.search(corpo)
    if match is None:
        return False
    versao = match.group(1).lower()
    return "-dev" in versao or "debug" in versao


def selecionar_fila_croquis(
    cliente: InterfaceClienteGithubTriagem,
    repositorio: str = "aresta-climb/aresta_db",
    limite: int = 5,
) -> list[ItemFilaTriagem]:
    """
    Seleciona até `limite` pendências para a Automation 1 (`triagem-de-feedbacks`):
    prioridade 0 para novos comandos `/ai-fix` de mantenedores (em Issues ou PRs) e
    prioridade 1 para Issues abertas com `feedback:croqui` sem nenhuma label `ia:*`.
    """
    selecionados: list[tuple[int, str, int, ItemFilaTriagem]] = []
    for item in cliente.listar_issues_abertas(repositorio):
        comentarios = cliente.listar_comentarios(repositorio, item.numero)
        instrucao_ai_fix = extrair_comando_ai_fix_pendente(comentarios)
        if instrucao_ai_fix is not None:
            selecionados.append(
                (
                    0,
                    item.criado_em,
                    item.numero,
                    ItemFilaTriagem(
                        repositorio=repositorio,
                        numero=item.numero,
                        titulo=item.titulo,
                        url_html=item.url_html,
                        eh_pull_request=item.eh_pull_request,
                        motivo_entrada="ai_fix",
                        prioridade_ordenacao=0,
                        instrucao_ai_fix=instrucao_ai_fix,
                        labels=item.labels,
                    ),
                )
            )
            continue

        if item.eh_pull_request:
            continue
        conjunto_labels = set(item.labels)
        if "feedback:croqui" not in conjunto_labels:
            continue
        if conjunto_labels & LABELS_ESTADO_IA:
            continue

        selecionados.append(
            (
                1,
                item.criado_em,
                item.numero,
                ItemFilaTriagem(
                    repositorio=repositorio,
                    numero=item.numero,
                    titulo=item.titulo,
                    url_html=item.url_html,
                    eh_pull_request=False,
                    motivo_entrada="feedback_croqui",
                    prioridade_ordenacao=1,
                    instrucao_ai_fix=None,
                    labels=item.labels,
                ),
            )
        )

    selecionados.sort(key=lambda tupla: (tupla[0], tupla[1], tupla[2]))
    return [tupla[3] for tupla in selecionados[:limite]]


def _calcular_prioridade_producao(labels: set[str]) -> int:
    """Define a prioridade determinística da Trilha 2 (1=P0/Fatal, 2=P1/Prod, 3=Demais)."""
    if "prioridade:p0-critica" in labels or "severidade:fatal" in labels:
        return 1
    if "prioridade:p1-alta" in labels or "origem:producao" in labels:
        return 2
    return 3


def selecionar_fila_producao(
    cliente: InterfaceClienteGithubTriagem,
    repositorios: Sequence[str] = REPOSITORIOS_PRODUCAO_PADRAO,
    limite: int = LIMITE_FILA_PRODUCAO_PADRAO,
) -> list[ItemFilaTriagem]:
    """
    Seleciona até `limite` pendências nos 6 repositórios para a Automation 2
    (`investigacao-bugs-producao`), bloqueando `origem:dev`, `origem:teste`,
    builds `-dev` e `feedback:croqui` (salvo *override* explícito via `/ai-fix`).
    """
    selecionados: list[tuple[int, str, str, int, ItemFilaTriagem]] = []
    for repositorio in repositorios:
        for item in cliente.listar_issues_abertas(repositorio):
            comentarios = cliente.listar_comentarios(repositorio, item.numero)
            instrucao_ai_fix = extrair_comando_ai_fix_pendente(comentarios)
            if instrucao_ai_fix is not None:
                selecionados.append(
                    (
                        0,
                        item.criado_em,
                        repositorio,
                        item.numero,
                        ItemFilaTriagem(
                            repositorio=repositorio,
                            numero=item.numero,
                            titulo=item.titulo,
                            url_html=item.url_html,
                            eh_pull_request=item.eh_pull_request,
                            motivo_entrada="ai_fix",
                            prioridade_ordenacao=0,
                            instrucao_ai_fix=instrucao_ai_fix,
                            labels=item.labels,
                        ),
                    )
                )
                continue

            if item.eh_pull_request:
                continue
            conjunto_labels = set(item.labels)
            if conjunto_labels & LABELS_ESTADO_IA:
                continue
            if "feedback:croqui" in conjunto_labels:
                continue
            if conjunto_labels & LABELS_ORIGEM_EXCLUIDAS_PRODUCAO:
                continue
            if any(
                lbl.startswith("feedback:") for lbl in conjunto_labels
            ) and eh_feedback_build_dev(item.corpo):
                continue

            prioridade = _calcular_prioridade_producao(conjunto_labels)
            selecionados.append(
                (
                    prioridade,
                    item.criado_em,
                    repositorio,
                    item.numero,
                    ItemFilaTriagem(
                        repositorio=repositorio,
                        numero=item.numero,
                        titulo=item.titulo,
                        url_html=item.url_html,
                        eh_pull_request=False,
                        motivo_entrada="producao",
                        prioridade_ordenacao=prioridade,
                        instrucao_ai_fix=None,
                        labels=item.labels,
                    ),
                )
            )

    selecionados.sort(key=lambda tupla: (tupla[0], tupla[1], tupla[2], tupla[3]))
    return [tupla[4] for tupla in selecionados[:limite]]


class ClienteGithubTriagemHttp:
    """Implementação HTTP real da fronteira GitHub REST v3 para triagem de Issues."""

    def __init__(
        self,
        token: str,
        url_base_api: str = URL_BASE_GITHUB_API_PADRAO,
        timeout_segundos: int = 30,
    ) -> None:
        self._token = token
        self._url_base_api = url_base_api.rstrip("/")
        self._timeout = timeout_segundos

    def _requisitar_json(
        self,
        metodo: str,
        caminho: str,
        payload: dict[str, Any] | None = None,
    ) -> Any:
        url = f"{self._url_base_api}{caminho}"
        dados_bytes = json.dumps(payload).encode("utf-8") if payload is not None else None
        cabecalhos = {
            "Authorization": f"Bearer {self._token}",
            "Accept": "application/vnd.github+json",
            "User-Agent": "Aresta-Climb-Bot-Triagem",
        }
        if dados_bytes is not None:
            cabecalhos["Content-Type"] = "application/json"

        req = urllib.request.Request(url=url, data=dados_bytes, headers=cabecalhos, method=metodo)
        try:
            with urllib.request.urlopen(req, timeout=self._timeout) as resp:
                return json.loads(resp.read().decode("utf-8"))
        except urllib.error.HTTPError as erro:
            detalhe = erro.read().decode("utf-8", errors="replace")
            raise ErroComunicacaoGithubTriagem(
                f"Erro HTTP {erro.code} no GitHub ({metodo} {caminho}): {detalhe}"
            ) from erro

    def listar_issues_abertas(self, repositorio: str) -> list[IssueResumoGithub]:
        """Lista Issues e Pull Requests abertas de `repositorio`."""
        itens: list[dict[str, Any]] = self._requisitar_json(
            "GET",
            f"/repos/{repositorio}/issues?state=open&per_page=100&page=1",
        )
        resultado: list[IssueResumoGithub] = []
        for item in itens:
            labels = tuple(
                str(lbl["name"]) for lbl in item.get("labels", []) if isinstance(lbl, dict)
            )
            resultado.append(
                IssueResumoGithub(
                    repositorio=repositorio,
                    numero=int(item["number"]),
                    titulo=str(item.get("title") or ""),
                    corpo=str(item.get("body") or ""),
                    labels=labels,
                    eh_pull_request="pull_request" in item,
                    criado_em=str(item.get("created_at") or ""),
                    url_html=str(item.get("html_url") or ""),
                )
            )
        return resultado

    def listar_comentarios(self, repositorio: str, numero: int) -> list[ComentarioGithub]:
        """Lista os comentários de uma Issue ou Pull Request em ordem cronológica."""
        itens: list[dict[str, Any]] = self._requisitar_json(
            "GET",
            f"/repos/{repositorio}/issues/{numero}/comments?per_page=100",
        )
        return [
            ComentarioGithub(
                id_comentario=int(item["id"]),
                autor_login=str((item.get("user") or {}).get("login") or ""),
                associacao_autor=str(item.get("author_association") or ""),
                corpo=str(item.get("body") or ""),
                criado_em=str(item.get("created_at") or ""),
            )
            for item in itens
        ]

    def garantir_label(
        self,
        repositorio: str,
        nome: str,
        cor_hex: str,
        descricao: str,
    ) -> None:
        """Garante idempotentemente que a label existe no repositório (ignora HTTP 422)."""
        try:
            self._requisitar_json(
                "POST",
                f"/repos/{repositorio}/labels",
                {"name": nome, "color": cor_hex, "description": descricao},
            )
        except ErroComunicacaoGithubTriagem as erro:
            if "HTTP 422" not in str(erro):
                raise

    def aplicar_label_estado_ia(
        self,
        repositorio: str,
        numero: int,
        label_alvo: str,
    ) -> None:
        """Aplica a label de estado `ia:*` removendo qualquer outra label `ia:*` anterior."""
        if label_alvo not in PALETA_LABELS_IA:
            raise ValueError(
                f"Label de estado IA inválida: '{label_alvo}'. "
                f"Esperado um de: {sorted(PALETA_LABELS_IA)}."
            )
        cor_hex, descricao = PALETA_LABELS_IA[label_alvo]
        self.garantir_label(repositorio, label_alvo, cor_hex, descricao)

        dados_issue: dict[str, Any] = self._requisitar_json(
            "GET",
            f"/repos/{repositorio}/issues/{numero}",
        )
        labels_atuais = {
            str(lbl["name"]) for lbl in dados_issue.get("labels", []) if isinstance(lbl, dict)
        }
        for obsoleta in sorted((labels_atuais & LABELS_ESTADO_IA) - {label_alvo}):
            encoded = urllib.parse.quote(obsoleta, safe="")
            self._requisitar_json(
                "DELETE",
                f"/repos/{repositorio}/issues/{numero}/labels/{encoded}",
            )
        self._requisitar_json(
            "POST",
            f"/repos/{repositorio}/issues/{numero}/labels",
            {"labels": [label_alvo]},
        )

    def publicar_comentario(self, repositorio: str, numero: int, corpo: str) -> None:
        """Publica um comentário Markdown em uma Issue ou Pull Request."""
        self._requisitar_json(
            "POST",
            f"/repos/{repositorio}/issues/{numero}/comments",
            {"body": corpo},
        )

    def fechar_issue(
        self,
        repositorio: str,
        numero: int,
        motivo: str = "completed",
    ) -> None:
        """Fecha uma Issue no GitHub com `state_reason` validado (`completed` ou `not_planned`)."""
        if motivo not in MOTIVOS_FECHAMENTO_VALIDOS:
            raise ValueError(
                f"Motivo de fechamento inválido: '{motivo}'. "
                f"Esperado um de: {sorted(MOTIVOS_FECHAMENTO_VALIDOS)}."
            )
        self._requisitar_json(
            "PATCH",
            f"/repos/{repositorio}/issues/{numero}",
            {"state": "closed", "state_reason": motivo},
        )

    def obter_identidade_git_bot(self) -> tuple[str, str]:
        """Consulta o ID numérico do `aresta-climb-triagem[bot]` e devolve `(user.name, user.email)`."""
        dados: dict[str, Any] = self._requisitar_json("GET", f"/users/{NOME_BOT_ARESTA}")
        id_usuario = int(dados["id"])
        return NOME_BOT_ARESTA, f"{id_usuario}+{NOME_BOT_ARESTA}@users.noreply.github.com"


def configurar_identidade_git_bot(
    cliente: InterfaceClienteGithubTriagem,
    diretorio_repo: Path,
) -> tuple[str, str]:
    """Configura `user.name` e `user.email` do `aresta-climb-triagem[bot]` no repositório Git."""
    nome, email = cliente.obter_identidade_git_bot()
    subprocess.run(["git", "config", "user.name", nome], cwd=diretorio_repo, check=True)
    subprocess.run(["git", "config", "user.email", email], cwd=diretorio_repo, check=True)
    return nome, email


def executar_cli(
    argv: list[str] | None = None,
    *,
    ambiente: Mapping[str, str] | None = None,
    emissor_token: Callable[[str], str] | None = None,
    fabrica_cliente: Callable[[str], InterfaceClienteGithubTriagem] | None = None,
) -> int:
    """Ponto de entrada CLI determinístico reutilizado pelas Automations no Antigravity."""
    env = os.environ if ambiente is None else ambiente
    parser = argparse.ArgumentParser(
        description=(
            "Utilitário do Aresta Climb Bot (token downscoped, fila de triagem, "
            "labels ia:* e fechamento auditável de issues já corrigidas)."
        )
    )
    sub = parser.add_subparsers(dest="subcomando", required=True)

    p_token = sub.add_parser("emitir-token", help="Emite Installation Token downscoped por repo.")
    p_token.add_argument("--repositorio", required=True, help="Repositório no formato dono/repo.")
    p_token.add_argument(
        "--configurar-git",
        default="",
        help="Diretório Git opcional para configurar user.name e user.email do bot.",
    )

    p_fila = sub.add_parser("listar-fila", help="Lista pendências priorizadas em JSON.")
    p_fila.add_argument("--modo", choices=("croqui", "producao"), required=True)
    p_fila.add_argument("--repositorio", action="append", default=[])
    p_fila.add_argument("--limite", type=int, default=0)

    p_estado = sub.add_parser("marcar-estado", help="Aplica label ia:* e comentário opcional.")
    p_estado.add_argument("--repositorio", required=True)
    p_estado.add_argument("--numero", type=int, required=True)
    p_estado.add_argument("--estado", choices=tuple(sorted(PALETA_LABELS_IA)), required=True)
    p_estado.add_argument("--comentario", default="")

    p_fechar = sub.add_parser(
        "fechar-issue",
        help="Publica justificativa, aplica ia:investigado e fecha uma Issue já corrigida.",
    )
    p_fechar.add_argument("--repositorio", required=True)
    p_fechar.add_argument("--numero", type=int, required=True)
    p_fechar.add_argument("--comentario", required=True)
    p_fechar.add_argument(
        "--motivo",
        choices=tuple(sorted(MOTIVOS_FECHAMENTO_VALIDOS)),
        default="completed",
    )

    args = parser.parse_args(argv)

    def _emitir(repo: str) -> str:
        if emissor_token is not None:
            return emissor_token(repo)
        creds = extrair_credenciais_bot_ambiente(env)  # pragma: no cover
        return emitir_token_instalacao_downscoped(creds, repo)  # pragma: no cover

    def _cliente(repo: str) -> InterfaceClienteGithubTriagem:
        if fabrica_cliente is not None:
            return fabrica_cliente(repo)
        return ClienteGithubTriagemHttp(token=_emitir(repo))  # pragma: no cover

    if args.subcomando == "emitir-token":
        token = _emitir(args.repositorio)
        if args.configurar_git:
            configurar_identidade_git_bot(_cliente(args.repositorio), Path(args.configurar_git))
        print(token)
        return 0

    if args.subcomando == "listar-fila":
        if args.modo == "croqui":
            repo_alvo = args.repositorio[0] if args.repositorio else "aresta-climb/aresta_db"
            limite_efetivo = args.limite if args.limite > 0 else 5
            itens = selecionar_fila_croquis(_cliente(repo_alvo), repo_alvo, limite=limite_efetivo)
        else:
            repos_alvo = (
                tuple(args.repositorio) if args.repositorio else REPOSITORIOS_PRODUCAO_PADRAO
            )
            limite_efetivo = args.limite if args.limite > 0 else LIMITE_FILA_PRODUCAO_PADRAO
            itens_acumulados: list[ItemFilaTriagem] = []
            for repo_atual in repos_alvo:
                itens_acumulados.extend(
                    selecionar_fila_producao(
                        _cliente(repo_atual),
                        repositorios=(repo_atual,),
                        limite=limite_efetivo,
                    )
                )
            itens_acumulados.sort(
                key=lambda item: (item.prioridade_ordenacao, item.repositorio, item.numero)
            )
            itens = itens_acumulados[:limite_efetivo]
        print(json.dumps({"itens": [asdict(item) for item in itens]}, ensure_ascii=False))
        return 0

    if args.subcomando == "fechar-issue":
        comentario = args.comentario.strip()
        if not comentario:
            raise ValueError("Comentário de justificativa é obrigatório ao fechar uma Issue.")
        cliente_fechamento = _cliente(args.repositorio)
        cliente_fechamento.publicar_comentario(args.repositorio, args.numero, comentario)
        cliente_fechamento.aplicar_label_estado_ia(
            args.repositorio,
            args.numero,
            "ia:investigado",
        )
        cliente_fechamento.fechar_issue(args.repositorio, args.numero, motivo=args.motivo)
        return 0

    cliente_estado = _cliente(args.repositorio)
    if args.comentario:
        cliente_estado.publicar_comentario(args.repositorio, args.numero, args.comentario)
    cliente_estado.aplicar_label_estado_ia(args.repositorio, args.numero, args.estado)
    return 0


if __name__ == "__main__":  # pragma: no cover
    sys.exit(executar_cli())
