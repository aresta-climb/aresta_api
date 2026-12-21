# SPDX-License-Identifier: MPL-2.0
# Copyright (C) 2026 Aresta Climb Contributors

"""Fake determinístico em memória para `InterfaceClienteGithubTriagem`."""

from __future__ import annotations

from dataclasses import replace

from .triagem_github_bot import (
    LABELS_ESTADO_IA,
    MOTIVOS_FECHAMENTO_VALIDOS,
    NOME_BOT_ARESTA,
    PALETA_LABELS_IA,
    ComentarioGithub,
    ErroComunicacaoGithubTriagem,
    IssueResumoGithub,
)


class ClienteGithubTriagemFake:
    """Implementação em memória fiel ao contrato de `InterfaceClienteGithubTriagem`."""

    def __init__(
        self,
        issues_por_repo: dict[str, list[IssueResumoGithub]] | None = None,
        comentarios_por_issue: dict[tuple[str, int], list[ComentarioGithub]] | None = None,
        erro_forcar: str | None = None,
    ) -> None:
        self._issues_por_repo: dict[str, list[IssueResumoGithub]] = {
            repo: list(itens) for repo, itens in (issues_por_repo or {}).items()
        }
        self._comentarios_por_issue: dict[tuple[str, int], list[ComentarioGithub]] = {
            chave: list(itens) for chave, itens in (comentarios_por_issue or {}).items()
        }
        self._erro_forcar = erro_forcar
        self.labels_criadas: list[tuple[str, str]] = []
        self.comentarios_publicados: list[tuple[str, int, str]] = []
        self.issues_fechadas: list[tuple[str, int, str]] = []
        self.labels_por_issue: dict[tuple[str, int], tuple[str, ...]] = {
            (repo, issue.numero): issue.labels
            for repo, itens in self._issues_por_repo.items()
            for issue in itens
        }

    def _verificar_erro(self) -> None:
        if self._erro_forcar is not None:
            raise ErroComunicacaoGithubTriagem(self._erro_forcar)

    def listar_issues_abertas(self, repositorio: str) -> list[IssueResumoGithub]:
        """Retorna as Issues/PRs abertas registradas para `repositorio`."""
        self._verificar_erro()
        return list(self._issues_por_repo.get(repositorio, []))

    def listar_comentarios(self, repositorio: str, numero: int) -> list[ComentarioGithub]:
        """Retorna os comentários registrados para `(repositorio, numero)`."""
        self._verificar_erro()
        return list(self._comentarios_por_issue.get((repositorio, numero), []))

    def garantir_label(
        self,
        repositorio: str,
        nome: str,
        cor_hex: str,
        descricao: str,
    ) -> None:
        """Registra a criação idempotente da label em memória."""
        self._verificar_erro()
        chave = (repositorio, nome)
        if chave not in self.labels_criadas:
            self.labels_criadas.append(chave)

    def aplicar_label_estado_ia(
        self,
        repositorio: str,
        numero: int,
        label_alvo: str,
    ) -> None:
        """Substitui qualquer label `ia:*` anterior pela `label_alvo` preservando as demais."""
        self._verificar_erro()
        if label_alvo not in PALETA_LABELS_IA:
            raise ValueError(
                f"Label de estado IA inválida: '{label_alvo}'. "
                f"Esperado um de: {sorted(PALETA_LABELS_IA)}."
            )
        cor_hex, descricao = PALETA_LABELS_IA[label_alvo]
        self.garantir_label(repositorio, label_alvo, cor_hex, descricao)

        chave = (repositorio, numero)
        atuais = self.labels_por_issue.get(chave, ())
        novas = (*(lbl for lbl in atuais if lbl not in LABELS_ESTADO_IA), label_alvo)
        self.labels_por_issue[chave] = novas

        lista_repo = self._issues_por_repo.get(repositorio)
        if lista_repo is not None:
            for idx, item in enumerate(lista_repo):
                if item.numero == numero:
                    lista_repo[idx] = replace(item, labels=novas)

    def publicar_comentario(self, repositorio: str, numero: int, corpo: str) -> None:
        """Registra o comentário publicado na trilha de auditoria do Fake."""
        self._verificar_erro()
        self.comentarios_publicados.append((repositorio, numero, corpo))

    def fechar_issue(
        self,
        repositorio: str,
        numero: int,
        motivo: str = "completed",
    ) -> None:
        """Fecha uma Issue em memória removendo-a das abertas e validando o motivo."""
        self._verificar_erro()
        if motivo not in MOTIVOS_FECHAMENTO_VALIDOS:
            raise ValueError(
                f"Motivo de fechamento inválido: '{motivo}'. "
                f"Esperado um de: {sorted(MOTIVOS_FECHAMENTO_VALIDOS)}."
            )
        self.issues_fechadas.append((repositorio, numero, motivo))
        lista_repo = self._issues_por_repo.get(repositorio)
        if lista_repo is not None:
            self._issues_por_repo[repositorio] = [
                item for item in lista_repo if item.numero != numero
            ]

    def obter_identidade_git_bot(self) -> tuple[str, str]:
        """Retorna identidade determinística compatível com `aresta-climb-triagem[bot]`."""
        self._verificar_erro()
        return NOME_BOT_ARESTA, f"999999+{NOME_BOT_ARESTA}@users.noreply.github.com"
