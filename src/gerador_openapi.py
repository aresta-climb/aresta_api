# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Biblioteca geradora de contratos OpenAPI 3.1 multi-linguagem (Python, Dart e TypeScript).

Valida especificações `.yaml` contra o schema oficial da OpenAPI 3.1 usando
`openapi-spec-validator` e emite constantes de URLs de servidores (`servers`),
constantes de rotas (`paths`) e tipos estruturais (`components/schemas`), incluindo
suporte recursivo a matrizes aninhadas, mapas tipados (`additionalProperties`) e
omissão de propriedades opcionais ausentes na serialização JSON em Dart.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

import yaml
from openapi_spec_validator import validate

from .identidade_perfil import emitir_modulos_identidade_perfil
from .idiomas_oficiais import emitir_modulos_idiomas_oficiais
from .ufs_brasil import emitir_modulos_ufs_brasil
from .versao_serving import emitir_modulos_versao_serving

TIPOS_PRIMITIVOS_OPENAPI: dict[str, tuple[str, str, str]] = {
    # tipo_openapi: (tipo_python, tipo_dart, tipo_ts)
    "string": ("str", "String", "string"),
    "integer": ("int", "int", "number"),
    "number": ("float", "double", "number"),
    "boolean": ("bool", "bool", "boolean"),
    "object": ("dict[str, Any]", "Map<String, dynamic>", "Record<string, unknown>"),
}

METODOS_HTTP = ("get", "post", "put", "patch", "delete")


class ErroEspecificacaoOpenApiInvalida(ValueError):
    """Exceção levantada quando um arquivo OpenAPI 3.1 é inválido."""


@dataclass(frozen=True)
class RotaOpenApi:
    """Metadados extraídos de uma operação HTTP em `paths`."""

    operation_id: str
    metodo: str
    caminho: str


@dataclass(frozen=True)
class TipoValorOpenApi:
    """Descritor recursivo do tipo de um valor definido em `components/schemas`."""

    categoria: str  # "primitivo", "objeto_livre", "ref", "lista", "mapa"
    tipo_primitivo: str = "object"
    ref_schema: str | None = None
    valores_enum: tuple[str, ...] = ()
    subtipo: TipoValorOpenApi | None = None
    anulavel: bool = False


@dataclass(frozen=True)
class PropriedadeOpenApi:
    """Metadados de uma propriedade dentro de um `components/schemas`."""

    nome: str
    tipo_base: str
    obrigatoria: bool
    anulavel: bool
    eh_lista: bool = False
    ref_schema: str | None = None
    valores_enum: tuple[str, ...] = ()
    tipo: TipoValorOpenApi = field(
        default_factory=lambda: TipoValorOpenApi(categoria="objeto_livre")
    )


@dataclass(frozen=True)
class SchemaOpenApi:
    """Representa um objeto de dados definido em `components/schemas`."""

    nome: str
    propriedades: tuple[PropriedadeOpenApi, ...]


@dataclass(frozen=True)
class EspecificacaoOpenApi:
    """Representação completa e validada de um arquivo OpenAPI 3.1."""

    nome_modulo: str
    titulo: str
    versao: str
    url_servidor_padrao: str
    rotas: tuple[RotaOpenApi, ...]
    schemas: tuple[SchemaOpenApi, ...]


def _separar_palavras(identificador: str) -> list[str]:
    com_underscores = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", identificador.replace("-", "_"))
    return [parte for parte in com_underscores.split("_") if parte]


def _para_pascal_case(identificador: str) -> str:
    return "".join(parte.capitalize() for parte in _separar_palavras(identificador))


def _para_camel_case(identificador: str) -> str:
    partes = _separar_palavras(identificador)
    return partes[0].lower() + "".join(p.capitalize() for p in partes[1:])


def _extrair_nome_ref(ref_str: str) -> str:
    return ref_str.rsplit("/", 1)[-1]


