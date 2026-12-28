# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Biblioteca validadora das Propostas de Melhoria do Aresta (PMAs).

Garante, de forma estritamente estrutural, que todo documento `PMA-NNNN-<slug>.md`
em `aresta_api/pmas/` cumpra o contrato de metadados de cabeçalho, a separação
explícita em duas camadas (Produto e Engenharia), os títulos narrativos da Camada 2,
a obrigatoriedade e vínculo clicável do Anexo Técnico (`anexos/PMA-NNNN-anexo-tecnico.md`)
para novas propostas completas e a ausência de referências provisórias `PMA-0000`/`PEA-0000`,
preservando uma isenção estrutural fechada exclusivamente para as 15 propostas históricas
já integradas na `main` (`PMA-0001` a `PMA-0049`).
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

PADRAO_NOME_ARQUIVO_PMA = re.compile(r"^PMA-(\d{4})-[a-z0-9-]+\.md$")
PADRAO_NOME_ANEXO_PMA = re.compile(r"^PMA-(\d{4})-anexo-tecnico\.md$")
PADRAO_DATA_ISO = re.compile(r"^\d{4}-\d{2}-\d{2}$")
PADRAO_STATUS_OPCIONAL = re.compile(r"^-[ \t]+\*\*Status\*\*:[ \t]*(.*?)[ \t]*$", re.MULTILINE)
PADRAO_STATUS_SUBSTITUIDA = re.compile(r"^Substituída por PMA-\d{4}$")
PADRAO_COMENTARIO_HTML = re.compile(r"<!--[\s\S]*?-->")
PADRAO_BLOCO_CODIGO_CERCADO = re.compile(r"(`{3,}|~{3,})[\s\S]*?\1")
PADRAO_CODIGO_INLINE = re.compile(r"(`+)(?:(?!\1)[^\r\n])+\1")
PADRAO_LINK_PROVISORIO = re.compile(r"\b(?:PMA|PEA)-0000(?:-anexo-tecnico\.md)?\b")

STATUS_EXCECAO_PERMITIDOS = frozenset({"Rascunho", "Rejeitada"})
ARQUIVOS_AUXILIARES_IGNORADOS = frozenset({"README.md", "PMA-modelo.md"})
ARQUIVOS_AUXILIARES_ANEXOS_IGNORADOS = frozenset({"PMA-anexo-modelo.md"})
MARCADOR_LINHA_DE_CORTE = "Fim da Camada 1 (Produto):"
PADRAO_DIVISOR_CORTE = re.compile(
    r"(?:^---\s*\r?\n+)*^>\s*\*\*Fim da Camada 1 \(Produto\):[^\r\n]*",
    re.MULTILINE,
)

CAMPOS_METADADOS_OBRIGATORIOS = (
    "PMA",
    "Autor",
    "Data",
    "Repositórios Impactados",
)

SECOES_CAMADA_1 = (
    "1. Resumo",
    "2. Problema e Motivação",
    "3. Experiência do Usuário e Operação Offline",
    "4. Fora de Escopo",
)

SECOES_CAMADA_2 = (
    "5. Como Funciona por Baixo dos Panos",
    "6. Decisões, Alternativas e Riscos",
    "7. Repositórios e Contratos",
)

SECOES_CAMADA_2_LEGADAS = (
    "5. Impacto em Contratos e Repositórios",
    "6. Fluxo de Dados e Arquitetura",
    "7. Alternativas Descartadas e Riscos",
)

CODIGOS_PMA_LEGADOS_ISENTOS = frozenset(
    {
        "PMA-0001",
        "PMA-0014",
        "PMA-0015",
        "PMA-0017",
        "PMA-0018",
        "PMA-0023",
        "PMA-0027",
        "PMA-0029",
        "PMA-0035",
        "PMA-0036",
        "PMA-0037",
        "PMA-0040",
        "PMA-0043",
        "PMA-0044",
        "PMA-0049",
    }
)

PADRAO_DECLARACAO_CONTRATOS = re.compile(
    r"^-[ \t]+\*\*Contratos[ \t]+`?aresta_api`?\*\*:[ \t]*(\S[^\r\n]*?)[ \t]*$",
    re.MULTILINE,
)


class ErroValidacaoPma(ValueError):
    """Exceção levantada quando um arquivo ou diretório de PMAs viola regras estruturais."""


