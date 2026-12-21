# SPDX-License-Identifier: MPL-2.0
# Copyright (C) 2026 Aresta Climb Contributors

"""Testes comportamentais do módulo compartilhado `triagem_github_bot`."""

from __future__ import annotations

import json
import subprocess
import threading
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from typing import Any

import jwt
import pytest
from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric import rsa

from src.triagem_github_bot import (
    NOME_BOT_ARESTA,
    REPOSITORIOS_PRODUCAO_PADRAO,
    ClienteGithubTriagemHttp,
    ComentarioGithub,
    CredenciaisBotGithub,
    ErroAutenticacaoBotGithub,
    ErroComunicacaoGithubTriagem,
    IssueResumoGithub,
    configurar_identidade_git_bot,
    eh_feedback_build_dev,
    emitir_token_instalacao_downscoped,
    executar_cli,
    extrair_comando_ai_fix_pendente,
    extrair_credenciais_bot_ambiente,
    gerar_jwt_github_app,
    selecionar_fila_croquis,
    selecionar_fila_producao,
)
from src.triagem_github_bot_fake import ClienteGithubTriagemFake


def _gerar_par_chaves_rsa() -> tuple[str, str]:
    """Gera um par real de chaves RSA 2048-bit em memória para testes RS256."""
    privada = rsa.generate_private_key(public_exponent=65537, key_size=2048)
    pem_privada = privada.private_bytes(
        encoding=serialization.Encoding.PEM,
        format=serialization.PrivateFormat.PKCS8,
        encryption_algorithm=serialization.NoEncryption(),
    ).decode("utf-8")
    pem_publica = (
        privada.public_key()
        .public_bytes(
            encoding=serialization.Encoding.PEM,
            format=serialization.PublicFormat.SubjectPublicKeyInfo,
        )
        .decode("utf-8")
    )
    return pem_privada, pem_publica


def _iniciar_servidor_github_local(
    rotas_handler: type[BaseHTTPRequestHandler],
) -> tuple[HTTPServer, str]:
    """Inicia um micro-servidor HTTP local em 127.0.0.1 para testes de fronteira real."""
    servidor = HTTPServer(("127.0.0.1", 0), rotas_handler)
    porta = servidor.server_address[1]
    thread = threading.Thread(target=servidor.serve_forever, daemon=True)
    thread.start()
    return servidor, f"http://127.0.0.1:{porta}"


def test_extrair_credenciais_bot_ambiente_normaliza_pem_e_falha_quando_ausente() -> None:
    """Deve normalizar quebras de linha escapadas na PEM e falhar explícito se faltar variável."""
    pem_escapada = "-----BEGIN PRIVATE KEY-----\\nABC\\n-----END PRIVATE KEY-----"
    creds = extrair_credenciais_bot_ambiente(
        {
            "ARESTA_CLIMB_BOT_GITHUB_APP_CLIENT_ID": "Iv1.12345",
            "ARESTA_CLIMB_BOT_GITHUB_APP_PRIVATE_KEY": pem_escapada,
            "ARESTA_CLIMB_BOT_GITHUB_APP_INSTALLATION_ID": "67890",
        }
    )
    assert creds.client_id == "Iv1.12345"
    assert "\nABC\n" in creds.private_key_pem
    assert creds.installation_id == "67890"

    with pytest.raises(ErroAutenticacaoBotGithub, match="ARESTA_CLIMB_BOT_GITHUB_APP_PRIVATE_KEY"):
        extrair_credenciais_bot_ambiente(
            {
                "ARESTA_CLIMB_BOT_GITHUB_APP_CLIENT_ID": "Iv1.12345",
                "ARESTA_CLIMB_BOT_GITHUB_APP_INSTALLATION_ID": "67890",
            }
        )