def _extrair_tipo_valor(definicao: dict[str, Any]) -> tuple[TipoValorOpenApi, bool]:
    """Extrai recursivamente o `TipoValorOpenApi` e a flag `anulavel` de um nó de schema."""
    for chave_comp in ("anyOf", "oneOf"):
        if chave_comp in definicao:
            ramos = definicao[chave_comp]
            ramos_ref = [r for r in ramos if isinstance(r, dict) and "$ref" in r]
            ramos_null = [r for r in ramos if isinstance(r, dict) and r.get("type") == "null"]
            if len(ramos) == 2 and len(ramos_ref) == 1 and len(ramos_null) == 1:
                return (
                    TipoValorOpenApi(
                        categoria="ref",
                        ref_schema=_extrair_nome_ref(str(ramos_ref[0]["$ref"])),
                        anulavel=True,
                    ),
                    True,
                )
            raise ErroEspecificacaoOpenApiInvalida(
                f"Composição '{chave_comp}' não suportada: apenas '[{{$ref}}, {{type: null}}]' é aceito."
            )

    if "$ref" in definicao:
        return (
            TipoValorOpenApi(
                categoria="ref",
                ref_schema=_extrair_nome_ref(str(definicao["$ref"])),
            ),
            False,
        )

    tipo_bruto = definicao.get("type", "object")
    if isinstance(tipo_bruto, list):
        anulavel = "null" in tipo_bruto
        tipos_nao_nulos = [str(t) for t in tipo_bruto if t != "null"]
        tipo_principal = tipos_nao_nulos[0]
    else:
        anulavel = False
        tipo_principal = str(tipo_bruto)

    if tipo_principal == "array":
        itens_def = definicao.get("items", {"type": "string"})
        subtipo, _ = _extrair_tipo_valor(itens_def)
        return TipoValorOpenApi(categoria="lista", subtipo=subtipo, anulavel=anulavel), anulavel

    if tipo_principal == "object":
        adicionais = definicao.get("additionalProperties")
        if isinstance(adicionais, dict) and (
            "$ref" in adicionais
            or "type" in adicionais
            or "anyOf" in adicionais
            or "oneOf" in adicionais
        ):
            subtipo, _ = _extrair_tipo_valor(adicionais)
            return TipoValorOpenApi(categoria="mapa", subtipo=subtipo, anulavel=anulavel), anulavel
        return TipoValorOpenApi(categoria="objeto_livre", anulavel=anulavel), anulavel

    valores_enum = tuple(str(v) for v in definicao.get("enum", []) if v is not None)
    return (
        TipoValorOpenApi(
            categoria="primitivo",
            tipo_primitivo=tipo_principal,
            valores_enum=valores_enum,
            anulavel=anulavel,
        ),
        anulavel,
    )


def _extrair_propriedade(
    nome_prop: str,
    definicao: dict[str, Any],
    obrigatorias: set[str],
) -> PropriedadeOpenApi:
    obrigatoria = nome_prop in obrigatorias
    tipo_valor, anulavel = _extrair_tipo_valor(definicao)

    if tipo_valor.categoria == "ref":
        return PropriedadeOpenApi(
            nome=nome_prop,
            tipo_base="object",
            obrigatoria=obrigatoria,
            anulavel=anulavel,
            eh_lista=False,
            ref_schema=tipo_valor.ref_schema,
            tipo=tipo_valor,
        )

    if tipo_valor.categoria == "lista":
        assert tipo_valor.subtipo is not None
        sub = tipo_valor.subtipo
        ref_item = sub.ref_schema if sub.categoria == "ref" else None
        base_item = sub.tipo_primitivo if sub.categoria == "primitivo" else "object"
        return PropriedadeOpenApi(
            nome=nome_prop,
            tipo_base=base_item,
            obrigatoria=obrigatoria,
            anulavel=anulavel,
            eh_lista=True,
            ref_schema=ref_item,
            tipo=tipo_valor,
        )

    tipo_base = tipo_valor.tipo_primitivo if tipo_valor.categoria == "primitivo" else "object"
    return PropriedadeOpenApi(
        nome=nome_prop,
        tipo_base=tipo_base,
        obrigatoria=obrigatoria,
        anulavel=anulavel,
        eh_lista=False,
        valores_enum=tipo_valor.valores_enum,
        tipo=tipo_valor,
    )