def _remover_comentarios_e_blocos_codigo(texto: str) -> str:
    sem_comentarios = PADRAO_COMENTARIO_HTML.sub("", texto)
    return PADRAO_BLOCO_CODIGO_CERCADO.sub("", sem_comentarios)


def _remover_comentarios_e_todo_codigo(texto: str) -> str:
    sem_blocos = _remover_comentarios_e_blocos_codigo(texto)
    return PADRAO_CODIGO_INLINE.sub("", sem_blocos)


def _validar_ausencia_codigo_provisorio(conteudo: str, *, codigo: str, rotulo: str) -> None:
    if codigo == "PMA-0000":
        return
    texto_limpo = _remover_comentarios_e_todo_codigo(conteudo)
    encontrado = PADRAO_LINK_PROVISORIO.search(texto_limpo)
    if encontrado is not None:
        raise ErroValidacaoPma(
            f"{rotulo}: referência provisória '{encontrado.group(0)}' proibida em documento "
            f"já numerado ('{codigo}')."
        )


def _extrair_metadados(bloco_cabecalho: str, nome_arquivo: str) -> dict[str, str]:
    metadados: dict[str, str] = {}
    for campo in CAMPOS_METADADOS_OBRIGATORIOS:
        padrao = re.compile(
            rf"^-[ \t]+\*\*{re.escape(campo)}\*\*:[ \t]*(\S[^\r\n]*?)[ \t]*$",
            re.MULTILINE,
        )
        encontrado = padrao.search(bloco_cabecalho)
        if encontrado is None:
            raise ErroValidacaoPma(
                f"{nome_arquivo}: metadado obrigatório ausente ou vazio ('{campo}')."
            )
        metadados[campo] = encontrado.group(1).strip()
    return metadados


def _extrair_mapa_secoes(bloco: str) -> dict[str, str]:
    partes = re.split(r"^##\s+(.+?)\s*$", bloco, flags=re.MULTILINE)
    mapa_secoes: dict[str, str] = {}
    for indice in range(1, len(partes), 2):
        titulo = partes[indice].strip()
        corpo_limpo = PADRAO_COMENTARIO_HTML.sub("", partes[indice + 1]).strip()
        mapa_secoes[titulo] = corpo_limpo
    return mapa_secoes


def _validar_secoes_obrigatorias(
    bloco: str,
    secoes: tuple[str, ...],
    *,
    nome_arquivo: str,
    rotulo_camada: str,
) -> dict[str, str]:
    mapa_secoes = _extrair_mapa_secoes(bloco)
    for secao in secoes:
        if secao not in mapa_secoes or not mapa_secoes[secao]:
            raise ErroValidacaoPma(
                f"{nome_arquivo}: seção obrigatória da {rotulo_camada} ausente ou vazia "
                f"('## {secao}')."
            )
    return mapa_secoes


def _validar_camada_2_legada(bloco_camada_2: str, nome_arquivo: str) -> None:
    mapa = _extrair_mapa_secoes(bloco_camada_2)
    usa_formato_novo = all(secao in mapa and mapa[secao] for secao in SECOES_CAMADA_2)
    if usa_formato_novo:
        titulo_contratos = "7. Repositórios e Contratos"
    else:
        mapa = _validar_secoes_obrigatorias(
            bloco_camada_2,
            SECOES_CAMADA_2_LEGADAS,
            nome_arquivo=nome_arquivo,
            rotulo_camada="Camada 2",
        )
        titulo_contratos = "5. Impacto em Contratos e Repositórios"

    if PADRAO_DECLARACAO_CONTRATOS.search(mapa[titulo_contratos]) is None:
        raise ErroValidacaoPma(
            f"{nome_arquivo}: seção '## {titulo_contratos}' exige "
            "declaração explícita '- **Contratos aresta_api**: <arquivos ou Nenhum>'."
        )


