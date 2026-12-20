# SPDX-License-Identifier: MPL-2.0
# Copyright (C) 2026 Aresta Climb Contributors

"""Testes comportamentais do Fake determinístico `ClienteGithubTriagemFake`."""

from __future__ import annotations

import pytest

from src.triagem_github_bot import (
    NOME_BOT_ARESTA,
    ComentarioGithub,
    ErroComunicacaoGithubTriagem,
    IssueResumoGithub,
)
from src.triagem_github_bot_fake import ClienteGithubTriagemFake


def test_fake_lista_issues_e_comentarios_por_repositorio() -> None:
    """Deve armazenar e retornar issues abertas e comentários isolados por repositório."""
    issue = IssueResumoGithub(
        repositorio="aresta-climb/aresta_db",
        numero=10,
        titulo="[Croqui] Ajuste de grau",
        corpo="Via X é 7a",
        labels=("feedback:croqui",),
        eh_pull_request=False,
        criado_em="2026-12-10T10:00:00Z",
        url_html="https://github.com/aresta-climb/aresta_db/issues/10",
    )
    comentario = ComentarioGithub(
        id_comentario=1,
        autor_login="RenatoUtsch",
        associacao_autor="OWNER",
        corpo="/ai-fix atualizar para 7b",
        criado_em="2026-12-10T11:00:00Z",
    )
    fake = ClienteGithubTriagemFake(
        issues_por_repo={"aresta-climb/aresta_db": [issue]},
        comentarios_por_issue={("aresta-climb/aresta_db", 10): [comentario]},
    )

    assert fake.listar_issues_abertas("aresta-climb/aresta_db") == [issue]
    assert fake.listar_issues_abertas("aresta-climb/aresta_app") == []
    assert fake.listar_comentarios("aresta-climb/aresta_db", 10) == [comentario]
    assert fake.listar_comentarios("aresta-climb/aresta_db", 99) == []


def test_fake_garante_label_aplica_estado_ia_exclusivo_e_publica_comentario() -> None:
    """Aplicar nova label `ia:*` deve substituir a anterior preservando labels de domínio."""
    issue = IssueResumoGithub(
        repositorio="aresta-climb/aresta_app",
        numero=42,
        titulo="Crash em produção",
        corpo="Stacktrace",
        labels=("origem:producao", "ia:aguardando-humano"),
        eh_pull_request=False,
        criado_em="2026-12-10T10:00:00Z",
        url_html="https://github.com/aresta-climb/aresta_app/issues/42",
    )
    fake = ClienteGithubTriagemFake(issues_por_repo={"aresta-climb/aresta_app": [issue]})

    fake.garantir_label("aresta-climb/aresta_app", "ia:pr-aberta", "0E8A16", "PR aberta")
    fake.aplicar_label_estado_ia("aresta-climb/aresta_app", 42, "ia:pr-aberta")
    fake.publicar_comentario("aresta-climb/aresta_app", 42, "Draft PR aberta.")

    assert ("aresta-climb/aresta_app", "ia:pr-aberta") in fake.labels_criadas
    labels_atualizadas = fake.listar_issues_abertas("aresta-climb/aresta_app")[0].labels
    assert labels_atualizadas == ("origem:producao", "ia:pr-aberta")
    assert fake.comentarios_publicados == [("aresta-climb/aresta_app", 42, "Draft PR aberta.")]
    assert fake.obter_identidade_git_bot() == (
        NOME_BOT_ARESTA,
        f"999999+{NOME_BOT_ARESTA}@users.noreply.github.com",
    )


def test_fake_aplica_label_quando_issue_nao_estava_pre_registrada() -> None:
    """Deve registrar o estado da label mesmo se a issue não tiver sido listada antes."""
    fake = ClienteGithubTriagemFake()
    fake.aplicar_label_estado_ia("aresta-climb/fixalog", 7, "ia:investigado")
    assert fake.labels_por_issue[("aresta-climb/fixalog", 7)] == ("ia:investigado",)


def test_fake_rejeita_label_estado_invalida_e_simula_erro_deterministico() -> None:
    """Deve falhar rápido para label fora da máquina de estados `ia:*` e em falhas injetadas."""
    fake = ClienteGithubTriagemFake()
    with pytest.raises(ValueError, match="Label de estado IA inválida"):
        fake.aplicar_label_estado_ia("aresta-climb/aresta_db", 1, "bug")

    fake_erro = ClienteGithubTriagemFake(erro_forcar="HTTP 503 GitHub indisponível")
    with pytest.raises(ErroComunicacaoGithubTriagem, match="503"):
        fake_erro.listar_issues_abertas("aresta-climb/aresta_db")
    with pytest.raises(ErroComunicacaoGithubTriagem, match="503"):
        fake_erro.listar_comentarios("aresta-climb/aresta_db", 1)
    with pytest.raises(ErroComunicacaoGithubTriagem, match="503"):
        fake_erro.garantir_label("aresta-climb/aresta_db", "ia:pr-aberta", "0E8A16", "desc")
    with pytest.raises(ErroComunicacaoGithubTriagem, match="503"):
        fake_erro.aplicar_label_estado_ia("aresta-climb/aresta_db", 1, "ia:pr-aberta")
    with pytest.raises(ErroComunicacaoGithubTriagem, match="503"):
        fake_erro.publicar_comentario("aresta-climb/aresta_db", 1, "oi")
    with pytest.raises(ErroComunicacaoGithubTriagem, match="503"):
        fake_erro.obter_identidade_git_bot()
    with pytest.raises(ErroComunicacaoGithubTriagem, match="503"):
        fake_erro.fechar_issue("aresta-climb/aresta_db", 1)


def test_fake_fecha_issue_removendo_da_fila_aberta_e_rejeita_motivo_invalido() -> None:
    """Fechar issue deve removê-la das abertas, registrar o motivo e falhar rápido para motivo inválido."""
    issue = IssueResumoGithub(
        repositorio="aresta-climb/aresta_db",
        numero=148,
        titulo="Falha de CI já corrigida",
        corpo="Logs",
        labels=("origem:producao",),
        eh_pull_request=False,
        criado_em="2026-12-20T16:17:09Z",
        url_html="https://github.com/aresta-climb/aresta_db/issues/148",
    )
    fake = ClienteGithubTriagemFake(issues_por_repo={"aresta-climb/aresta_db": [issue]})

    fake.fechar_issue("aresta-climb/aresta_db", 148, motivo="completed")
    assert fake.listar_issues_abertas("aresta-climb/aresta_db") == []
    assert fake.issues_fechadas == [("aresta-climb/aresta_db", 148, "completed")]

    fake.fechar_issue("aresta-climb/aresta_app", 99, motivo="not_planned")
    assert fake.issues_fechadas[-1] == ("aresta-climb/aresta_app", 99, "not_planned")

    with pytest.raises(ValueError, match="Motivo de fechamento inválido"):
        fake.fechar_issue("aresta-climb/aresta_db", 148, motivo="duplicada")