def inspecionar_especificacao_openapi(
    conteudo_yaml: str,
    nome_modulo: str = "api",
) -> EspecificacaoOpenApi:
    """
    Faz o parse e valida formalmente `conteudo_yaml` contra a especificação OpenAPI 3.1,
    retornando `EspecificacaoOpenApi` com servidor, rotas e schemas.
    """
    try:
        dados = yaml.safe_load(conteudo_yaml)
    except yaml.YAMLError as erro:
        raise ErroEspecificacaoOpenApiInvalida(
            f"YAML inválido em '{nome_modulo}': {erro}"
        ) from erro

    if not isinstance(dados, dict):
        raise ErroEspecificacaoOpenApiInvalida(
            f"A raiz de '{nome_modulo}' deve ser um objeto YAML."
        )

    try:
        validate(dados)
    except Exception as erro:
        raise ErroEspecificacaoOpenApiInvalida(
            f"Especificação OpenAPI inválida em '{nome_modulo}': {erro}"
        ) from erro

    info = dados["info"]
    servidores = dados.get("servers", [])
    url_servidor_padrao = str(servidores[0]["url"]) if servidores else ""

    rotas: list[RotaOpenApi] = []
    paths_dict = dados.get("paths", {})
    for caminho, operacoes in paths_dict.items():
        for metodo in METODOS_HTTP:
            if metodo in operacoes:
                op = operacoes[metodo]
                op_id = str(op["operationId"])
                rotas.append(
                    RotaOpenApi(
                        operation_id=op_id,
                        metodo=metodo.upper(),
                        caminho=str(caminho),
                    )
                )

    schemas: list[SchemaOpenApi] = []
    schemas_dict = dados.get("components", {}).get("schemas", {})
    for nome_schema, def_schema in schemas_dict.items():
        obrigatorias = {str(r) for r in def_schema.get("required", [])}
        propriedades: list[PropriedadeOpenApi] = []
        for nome_prop, def_prop in def_schema.get("properties", {}).items():
            propriedades.append(_extrair_propriedade(str(nome_prop), def_prop, obrigatorias))
        schemas.append(
            SchemaOpenApi(
                nome=str(nome_schema),
                propriedades=tuple(propriedades),
            )
        )

    return EspecificacaoOpenApi(
        nome_modulo=nome_modulo,
        titulo=str(info["title"]),
        versao=str(info["version"]),
        url_servidor_padrao=url_servidor_padrao,
        rotas=tuple(rotas),
        schemas=tuple(schemas),
    )


def _contem_objeto_livre(tipo: TipoValorOpenApi) -> bool:
    if tipo.categoria == "objeto_livre":
        return True
    return tipo.subtipo is not None and _contem_objeto_livre(tipo.subtipo)


def _contem_enum(tipo: TipoValorOpenApi) -> bool:
    if bool(tipo.valores_enum):
        return True
    return tipo.subtipo is not None and _contem_enum(tipo.subtipo)


def _contem_ref(tipo: TipoValorOpenApi) -> bool:
    if tipo.categoria == "ref":
        return True
    return tipo.subtipo is not None and _contem_ref(tipo.subtipo)


