# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Biblioteca validadora das Propostas de Evolução do Aresta (PEAs).

Garante que todo documento `PEA-NNNN-<slug>.md` em `aresta_api/peas/` cumpra
o contrato de metadados de cabeçalho, a separação explícita em duas camadas
(Visão de Produto e Arquitetura de Engenharia) e o preenchimento das seções
exigidas (exigindo Camadas 1 e 2 completas por padrão, sem campo `Status`
redundante, e aceitando `Status` opcional apenas para exceções como `Rascunho`,
`Rejeitada` ou `Substituída por PEA-NNNN`).
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

PADRAO_NOME_ARQUIVO_PEA = re.compile(r"^PEA-(\d{4})-[a-z0-9-]+\.md$")
PADRAO_DATA_ISO = re.compile(r"^\d{4}-\d{2}-\d{2}$")
PADRAO_STATUS_OPCIONAL = re.compile(r"^-\s+\*\*Status\*\*:\s*(.+?)\s*$", re.MULTILINE)
PADRAO_STATUS_SUBSTITUIDA = re.compile(r"^Substituída por PEA-\d{4}$")
PADRAO_COMENTARIO_HTML = re.compile(r"<!--[\s\S]*?-->")

STATUS_EXCECAO_PERMITIDOS = frozenset({"Rascunho", "Rejeitada"})
ARQUIVOS_AUXILIARES_IGNORADOS = frozenset({"README.md", "PEA-modelo.md"})
MARCADOR_LINHA_DE_CORTE = "Fim da Camada 1 (Produto):"
PADRAO_DIVISOR_CORTE = re.compile(
    r"(?:^---\s*\r?\n+)*^>\s*\*\*Fim da Camada 1 \(Produto\):[^\r\n]*",
    re.MULTILINE,
)

CAMPOS_METADADOS_OBRIGATORIOS = (
    "PEA",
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
    "5. Impacto em Contratos e Repositórios",
    "6. Fluxo de Dados e Arquitetura",
    "7. Alternativas Descartadas e Riscos",
)
PADRAO_DECLARACAO_CONTRATOS = re.compile(
    r"^-\s+\*\*Contratos\s+`?aresta_api`?\*\*:\s*(.+?)\s*$",
    re.MULTILINE,
)


class ErroValidacaoPea(ValueError):
    """Exceção levantada quando um arquivo ou diretório de PEAs viola regras estruturais."""


def _extrair_metadados(bloco_superior: str, nome_arquivo: str) -> dict[str, str]:
    metadados: dict[str, str] = {}
    for campo in CAMPOS_METADADOS_OBRIGATORIOS:
        padrao = re.compile(rf"^-\s+\*\*{re.escape(campo)}\*\*:\s*(.+?)\s*$", re.MULTILINE)
        encontrado = padrao.search(bloco_superior)
        if encontrado is None:
            raise ErroValidacaoPea(
                f"{nome_arquivo}: metadado obrigatório ausente ou vazio ('{campo}')."
            )
        metadados[campo] = encontrado.group(1).strip()
    return metadados


def _validar_secoes_obrigatorias(
    bloco: str,
    secoes: tuple[str, ...],
    *,
    nome_arquivo: str,
    rotulo_camada: str,
) -> dict[str, str]:
    partes = re.split(r"^##\s+(.+?)\s*$", bloco, flags=re.MULTILINE)
    mapa_secoes: dict[str, str] = {}
    for indice in range(1, len(partes), 2):
        titulo = partes[indice].strip()
        corpo_limpo = PADRAO_COMENTARIO_HTML.sub("", partes[indice + 1]).strip()
        mapa_secoes[titulo] = corpo_limpo

    for secao in secoes:
        if secao not in mapa_secoes or not mapa_secoes[secao]:
            raise ErroValidacaoPea(
                f"{nome_arquivo}: seção obrigatória da {rotulo_camada} ausente ou vazia "
                f"('## {secao}')."
            )
    return mapa_secoes