def test_gerar_jwt_e_emitir_token_downscoped_via_servidor_http_local() -> None:
    """Deve assinar JWT RS256 válido e solicitar Installation Token restrito ao repositório alvo."""
    pem_privada, pem_publica = _gerar_par_chaves_rsa()
    requisicoes_recebidas: list[dict[str, Any]] = []

    class HandlerToken(BaseHTTPRequestHandler):
        def do_POST(self) -> None:
            tamanho = int(self.headers.get("Content-Length", "0"))
            corpo = json.loads(self.rfile.read(tamanho).decode("utf-8"))
            auth = self.headers.get("Authorization", "")
            requisicoes_recebidas.append({"path": self.path, "auth": auth, "body": corpo})
            if self.path == "/app/installations/999/access_tokens":
                self.send_response(403)
                self.end_headers()
                self.wfile.write(b'{"message":"Forbidden"}')
                return
            self.send_response(201)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            self.wfile.write(json.dumps({"token": "ghs_downscoped_token_ok"}).encode("utf-8"))

        def log_message(self, format: str, *args: Any) -> None:
            return

    servidor, url_base = _iniciar_servidor_github_local(HandlerToken)
    try:
        token_jwt = gerar_jwt_github_app("Iv1.abc", pem_privada, agora_epoch=1_700_000_000)
        decodificado = jwt.decode(
            token_jwt,
            pem_publica,
            algorithms=["RS256"],
            options={"verify_exp": False},
        )
        assert decodificado["iss"] == "Iv1.abc"
        assert decodificado["iat"] == 1_699_999_940
        assert decodificado["exp"] == 1_700_000_540

        creds = CredenciaisBotGithub(
            client_id="Iv1.abc",
            private_key_pem=pem_privada,
            installation_id="4242",
        )
        token = emitir_token_instalacao_downscoped(
            creds,
            repositorio_completo="aresta-climb/aresta_db",
            url_base_api=url_base,
        )
        assert token == "ghs_downscoped_token_ok"
        assert requisicoes_recebidas[0]["path"] == "/app/installations/4242/access_tokens"
        assert requisicoes_recebidas[0]["body"] == {
            "repositories": ["aresta_db"],
            "permissions": {"contents": "write", "pull_requests": "write", "issues": "write"},
        }

        with pytest.raises(ErroAutenticacaoBotGithub, match="HTTP 403"):
            emitir_token_instalacao_downscoped(
                CredenciaisBotGithub("Iv1.abc", pem_privada, "999"),
                repositorio_completo="aresta-climb/aresta_db",
                url_base_api=url_base,
            )

        with pytest.raises(ValueError, match="dono/repositorio"):
            emitir_token_instalacao_downscoped(creds, repositorio_completo="invalido")
    finally:
        servidor.shutdown()
        servidor.server_close()


def test_extrair_comando_ai_fix_pendente_respeita_autorizacao_e_ultima_resposta_bot() -> None:
    """Só considera `/ai-fix` de mantenedor posterior ao último comentário do bot."""
    comentarios = [
        ComentarioGithub(
            1, "RenatoUtsch", "OWNER", "/ai-fix primeiro ajuste", "2026-12-10T10:00:00Z"
        ),
        ComentarioGithub(2, NOME_BOT_ARESTA, "NONE", "PR atualizada.", "2026-12-10T10:05:00Z"),
        ComentarioGithub(3, "visitante", "NONE", "/ai-fix tentar invadir", "2026-12-10T10:10:00Z"),
    ]
    assert extrair_comando_ai_fix_pendente(comentarios) is None

    comentarios_com_novo = [
        *comentarios,
        ComentarioGithub(
            4, "RenatoUtsch", "OWNER", "  /AI-FIX   mudar grau para 7c ", "2026-12-10T10:20:00Z"
        ),
    ]
    assert extrair_comando_ai_fix_pendente(comentarios_com_novo) == "mudar grau para 7c"

    somente_comando = [
        ComentarioGithub(5, "colaborador", "COLLABORATOR", "/ai-fix", "2026-12-10T11:00:00Z"),
    ]
    assert (
        extrair_comando_ai_fix_pendente(somente_comando)
        == "(reexecução solicitada sem instrução adicional)"
    )