def _validar_camada_2_nova(
    bloco_camada_2: str,
    *,
    caminho_pma: Path,
    codigo_esperado: str,
) -> None:
    nome_arquivo = caminho_pma.name
    mapa_camada_2 = _validar_secoes_obrigatorias(
        bloco_camada_2,
        SECOES_CAMADA_2,
        nome_arquivo=nome_arquivo,
        rotulo_camada="Camada 2",
    )
    secao_contratos = mapa_camada_2["7. Repositórios e Contratos"]
    if PADRAO_DECLARACAO_CONTRATOS.search(secao_contratos) is None:
        raise ErroValidacaoPma(
            f"{nome_arquivo}: seção '## 7. Repositórios e Contratos' exige "
            "declaração explícita '- **Contratos aresta_api**: <arquivos ou Nenhum>'."
        )

    caminho_relativo_anexo = f"anexos/{codigo_esperado}-anexo-tecnico.md"
    padrao_link_clicavel = re.compile(rf"\[[^\]]+\]\({re.escape(caminho_relativo_anexo)}\)")
    camada_2_sem_blocos = _remover_comentarios_e_blocos_codigo(bloco_camada_2)
    if padrao_link_clicavel.search(camada_2_sem_blocos) is None:
        raise ErroValidacaoPma(
            f"{nome_arquivo}: Camada 2 exige link explícito para o Anexo Técnico "
            f"('[{caminho_relativo_anexo}]({caminho_relativo_anexo})')."
        )

    caminho_anexo = caminho_pma.parent / "anexos" / f"{codigo_esperado}-anexo-tecnico.md"
    if not caminho_anexo.is_file():
        raise ErroValidacaoPma(
            f"{nome_arquivo}: Anexo Técnico obrigatório ausente ('{caminho_relativo_anexo}')."
        )
    conteudo_anexo = caminho_anexo.read_text(encoding="utf-8")
    if not PADRAO_COMENTARIO_HTML.sub("", conteudo_anexo).strip():
        raise ErroValidacaoPma(
            f"{nome_arquivo}: Anexo Técnico obrigatório vazio ('{caminho_relativo_anexo}')."
        )
    _validar_ausencia_codigo_provisorio(
        conteudo_anexo,
        codigo=codigo_esperado,
        rotulo=caminho_relativo_anexo,
    )


def validar_arquivo_pma(caminho: Path) -> None:
    """
    Valida o nome do arquivo, os metadados de cabeçalho, a linha de corte explícita,
    o preenchimento das camadas, a ausência de códigos provisórios e a obrigatoriedade
    do Anexo Técnico (para propostas completas fora da lista fechada de isenção).
    """
    nome_arquivo = caminho.name
    correspondencia_nome = PADRAO_NOME_ARQUIVO_PMA.match(nome_arquivo)
    if correspondencia_nome is None:
        raise ErroValidacaoPma(
            f"{nome_arquivo}: nome do arquivo deve seguir 'PMA-NNNN-slug-kebab.md'."
        )

    codigo_esperado = f"PMA-{correspondencia_nome.group(1)}"
    conteudo = caminho.read_text(encoding="utf-8")

    correspondencia_corte = PADRAO_DIVISOR_CORTE.search(conteudo)
    if correspondencia_corte is None:
        raise ErroValidacaoPma(
            f"{nome_arquivo}: linha de corte explícita '{MARCADOR_LINHA_DE_CORTE}' ausente."
        )

    bloco_camada_1 = conteudo[: correspondencia_corte.start()]
    bloco_camada_2 = conteudo[correspondencia_corte.end() :]
    bloco_cabecalho = PADRAO_COMENTARIO_HTML.sub(
        "",
        re.split(r"^##[ \t]+", bloco_camada_1, maxsplit=1, flags=re.MULTILINE)[0],
    )
    metadados = _extrair_metadados(bloco_cabecalho, nome_arquivo)

    if metadados["PMA"] != codigo_esperado:
        raise ErroValidacaoPma(
            f"{nome_arquivo}: cabeçalho declara '{metadados['PMA']}', mas o arquivo exige "
            f"'{codigo_esperado}'."
        )

    match_status = PADRAO_STATUS_OPCIONAL.search(bloco_cabecalho)
    status = match_status.group(1).strip() if match_status is not None else None
    if status is not None:
        status_valido = (
            status in STATUS_EXCECAO_PERMITIDOS
            or PADRAO_STATUS_SUBSTITUIDA.match(status) is not None
        )
        if not status_valido:
            raise ErroValidacaoPma(
                f"{nome_arquivo}: Status inválido '{status}'. Omita a linha '- **Status**:' "
                "para propostas completas ou use um valor excepcional: "
                f"{sorted(STATUS_EXCECAO_PERMITIDOS)} ou 'Substituída por PMA-NNNN'."
            )

    if PADRAO_DATA_ISO.match(metadados["Data"]) is None:
        raise ErroValidacaoPma(
            f"{nome_arquivo}: Data '{metadados['Data']}' deve seguir o formato ISO YYYY-MM-DD."
        )

    _validar_ausencia_codigo_provisorio(conteudo, codigo=codigo_esperado, rotulo=nome_arquivo)

    _validar_secoes_obrigatorias(
        bloco_camada_1,
        SECOES_CAMADA_1,
        nome_arquivo=nome_arquivo,
        rotulo_camada="Camada 1",
    )

    if status is None or PADRAO_STATUS_SUBSTITUIDA.match(status) is not None:
        if codigo_esperado in CODIGOS_PMA_LEGADOS_ISENTOS:
            _validar_camada_2_legada(bloco_camada_2, nome_arquivo)
        else:
            _validar_camada_2_nova(
                bloco_camada_2,
                caminho_pma=caminho,
                codigo_esperado=codigo_esperado,
            )


