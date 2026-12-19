# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Testes orientados a comportamento para `aresta_api/src/validador_pea.py`.

Valida os invariantes estruturais, metadados obrigatórios, modelo em duas camadas
(Produto e Engenharia), status excepcionais opcionais e execução via linha de comando
das Propostas de Evolução do Aresta (PEAs).
"""

from __future__ import annotations

import runpy
import sys
from pathlib import Path

import pytest

from .validador_pea import (
    ErroValidacaoPea,
    executar_cli,
    validar_arquivo_pea,
    validar_diretorio_peas,
)


def _gerar_pea_valida(
    *,
    codigo: str = "PEA-0042",
    status: str | None = None,
    incluir_camada_2: bool = True,
) -> str:
    linha_status = f"- **Status**: {status}\n" if status is not None else ""
    if incluir_camada_2:
        camada_2 = (
            "\n## 5. Impacto em Contratos e Repositórios\n"
            "- **Contratos aresta_api**: `proto/croqui.proto` (campo opcional de conquistador).\n"
            "- **`aresta_app`**: leitura offline do campo compilado.\n\n"
            "## 6. Fluxo de Dados e Arquitetura\n"
            "Dados compilados no `aresta_db` e lidos offline via `.binarypb`.\n\n"
            "## 7. Alternativas Descartadas e Riscos\n"
            "Descartada consulta online em tempo real por violar premissa offline-first.\n"
        )
    else:
        camada_2 = (
            "\n## 5. Impacto em Contratos e Repositórios\n<!-- A preencher na revisão técnica -->\n"
        )

    return (
        f"# {codigo}: Filtro por Conquistador\n\n"
        f"- **PEA**: {codigo}\n"
        f"{linha_status}"
        "- **Autor**: Contribuidor Exemplo (@exemplo)\n"
        "- **Data**: 2026-12-06\n"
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


def test_aceita_proposta_padrao_sem_linha_status_com_duas_camadas_completas(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    arquivo.write_text(_gerar_pea_valida(status=None, incluir_camada_2=True), encoding="utf-8")

    validar_arquivo_pea(arquivo)


def test_aceita_proposta_rascunho_preenchida_apenas_ate_camada_1(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pea_valida(status="Rascunho", incluir_camada_2=False),
        encoding="utf-8",
    )

    validar_arquivo_pea(arquivo)


def test_aceita_status_substituida_por_outra_pea(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pea_valida(status="Substituída por PEA-0099", incluir_camada_2=True),
        encoding="utf-8",
    )

    validar_arquivo_pea(arquivo)


def test_rejeita_proposta_padrao_sem_camada_2_preenchida(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pea_valida(status=None, incluir_camada_2=False),
        encoding="utf-8",
    )

    with pytest.raises(ErroValidacaoPea, match="Camada 2"):
        validar_arquivo_pea(arquivo)


def test_rejeita_proposta_padrao_sem_declaracao_explicita_de_contratos_aresta_api(
    tmp_path: Path,
) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    texto_sem_contratos = _gerar_pea_valida(
        status=None,
        incluir_camada_2=True,
    ).replace(
        "- **Contratos aresta_api**: `proto/croqui.proto` (campo opcional de conquistador).\n",
        "Adiciona campo opcional sem declarar linha explicita de contratos.\n",
    )
    arquivo.write_text(texto_sem_contratos, encoding="utf-8")

    with pytest.raises(ErroValidacaoPea, match="Contratos aresta_api"):
        validar_arquivo_pea(arquivo)


@pytest.mark.parametrize("status_proibido", ["Em Revisão", "Aprovada", "Inventado"])
def test_rejeita_status_obsoleto_ou_desconhecido(
    tmp_path: Path,
    status_proibido: str,
) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    arquivo.write_text(
        _gerar_pea_valida(status=status_proibido, incluir_camada_2=True),
        encoding="utf-8",
    )

    with pytest.raises(ErroValidacaoPea, match="Status inválido"):
        validar_arquivo_pea(arquivo)


def test_rejeita_nome_de_arquivo_fora_do_padrao_pea(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-42-NomeInvalido.md"
    arquivo.write_text(_gerar_pea_valida(), encoding="utf-8")

    with pytest.raises(ErroValidacaoPea, match="nome do arquivo"):
        validar_arquivo_pea(arquivo)


def test_rejeita_divergencia_entre_codigo_do_arquivo_e_cabecalho(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-0043-filtro-conquistador.md"
    arquivo.write_text(_gerar_pea_valida(codigo="PEA-0042"), encoding="utf-8")

    with pytest.raises(ErroValidacaoPea, match="PEA-0043"):
        validar_arquivo_pea(arquivo)


@pytest.mark.parametrize(
    ("linha_removida", "trecho_erro"),
    [
        ("- **Autor**: Contribuidor Exemplo (@exemplo)\n", "Autor"),
        ("- **Data**: 2026-12-06\n", "Data"),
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
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    texto = _gerar_pea_valida().replace(linha_removida, "")
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPea, match=trecho_erro):
        validar_arquivo_pea(arquivo)


def test_rejeita_data_em_formato_invalido(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    texto = _gerar_pea_valida().replace("2026-12-06", "06/12/2026")
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPea, match="Data"):
        validar_arquivo_pea(arquivo)


def test_rejeita_ausencia_da_linha_de_corte(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    texto = _gerar_pea_valida().replace("Fim da Camada 1 (Produto):", "Separador comum")
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPea, match="linha de corte"):
        validar_arquivo_pea(arquivo)


def test_rejeita_secao_vazia_ou_ausente_na_camada_1(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    texto = _gerar_pea_valida().replace(
        "Não inclui páginas públicas de perfil de conquistador nesta entrega.",
        "<!-- apenas comentario vazio -->",
    )
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPea, match=r"4\. Fora de Escopo"):
        validar_arquivo_pea(arquivo)


def test_rejeita_secao_ausente_na_camada_1(tmp_path: Path) -> None:
    arquivo = tmp_path / "PEA-0042-filtro-conquistador.md"
    texto = _gerar_pea_valida().replace("## 2. Problema e Motivação\n", "")
    arquivo.write_text(texto, encoding="utf-8")

    with pytest.raises(ErroValidacaoPea, match=r"2\. Problema e Motivação"):
        validar_arquivo_pea(arquivo)


def test_validar_diretorio_ignora_readme_e_modelo_e_valida_peas(tmp_path: Path) -> None:
    (tmp_path / "README.md").write_text("# Índice de PEAs\n", encoding="utf-8")
    (tmp_path / "PEA-modelo.md").write_text("# Modelo com <placeholders>\n", encoding="utf-8")
    pea_valida = tmp_path / "PEA-0001-processo-evolucao-pea.md"
    pea_valida.write_text(
        _gerar_pea_valida(codigo="PEA-0001", status=None, incluir_camada_2=True),
        encoding="utf-8",
    )

    validados = validar_diretorio_peas(tmp_path)

    assert validados == [pea_valida]


def test_validar_diretorio_rejeita_pasta_inexistente_ou_vazia(tmp_path: Path) -> None:
    with pytest.raises(ErroValidacaoPea, match="Diretório de PEAs não encontrado"):
        validar_diretorio_peas(tmp_path / "inexistente")

    with pytest.raises(ErroValidacaoPea, match="Nenhuma PEA encontrada"):
        validar_diretorio_peas(tmp_path)


def test_validar_peas_reais_do_repositorio_aresta_api() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    validados = validar_diretorio_peas(raiz_api / "peas")
    nomes = [p.name for p in validados]
    assert "PEA-0001-processo-evolucao-pea.md" in nomes


def test_executar_cli_valida_argumentos_e_modulo_main(tmp_path: Path) -> None:
    with pytest.raises(ErroValidacaoPea, match="Uso esperado"):
        executar_cli([])

    pea = tmp_path / "PEA-0001-processo-evolucao-pea.md"
    pea.write_text(
        _gerar_pea_valida(codigo="PEA-0001", status=None, incluir_camada_2=True),
        encoding="utf-8",
    )
    assert executar_cli([str(tmp_path)]) == 0

    argv_original = sys.argv[:]
    try:
        sys.argv = ["validador_pea", str(tmp_path)]
        with pytest.raises(SystemExit) as saida:
            runpy.run_module("src.validador_pea", run_name="__main__")
        assert saida.value.code == 0
    finally:
        sys.argv = argv_original


def test_validar_diretorio_aceita_anexo_tecnico_vinculado_a_pea_existente(tmp_path: Path) -> None:
    pea = tmp_path / "PEA-0042-filtro-conquistador.md"
    pea.write_text(
        _gerar_pea_valida(codigo="PEA-0042", status=None, incluir_camada_2=True),
        encoding="utf-8",
    )
    pasta_anexos = tmp_path / "anexos"
    pasta_anexos.mkdir()
    (pasta_anexos / "PEA-0042-anexo-tecnico.md").write_text(
        "# PEA-0042 — Anexo Técnico\n\nDetalhes técnicos de contratos para OpenSpec.\n",
        encoding="utf-8",
    )

    validados = validar_diretorio_peas(tmp_path)

    assert validados == [pea]


def test_validar_diretorio_rejeita_anexo_com_nome_fora_do_padrao(tmp_path: Path) -> None:
    pea = tmp_path / "PEA-0042-filtro-conquistador.md"
    pea.write_text(_gerar_pea_valida(codigo="PEA-0042"), encoding="utf-8")
    pasta_anexos = tmp_path / "anexos"
    pasta_anexos.mkdir()
    (pasta_anexos / "anexo-sem-codigo.md").write_text("# Anexo\nConteúdo.\n", encoding="utf-8")

    with pytest.raises(ErroValidacaoPea, match="nome do anexo"):
        validar_diretorio_peas(tmp_path)


def test_validar_diretorio_rejeita_anexo_vazio(tmp_path: Path) -> None:
    pea = tmp_path / "PEA-0042-filtro-conquistador.md"
    pea.write_text(_gerar_pea_valida(codigo="PEA-0042"), encoding="utf-8")
    pasta_anexos = tmp_path / "anexos"
    pasta_anexos.mkdir()
    (pasta_anexos / "PEA-0042-anexo-tecnico.md").write_text(
        "<!-- apenas comentario -->\n   \n",
        encoding="utf-8",
    )

    with pytest.raises(ErroValidacaoPea, match="vazio"):
        validar_diretorio_peas(tmp_path)


def test_validar_diretorio_rejeita_anexo_orfao_sem_pea_correspondente(tmp_path: Path) -> None:
    pea = tmp_path / "PEA-0042-filtro-conquistador.md"
    pea.write_text(_gerar_pea_valida(codigo="PEA-0042"), encoding="utf-8")
    pasta_anexos = tmp_path / "anexos"
    pasta_anexos.mkdir()
    (pasta_anexos / "PEA-0000-anexo-tecnico.md").write_text(
        "# PEA-0000 — Anexo Técnico\n\nEsquecido sem renomear.\n",
        encoding="utf-8",
    )

    with pytest.raises(ErroValidacaoPea, match="PEA-0000"):
        validar_diretorio_peas(tmp_path)