def test_eh_feedback_build_dev_identifica_sufixos_dev_e_debug() -> None:
    """Deve reconhecer versões de desenvolvimento/debug no corpo gerado pelo app-feedback."""
    assert eh_feedback_build_dev("- **Versão do App:** `2.4.0-dev.12+45`\n") is True
    assert eh_feedback_build_dev("- **Versão do App:** `2.4.0+debug`\n") is True
    assert eh_feedback_build_dev("- **Versão do App:** `2.4.0+120`\n") is False
    assert eh_feedback_build_dev("Relato sem campo de versão") is False


def test_selecionar_fila_croquis_prioriza_ai_fix_ignora_ja_triadas_e_respeita_limite() -> None:
    """Prioriza `/ai-fix` (inclusive em PR e em issue já marcada), pula `ia:*` e limita a 5."""
    issues = [
        IssueResumoGithub(
            "aresta-climb/aresta_db",
            101,
            "[Croqui] Já aberta PR",
            "corpo",
            ("feedback:croqui", "ia:pr-aberta"),
            False,
            "2026-12-10T01:00:00Z",
            "https://github.com/aresta-climb/aresta_db/issues/101",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_db",
            102,
            "[Croqui] Aguardando humano com ai-fix novo",
            "corpo",
            ("feedback:croqui", "ia:aguardando-humano"),
            False,
            "2026-12-10T02:00:00Z",
            "https://github.com/aresta-climb/aresta_db/issues/102",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_db",
            103,
            "PR existente com /ai-fix",
            "Fixes #101",
            (),
            True,
            "2026-12-10T03:00:00Z",
            "https://github.com/aresta-climb/aresta_db/pull/103",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_db",
            107,
            "PR existente sem /ai-fix",
            "Fixes #99",
            (),
            True,
            "2026-12-10T03:30:00Z",
            "https://github.com/aresta-climb/aresta_db/pull/107",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_db",
            104,
            "Issue sem feedback:croqui",
            "bug editor",
            ("bug",),
            False,
            "2026-12-10T04:00:00Z",
            "https://github.com/aresta-climb/aresta_db/issues/104",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_db",
            105,
            "[Croqui] Nova 1",
            "corpo",
            ("feedback:croqui",),
            False,
            "2026-12-10T05:00:00Z",
            "https://github.com/aresta-climb/aresta_db/issues/105",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_db",
            106,
            "[Croqui] Nova 2",
            "corpo",
            ("feedback:croqui",),
            False,
            "2026-12-10T06:00:00Z",
            "https://github.com/aresta-climb/aresta_db/issues/106",
        ),
    ]
    fake = ClienteGithubTriagemFake(
        issues_por_repo={"aresta-climb/aresta_db": issues},
        comentarios_por_issue={
            ("aresta-climb/aresta_db", 102): [
                ComentarioGithub(
                    1, "RenatoUtsch", "OWNER", "/ai-fix confirmar remocao", "2026-12-10T07:00:00Z"
                )
            ],
            ("aresta-climb/aresta_db", 103): [
                ComentarioGithub(
                    2, "RenatoUtsch", "MEMBER", "/ai-fix ajustar extensao", "2026-12-10T07:05:00Z"
                )
            ],
        },
    )

    fila = selecionar_fila_croquis(fake, limite=3)
    assert [item.numero for item in fila] == [102, 103, 105]
    assert fila[0].motivo_entrada == "ai_fix"
    assert fila[0].instrucao_ai_fix == "confirmar remocao"
    assert fila[1].eh_pull_request is True
    assert fila[2].motivo_entrada == "feedback_croqui"