def _renderizar_tipo_python(tipo: TipoValorOpenApi, *, incluir_anulavel: bool = False) -> str:
    if tipo.categoria == "lista":
        assert tipo.subtipo is not None
        base = f"list[{_renderizar_tipo_python(tipo.subtipo, incluir_anulavel=True)}]"
    elif tipo.categoria == "mapa":
        assert tipo.subtipo is not None
        base = f"dict[str, {_renderizar_tipo_python(tipo.subtipo, incluir_anulavel=True)}]"
    elif tipo.categoria == "ref":
        assert tipo.ref_schema is not None
        base = tipo.ref_schema
    elif tipo.categoria == "objeto_livre":
        base = TIPOS_PRIMITIVOS_OPENAPI["object"][0]
    elif tipo.valores_enum:
        literais = ", ".join(f'"{v}"' for v in tipo.valores_enum)
        base = f"Literal[{literais}]"
    else:
        base = TIPOS_PRIMITIVOS_OPENAPI[tipo.tipo_primitivo][0]
    return f"{base} | None" if (incluir_anulavel and tipo.anulavel) else base


def _tipo_python_propriedade(prop: PropriedadeOpenApi) -> str:
    base_py = _renderizar_tipo_python(prop.tipo)
    com_nulo = f"{base_py} | None" if prop.anulavel else base_py
    if not prop.obrigatoria:
        return f"NotRequired[{com_nulo}]"
    return com_nulo


def gerar_codigo_python_openapi(spec: EspecificacaoOpenApi) -> str:
    """Emite o módulo Python (`.py`) com constantes de URL/rotas e `TypedDict` para schemas."""
    simbolos_typing: list[str] = []
    if any(_contem_objeto_livre(p.tipo) for s in spec.schemas for p in s.propriedades):
        simbolos_typing.append("Any")
    if any(_contem_enum(p.tipo) for s in spec.schemas for p in s.propriedades):
        simbolos_typing.append("Literal")
    if any(not p.obrigatoria for s in spec.schemas for p in s.propriedades):
        simbolos_typing.append("NotRequired")
    simbolos_typing.append("TypedDict")

    linhas = [
        "# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors",
        "# SPDX-License-Identifier: MPL-2.0",
        "# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.",
        "",
        "from __future__ import annotations",
        "",
        f"from typing import {', '.join(simbolos_typing)}",
        "",
        f'URL_SERVIDOR_PADRAO: str = "{spec.url_servidor_padrao}"',
    ]

    rotas_vistas: set[str] = set()
    for rota in spec.rotas:
        nome_const = f"ROTA_{rota.operation_id.upper().replace('-', '_')}"
        if nome_const not in rotas_vistas:
            rotas_vistas.add(nome_const)
            linhas.append(f'{nome_const}: str = "{rota.caminho}"')

    for schema in spec.schemas:
        linhas.append("")
        linhas.append("")
        linhas.append(f"class {schema.nome}(TypedDict):")
        linhas.append(f'    """Schema OpenAPI `{schema.nome}`."""')
        linhas.append("")
        for prop in schema.propriedades:
            linhas.append(f"    {prop.nome}: {_tipo_python_propriedade(prop)}")

    linhas.append("")
    return "\n".join(linhas)


def _renderizar_tipo_dart(tipo: TipoValorOpenApi, *, incluir_anulavel: bool = False) -> str:
    if tipo.categoria == "lista":
        assert tipo.subtipo is not None
        base = f"List<{_renderizar_tipo_dart(tipo.subtipo, incluir_anulavel=True)}>"
    elif tipo.categoria == "mapa":
        assert tipo.subtipo is not None
        base = f"Map<String, {_renderizar_tipo_dart(tipo.subtipo, incluir_anulavel=True)}>"
    elif tipo.categoria == "ref":
        assert tipo.ref_schema is not None
        base = tipo.ref_schema
    elif tipo.categoria == "objeto_livre":
        base = TIPOS_PRIMITIVOS_OPENAPI["object"][1]
    else:
        base = TIPOS_PRIMITIVOS_OPENAPI[tipo.tipo_primitivo][1]
    return f"{base}?" if (incluir_anulavel and tipo.anulavel) else base


