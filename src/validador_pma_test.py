# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Testes orientados a comportamento para `aresta_api/src/validador_pma.py`.

Valida os invariantes estruturais das Propostas de Melhoria do Aresta (PMAs):
metadados obrigatórios, modelo em duas camadas (Produto e Engenharia), novo formato
narrativo da Camada 2, obrigatoriedade e vínculo clicável do Anexo Técnico para
novas propostas completas, proibição de referências provisórias `PMA-0000`/`PEA-0000`,
isenção fechada das 15 propostas legadas integradas na `main` e execução via CLI.
"""

from __future__ import annotations

import runpy
import sys
from pathlib import Path

import pytest

from .validador_pma import (
    CODIGOS_PMA_LEGADOS_ISENTOS,
    ErroValidacaoPma,
    executar_cli,
    validar_arquivo_pma,
    validar_diretorio_pmas,
)


def _gerar_pma_nova_valida(
    *,
    codigo: str = "PMA-0070",
    status: str | None = None,
    incluir_camada_2: bool = True,
    incluir_link_anexo: bool = True,
    rotulo_link_com_crases: bool = False,
    secao_contratos: str = "- **Contratos aresta_api**: `proto/croqui.proto` (campo opcional de conquistador).",
) -> str:
    linha_status = f"- **Status**: {status}\n" if status is not None else ""
    if incluir_camada_2:
        if incluir_link_anexo:
            rotulo = (
                f"`anexos/{codigo}-anexo-tecnico.md`"
                if rotulo_link_com_crases
                else f"anexos/{codigo}-anexo-tecnico.md"
            )
            bloco_link = (
                f"\n> **Anexo Técnico (referência para implementação e OpenSpec):** "
                f"[{rotulo}](anexos/{codigo}-anexo-tecnico.md).\n"
            )
        else:
            bloco_link = "\n"

        camada_2 = (
            f"{bloco_link}\n"
            "## 5. Como Funciona por Baixo dos Panos\n"
            "Os dados são compilados no pipeline offline em Protobuf e lidos sem internet.\n\n"
            "## 6. Decisões, Alternativas e Riscos\n"
            "Descartada consulta online em tempo real por violar a premissa offline-first.\n\n"
            "## 7. Repositórios e Contratos\n"
            f"{secao_contratos}\n"
            "- **`aresta_app`**: leitura offline do campo compilado.\n"
        )
    else:
        camada_2 = (
            "\n## 5. Como Funciona por Baixo dos Panos\n<!-- A preencher na revisão técnica -->\n"
        )

    return (
        f"# {codigo}: Filtro por Conquistador\n\n"
        f"- **PMA**: {codigo}\n"
        f"{linha_status}"
        "- **Autor**: Contribuidor Exemplo (@exemplo)\n"
        "- **Data**: 2026-12-28\n"
        "- **Repositórios Impactados**: aresta_api, aresta_db, aresta_app\n\n"
        "## 1. Resumo\n"
        "Permite filtrar escaladas pelo nome do conquistador offline.\n\n"
        "## 2. Problema e Motivação\n"
        "Escaladores buscam vias abertas por conquistadores específicos da região.\n\n"
        "## 3. Experiência do Usuário e Operação Offline\n"
        "Filtro funciona 100% offline usando índice local; exibe estado vazio claro sem dados.\n\n"
        "## 4. Fora de Escopo\n"
        "Não inclui páginas públicas de perfil de conquistador nesta entrega.\n\n"
        "---\n"
        "> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento "
        "técnico de engenharia.\n"
        f"{camada_2}"
    )


def _gerar_pma_legada_valida(
    *,
    codigo: str = "PMA-0049",
    status: str | None = None,
) -> str:
    linha_status = f"- **Status**: {status}\n" if status is not None else ""
    return (
        f"# {codigo}: Proposta Histórica\n\n"
        f"- **PMA**: {codigo}\n"
        f"{linha_status}"
        "- **Autor**: Contribuidor Exemplo (@exemplo)\n"
        "- **Data**: 2026-12-25\n"
        "- **Repositórios Impactados**: aresta_api\n\n"
        "## 1. Resumo\n"
        "Resumo histórico.\n\n"
        "## 2. Problema e Motivação\n"
        "Motivação histórica.\n\n"
        "## 3. Experiência do Usuário e Operação Offline\n"
        "Experiência offline histórica.\n\n"
        "## 4. Fora de Escopo\n"
        "Fora de escopo histórico.\n\n"
        "---\n"
        "> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento "
        "técnico de engenharia.\n\n"
        "## 5. Impacto em Contratos e Repositórios\n"
        "- **Contratos aresta_api**: Nenhum.\n\n"
        "## 6. Fluxo de Dados e Arquitetura\n"
        "Arquitetura histórica.\n\n"
        "## 7. Alternativas Descartadas e Riscos\n"
        "Alternativas históricas.\n"
    )


def _criar_anexo_valido(
    diretorio_pmas: Path,
    codigo: str,
    conteudo: str | None = None,
) -> Path:
    pasta_anexos = diretorio_pmas / "anexos"
    pasta_anexos.mkdir(exist_ok=True)
    arquivo_anexo = pasta_anexos / f"{codigo}-anexo-tecnico.md"
    texto = conteudo or (
        f"# {codigo} — Anexo Técnico\n\n"
        f"> Complementa [{codigo}](../{codigo}-filtro-conquistador.md).\n\n"
        "Detalhes técnicos de contratos para OpenSpec.\n"
    )
    arquivo_anexo.write_text(texto, encoding="utf-8")
    return arquivo_anexo


def test_aceita_nova_pma_completa_com_formato_narrativo_e_anexo_obrigatorio(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0070")

    validar_arquivo_pma(arquivo)


def test_aceita_link_de_anexo_com_rotulo_em_inline_code(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(codigo="PMA-0070", rotulo_link_com_crases=True),
        encoding="utf-8",
    )
    _criar_anexo_valido(tmp_path, "PMA-0070")

    validar_arquivo_pma(arquivo)


def test_aceita_pma_provisoria_0000_durante_rascunho_pre_pr(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0000-nova-ideia.md"
    arquivo.write_text(_gerar_pma_nova_valida(codigo="PMA-0000"), encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0000")

    validar_diretorio_pmas(tmp_path)


def test_aceita_proposta_rascunho_preenchida_apenas_ate_camada_1_sem_anexo(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(codigo="PMA-0070", status="Rascunho", incluir_camada_2=False),
        encoding="utf-8",
    )

    validar_arquivo_pma(arquivo)


def test_aceita_proposta_rejeitada_preenchida_apenas_ate_camada_1(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-ideia-descartada.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(codigo="PMA-0070", status="Rejeitada", incluir_camada_2=False),
        encoding="utf-8",
    )

    validar_arquivo_pma(arquivo)


def test_aceita_status_substituida_por_outra_pma_nova_com_anexo(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(codigo="PMA-0070", status="Substituída por PMA-0099"),
        encoding="utf-8",
    )
    _criar_anexo_valido(tmp_path, "PMA-0070")

    validar_arquivo_pma(arquivo)


def test_aceita_proposta_legada_isenta_com_secoes_antigas_e_sem_anexo(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0001-processo-evolucao-pea.md"
    arquivo.write_text(
        _gerar_pma_legada_valida(codigo="PMA-0001", status="Substituída por PMA-0064"),
        encoding="utf-8",
    )

    validar_arquivo_pma(arquivo)


def test_aceita_proposta_legada_isenta_que_adote_os_novos_titulos_da_camada_2(
    tmp_path: Path,
) -> None:
    arquivo = tmp_path / "PMA-0049-proposta-modernizada.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(codigo="PMA-0049", incluir_link_anexo=False),
        encoding="utf-8",
    )

    validar_arquivo_pma(arquivo)


def test_rejeita_proposta_legada_sem_declaracao_explicita_de_contratos(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0049-proposta-historica.md"
    texto = _gerar_pma_legada_valida(codigo="PMA-0049").replace(
        "- **Contratos aresta_api**: Nenhum.\n",
        "Sem linha estrutural de contratos.\n",
    )
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match="Contratos aresta_api"):
        validar_arquivo_pma(arquivo)


def test_rejeita_nova_pma_fora_da_isencao_usando_titulos_legados(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0055-nova-proposta.md"
    arquivo.write_text(_gerar_pma_legada_valida(codigo="PMA-0055"), encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0055")

    with pytest.raises(ErroValidacaoPma, match="5\\. Como Funciona por Baixo dos Panos"):
        validar_arquivo_pma(arquivo)


def test_lista_fechada_de_isencao_contem_exatamente_as_15_propostas_historicas() -> None:
    assert len(CODIGOS_PMA_LEGADOS_ISENTOS) == 15
    assert "PMA-0001" in CODIGOS_PMA_LEGADOS_ISENTOS
    assert "PMA-0049" in CODIGOS_PMA_LEGADOS_ISENTOS
    for codigo_aberto in ("PMA-0005", "PMA-0055", "PMA-0060", "PMA-0063", "PMA-0064"):
        assert codigo_aberto not in CODIGOS_PMA_LEGADOS_ISENTOS


def test_rejeita_nova_pma_completa_sem_anexo_tecnico_no_disco(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match="anexos/PMA-0070-anexo-tecnico\\.md"):
        validar_arquivo_pma(arquivo)


def test_rejeita_nova_pma_completa_com_anexo_tecnico_vazio(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0070", conteudo="<!-- apenas comentario -->\n  \n")

    with pytest.raises(ErroValidacaoPma, match="vazio"):
        validar_arquivo_pma(arquivo)


def test_rejeita_nova_pma_completa_sem_link_exato_para_anexo_na_camada_2(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(codigo="PMA-0070", incluir_link_anexo=False),
        encoding="utf-8",
    )
    _criar_anexo_valido(tmp_path, "PMA-0070")

    with pytest.raises(ErroValidacaoPma, match="link explícito"):
        validar_arquivo_pma(arquivo)


def test_rejeita_proposta_numerada_com_link_ou_referencia_provisoria_0000(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    texto = _gerar_pma_nova_valida(codigo="PMA-0070") + (
        "\nVeja também [Anexo](anexos/PEA-0000-anexo-tecnico.md).\n"
    )
    arquivo.write_text(texto, encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0070")

    with pytest.raises(ErroValidacaoPma, match="provisória"):
        validar_arquivo_pma(arquivo)


def test_permite_mencao_a_pma_0000_dentro_de_blocos_ou_spans_de_codigo(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-documentacao-processo.md"
    texto = (
        _gerar_pma_nova_valida(codigo="PMA-0070")
        + "\nDurante o rascunho usa-se `PMA-0000` em inline code.\n\n"
        + "```python\nEXEMPLO = 'anexos/PMA-0000-anexo-tecnico.md'\n```\n"
    )
    arquivo.write_text(texto, encoding="utf-8")
    _criar_anexo_valido(
        tmp_path,
        "PMA-0070",
        conteudo=(
            "# PMA-0070 — Anexo Técnico\n\n"
            "Exemplo literal: `[anexos/PMA-0000-anexo-tecnico.md](anexos/PMA-0000-anexo-tecnico.md)`.\n"
            "~~~markdown\n# PEA-0000: Exemplo\n~~~\n"
        ),
    )

    validar_diretorio_pmas(tmp_path)


def test_rejeita_anexo_numerado_com_referencia_provisoria_0000_fora_de_codigo(
    tmp_path: Path,
) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")
    _criar_anexo_valido(
        tmp_path,
        "PMA-0070",
        conteudo="# PMA-0000 — Anexo Técnico\n\nEsqueceu de renomear o título.\n",
    )

    with pytest.raises(ErroValidacaoPma, match="provisória"):
        validar_diretorio_pmas(tmp_path)


def test_rejeita_proposta_padrao_sem_camada_2_preenchida(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(codigo="PMA-0070", status=None, incluir_camada_2=False),
        encoding="utf-8",
    )

    with pytest.raises(ErroValidacaoPma, match="Camada 2"):
        validar_arquivo_pma(arquivo)


def test_rejeita_proposta_nova_sem_declaracao_explicita_de_contratos_na_secao_7(
    tmp_path: Path,
) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(
            codigo="PMA-0070",
            secao_contratos="Adiciona campo opcional sem declarar linha explicita de contratos.",
        ),
        encoding="utf-8",
    )
    _criar_anexo_valido(tmp_path, "PMA-0070")

    with pytest.raises(ErroValidacaoPma, match="Contratos aresta_api"):
        validar_arquivo_pma(arquivo)


@pytest.mark.parametrize("status_proibido", ["Em Revisão", "Aprovada", "Inventado"])
def test_rejeita_status_obsoleto_ou_desconhecido(
    tmp_path: Path,
    status_proibido: str,
) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(codigo="PMA-0070", status=status_proibido),
        encoding="utf-8",
    )
    _criar_anexo_valido(tmp_path, "PMA-0070")

    with pytest.raises(ErroValidacaoPma, match="Status inválido"):
        validar_arquivo_pma(arquivo)


def test_rejeita_nome_de_arquivo_fora_do_padrao_pma(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-70-NomeInvalido.md"
    arquivo.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match="nome do arquivo"):
        validar_arquivo_pma(arquivo)


def test_rejeita_divergencia_entre_codigo_do_arquivo_e_cabecalho(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0071-filtro-conquistador.md"
    arquivo.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match="PMA-0071"):
        validar_arquivo_pma(arquivo)


@pytest.mark.parametrize(
    ("linha_removida", "trecho_erro"),
    [
        ("- **Autor**: Contribuidor Exemplo (@exemplo)\n", "Autor"),
        ("- **Data**: 2026-12-28\n", "Data"),
        (
            "- **Repositórios Impactados**: aresta_api, aresta_db, aresta_app\n",
            "Repositórios Impactados",
        ),
    ],
)
def test_rejeita_ausencia_de_metadado_obrigatorio(
    tmp_path: Path,
    linha_removida: str,
    trecho_erro: str,
) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    texto = _gerar_pma_nova_valida(codigo="PMA-0070").replace(linha_removida, "")
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match=trecho_erro):
        validar_arquivo_pma(arquivo)


def test_rejeita_data_em_formato_invalido(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    texto = _gerar_pma_nova_valida(codigo="PMA-0070").replace("2026-12-28", "28/12/2026")
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match="Data"):
        validar_arquivo_pma(arquivo)


def test_rejeita_ausencia_da_linha_de_corte(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    texto = _gerar_pma_nova_valida(codigo="PMA-0070").replace(
        "Fim da Camada 1 (Produto):",
        "Separador comum",
    )
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match="linha de corte"):
        validar_arquivo_pma(arquivo)


def test_rejeita_secao_vazia_ou_ausente_na_camada_1(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    texto = _gerar_pma_nova_valida(codigo="PMA-0070").replace(
        "Não inclui páginas públicas de perfil de conquistador nesta entrega.",
        "<!-- apenas comentario vazio -->",
    )
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match=r"4\. Fora de Escopo"):
        validar_arquivo_pma(arquivo)


def test_rejeita_secao_ausente_na_camada_1(tmp_path: Path) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    texto = _gerar_pma_nova_valida(codigo="PMA-0070").replace("## 2. Problema e Motivação\n", "")
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match=r"2\. Problema e Motivação"):
        validar_arquivo_pma(arquivo)


def test_validar_diretorio_ignora_modelos_e_readme_e_valida_pmas(tmp_path: Path) -> None:
    (tmp_path / "README.md").write_text("# Índice de PMAs\n", encoding="utf-8")
    (tmp_path / "PMA-modelo.md").write_text("# Modelo com <placeholders>\n", encoding="utf-8")
    pasta_anexos = tmp_path / "anexos"
    pasta_anexos.mkdir()
    (pasta_anexos / "PMA-anexo-modelo.md").write_text(
        "# PMA-0000 — Anexo Técnico (Modelo)\n",
        encoding="utf-8",
    )
    pma_valida = tmp_path / "PMA-0070-filtro-conquistador.md"
    pma_valida.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0070")

    validados = validar_diretorio_pmas(tmp_path)

    assert validados == [pma_valida]


def test_validar_diretorio_rejeita_codigo_pma_duplicado(tmp_path: Path) -> None:
    (tmp_path / "PMA-0070-primeiro-slug.md").write_text(
        _gerar_pma_nova_valida(codigo="PMA-0070"),
        encoding="utf-8",
    )
    (tmp_path / "PMA-0070-segundo-slug.md").write_text(
        _gerar_pma_nova_valida(codigo="PMA-0070"),
        encoding="utf-8",
    )
    _criar_anexo_valido(tmp_path, "PMA-0070")

    with pytest.raises(ErroValidacaoPma, match="duplicado"):
        validar_diretorio_pmas(tmp_path)


def test_validar_diretorio_rejeita_pasta_inexistente_ou_vazia(tmp_path: Path) -> None:
    with pytest.raises(ErroValidacaoPma, match="Diretório de PMAs não encontrado"):
        validar_diretorio_pmas(tmp_path / "inexistente")

    with pytest.raises(ErroValidacaoPma, match="Nenhuma PMA encontrada"):
        validar_diretorio_pmas(tmp_path)


def test_validar_diretorio_rejeita_anexo_com_nome_fora_do_padrao_exato(tmp_path: Path) -> None:
    pma = tmp_path / "PMA-0070-filtro-conquistador.md"
    pma.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0070")
    (tmp_path / "anexos" / "PMA-0070-detalhes-extras.md").write_text(
        "# Outro nome\nConteúdo.\n",
        encoding="utf-8",
    )

    with pytest.raises(ErroValidacaoPma, match="PMA-NNNN-anexo-tecnico\\.md"):
        validar_diretorio_pmas(tmp_path)


def test_validar_diretorio_rejeita_anexo_vazio_em_proposta_legada(tmp_path: Path) -> None:
    pma = tmp_path / "PMA-0049-proposta-legada.md"
    pma.write_text(_gerar_pma_legada_valida(codigo="PMA-0049"), encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0049", conteudo="<!-- apenas comentario -->\n  \n")

    with pytest.raises(ErroValidacaoPma, match="vazio"):
        validar_diretorio_pmas(tmp_path)


def test_validar_diretorio_rejeita_anexo_orfao_sem_pma_correspondente(tmp_path: Path) -> None:
    pma = tmp_path / "PMA-0070-filtro-conquistador.md"
    pma.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0070")
    _criar_anexo_valido(tmp_path, "PMA-0099")

    with pytest.raises(ErroValidacaoPma, match="PMA-0099"):
        validar_diretorio_pmas(tmp_path)


def test_validar_diretorio_aceita_pma_legada_sem_diretorio_anexos(tmp_path: Path) -> None:
    pma = tmp_path / "PMA-0001-processo-evolucao-pea.md"
    pma.write_text(_gerar_pma_legada_valida(codigo="PMA-0001"), encoding="utf-8")

    validados = validar_diretorio_pmas(tmp_path)

    assert validados == [pma]


def test_rejeita_metadado_obrigatorio_vazio_na_mesma_linha_ou_apenas_comentario(
    tmp_path: Path,
) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    texto_vazio = _gerar_pma_nova_valida(codigo="PMA-0070").replace(
        "- **Autor**: Contribuidor Exemplo (@exemplo)\n",
        "- **Autor**:   \n",
    )
    arquivo.write_text(texto_vazio, encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0070")

    with pytest.raises(ErroValidacaoPma, match="Autor"):
        validar_arquivo_pma(arquivo)

    texto_comentario = _gerar_pma_nova_valida(codigo="PMA-0070").replace(
        "- **Autor**: Contribuidor Exemplo (@exemplo)\n",
        "- **Autor**: <!-- <Seu Nome> -->\n",
    )
    arquivo.write_text(texto_comentario, encoding="utf-8")

    with pytest.raises(ErroValidacaoPma, match="Autor"):
        validar_arquivo_pma(arquivo)


def test_rejeita_contratos_aresta_api_vazio_com_comentario_antes_de_outro_bullet(
    tmp_path: Path,
) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pma_nova_valida(
            codigo="PMA-0070",
            secao_contratos="- **Contratos aresta_api**: <!-- ex.: openapi/clima.yaml -->",
        ),
        encoding="utf-8",
    )
    _criar_anexo_valido(tmp_path, "PMA-0070")

    with pytest.raises(ErroValidacaoPma, match="Contratos aresta_api"):
        validar_arquivo_pma(arquivo)


def test_aceita_bullet_status_na_narrativa_da_camada_1_sem_confundir_com_cabecalho(
    tmp_path: Path,
) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    texto = _gerar_pma_nova_valida(codigo="PMA-0070").replace(
        "Filtro funciona 100% offline usando índice local; exibe estado vazio claro sem dados.",
        "Filtro funciona 100% offline:\n- **Status**: Condenado ou Ativo conforme inspeção.",
    )
    arquivo.write_text(texto, encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0070")

    validar_arquivo_pma(arquivo)


def test_rejeita_anexo_com_referencia_0000_mesmo_em_validar_arquivo_pma_isolado(
    tmp_path: Path,
) -> None:
    arquivo = tmp_path / "PMA-0070-filtro-conquistador.md"
    arquivo.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")
    _criar_anexo_valido(
        tmp_path,
        "PMA-0070",
        conteudo="# PMA-0000 — Anexo Técnico\n\nTítulo esquecido.\n",
    )

    with pytest.raises(ErroValidacaoPma, match="provisória"):
        validar_arquivo_pma(arquivo)


def test_validar_pmas_reais_do_repositorio_aresta_api() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    assert not (raiz_api / "peas").exists()
    validados = validar_diretorio_pmas(raiz_api / "pmas")
    nomes = [p.name for p in validados]
    assert "PMA-0001-processo-evolucao-pea.md" in nomes
    assert "PMA-0064-evolucao-pma-leitura-humana.md" in nomes


def test_executar_cli_valida_argumentos_e_modulo_main(tmp_path: Path) -> None:
    with pytest.raises(ErroValidacaoPma, match="Uso esperado"):
        executar_cli([])

    pma = tmp_path / "PMA-0070-filtro-conquistador.md"
    pma.write_text(_gerar_pma_nova_valida(codigo="PMA-0070"), encoding="utf-8")
    _criar_anexo_valido(tmp_path, "PMA-0070")
    assert executar_cli([str(tmp_path)]) == 0

    argv_original = sys.argv[:]
    try:
        sys.argv = ["validador_pma", str(tmp_path)]
        with pytest.raises(SystemExit) as saida:
            runpy.run_module("src.validador_pma", run_name="__main__")
        assert saida.value.code == 0
    finally:
        sys.argv = argv_original