def test_selecionar_fila_producao_bloqueia_dev_teste_croqui_e_prioriza_p0_e_ai_fix() -> None:
    """Ignora `origem:dev`, `origem:teste`, builds `-dev` e `feedback:croqui`, exceto sob `/ai-fix`."""
    issues_app = [
        IssueResumoGithub(
            "aresta-climb/aresta_app",
            1,
            "Erro em dev",
            "stack",
            ("origem:dev", "bug"),
            False,
            "2026-12-10T01:00:00Z",
            "https://github.com/aresta-climb/aresta_app/issues/1",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_app",
            2,
            "Erro em teste",
            "stack",
            ("origem:teste", "severidade:fatal"),
            False,
            "2026-12-10T01:10:00Z",
            "https://github.com/aresta-climb/aresta_app/issues/2",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_app",
            3,
            "[App] Feedback de build dev",
            "- **Versão do App:** `2.5.0-dev.1`",
            ("feedback:app",),
            False,
            "2026-12-10T01:20:00Z",
            "https://github.com/aresta-climb/aresta_app/issues/3",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_app",
            4,
            "Crash fatal prod",
            "sentry link",
            ("origem:producao", "prioridade:p0-critica"),
            False,
            "2026-12-10T03:00:00Z",
            "https://github.com/aresta-climb/aresta_app/issues/4",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_app",
            5,
            "Erro dev forçado com ai-fix",
            "stack",
            ("origem:dev",),
            False,
            "2026-12-10T04:00:00Z",
            "https://github.com/aresta-climb/aresta_app/issues/5",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_app",
            6,
            "PR comum aberta sem ai-fix",
            "desc",
            (),
            True,
            "2026-12-10T05:00:00Z",
            "https://github.com/aresta-climb/aresta_app/pull/6",
        ),
    ]
    issues_fixalog = [
        IssueResumoGithub(
            "aresta-climb/fixalog",
            20,
            "[Fixalog | Sugestão] Exportar CSV",
            "- **Versão do App:** `1.2.0+30`",
            ("feedback:sugestao", "app:fixalog"),
            False,
            "2026-12-10T02:00:00Z",
            "https://github.com/aresta-climb/fixalog/issues/20",
        ),
        IssueResumoGithub(
            "aresta-climb/fixalog",
            21,
            "Já investigada",
            "desc",
            ("origem:producao", "ia:investigado"),
            False,
            "2026-12-10T02:10:00Z",
            "https://github.com/aresta-climb/fixalog/issues/21",
        ),
    ]
    issues_db = [
        IssueResumoGithub(
            "aresta-climb/aresta_db",
            30,
            "[Croqui] Deve ser ignorada pela trilha 2",
            "desc",
            ("feedback:croqui",),
            False,
            "2026-12-10T01:00:00Z",
            "https://github.com/aresta-climb/aresta_db/issues/30",
        ),
        IssueResumoGithub(
            "aresta-climb/aresta_db",
            31,
            "Erro P1 em produção no Editor",
            "desc",
            ("origem:producao", "prioridade:p1-alta"),
            False,
            "2026-12-10T02:30:00Z",
            "https://github.com/aresta-climb/aresta_db/issues/31",
        ),
    ]
    fake = ClienteGithubTriagemFake(
        issues_por_repo={
            "aresta-climb/aresta_app": issues_app,
            "aresta-climb/fixalog": issues_fixalog,
            "aresta-climb/aresta_db": issues_db,
        },
        comentarios_por_issue={
            ("aresta-climb/aresta_app", 5): [
                ComentarioGithub(
                    9,
                    "RenatoUtsch",
                    "OWNER",
                    "/ai-fix investigar esse caso",
                    "2026-12-10T06:00:00Z",
                )
            ]
        },
    )

    fila_completa = selecionar_fila_producao(
        fake,
        repositorios=("aresta-climb/aresta_app", "aresta-climb/fixalog", "aresta-climb/aresta_db"),
        limite=10,
    )
    assert [(i.repositorio, i.numero, i.prioridade_ordenacao) for i in fila_completa] == [
        ("aresta-climb/aresta_app", 5, 0),
        ("aresta-climb/aresta_app", 4, 1),
        ("aresta-climb/aresta_db", 31, 2),
        ("aresta-climb/fixalog", 20, 3),
    ]

    fila_teto = selecionar_fila_producao(
        fake,
        repositorios=("aresta-climb/aresta_app", "aresta-climb/fixalog", "aresta-climb/aresta_db"),
        limite=2,
    )
    assert [i.numero for i in fila_teto] == [5, 4]