def _expressao_valor_leitura_dart(tipo: TipoValorOpenApi, expr: str, nivel: int = 0) -> str:
    """Gera a expressão Dart que converte um valor dinâmico `expr` para `tipo`."""
    item_anulavel = nivel > 0 and tipo.anulavel

    if tipo.categoria == "lista":
        assert tipo.subtipo is not None
        var_item = "e" if nivel == 0 else f"e{nivel}"
        conv_item = _expressao_valor_leitura_dart(tipo.subtipo, var_item, nivel + 1)
        conv = f"({expr} as List<dynamic>).map(({var_item}) => {conv_item}).toList()"
    elif tipo.categoria == "mapa":
        assert tipo.subtipo is not None
        var_k = "k" if nivel == 0 else f"k{nivel}"
        var_v = "v" if nivel == 0 else f"v{nivel}"
        conv_v = _expressao_valor_leitura_dart(tipo.subtipo, var_v, nivel + 1)
        conv = (
            f"({expr} as Map<dynamic, dynamic>)"
            f".map(({var_k}, {var_v}) => MapEntry({var_k} as String, {conv_v}))"
        )
    elif tipo.categoria == "ref":
        assert tipo.ref_schema is not None
        conv = f"{tipo.ref_schema}.fromJson({expr} as Map<String, dynamic>)"
    elif tipo.categoria == "objeto_livre":
        conv = f"Map<String, dynamic>.from({expr} as Map)"
    else:
        tipo_dart = TIPOS_PRIMITIVOS_OPENAPI[tipo.tipo_primitivo][1]
        if tipo_dart == "double":
            return (
                f"({expr} as num?)?.toDouble()" if item_anulavel else f"({expr} as num).toDouble()"
            )
        sufixo = "?" if item_anulavel else ""
        return f"{expr} as {tipo_dart}{sufixo}"

    return f"{expr} != null ? {conv} : null" if item_anulavel else conv


def _expressao_leitura_dart_openapi(prop: PropriedadeOpenApi) -> str:
    chave = f"json['{prop.nome}']"
    eh_nulo = prop.anulavel or not prop.obrigatoria

    if prop.tipo.categoria == "primitivo":
        tipo_dart = TIPOS_PRIMITIVOS_OPENAPI[prop.tipo.tipo_primitivo][1]
        if tipo_dart == "double":
            return f"({chave} as num?)?.toDouble()" if eh_nulo else f"({chave} as num).toDouble()"
        sufixo = "?" if eh_nulo else ""
        return f"{chave} as {tipo_dart}{sufixo}"

    conversao = _expressao_valor_leitura_dart(prop.tipo, chave, nivel=0)
    if eh_nulo:
        return f"{chave} != null ? {conversao} : null"
    return conversao


def _expressao_valor_escrita_dart(
    tipo: TipoValorOpenApi,
    expr: str,
    nivel: int = 0,
    raiz_anulavel: bool = False,
) -> str:
    """Converte recursivamente instâncias de DTO (`ref`) em mapas JSON para `toJson()`."""
    if not _contem_ref(tipo):
        return expr

    eh_nulo_aqui = raiz_anulavel if nivel == 0 else tipo.anulavel
    op = "?." if eh_nulo_aqui else "."

    if tipo.categoria == "lista":
        assert tipo.subtipo is not None
        var_item = "e" if nivel == 0 else f"e{nivel}"
        conv_item = _expressao_valor_escrita_dart(tipo.subtipo, var_item, nivel + 1)
        return f"{expr}{op}map(({var_item}) => {conv_item}).toList()"

    if tipo.categoria == "mapa":
        assert tipo.subtipo is not None
        var_k = "k" if nivel == 0 else f"k{nivel}"
        var_v = "v" if nivel == 0 else f"v{nivel}"
        conv_v = _expressao_valor_escrita_dart(tipo.subtipo, var_v, nivel + 1)
        return f"{expr}{op}map(({var_k}, {var_v}) => MapEntry({var_k}, {conv_v}))"

    return f"{expr}{op}toJson()"