def validar_arquivo_pea(caminho: Path) -> None:
    """
    Valida o nome do arquivo, os metadados de cabeçalho, a linha de corte explícita
    e o preenchimento das camadas de um documento PEA.
    """
    nome_arquivo = caminho.name
    correspondencia_nome = PADRAO_NOME_ARQUIVO_PEA.match(nome_arquivo)
    if correspondencia_nome is None:
        raise ErroValidacaoPea(
            f"{nome_arquivo}: nome do arquivo deve seguir 'PEA-NNNN-slug-kebab.md'."
        )

    codigo_esperado = f"PEA-{correspondencia_nome.group(1)}"
    conteudo = caminho.read_text(encoding="utf-8")

    correspondencia_corte = PADRAO_DIVISOR_CORTE.search(conteudo)
    if correspondencia_corte is None:
        raise ErroValidacaoPea(
            f"{nome_arquivo}: linha de corte explícita '{MARCADOR_LINHA_DE_CORTE}' ausente."
        )

    bloco_camada_1 = conteudo[: correspondencia_corte.start()]
    bloco_camada_2 = conteudo[correspondencia_corte.end() :]
    metadados = _extrair_metadados(bloco_camada_1, nome_arquivo)

    if metadados["PEA"] != codigo_esperado:
        raise ErroValidacaoPea(
            f"{nome_arquivo}: cabeçalho declara '{metadados['PEA']}', mas o arquivo exige "
            f"'{codigo_esperado}'."
        )

    match_status = PADRAO_STATUS_OPCIONAL.search(bloco_camada_1)
    status = match_status.group(1).strip() if match_status is not None else None
    if status is not None:
        status_valido = (
            status in STATUS_EXCECAO_PERMITIDOS
            or PADRAO_STATUS_SUBSTITUIDA.match(status) is not None
        )
        if not status_valido:
            raise ErroValidacaoPea(
                f"{nome_arquivo}: Status inválido '{status}'. Omita a linha '- **Status**:' "
                "para propostas completas ou use um valor excepcional: "
                f"{sorted(STATUS_EXCECAO_PERMITIDOS)} ou 'Substituída por PEA-NNNN'."
            )

    if PADRAO_DATA_ISO.match(metadados["Data"]) is None:
        raise ErroValidacaoPea(
            f"{nome_arquivo}: Data '{metadados['Data']}' deve seguir o formato ISO YYYY-MM-DD."
        )

    _validar_secoes_obrigatorias(
        bloco_camada_1,
        SECOES_CAMADA_1,
        nome_arquivo=nome_arquivo,
        rotulo_camada="Camada 1",
    )

    if status is None or PADRAO_STATUS_SUBSTITUIDA.match(status) is not None:
        mapa_camada_2 = _validar_secoes_obrigatorias(
            bloco_camada_2,
            SECOES_CAMADA_2,
            nome_arquivo=nome_arquivo,
            rotulo_camada="Camada 2",
        )
        secao_contratos = mapa_camada_2["5. Impacto em Contratos e Repositórios"]
        if PADRAO_DECLARACAO_CONTRATOS.search(secao_contratos) is None:
            raise ErroValidacaoPea(
                f"{nome_arquivo}: seção '## 5. Impacto em Contratos e Repositórios' exige "
                "declaração explícita '- **Contratos aresta_api**: <arquivos ou Nenhum>'."
            )


def _validar_anexos_pea(diretorio_anexos: Path, codigos_peas: set[str]) -> None:
    """
    Valida anexos técnicos opcionais em `peas/anexos/`: padrão de nome `PEA-NNNN-<slug>.md`,
    correspondência com uma PEA existente e conteúdo não vazio.
    """
    if not diretorio_anexos.is_dir():
        return

    for anexo in sorted(diretorio_anexos.glob("*.md")):
        correspondencia = PADRAO_NOME_ARQUIVO_PEA.match(anexo.name)
        if correspondencia is None:
            raise ErroValidacaoPea(
                f"anexos/{anexo.name}: nome do anexo deve seguir 'PEA-NNNN-slug-kebab.md'."
            )

        codigo_anexo = f"PEA-{correspondencia.group(1)}"
        if codigo_anexo not in codigos_peas:
            raise ErroValidacaoPea(
                f"anexos/{anexo.name}: anexo órfão — nenhuma proposta '{codigo_anexo}' "
                "encontrada no diretório de PEAs."
            )

        conteudo_limpo = PADRAO_COMENTARIO_HTML.sub("", anexo.read_text(encoding="utf-8")).strip()
        if not conteudo_limpo:
            raise ErroValidacaoPea(f"anexos/{anexo.name}: conteúdo do anexo não pode estar vazio.")


def validar_diretorio_peas(diretorio: Path) -> list[Path]:
    """
    Valida todos os documentos PEA presentes em `diretorio`, ignorando apenas
    `README.md` e `PEA-modelo.md`, além de eventuais anexos em `diretorio/anexos/`.
    """
    if not diretorio.is_dir():
        raise ErroValidacaoPea(f"Diretório de PEAs não encontrado: {diretorio}")

    arquivos_pea = sorted(
        p for p in diretorio.glob("*.md") if p.name not in ARQUIVOS_AUXILIARES_IGNORADOS
    )
    if not arquivos_pea:
        raise ErroValidacaoPea(f"Nenhuma PEA encontrada em: {diretorio}")

    codigos_peas: set[str] = set()
    for arquivo in arquivos_pea:
        validar_arquivo_pea(arquivo)
        codigos_peas.add(arquivo.name[:8])

    _validar_anexos_pea(diretorio / "anexos", codigos_peas)

    return arquivos_pea


def executar_cli(argv: list[str]) -> int:
    """Ponto de entrada de linha de comando para validar um diretório de PEAs."""
    if len(argv) != 1:
        raise ErroValidacaoPea("Uso esperado: python -m src.validador_pea <diretorio_peas>")

    validados = validar_diretorio_peas(Path(argv[0]))
    print(f"OK: {len(validados)} documento(s) PEA validado(s) com sucesso.")
    return 0


if __name__ == "__main__":
    raise SystemExit(executar_cli(sys.argv[1:]))