def test_cliente_http_real_interage_com_micro_servidor_github_local() -> None:
    """Valida leitura de issues, comentários, labels (incluindo 422 idempotente), comentário e identidade bot."""
    estado: dict[str, Any] = {
        "labels_issue": ["feedback:croqui", "ia:aguardando-humano"],
        "comentarios_postados": [],
        "labels_criadas": [],
    }

    class HandlerGithub(BaseHTTPRequestHandler):
        def do_GET(self) -> None:
            payload: Any
            if self.path == "/repos/aresta-climb/aresta_db/issues?state=open&per_page=100&page=1":
                payload = [
                    {
                        "number": 12,
                        "title": "Issue HTTP",
                        "body": "Corpo",
                        "labels": [{"name": lbl} for lbl in estado["labels_issue"]],
                        "created_at": "2026-12-10T10:00:00Z",
                        "html_url": "https://github.com/aresta-climb/aresta_db/issues/12",
                    }
                ]
            elif self.path == "/repos/aresta-climb/aresta_db/issues/12/comments?per_page=100":
                payload = [
                    {
                        "id": 77,
                        "user": {"login": "RenatoUtsch"},
                        "author_association": "OWNER",
                        "body": "/ai-fix aplicar",
                        "created_at": "2026-12-10T12:00:00Z",
                    }
                ]
            elif self.path == "/repos/aresta-climb/aresta_db/issues/12":
                payload = {
                    "number": 12,
                    "labels": [{"name": lbl} for lbl in estado["labels_issue"]],
                }
            elif self.path == f"/users/{NOME_BOT_ARESTA}":
                payload = {"id": 123456}
            elif self.path == "/users/erro_sem_id":
                self.send_response(404)
                self.end_headers()
                self.wfile.write(b'{"message":"Not Found"}')
                return
            else:
                self.send_response(500)
                self.end_headers()
                self.wfile.write(b"erro interno")
                return
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            self.wfile.write(json.dumps(payload).encode("utf-8"))

        def do_POST(self) -> None:
            tamanho = int(self.headers.get("Content-Length", "0"))
            corpo = json.loads(self.rfile.read(tamanho).decode("utf-8"))
            if self.path == "/repos/aresta-climb/aresta_db/labels":
                if corpo["name"] in estado["labels_criadas"]:
                    self.send_response(422)
                    self.end_headers()
                    self.wfile.write(b'{"message":"already_exists"}')
                    return
                estado["labels_criadas"].append(corpo["name"])
                self.send_response(201)
                self.end_headers()
                self.wfile.write(b"{}")
                return
            if self.path == "/repos/aresta-climb/aresta_db/issues/12/labels":
                for lbl in corpo["labels"]:
                    if lbl not in estado["labels_issue"]:
                        estado["labels_issue"].append(lbl)
                self.send_response(200)
                self.end_headers()
                self.wfile.write(b"[]")
                return
            if self.path == "/repos/aresta-climb/aresta_db/issues/12/comments":
                estado["comentarios_postados"].append(corpo["body"])
                self.send_response(201)
                self.end_headers()
                self.wfile.write(b"{}")
                return
            self.send_response(404)
            self.end_headers()

        def do_DELETE(self) -> None:
            nome_lbl = self.path.rsplit("/", 1)[-1].replace("%3A", ":")
            if nome_lbl in estado["labels_issue"]:
                estado["labels_issue"].remove(nome_lbl)
            self.send_response(200)
            self.end_headers()
            self.wfile.write(b"[]")

        def log_message(self, format: str, *args: Any) -> None:
            return

    servidor, url_base = _iniciar_servidor_github_local(HandlerGithub)
    try:
        cliente = ClienteGithubTriagemHttp(token="ghs_fake", url_base_api=url_base)
        issues = cliente.listar_issues_abertas("aresta-climb/aresta_db")
        assert len(issues) == 1
        assert issues[0].numero == 12

        comentarios = cliente.listar_comentarios("aresta-climb/aresta_db", 12)
        assert comentarios[0].autor_login == "RenatoUtsch"

        cliente.garantir_label("aresta-climb/aresta_db", "ia:pr-aberta", "0E8A16", "PR aberta")
        # 2ª chamada recebe HTTP 422 (already_exists) e deve ser idempotente sem erro
        cliente.garantir_label("aresta-climb/aresta_db", "ia:pr-aberta", "0E8A16", "PR aberta")

        cliente.aplicar_label_estado_ia("aresta-climb/aresta_db", 12, "ia:pr-aberta")
        assert estado["labels_issue"] == ["feedback:croqui", "ia:pr-aberta"]

        cliente.publicar_comentario("aresta-climb/aresta_db", 12, "Diagnóstico pronto")
        assert estado["comentarios_postados"] == ["Diagnóstico pronto"]

        assert cliente.obter_identidade_git_bot() == (
            NOME_BOT_ARESTA,
            f"123456+{NOME_BOT_ARESTA}@users.noreply.github.com",
        )

        with pytest.raises(ValueError, match="Label de estado IA inválida"):
            cliente.aplicar_label_estado_ia("aresta-climb/aresta_db", 12, "invalida")

        with pytest.raises(ErroComunicacaoGithubTriagem, match="HTTP 500"):
            cliente.listar_issues_abertas("aresta-climb/inexistente")

        with pytest.raises(ErroComunicacaoGithubTriagem, match="HTTP 404"):
            cliente.garantir_label("aresta-climb/inexistente", "ia:pr-aberta", "0E8A16", "desc")
    finally:
        servidor.shutdown()
        servidor.server_close()