def _linha_escrita_dart_openapi(prop: PropriedadeOpenApi, nome_campo: str) -> str:
    if not prop.obrigatoria:
        expr_origem = f"{nome_campo}!" if _contem_ref(prop.tipo) else nome_campo
        valor_json = _expressao_valor_escrita_dart(prop.tipo, expr_origem)
        return f"      if ({nome_campo} != null) '{prop.nome}': {valor_json},"

    valor_json = _expressao_valor_escrita_dart(
        prop.tipo,
        nome_campo,
        raiz_anulavel=prop.anulavel,
    )
    return f"      '{prop.nome}': {valor_json},"


def gerar_codigo_dart_openapi(spec: EspecificacaoOpenApi) -> str:
    """Emite o módulo Dart (`.dart`) com constantes de URL/rotas e classes DTO (`fromJson`/`toJson`)."""
    modulo_pascal = _para_pascal_case(spec.nome_modulo)
    linhas = [
        "// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors",
        "// SPDX-License-Identifier: MPL-2.0",
        "// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.",
        "",
        f"const String urlServidorPadrao{modulo_pascal} = '{spec.url_servidor_padrao}';",
    ]

    rotas_vistas: set[str] = set()
    for rota in spec.rotas:
        nome_const = f"rota{_para_pascal_case(rota.operation_id)}"
        if nome_const not in rotas_vistas:
            rotas_vistas.add(nome_const)
            linhas.append(f"const String {nome_const} = '{rota.caminho}';")

    for schema in spec.schemas:
        linhas.append("")
        linhas.append(f"class {schema.nome} {{")
        for prop in schema.propriedades:
            tipo_dart = _renderizar_tipo_dart(prop.tipo)
            eh_nulo = prop.anulavel or not prop.obrigatoria
            sufixo = "?" if eh_nulo else ""
            nome_campo = _para_camel_case(prop.nome)
            linhas.append(f"  final {tipo_dart}{sufixo} {nome_campo};")

        linhas.append("")
        linhas.append(f"  const {schema.nome}({{")
        for prop in schema.propriedades:
            nome_campo = _para_camel_case(prop.nome)
            eh_nulo = prop.anulavel or not prop.obrigatoria
            prefixo = "" if eh_nulo else "required "
            linhas.append(f"    {prefixo}this.{nome_campo},")
        linhas.append("  });")

        linhas.append("")
        linhas.append(f"  factory {schema.nome}.fromJson(Map<String, dynamic> json) {{")
        linhas.append(f"    return {schema.nome}(")
        for prop in schema.propriedades:
            nome_campo = _para_camel_case(prop.nome)
            linhas.append(f"      {nome_campo}: {_expressao_leitura_dart_openapi(prop)},")
        linhas.append("    );")
        linhas.append("  }")

        linhas.append("")
        linhas.append("  Map<String, dynamic> toJson() {")
        linhas.append("    return <String, dynamic>{")
        for prop in schema.propriedades:
            nome_campo = _para_camel_case(prop.nome)
            linhas.append(_linha_escrita_dart_openapi(prop, nome_campo))
        linhas.append("    };")
        linhas.append("  }")
        linhas.append("}")

    linhas.append("")
    return "\n".join(linhas)


def _renderizar_tipo_ts(tipo: TipoValorOpenApi, *, incluir_anulavel: bool = False) -> str:
    if tipo.categoria == "lista":
        assert tipo.subtipo is not None
        sub_render = _renderizar_tipo_ts(tipo.subtipo, incluir_anulavel=True)
        base = f"({sub_render})[]" if " | " in sub_render else f"{sub_render}[]"
    elif tipo.categoria == "mapa":
        assert tipo.subtipo is not None
        base = f"Record<string, {_renderizar_tipo_ts(tipo.subtipo, incluir_anulavel=True)}>"
    elif tipo.categoria == "ref":
        assert tipo.ref_schema is not None
        base = tipo.ref_schema
    elif tipo.categoria == "objeto_livre":
        base = TIPOS_PRIMITIVOS_OPENAPI["object"][2]
    elif tipo.valores_enum:
        base = " | ".join(f'"{v}"' for v in tipo.valores_enum)
    else:
        base = TIPOS_PRIMITIVOS_OPENAPI[tipo.tipo_primitivo][2]
    return f"{base} | null" if (incluir_anulavel and tipo.anulavel) else base