def _validar_anexos_pma(diretorio_anexos: Path, codigos_pmas: set[str]) -> None:
    """
    Valida anexos técnicos em `pmas/anexos/`: ignora `PMA-anexo-modelo.md`, exige o nome
    exato `PMA-NNNN-anexo-tecnico.md`, correspondência com uma PMA existente, conteúdo
    não vazio e ausência de referências provisórias `PMA-0000`/`PEA-0000`.
    """
    if not diretorio_anexos.is_dir():
        return

    for anexo in sorted(diretorio_anexos.glob("*.md")):
        if anexo.name in ARQUIVOS_AUXILIARES_ANEXOS_IGNORADOS:
            continue

        correspondencia = PADRAO_NOME_ANEXO_PMA.match(anexo.name)
        if correspondencia is None:
            raise ErroValidacaoPma(
                f"anexos/{anexo.name}: nome do anexo deve seguir 'PMA-NNNN-anexo-tecnico.md'."
            )

        codigo_anexo = f"PMA-{correspondencia.group(1)}"
        if codigo_anexo not in codigos_pmas:
            raise ErroValidacaoPma(
                f"anexos/{anexo.name}: anexo órfão — nenhuma proposta '{codigo_anexo}' "
                "encontrada no diretório de PMAs."
            )

        conteudo_bruto = anexo.read_text(encoding="utf-8")
        conteudo_limpo = PADRAO_COMENTARIO_HTML.sub("", conteudo_bruto).strip()
        if not conteudo_limpo:
            raise ErroValidacaoPma(f"anexos/{anexo.name}: conteúdo do anexo não pode estar vazio.")

        _validar_ausencia_codigo_provisorio(
            conteudo_bruto,
            codigo=codigo_anexo,
            rotulo=f"anexos/{anexo.name}",
        )


def validar_diretorio_pmas(diretorio: Path) -> list[Path]:
    """
    Valida todos os documentos PMA presentes em `diretorio`, ignorando apenas
    `README.md` e `PMA-modelo.md`, garantindo unicidade de código `PMA-NNNN`
    e validando os anexos em `diretorio/anexos/`.
    """
    if not diretorio.is_dir():
        raise ErroValidacaoPma(f"Diretório de PMAs não encontrado: {diretorio}")

    arquivos_pma = sorted(
        p for p in diretorio.glob("*.md") if p.name not in ARQUIVOS_AUXILIARES_IGNORADOS
    )
    if not arquivos_pma:
        raise ErroValidacaoPma(f"Nenhuma PMA encontrada em: {diretorio}")

    codigos_pmas: set[str] = set()
    for arquivo in arquivos_pma:
        validar_arquivo_pma(arquivo)
        codigo = arquivo.name[:8]
        if codigo in codigos_pmas:
            raise ErroValidacaoPma(
                f"{arquivo.name}: código '{codigo}' duplicado no diretório de PMAs."
            )
        codigos_pmas.add(codigo)

    _validar_anexos_pma(diretorio / "anexos", codigos_pmas)

    return arquivos_pma


def executar_cli(argv: list[str]) -> int:
    """Ponto de entrada de linha de comando para validar um diretório de PMAs."""
    if len(argv) != 1:
        raise ErroValidacaoPma("Uso esperado: python -m src.validador_pma <diretorio_pmas>")

    validados = validar_diretorio_pmas(Path(argv[0]))
    print(f"OK: {len(validados)} documento(s) PMA validado(s) com sucesso.")
    return 0


if __name__ == "__main__":
    raise SystemExit(executar_cli(sys.argv[1:]))