def test_configurar_identidade_git_bot_configura_repositorio_real(tmp_path: Path) -> None:
    """Deve gravar `user.name` e `user.email` do bot no repositório Git real."""
    subprocess.run(["git", "init"], cwd=tmp_path, check=True, capture_output=True)
    fake = ClienteGithubTriagemFake()

    nome, email = configurar_identidade_git_bot(fake, tmp_path)
    assert nome == NOME_BOT_ARESTA
    assert email.endswith(f"+{NOME_BOT_ARESTA}@users.noreply.github.com")

    nome_git = subprocess.run(
        ["git", "config", "--get", "user.name"],
        cwd=tmp_path,
        check=True,
        capture_output=True,
        text=True,
    ).stdout.strip()
    assert nome_git == NOME_BOT_ARESTA


def test_executar_cli_subcomandos_listar_fila_marcar_estado_e_emitir_token(
    tmp_path: Path,
    capsys: pytest.CaptureFixture[str],
) -> None:
    """Exercita os três subcomandos públicos da CLI de triagem."""
    issue = IssueResumoGithub(
        "aresta-climb/aresta_db",
        55,
        "[Croqui] Teste CLI",
        "corpo",
        ("feedback:croqui",),
        False,
        "2026-12-10T10:00:00Z",
        "https://github.com/aresta-climb/aresta_db/issues/55",
    )
    fake = ClienteGithubTriagemFake(issues_por_repo={"aresta-climb/aresta_db": [issue]})

    codigo = executar_cli(
        ["listar-fila", "--modo", "croqui", "--limite", "5"],
        fabrica_cliente=lambda _repo: fake,
    )
    assert codigo == 0
    saida_fila = json.loads(capsys.readouterr().out)
    assert len(saida_fila["itens"]) == 1
    assert saida_fila["itens"][0]["numero"] == 55

    codigo_prod = executar_cli(
        [
            "listar-fila",
            "--modo",
            "producao",
            "--repositorio",
            "aresta-climb/aresta_db",
            "--limite",
            "2",
        ],
        fabrica_cliente=lambda _repo: fake,
    )
    assert codigo_prod == 0
    assert json.loads(capsys.readouterr().out)["itens"] == []

    codigo_estado = executar_cli(
        [
            "marcar-estado",
            "--repositorio",
            "aresta-climb/aresta_db",
            "--numero",
            "55",
            "--estado",
            "ia:aguardando-humano",
            "--comentario",
            "Precisa de detalhes",
        ],
        fabrica_cliente=lambda _repo: fake,
    )
    assert codigo_estado == 0
    assert fake.comentarios_publicados == [("aresta-climb/aresta_db", 55, "Precisa de detalhes")]
    assert fake.labels_por_issue[("aresta-climb/aresta_db", 55)] == (
        "feedback:croqui",
        "ia:aguardando-humano",
    )

    subprocess.run(["git", "init"], cwd=tmp_path, check=True, capture_output=True)
    codigo_token = executar_cli(
        [
            "emitir-token",
            "--repositorio",
            "aresta-climb/aresta_db",
            "--configurar-git",
            str(tmp_path),
        ],
        emissor_token=lambda _repo: "ghs_cli_token",
        fabrica_cliente=lambda _repo: fake,
    )
    assert codigo_token == 0
    assert capsys.readouterr().out.strip() == "ghs_cli_token"