def _tipo_ts_propriedade(prop: PropriedadeOpenApi) -> str:
    base_ts = _renderizar_tipo_ts(prop.tipo)
    return f"{base_ts} | null" if prop.anulavel else base_ts


def gerar_codigo_ts_openapi(spec: EspecificacaoOpenApi) -> str:
    """Emite o módulo TypeScript (`.ts`) com constantes de URL/rotas e `interface` para schemas."""
    linhas = [
        "// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors",
        "// SPDX-License-Identifier: MPL-2.0",
        "// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.",
        "",
        f'export const URL_SERVIDOR_PADRAO = "{spec.url_servidor_padrao}";',
    ]

    rotas_vistas: set[str] = set()
    for rota in spec.rotas:
        nome_const = f"ROTA_{rota.operation_id.upper().replace('-', '_')}"
        if nome_const not in rotas_vistas:
            rotas_vistas.add(nome_const)
            linhas.append(f'export const {nome_const} = "{rota.caminho}";')

    for schema in spec.schemas:
        linhas.append("")
        linhas.append(f"export interface {schema.nome} {{")
        for prop in schema.propriedades:
            opcional = "" if prop.obrigatoria else "?"
            linhas.append(f"  {prop.nome}{opcional}: {_tipo_ts_propriedade(prop)};")
        linhas.append("}")

    linhas.append("")
    return "\n".join(linhas)


def compilar_arquivos_openapi(diretorio_openapi: Path, diretorio_saida: Path) -> list[Path]:
    """
    Valida todos os arquivos `*.yaml` em `diretorio_openapi` e grava os módulos
    gerados em `diretorio_saida/{python,dart,ts}/`.
    """
    dir_py = diretorio_saida / "python"
    dir_dart = diretorio_saida / "dart"
    dir_ts = diretorio_saida / "ts"
    dir_py.mkdir(parents=True, exist_ok=True)
    dir_dart.mkdir(parents=True, exist_ok=True)
    dir_ts.mkdir(parents=True, exist_ok=True)

    arquivos_gerados: list[Path] = []
    init_py = dir_py / "__init__.py"
    init_py.write_text(
        "# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors\n"
        "# SPDX-License-Identifier: MPL-2.0\n",
        encoding="utf-8",
    )
    arquivos_gerados.append(init_py)

    for arquivo_yaml in sorted(diretorio_openapi.glob("*.yaml")):
        nome_modulo = arquivo_yaml.stem
        conteudo = arquivo_yaml.read_text(encoding="utf-8")
        spec = inspecionar_especificacao_openapi(conteudo, nome_modulo=nome_modulo)

        caminho_py = dir_py / f"{nome_modulo}.py"
        caminho_py.write_text(gerar_codigo_python_openapi(spec), encoding="utf-8")
        arquivos_gerados.append(caminho_py)

        caminho_dart = dir_dart / f"{nome_modulo}.dart"
        caminho_dart.write_text(gerar_codigo_dart_openapi(spec), encoding="utf-8")
        arquivos_gerados.append(caminho_dart)

        caminho_ts = dir_ts / f"{nome_modulo}.ts"
        caminho_ts.write_text(gerar_codigo_ts_openapi(spec), encoding="utf-8")
        arquivos_gerados.append(caminho_ts)

    arquivos_gerados.extend(emitir_modulos_identidade_perfil(diretorio_saida))
    arquivos_gerados.extend(emitir_modulos_idiomas_oficiais(diretorio_saida))
    arquivos_gerados.extend(emitir_modulos_ufs_brasil(diretorio_saida))
    arquivos_gerados.extend(emitir_modulos_versao_serving(diretorio_saida))
    return arquivos_gerados