def test_identidade_bot_triagem_dedicado_e_inclusao_do_umami_na_fila_padrao() -> None:
    """Deve usar o bot dedicado sem bypass e incluir `aresta-climb/umami` nos 6 repositórios."""
    assert NOME_BOT_ARESTA == "aresta-climb-triagem[bot]"
    assert REPOSITORIOS_PRODUCAO_PADRAO == (
        "aresta-climb/aresta_app",
        "aresta-climb/aresta_db",
        "aresta-climb/fixalog",
        "aresta-climb/aresta_backend",
        "aresta-climb/arestaclimb.com",
        "aresta-climb/umami",
    )
    assert "aresta-climb/aresta_api" not in REPOSITORIOS_PRODUCAO_PADRAO

    issue_umami = IssueResumoGithub(
        "aresta-climb/umami",
        12,
        "Erro 500 no dashboard de analytics",
        "Stacktrace em produção",
        ("origem:producao",),
        False,
        "2026-12-13T10:00:00Z",
        "https://github.com/aresta-climb/umami/issues/12",
    )
    fake = ClienteGithubTriagemFake(issues_por_repo={"aresta-climb/umami": [issue_umami]})

    fila = selecionar_fila_producao(fake, limite=2)
    assert len(fila) == 1
    assert fila[0].repositorio == "aresta-climb/umami"
    assert fila[0].numero == 12


def test_cliente_http_real_fecha_issue_com_motivo_validado() -> None:
    """Deve enviar PATCH com state=closed e state_reason, falhando rápido para motivo inválido ou erro HTTP."""
    requisicoes_patch: list[tuple[str, dict[str, Any]]] = []

    class HandlerFechamento(BaseHTTPRequestHandler):
        def do_PATCH(self) -> None:
            tamanho = int(self.headers.get("Content-Length", "0"))
            corpo = json.loads(self.rfile.read(tamanho).decode("utf-8"))
            requisicoes_patch.append((self.path, corpo))
            if self.path.endswith("/999"):
                self.send_response(404)
                self.end_headers()
                self.wfile.write(b'{"message":"Not Found"}')
                return
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            self.wfile.write(json.dumps({"state": "closed"}).encode("utf-8"))

        def log_message(self, format: str, *args: Any) -> None:
            return

    servidor, url_base = _iniciar_servidor_github_local(HandlerFechamento)
    try:
        cliente = ClienteGithubTriagemHttp(token="ghs_fake", url_base_api=url_base)
        cliente.fechar_issue("aresta-climb/aresta_db", 148)
        cliente.fechar_issue("aresta-climb/aresta_db", 149, motivo="not_planned")

        assert requisicoes_patch == [
            (
                "/repos/aresta-climb/aresta_db/issues/148",
                {"state": "closed", "state_reason": "completed"},
            ),
            (
                "/repos/aresta-climb/aresta_db/issues/149",
                {"state": "closed", "state_reason": "not_planned"},
            ),
        ]

        with pytest.raises(ValueError, match="Motivo de fechamento inválido"):
            cliente.fechar_issue("aresta-climb/aresta_db", 148, motivo="invalido")

        with pytest.raises(ErroComunicacaoGithubTriagem, match="HTTP 404"):
            cliente.fechar_issue("aresta-climb/aresta_db", 999)
    finally:
        servidor.shutdown()
        servidor.server_close()


def test_executar_cli_fechar_issue_comenta_aplica_ia_investigado_e_encerra() -> None:
    """Subcomando `fechar-issue` deve publicar justificativa, marcar `ia:investigado`, fechar e exigir comentário não vazio."""
    issue = IssueResumoGithub(
        "aresta-climb/aresta_db",
        148,
        "Falha de CI corrigida na PR #147",
        "Logs",
        ("origem:producao", "prioridade:p0-critica"),
        False,
        "2026-12-20T16:17:09Z",
        "https://github.com/aresta-climb/aresta_db/issues/148",
    )
    fake = ClienteGithubTriagemFake(issues_por_repo={"aresta-climb/aresta_db": [issue]})

    codigo = executar_cli(
        [
            "fechar-issue",
            "--repositorio",
            "aresta-climb/aresta_db",
            "--numero",
            "148",
            "--motivo",
            "completed",
            "--comentario",
            "Corrigido na PR #147 sem recorrência.",
        ],
        fabrica_cliente=lambda _repo: fake,
    )
    assert codigo == 0
    assert fake.comentarios_publicados == [
        ("aresta-climb/aresta_db", 148, "Corrigido na PR #147 sem recorrência.")
    ]
    assert fake.labels_por_issue[("aresta-climb/aresta_db", 148)] == (
        "origem:producao",
        "prioridade:p0-critica",
        "ia:investigado",
    )
    assert fake.issues_fechadas == [("aresta-climb/aresta_db", 148, "completed")]
    assert fake.listar_issues_abertas("aresta-climb/aresta_db") == []

    with pytest.raises(ValueError, match="Comentário de justificativa é obrigatório"):
        executar_cli(
            [
                "fechar-issue",
                "--repositorio",
                "aresta-climb/aresta_db",
                "--numero",
                "148",
                "--comentario",
                "   ",
            ],
            fabrica_cliente=lambda _repo: fake,
        )


def test_selecionar_fila_producao_e_cli_usam_limite_padrao_cinco(
    capsys: pytest.CaptureFixture[str],
) -> None:
    """Sem `--limite` explícito, a fila de produção e a CLI devem selecionar até 5 itens."""
    issues = [
        IssueResumoGithub(
            "aresta-climb/aresta_app",
            numero,
            f"Erro de produção #{numero}",
            "stack",
            ("origem:producao",),
            False,
            f"2026-12-20T10:0{numero}:00Z",
            f"https://github.com/aresta-climb/aresta_app/issues/{numero}",
        )
        for numero in range(1, 8)
    ]
    fake = ClienteGithubTriagemFake(issues_por_repo={"aresta-climb/aresta_app": issues})

    fila_funcao = selecionar_fila_producao(fake, repositorios=("aresta-climb/aresta_app",))
    assert [item.numero for item in fila_funcao] == [1, 2, 3, 4, 5]

    codigo = executar_cli(
        ["listar-fila", "--modo", "producao", "--repositorio", "aresta-climb/aresta_app"],
        fabrica_cliente=lambda _repo: fake,
    )
    assert codigo == 0
    itens_cli = json.loads(capsys.readouterr().out)["itens"]
    assert [item["numero"] for item in itens_cli] == [1, 2, 3, 4, 5]
