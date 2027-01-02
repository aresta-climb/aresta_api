# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Testes orientados a comportamento para `aresta_api/src/gerador_openapi.py`.

Valida 100% dos comportamentos observáveis do inspetor OpenAPI 3.1 e dos geradores
de código para Python, TypeScript e Dart (incluindo constantes de servidores, rotas,
tipos primitivos, enums anuláveis, listas, referências `$ref` e serialização JSON).
"""

from __future__ import annotations

from pathlib import Path
from typing import Any

import pytest
import yaml

from .gerador_openapi import (
    ErroEspecificacaoOpenApiInvalida,
    EspecificacaoOpenApi,
    compilar_arquivos_openapi,
    gerar_codigo_dart_openapi,
    gerar_codigo_python_openapi,
    gerar_codigo_ts_openapi,
    inspecionar_especificacao_openapi,
)

YAML_MATRIZ_COMPLETA = """
openapi: 3.1.0
info:
  title: API Matriz de Comportamentos
  version: 2.1.0
servers:
  - url: https://api.arestaclimb.com
  - url: https://fallback.arestaclimb.com
paths:
  /recursos:
    get:
      operationId: listar_recursos
      responses:
        "200":
          description: OK
    post:
      operationId: criar-recurso
      responses:
        "201":
          description: Criado
  /recursos/{id}:
    put:
      operationId: substituir_recurso
      parameters:
        - name: id
          in: path
          required: true
          schema:
            type: string
      responses:
        "200":
          description: Substituído
    patch:
      operationId: atualizar_parcial_recurso
      parameters:
        - name: id
          in: path
          required: true
          schema:
            type: string
      responses:
        "200":
          description: Atualizado
    delete:
      operationId: remover_recurso
      parameters:
        - name: id
          in: path
          required: true
          schema:
            type: string
      responses:
        "204":
          description: Removido
components:
  schemas:
    FilhoRef:
      type: object
      required:
        - codigoId
      properties:
        codigoId:
          type: string
    MatrizTipos:
      type: object
      required:
        - texto_obrig
        - texto_anulavel
        - int_obrig
        - int_anulavel
        - num_obrig
        - num_anulavel
        - bool_obrig
        - bool_anulavel
        - obj_obrig
        - obj_anulavel
        - enum_obrig
        - enum_anulavel
        - lista_prim_obrig
        - lista_prim_anulavel
        - lista_ref_obrig
        - lista_ref_anulavel
        - matriz_coords_obrig
        - mapa_ref_obrig
        - mapa_ref_anulavel
        - mapa_lista_ref_obrig
        - ref_obrig
      properties:
        texto_obrig:
          type: string
        texto_anulavel:
          type: [string, "null"]
        texto_opc:
          type: string
        texto_opc_anulavel:
          type: [string, "null"]
        int_obrig:
          type: integer
        int_anulavel:
          type: [integer, "null"]
        int_opc:
          type: integer
        num_obrig:
          type: number
        num_anulavel:
          type: [number, "null"]
        num_opc:
          type: number
        bool_obrig:
          type: boolean
        bool_anulavel:
          type: [boolean, "null"]
        bool_opc:
          type: boolean
        obj_obrig:
          type: object
        obj_anulavel:
          type: [object, "null"]
        obj_opc:
          type: object
        enum_obrig:
          type: string
          enum: [ativo, inativo]
        enum_anulavel:
          type: [string, "null"]
          enum: [online, offline, null]
        enum_opc:
          type: string
          enum: [baixo, alto]
        lista_prim_obrig:
          type: array
          items:
            type: string
        lista_prim_anulavel:
          type: [array, "null"]
          items:
            type: integer
        lista_prim_opc:
          type: array
          items:
            type: string
        lista_ref_obrig:
          type: array
          items:
            $ref: "#/components/schemas/FilhoRef"
        lista_ref_anulavel:
          type: [array, "null"]
          items:
            $ref: "#/components/schemas/FilhoRef"
        lista_ref_opc:
          type: array
          items:
            $ref: "#/components/schemas/FilhoRef"
        matriz_coords_obrig:
          type: array
          items:
            type: array
            items:
              type: number
        matriz_ref_opc:
          type: array
          items:
            type: array
            items:
              $ref: "#/components/schemas/FilhoRef"
        mapa_ref_obrig:
          type: object
          additionalProperties:
            $ref: "#/components/schemas/FilhoRef"
        mapa_ref_anulavel:
          type: [object, "null"]
          additionalProperties:
            $ref: "#/components/schemas/FilhoRef"
        mapa_ref_opc:
          type: object
          additionalProperties:
            $ref: "#/components/schemas/FilhoRef"
        mapa_lista_ref_obrig:
          type: object
          additionalProperties:
            type: array
            items:
              $ref: "#/components/schemas/FilhoRef"
        mapa_prim_opc:
          type: object
          additionalProperties:
            type: number
        ref_obrig:
          $ref: "#/components/schemas/FilhoRef"
        ref_opc:
          $ref: "#/components/schemas/FilhoRef"
"""


# =============================================================================
# 1. Comportamentos de Inspeção e Validação OpenAPI 3.1
# =============================================================================


def test_inspecionar_especificacao_openapi_extrai_metadados_e_servidor_principal() -> None:
    spec = inspecionar_especificacao_openapi(YAML_MATRIZ_COMPLETA, nome_modulo="matriz")

    assert spec.nome_modulo == "matriz"
    assert spec.titulo == "API Matriz de Comportamentos"
    assert spec.versao == "2.1.0"
    assert spec.url_servidor_padrao == "https://api.arestaclimb.com"


def test_inspecionar_especificacao_openapi_sem_bloco_servers_define_url_vazia() -> None:
    yaml_sem_servers = """
openapi: 3.1.0
info:
  title: Sem Servidor
  version: 1.0.0
paths: {}
"""
    spec = inspecionar_especificacao_openapi(yaml_sem_servers, nome_modulo="local")
    assert spec.url_servidor_padrao == ""


def test_inspecionar_especificacao_openapi_extrai_todos_os_cinco_metodos_http() -> None:
    spec = inspecionar_especificacao_openapi(YAML_MATRIZ_COMPLETA, nome_modulo="matriz")

    assert [(r.metodo, r.operation_id, r.caminho) for r in spec.rotas] == [
        ("GET", "listar_recursos", "/recursos"),
        ("POST", "criar-recurso", "/recursos"),
        ("PUT", "substituir_recurso", "/recursos/{id}"),
        ("PATCH", "atualizar_parcial_recurso", "/recursos/{id}"),
        ("DELETE", "remover_recurso", "/recursos/{id}"),
    ]


def test_inspecionar_especificacao_openapi_filtra_null_de_valores_enum_anulaveis() -> None:
    spec = inspecionar_especificacao_openapi(YAML_MATRIZ_COMPLETA, nome_modulo="matriz")
    props = {p.nome: p for p in spec.schemas[1].propriedades}

    assert props["enum_obrig"].valores_enum == ("ativo", "inativo")
    assert props["enum_obrig"].anulavel is False
    assert props["enum_anulavel"].valores_enum == ("online", "offline")
    assert props["enum_anulavel"].anulavel is True


def test_inspecionar_especificacao_openapi_rejeita_sintaxe_yaml_invalida() -> None:
    with pytest.raises(ErroEspecificacaoOpenApiInvalida, match="YAML inválido"):
        inspecionar_especificacao_openapi("openapi: [invalido", nome_modulo="quebrado")


def test_inspecionar_especificacao_openapi_rejeita_raiz_que_nao_eh_dicionario() -> None:
    with pytest.raises(ErroEspecificacaoOpenApiInvalida, match="deve ser um objeto YAML"):
        inspecionar_especificacao_openapi("- item1\n- item2\n", nome_modulo="lista")


def test_inspecionar_especificacao_openapi_rejeita_violacao_do_schema_openapi_31() -> None:
    yaml_invalido = """
openapi: 3.1.0
info:
  title: Faltando Version
paths: {}
"""
    with pytest.raises(ErroEspecificacaoOpenApiInvalida, match="Especificação OpenAPI inválida"):
        inspecionar_especificacao_openapi(yaml_invalido, nome_modulo="invalido")


# =============================================================================
# 2. Comportamentos de Geração Python (gerar_codigo_python_openapi)
# =============================================================================


def test_gerar_codigo_python_openapi_importa_apenas_typed_dict_quando_schema_eh_simples() -> None:
    yaml_simples = """
openapi: 3.1.0
info:
  title: Simples
  version: 1.0.0
paths: {}
components:
  schemas:
    ApenasObrigatorios:
      type: object
      required: [id, ativo]
      properties:
        id: { type: string }
        ativo: { type: boolean }
"""
    spec = inspecionar_especificacao_openapi(yaml_simples, nome_modulo="simples")
    codigo_py = gerar_codigo_python_openapi(spec)

    assert "from typing import TypedDict\n" in codigo_py
    assert "Any" not in codigo_py
    assert "Literal" not in codigo_py
    assert "NotRequired" not in codigo_py


def test_gerar_codigo_python_openapi_deduplica_rotas_com_mesmo_operation_id_normalizado() -> None:
    yaml_rotas = """
openapi: 3.1.0
info:
  title: Rotas
  version: 1.0.0
paths:
  /rota-a:
    get:
      operationId: acao-teste
      responses:
        "200":
          description: OK
  /rota-b:
    post:
      operationId: acao_teste
      responses:
        "200":
          description: OK
"""
    spec = inspecionar_especificacao_openapi(yaml_rotas, nome_modulo="rotas")
    codigo_py = gerar_codigo_python_openapi(spec)

    assert codigo_py.count("ROTA_ACAO_TESTE:") == 1


def test_gerar_codigo_python_openapi_emite_todos_os_tipos_e_executa_sem_erros() -> None:
    spec = inspecionar_especificacao_openapi(YAML_MATRIZ_COMPLETA, nome_modulo="matriz")
    codigo_py = gerar_codigo_python_openapi(spec)

    assert "from typing import Any, Literal, NotRequired, TypedDict" in codigo_py
    assert 'URL_SERVIDOR_PADRAO: str = "https://api.arestaclimb.com"' in codigo_py
    assert 'ROTA_LISTAR_RECURSOS: str = "/recursos"' in codigo_py
    assert 'ROTA_CRIAR_RECURSO: str = "/recursos"' in codigo_py
    assert 'ROTA_SUBSTITUIR_RECURSO: str = "/recursos/{id}"' in codigo_py
    assert 'ROTA_ATUALIZAR_PARCIAL_RECURSO: str = "/recursos/{id}"' in codigo_py
    assert 'ROTA_REMOVER_RECURSO: str = "/recursos/{id}"' in codigo_py

    anotacoes_esperadas = [
        "    texto_obrig: str",
        "    texto_anulavel: str | None",
        "    texto_opc: NotRequired[str]",
        "    texto_opc_anulavel: NotRequired[str | None]",
        "    int_obrig: int",
        "    int_anulavel: int | None",
        "    int_opc: NotRequired[int]",
        "    num_obrig: float",
        "    num_anulavel: float | None",
        "    num_opc: NotRequired[float]",
        "    bool_obrig: bool",
        "    bool_anulavel: bool | None",
        "    bool_opc: NotRequired[bool]",
        "    obj_obrig: dict[str, Any]",
        "    obj_anulavel: dict[str, Any] | None",
        "    obj_opc: NotRequired[dict[str, Any]]",
        '    enum_obrig: Literal["ativo", "inativo"]',
        '    enum_anulavel: Literal["online", "offline"] | None',
        '    enum_opc: NotRequired[Literal["baixo", "alto"]]',
        "    lista_prim_obrig: list[str]",
        "    lista_prim_anulavel: list[int] | None",
        "    lista_prim_opc: NotRequired[list[str]]",
        "    lista_ref_obrig: list[FilhoRef]",
        "    lista_ref_anulavel: list[FilhoRef] | None",
        "    lista_ref_opc: NotRequired[list[FilhoRef]]",
        "    matriz_coords_obrig: list[list[float]]",
        "    matriz_ref_opc: NotRequired[list[list[FilhoRef]]]",
        "    mapa_ref_obrig: dict[str, FilhoRef]",
        "    mapa_ref_anulavel: dict[str, FilhoRef] | None",
        "    mapa_ref_opc: NotRequired[dict[str, FilhoRef]]",
        "    mapa_lista_ref_obrig: dict[str, list[FilhoRef]]",
        "    mapa_prim_opc: NotRequired[dict[str, float]]",
        "    ref_obrig: FilhoRef",
        "    ref_opc: NotRequired[FilhoRef]",
    ]
    for anotacao in anotacoes_esperadas:
        assert anotacao in codigo_py

    escopo: dict[str, object] = {}
    exec(codigo_py, escopo)
    assert "MatrizTipos" in escopo
    assert "FilhoRef" in escopo


# =============================================================================
# 3. Comportamentos de Geração TypeScript (gerar_codigo_ts_openapi)
# =============================================================================


def test_gerar_codigo_ts_openapi_emite_servidor_rotas_e_interfaces_completas() -> None:
    spec = inspecionar_especificacao_openapi(YAML_MATRIZ_COMPLETA, nome_modulo="matriz")
    codigo_ts = gerar_codigo_ts_openapi(spec)

    assert 'export const URL_SERVIDOR_PADRAO = "https://api.arestaclimb.com";' in codigo_ts
    assert 'export const ROTA_LISTAR_RECURSOS = "/recursos";' in codigo_ts
    assert 'export const ROTA_CRIAR_RECURSO = "/recursos";' in codigo_ts
    assert 'export const ROTA_SUBSTITUIR_RECURSO = "/recursos/{id}";' in codigo_ts
    assert 'export const ROTA_ATUALIZAR_PARCIAL_RECURSO = "/recursos/{id}";' in codigo_ts
    assert 'export const ROTA_REMOVER_RECURSO = "/recursos/{id}";' in codigo_ts

    bloco_esperado = "\n".join(
        [
            "export interface MatrizTipos {",
            "  texto_obrig: string;",
            "  texto_anulavel: string | null;",
            "  texto_opc?: string;",
            "  texto_opc_anulavel?: string | null;",
            "  int_obrig: number;",
            "  int_anulavel: number | null;",
            "  int_opc?: number;",
            "  num_obrig: number;",
            "  num_anulavel: number | null;",
            "  num_opc?: number;",
            "  bool_obrig: boolean;",
            "  bool_anulavel: boolean | null;",
            "  bool_opc?: boolean;",
            "  obj_obrig: Record<string, unknown>;",
            "  obj_anulavel: Record<string, unknown> | null;",
            "  obj_opc?: Record<string, unknown>;",
            '  enum_obrig: "ativo" | "inativo";',
            '  enum_anulavel: "online" | "offline" | null;',
            '  enum_opc?: "baixo" | "alto";',
            "  lista_prim_obrig: string[];",
            "  lista_prim_anulavel: number[] | null;",
            "  lista_prim_opc?: string[];",
            "  lista_ref_obrig: FilhoRef[];",
            "  lista_ref_anulavel: FilhoRef[] | null;",
            "  lista_ref_opc?: FilhoRef[];",
            "  matriz_coords_obrig: number[][];",
            "  matriz_ref_opc?: FilhoRef[][];",
            "  mapa_ref_obrig: Record<string, FilhoRef>;",
            "  mapa_ref_anulavel: Record<string, FilhoRef> | null;",
            "  mapa_ref_opc?: Record<string, FilhoRef>;",
            "  mapa_lista_ref_obrig: Record<string, FilhoRef[]>;",
            "  mapa_prim_opc?: Record<string, number>;",
            "  ref_obrig: FilhoRef;",
            "  ref_opc?: FilhoRef;",
            "}",
        ]
    )
    assert bloco_esperado in codigo_ts


# =============================================================================
# 4. Comportamentos de Geração Dart (gerar_codigo_dart_openapi)
# =============================================================================


def test_gerar_codigo_dart_openapi_emite_constantes_campos_e_construtor_corretos() -> None:
    spec = inspecionar_especificacao_openapi(YAML_MATRIZ_COMPLETA, nome_modulo="matriz_api")
    codigo_dart = gerar_codigo_dart_openapi(spec)

    assert "const String urlServidorPadraoMatrizApi = 'https://api.arestaclimb.com';" in codigo_dart
    assert "const String rotaListarRecursos = '/recursos';" in codigo_dart
    assert "const String rotaCriarRecurso = '/recursos';" in codigo_dart
    assert "const String rotaSubstituirRecurso = '/recursos/{id}';" in codigo_dart
    assert "const String rotaAtualizarParcialRecurso = '/recursos/{id}';" in codigo_dart
    assert "const String rotaRemoverRecurso = '/recursos/{id}';" in codigo_dart

    # Verifica preservação de camelCase em FilhoRef.codigoId
    assert "  final String codigoId;" in codigo_dart
    assert "  const FilhoRef({\n    required this.codigoId,\n  });" in codigo_dart

    construtor_matriz = "\n".join(
        [
            "  const MatrizTipos({",
            "    required this.textoObrig,",
            "    this.textoAnulavel,",
            "    this.textoOpc,",
            "    this.textoOpcAnulavel,",
            "    required this.intObrig,",
            "    this.intAnulavel,",
            "    this.intOpc,",
            "    required this.numObrig,",
            "    this.numAnulavel,",
            "    this.numOpc,",
            "    required this.boolObrig,",
            "    this.boolAnulavel,",
            "    this.boolOpc,",
            "    required this.objObrig,",
            "    this.objAnulavel,",
            "    this.objOpc,",
            "    required this.enumObrig,",
            "    this.enumAnulavel,",
            "    this.enumOpc,",
            "    required this.listaPrimObrig,",
            "    this.listaPrimAnulavel,",
            "    this.listaPrimOpc,",
            "    required this.listaRefObrig,",
            "    this.listaRefAnulavel,",
            "    this.listaRefOpc,",
            "    required this.matrizCoordsObrig,",
            "    this.matrizRefOpc,",
            "    required this.mapaRefObrig,",
            "    this.mapaRefAnulavel,",
            "    this.mapaRefOpc,",
            "    required this.mapaListaRefObrig,",
            "    this.mapaPrimOpc,",
            "    required this.refObrig,",
            "    this.refOpc,",
            "  });",
        ]
    )
    assert construtor_matriz in codigo_dart


def test_gerar_codigo_dart_openapi_emite_from_json_e_to_json_para_todas_combinacoes() -> None:
    spec = inspecionar_especificacao_openapi(YAML_MATRIZ_COMPLETA, nome_modulo="matriz")
    codigo_dart = gerar_codigo_dart_openapi(spec)

    from_json_esperado = "\n".join(
        [
            "  factory MatrizTipos.fromJson(Map<String, dynamic> json) {",
            "    return MatrizTipos(",
            "      textoObrig: json['texto_obrig'] as String,",
            "      textoAnulavel: json['texto_anulavel'] as String?,",
            "      textoOpc: json['texto_opc'] as String?,",
            "      textoOpcAnulavel: json['texto_opc_anulavel'] as String?,",
            "      intObrig: json['int_obrig'] as int,",
            "      intAnulavel: json['int_anulavel'] as int?,",
            "      intOpc: json['int_opc'] as int?,",
            "      numObrig: (json['num_obrig'] as num).toDouble(),",
            "      numAnulavel: (json['num_anulavel'] as num?)?.toDouble(),",
            "      numOpc: (json['num_opc'] as num?)?.toDouble(),",
            "      boolObrig: json['bool_obrig'] as bool,",
            "      boolAnulavel: json['bool_anulavel'] as bool?,",
            "      boolOpc: json['bool_opc'] as bool?,",
            "      objObrig: Map<String, dynamic>.from(json['obj_obrig'] as Map),",
            "      objAnulavel: json['obj_anulavel'] != null ? Map<String, dynamic>.from(json['obj_anulavel'] as Map) : null,",
            "      objOpc: json['obj_opc'] != null ? Map<String, dynamic>.from(json['obj_opc'] as Map) : null,",
            "      enumObrig: json['enum_obrig'] as String,",
            "      enumAnulavel: json['enum_anulavel'] as String?,",
            "      enumOpc: json['enum_opc'] as String?,",
            "      listaPrimObrig: (json['lista_prim_obrig'] as List<dynamic>).map((e) => e as String).toList(),",
            "      listaPrimAnulavel: json['lista_prim_anulavel'] != null ? (json['lista_prim_anulavel'] as List<dynamic>).map((e) => e as int).toList() : null,",
            "      listaPrimOpc: json['lista_prim_opc'] != null ? (json['lista_prim_opc'] as List<dynamic>).map((e) => e as String).toList() : null,",
            "      listaRefObrig: (json['lista_ref_obrig'] as List<dynamic>).map((e) => FilhoRef.fromJson(e as Map<String, dynamic>)).toList(),",
            "      listaRefAnulavel: json['lista_ref_anulavel'] != null ? (json['lista_ref_anulavel'] as List<dynamic>).map((e) => FilhoRef.fromJson(e as Map<String, dynamic>)).toList() : null,",
            "      listaRefOpc: json['lista_ref_opc'] != null ? (json['lista_ref_opc'] as List<dynamic>).map((e) => FilhoRef.fromJson(e as Map<String, dynamic>)).toList() : null,",
            "      matrizCoordsObrig: (json['matriz_coords_obrig'] as List<dynamic>).map((e) => (e as List<dynamic>).map((e1) => (e1 as num).toDouble()).toList()).toList(),",
            "      matrizRefOpc: json['matriz_ref_opc'] != null ? (json['matriz_ref_opc'] as List<dynamic>).map((e) => (e as List<dynamic>).map((e1) => FilhoRef.fromJson(e1 as Map<String, dynamic>)).toList()).toList() : null,",
            "      mapaRefObrig: (json['mapa_ref_obrig'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, FilhoRef.fromJson(v as Map<String, dynamic>))),",
            "      mapaRefAnulavel: json['mapa_ref_anulavel'] != null ? (json['mapa_ref_anulavel'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, FilhoRef.fromJson(v as Map<String, dynamic>))) : null,",
            "      mapaRefOpc: json['mapa_ref_opc'] != null ? (json['mapa_ref_opc'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, FilhoRef.fromJson(v as Map<String, dynamic>))) : null,",
            "      mapaListaRefObrig: (json['mapa_lista_ref_obrig'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, (v as List<dynamic>).map((e1) => FilhoRef.fromJson(e1 as Map<String, dynamic>)).toList())),",
            "      mapaPrimOpc: json['mapa_prim_opc'] != null ? (json['mapa_prim_opc'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, (v as num).toDouble())) : null,",
            "      refObrig: FilhoRef.fromJson(json['ref_obrig'] as Map<String, dynamic>),",
            "      refOpc: json['ref_opc'] != null ? FilhoRef.fromJson(json['ref_opc'] as Map<String, dynamic>) : null,",
            "    );",
            "  }",
        ]
    )
    assert from_json_esperado in codigo_dart

    to_json_esperado = "\n".join(
        [
            "  Map<String, dynamic> toJson() {",
            "    return <String, dynamic>{",
            "      'texto_obrig': textoObrig,",
            "      'texto_anulavel': textoAnulavel,",
            "      if (textoOpc != null) 'texto_opc': textoOpc,",
            "      if (textoOpcAnulavel != null) 'texto_opc_anulavel': textoOpcAnulavel,",
            "      'int_obrig': intObrig,",
            "      'int_anulavel': intAnulavel,",
            "      if (intOpc != null) 'int_opc': intOpc,",
            "      'num_obrig': numObrig,",
            "      'num_anulavel': numAnulavel,",
            "      if (numOpc != null) 'num_opc': numOpc,",
            "      'bool_obrig': boolObrig,",
            "      'bool_anulavel': boolAnulavel,",
            "      if (boolOpc != null) 'bool_opc': boolOpc,",
            "      'obj_obrig': objObrig,",
            "      'obj_anulavel': objAnulavel,",
            "      if (objOpc != null) 'obj_opc': objOpc,",
            "      'enum_obrig': enumObrig,",
            "      'enum_anulavel': enumAnulavel,",
            "      if (enumOpc != null) 'enum_opc': enumOpc,",
            "      'lista_prim_obrig': listaPrimObrig,",
            "      'lista_prim_anulavel': listaPrimAnulavel,",
            "      if (listaPrimOpc != null) 'lista_prim_opc': listaPrimOpc,",
            "      'lista_ref_obrig': listaRefObrig.map((e) => e.toJson()).toList(),",
            "      'lista_ref_anulavel': listaRefAnulavel?.map((e) => e.toJson()).toList(),",
            "      if (listaRefOpc != null) 'lista_ref_opc': listaRefOpc!.map((e) => e.toJson()).toList(),",
            "      'matriz_coords_obrig': matrizCoordsObrig,",
            "      if (matrizRefOpc != null) 'matriz_ref_opc': matrizRefOpc!.map((e) => e.map((e1) => e1.toJson()).toList()).toList(),",
            "      'mapa_ref_obrig': mapaRefObrig.map((k, v) => MapEntry(k, v.toJson())),",
            "      'mapa_ref_anulavel': mapaRefAnulavel?.map((k, v) => MapEntry(k, v.toJson())),",
            "      if (mapaRefOpc != null) 'mapa_ref_opc': mapaRefOpc!.map((k, v) => MapEntry(k, v.toJson())),",
            "      'mapa_lista_ref_obrig': mapaListaRefObrig.map((k, v) => MapEntry(k, v.map((e1) => e1.toJson()).toList())),",
            "      if (mapaPrimOpc != null) 'mapa_prim_opc': mapaPrimOpc,",
            "      'ref_obrig': refObrig.toJson(),",
            "      if (refOpc != null) 'ref_opc': refOpc!.toJson(),",
            "    };",
            "  }",
        ]
    )
    assert to_json_esperado in codigo_dart


# =============================================================================
# 5. Compilação em Diretório e Especificações Reais do Ecossistema
# =============================================================================


def test_compilar_arquivos_openapi_em_diretorio_temporario(tmp_path: Path) -> None:
    dir_openapi = tmp_path / "openapi"
    dir_openapi.mkdir()
    (dir_openapi / "matriz.yaml").write_text(YAML_MATRIZ_COMPLETA, encoding="utf-8")

    dir_saida = dir_openapi / "generated"
    arquivos_gerados = compilar_arquivos_openapi(dir_openapi, dir_saida)

    assert (dir_saida / "python" / "__init__.py").exists()
    assert (dir_saida / "python" / "matriz.py").exists()
    assert (dir_saida / "dart" / "matriz.dart").exists()
    assert (dir_saida / "ts" / "matriz.ts").exists()
    assert (dir_saida / "python" / "identidade_perfil.py").exists()
    assert (dir_saida / "dart" / "identidade_perfil.dart").exists()
    assert (dir_saida / "ts" / "identidade_perfil.ts").exists()
    assert (dir_saida / "python" / "idiomas_oficiais.py").exists()
    assert (dir_saida / "dart" / "idiomas_oficiais.dart").exists()
    assert (dir_saida / "ts" / "idiomas_oficiais.ts").exists()
    assert (dir_saida / "python" / "ufs_brasil.py").exists()
    assert (dir_saida / "dart" / "ufs_brasil.dart").exists()
    assert (dir_saida / "ts" / "ufs_brasil.ts").exists()
    assert (dir_saida / "python" / "versao_serving.py").exists()
    assert (dir_saida / "dart" / "versao_serving.dart").exists()
    assert (dir_saida / "ts" / "versao_serving.ts").exists()
    assert len(arquivos_gerados) == 16


def test_especificacoes_reais_openapi_do_ecossistema_possuem_servidores_canonicos() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    dir_openapi = raiz_api / "openapi"

    servidores_esperados = {
        "app_links": "https://arestaclimb.com",
        "catalogo": "https://catalogo.arestaclimb.com",
        "previa": "https://previa.arestaclimb.com",
        "colaboracao": "https://yzkhiaoqtxvvcyyuwmqg.supabase.co",
        "feedback": "https://yzkhiaoqtxvvcyyuwmqg.supabase.co",
        "fixalog": "https://fixalog.app",
        "clima": "https://yzkhiaoqtxvvcyyuwmqg.supabase.co",
        "clima_dinamico": "https://dinamico.arestaclimb.com",
        "cemaden_proxy": "https://cemaden-proxy.arestaclimb.com",
        "perfil": "https://yzkhiaoqtxvvcyyuwmqg.supabase.co",
        "perfil_admin": "https://yzkhiaoqtxvvcyyuwmqg.supabase.co",
        "midia_perfil": "https://serving.arestaclimb.com",
        "caderneta": "https://yzkhiaoqtxvvcyyuwmqg.supabase.co",
        "interacoes_comunidade": "https://yzkhiaoqtxvvcyyuwmqg.supabase.co",
        "painel": "https://painel.arestaclimb.com",
    }

    for nome, url_esperada in servidores_esperados.items():
        conteudo = (dir_openapi / f"{nome}.yaml").read_text(encoding="utf-8")
        spec = inspecionar_especificacao_openapi(conteudo, nome_modulo=nome)
        assert spec.url_servidor_padrao == url_esperada
        assert len(spec.rotas) >= 2
        assert len(spec.schemas) >= 2


def test_contrato_perfil_e_midia_perfil_serializam_nulos_e_banem_storage_legado() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    dir_openapi = raiz_api / "openapi"

    spec_perfil = inspecionar_especificacao_openapi(
        (dir_openapi / "perfil.yaml").read_text(encoding="utf-8"),
        nome_modulo="perfil",
    )
    caminhos_perfil = {r.caminho for r in spec_perfil.rotas}
    assert all("/storage/v1/object/avatars" not in c for c in caminhos_perfil)

    schemas_perfil = {s.nome: s for s in spec_perfil.schemas}
    props_meta = {p.nome: p for p in schemas_perfil["MetadadosUsuarioAuth"].propriedades}
    assert "nome_completo" not in props_meta
    assert "clube_associacao" in props_meta
    assert props_meta["clube_associacao"].anulavel is True

    codigo_dart_perfil = gerar_codigo_dart_openapi(spec_perfil)
    assert "'avatar_url': avatarUrl," in codigo_dart_perfil
    assert "'clube_associacao': clubeAssociacao," in codigo_dart_perfil

    spec_midia = inspecionar_especificacao_openapi(
        (dir_openapi / "midia_perfil.yaml").read_text(encoding="utf-8"),
        nome_modulo="midia_perfil",
    )
    rotas_midia = {(r.metodo, r.caminho) for r in spec_midia.rotas}
    assert ("PUT", "/api/v1/perfil/midia/avatar.webp") in rotas_midia
    assert ("DELETE", "/api/v1/perfil/midia") in rotas_midia
    assert ("GET", "/perfil/{autor_id_publico}/{arquivo}") in rotas_midia
    nomes_schemas_midia = {s.nome for s in spec_midia.schemas}
    assert {
        "RespostaUploadMidiaPerfil",
        "RespostaRemocaoMidiaPerfil",
        "ErroMidiaPerfil",
    }.issubset(nomes_schemas_midia)


def _carregar_contrato_clima() -> tuple[EspecificacaoOpenApi, dict[str, Any]]:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "clima.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="clima")
    return spec, yaml.safe_load(conteudo)["components"]["schemas"]


def test_contrato_clima_expoe_historico_diario_de_chuva_observada_por_pluviometro() -> None:
    spec, _ = _carregar_contrato_clima()

    rotas = {(r.metodo, r.caminho) for r in spec.rotas}
    assert ("GET", "/rest/v1/historico_chuva_picos") in rotas
    assert ("POST", "/rest/v1/rpc/registrar_historico_chuva_picos") in rotas

    schemas = {s.nome: {p.nome: p for p in s.propriedades} for s in spec.schemas}
    linha = schemas["LinhaHistoricoChuvaPico"]
    assert {n for n, p in linha.items() if p.obrigatoria} == {
        "pico_id",
        "data",
        "status",
        "registrado_em",
    }
    assert linha["status"].valores_enum == ("medido", "sem_medicao", "sem_pluviometro")
    for opcional in ("mm", "estacao_id", "estacao_nome", "distancia_km", "leitura_em"):
        assert linha[opcional].obrigatoria is False

    parametros = schemas["ParametrosRegistrarHistoricoChuva"]
    assert parametros["p_registros"].obrigatoria is True
    assert parametros["p_registros"].ref_schema == "LinhaHistoricoChuvaPico"

    chuva_24h = schemas["Chuva24hPicoJson"]
    assert chuva_24h["status"].valores_enum == ("medido", "sem_medicao", "sem_pluviometro")
    assert chuva_24h["mm"].obrigatoria is False


def test_contrato_clima_fase_2_remove_estado_clima_picos_e_campos_legados() -> None:
    spec, schemas_brutos = _carregar_contrato_clima()
    rotas = {(r.metodo, r.caminho) for r in spec.rotas}
    assert ("GET", "/rest/v1/estado_clima_picos") not in rotas
    assert ("POST", "/rest/v1/rpc/rotacionar_estado_clima_picos") not in rotas

    schemas = {s.nome: {p.nome: p for p in s.propriedades} for s in spec.schemas}
    for legado_removido in (
        "LinhaEstadoClimaPicos",
        "ParametrosRotacionarEstadoClima",
        "EventoChuvaJson",
    ):
        assert legado_removido not in schemas
        assert legado_removido not in schemas_brutos

    bolha_chuva = schemas["BolhaChuvaJson"]
    for campo in ("deslocamento_rumo_graus", "deslocamento_kmh", "fonte_deslocamento"):
        assert bolha_chuva[campo].obrigatoria is True
    assert bolha_chuva["fonte_deslocamento"].valores_enum == ("radar", "indisponivel")
    assert "vento_rumo_graus" not in bolha_chuva
    assert "vento_kmh" not in bolha_chuva

    bolha_incendio = schemas["BolhaIncendioJson"]
    assert "vento_rumo_graus" not in bolha_incendio
    assert "vento_kmh" not in bolha_incendio

    resposta = schemas["RespostaAtualizarDadosDinamicos"]
    assert "picos_sem_pluviometro" in resposta
    assert "dias_historico_registrados" in resposta


def test_contrato_clima_nao_referencia_open_meteo() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "clima.yaml").read_text(encoding="utf-8").lower()
    assert "open-meteo" not in conteudo
    assert "open_meteo" not in conteudo


def test_contrato_perfil_expoe_rota_logout_auth_para_revogacao_de_sessao() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "perfil.yaml").read_text(encoding="utf-8")
    spec_perfil = inspecionar_especificacao_openapi(conteudo, nome_modulo="perfil")

    rotas = {(r.metodo, r.operation_id, r.caminho) for r in spec_perfil.rotas}
    assert ("POST", "encerrar_sessao_auth", "/auth/v1/logout") in rotas

    doc_bruto = yaml.safe_load(conteudo)
    params_logout = doc_bruto["paths"]["/auth/v1/logout"]["post"]["parameters"]
    escopo = next(p for p in params_logout if p["name"] == "scope")
    assert escopo["in"] == "query"
    assert escopo["schema"]["enum"] == ["global", "local", "others"]

    codigo_dart = gerar_codigo_dart_openapi(spec_perfil)
    assert "const String rotaEncerrarSessaoAuth = '/auth/v1/logout';" in codigo_dart


def test_contrato_previa_restringe_atalho_lan_a_ipv4_privado_rfc1918() -> None:
    import re

    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "previa.yaml").read_text(encoding="utf-8")
    inspecionar_especificacao_openapi(conteudo, nome_modulo="previa")
    schemas = yaml.safe_load(conteudo)["components"]["schemas"]

    for nome_schema in ("RequisicaoCriarSessaoPrevia", "MetadadosSessaoPrevia"):
        props = schemas[nome_schema]["properties"]
        padrao_ip = re.compile(props["ipLocal"]["pattern"])
        assert padrao_ip.match("192.168.1.42")
        assert padrao_ip.match("10.0.0.5")
        assert padrao_ip.match("172.16.0.1")
        assert padrao_ip.match("172.31.255.254")
        assert not padrao_ip.match("127.0.0.1")
        assert not padrao_ip.match("169.254.169.254")
        assert not padrao_ip.match("8.8.8.8")
        assert not padrao_ip.match("172.32.0.1")
        assert props["portaLocal"]["minimum"] == 1024
        assert props["portaLocal"]["maximum"] == 65535

    padrao_url = re.compile(schemas["MetadadosSessaoPrevia"]["properties"]["urlLocal"]["pattern"])
    assert padrao_url.match("http://192.168.1.42:8765")
    assert not padrao_url.match("http://127.0.0.1:8765")
    assert not padrao_url.match("http://192.168.1.42:8765/admin?x=1")
    assert not padrao_url.match("http://user:pass@192.168.1.42:8765")
    assert not padrao_url.match("https://evil.example.com:8765")


def test_execucao_real_typescript_openapi_no_deno(tmp_path: Path) -> None:
    import shutil
    import subprocess

    binario_deno = shutil.which("deno")
    assert binario_deno is not None, "Binário 'deno' obrigatório no PATH."

    spec = inspecionar_especificacao_openapi(YAML_MATRIZ_COMPLETA, nome_modulo="matriz")
    arq_modulo = tmp_path / "matriz_openapi.ts"
    arq_modulo.write_text(gerar_codigo_ts_openapi(spec), encoding="utf-8")

    arq_teste = tmp_path / "verificar_openapi_ts.ts"
    arq_teste.write_text(
        """
import {
  FilhoRef,
  MatrizTipos,
  ROTA_CRIAR_RECURSO,
  ROTA_LISTAR_RECURSOS,
  URL_SERVIDOR_PADRAO,
} from "./matriz_openapi.ts";

const filho: FilhoRef = { codigoId: "f1" };
const matriz: MatrizTipos = {
  texto_obrig: "a",
  texto_anulavel: null,
  int_obrig: 1,
  int_anulavel: null,
  num_obrig: 1.5,
  num_anulavel: null,
  bool_obrig: true,
  bool_anulavel: null,
  obj_obrig: { chave: 123 },
  obj_anulavel: null,
  enum_obrig: "ativo",
  enum_anulavel: null,
  lista_prim_obrig: ["x"],
  lista_prim_anulavel: null,
  lista_ref_obrig: [filho],
  lista_ref_anulavel: null,
  matriz_coords_obrig: [[-43.5, -20.1]],
  mapa_ref_obrig: { p1: filho },
  mapa_ref_anulavel: null,
  mapa_lista_ref_obrig: { p1: [filho] },
  ref_obrig: filho,
};

if (URL_SERVIDOR_PADRAO !== "https://api.arestaclimb.com") throw new Error("URL incorreta");
if (ROTA_LISTAR_RECURSOS !== "/recursos" || ROTA_CRIAR_RECURSO !== "/recursos") {
  throw new Error("Rotas incorretas");
}
if (matriz.ref_obrig.codigoId !== "f1") throw new Error("Referência incorreta");
""",
        encoding="utf-8",
    )

    resultado = subprocess.run(
        [binario_deno, "run", "--check", str(arq_teste)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert resultado.returncode == 0, f"Erro no Deno: {resultado.stderr}"


def test_execucao_real_roundtrip_dart_openapi_na_vm_dart(tmp_path: Path) -> None:
    import shutil
    import subprocess

    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Binário 'dart' obrigatório no PATH."

    spec = inspecionar_especificacao_openapi(YAML_MATRIZ_COMPLETA, nome_modulo="matriz")
    arq_modulo = tmp_path / "matriz_openapi.dart"
    arq_modulo.write_text(gerar_codigo_dart_openapi(spec), encoding="utf-8")

    arq_main = tmp_path / "verificar_openapi_dart.dart"
    arq_main.write_text(
        """
import 'matriz_openapi.dart';

void main() {
  if (urlServidorPadraoMatriz != 'https://api.arestaclimb.com') {
    throw StateError('URL incorreta');
  }
  if (rotaListarRecursos != '/recursos' || rotaRemoverRecurso != '/recursos/{id}') {
    throw StateError('Rotas incorretas');
  }

  // 1. Round-trip com todos os campos preenchidos
  final completo = MatrizTipos(
    textoObrig: 'obrig',
    textoAnulavel: 'anulavel',
    textoOpc: 'opc',
    textoOpcAnulavel: 'opc_anulavel',
    intObrig: 10,
    intAnulavel: 20,
    intOpc: 30,
    numObrig: 1.25,
    numAnulavel: 2.5,
    numOpc: 3.75,
    boolObrig: true,
    boolAnulavel: false,
    boolOpc: true,
    objObrig: <String, dynamic>{'k': 'v'},
    objAnulavel: <String, dynamic>{'n': 1},
    objOpc: <String, dynamic>{'o': true},
    enumObrig: 'ativo',
    enumAnulavel: 'online',
    enumOpc: 'alto',
    listaPrimObrig: <String>['a', 'b'],
    listaPrimAnulavel: <int>[1, 2],
    listaPrimOpc: <String>['c'],
    listaRefObrig: <FilhoRef>[const FilhoRef(codigoId: 'r1')],
    listaRefAnulavel: <FilhoRef>[const FilhoRef(codigoId: 'r2')],
    listaRefOpc: <FilhoRef>[const FilhoRef(codigoId: 'r3')],
    matrizCoordsObrig: <List<double>>[<double>[-43.5, -20.1]],
    matrizRefOpc: <List<FilhoRef>>[<FilhoRef>[const FilhoRef(codigoId: 'm1')]],
    mapaRefObrig: <String, FilhoRef>{'p1': const FilhoRef(codigoId: 'mp1')},
    mapaRefAnulavel: <String, FilhoRef>{'p2': const FilhoRef(codigoId: 'mp2')},
    mapaRefOpc: <String, FilhoRef>{'p3': const FilhoRef(codigoId: 'mp3')},
    mapaListaRefObrig: <String, List<FilhoRef>>{'p1': <FilhoRef>[const FilhoRef(codigoId: 'ml1')]},
    mapaPrimOpc: <String, double>{'altitude': 1250.5},
    refObrig: const FilhoRef(codigoId: 'principal'),
    refOpc: const FilhoRef(codigoId: 'secundario'),
  );

  final json = completo.toJson();
  final restaurado = MatrizTipos.fromJson(json);
  if (restaurado.textoObrig != 'obrig') throw StateError('Falha em textoObrig');
  if (restaurado.numObrig != 1.25) throw StateError('Falha em numObrig');
  if (restaurado.objObrig['k'] != 'v') throw StateError('Falha em objObrig');
  if (restaurado.listaRefObrig.first.codigoId != 'r1') throw StateError('Falha em listaRefObrig');
  if (restaurado.listaRefAnulavel?.first.codigoId != 'r2') throw StateError('Falha em listaRefAnulavel');
  if (restaurado.matrizCoordsObrig.first.first != -43.5) throw StateError('Falha em matrizCoordsObrig');
  if (restaurado.matrizRefOpc?.first.first.codigoId != 'm1') throw StateError('Falha em matrizRefOpc');
  if (restaurado.mapaRefObrig['p1']?.codigoId != 'mp1') throw StateError('Falha em mapaRefObrig');
  if (restaurado.mapaListaRefObrig['p1']?.first.codigoId != 'ml1') throw StateError('Falha em mapaListaRefObrig');
  if (restaurado.mapaPrimOpc?['altitude'] != 1250.5) throw StateError('Falha em mapaPrimOpc');
  if (restaurado.refObrig.codigoId != 'principal') throw StateError('Falha em refObrig');
  if (restaurado.refOpc?.codigoId != 'secundario') throw StateError('Falha em refOpc');

  // 2. Round-trip com campos opcionais/anuláveis definidos como null
  final comNulos = MatrizTipos(
    textoObrig: 'obrig',
    intObrig: 1,
    numObrig: 2.0,
    boolObrig: false,
    objObrig: <String, dynamic>{},
    enumObrig: 'inativo',
    listaPrimObrig: <String>[],
    listaRefObrig: <FilhoRef>[],
    matrizCoordsObrig: <List<double>>[],
    mapaRefObrig: <String, FilhoRef>{},
    mapaListaRefObrig: <String, List<FilhoRef>>{},
    refObrig: const FilhoRef(codigoId: 'unico'),
  );

  final jsonNulos = comNulos.toJson();
  // Opcionais nulos devem ser omitidos do mapa JSON (preservando DEFAULTs do banco)
  if (jsonNulos.containsKey('texto_opc') || jsonNulos.containsKey('ref_opc') || jsonNulos.containsKey('mapa_ref_opc')) {
    throw StateError('Chaves opcionais nulas nao deveriam ser emitidas em toJson');
  }
  // Obrigatórios anuláveis devem permanecer explícitos com valor null (ex.: PATCH limpando coluna)
  if (!jsonNulos.containsKey('texto_anulavel') || jsonNulos['texto_anulavel'] != null) {
    throw StateError('Chaves obrigatorias anulaveis deveriam permanecer com null explicito');
  }
  final restauradoNulos = MatrizTipos.fromJson(jsonNulos);
  if (restauradoNulos.textoAnulavel != null) throw StateError('Esperava null em textoAnulavel');
  if (restauradoNulos.numAnulavel != null) throw StateError('Esperava null em numAnulavel');
  if (restauradoNulos.objAnulavel != null) throw StateError('Esperava null em objAnulavel');
  if (restauradoNulos.listaPrimAnulavel != null) throw StateError('Esperava null em listaPrimAnulavel');
  if (restauradoNulos.listaRefAnulavel != null) throw StateError('Esperava null em listaRefAnulavel');
  if (restauradoNulos.mapaRefAnulavel != null) throw StateError('Esperava null em mapaRefAnulavel');
  if (restauradoNulos.refOpc != null) throw StateError('Esperava null em refOpc');
}
""",
        encoding="utf-8",
    )

    resultado = subprocess.run(
        [binario_dart, "run", str(arq_main)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert resultado.returncode == 0, f"Erro no Dart: {resultado.stderr}\n{resultado.stdout}"


def test_gerador_openapi_suporta_itens_anulaveis_anyof_ref_e_parentizacao_ts_com_dart_real(
    tmp_path: Path,
) -> None:
    yaml_anulaveis = """
openapi: 3.1.0
info:
  title: Teste Anulaveis Compostos
  version: 1.0.0
servers:
  - url: https://dinamico.arestaclimb.com
paths:
  /v1/amostra:
    get:
      operationId: obter_amostra
      responses:
        "200":
          description: ok
          content:
            application/x-protobuf:
              schema:
                type: string
                format: binary
components:
  schemas:
    ItemFilho:
      type: object
      required: [id]
      properties:
        id:
          type: string
    EnvelopeAnulavel:
      type: object
      required:
        - serie_numeros
        - serie_inteiros
        - serie_enums
        - serie_refs
        - mapa_numeros
        - mapa_refs
        - ref_anulavel
      properties:
        serie_numeros:
          type: array
          items:
            type: [number, "null"]
        serie_inteiros:
          type: array
          items:
            type: [integer, "null"]
        serie_enums:
          type: array
          items:
            type: string
            enum: [ok, parcial]
        serie_refs:
          type: array
          items:
            anyOf:
              - $ref: "#/components/schemas/ItemFilho"
              - type: "null"
        mapa_numeros:
          type: object
          additionalProperties:
            type: [number, "null"]
        mapa_refs:
          type: object
          additionalProperties:
            oneOf:
              - type: "null"
              - $ref: "#/components/schemas/ItemFilho"
        ref_anulavel:
          anyOf:
            - $ref: "#/components/schemas/ItemFilho"
            - type: "null"
"""
    spec = inspecionar_especificacao_openapi(yaml_anulaveis, nome_modulo="teste_anulaveis")

    codigo_py = gerar_codigo_python_openapi(spec)
    assert "serie_numeros: list[float | None]" in codigo_py
    assert "serie_inteiros: list[int | None]" in codigo_py
    assert 'serie_enums: list[Literal["ok", "parcial"]]' in codigo_py
    assert "serie_refs: list[ItemFilho | None]" in codigo_py
    assert "mapa_numeros: dict[str, float | None]" in codigo_py
    assert "mapa_refs: dict[str, ItemFilho | None]" in codigo_py
    assert "ref_anulavel: ItemFilho | None" in codigo_py
    assert "| None | None" not in codigo_py

    codigo_ts = gerar_codigo_ts_openapi(spec)
    assert "serie_numeros: (number | null)[];" in codigo_ts
    assert "serie_inteiros: (number | null)[];" in codigo_ts
    assert 'serie_enums: ("ok" | "parcial")[];' in codigo_ts
    assert "serie_refs: (ItemFilho | null)[];" in codigo_ts
    assert "mapa_numeros: Record<string, number | null>;" in codigo_ts
    assert "mapa_refs: Record<string, ItemFilho | null>;" in codigo_ts
    assert "ref_anulavel: ItemFilho | null;" in codigo_ts
    assert "| null | null" not in codigo_ts

    codigo_dart = gerar_codigo_dart_openapi(spec)
    assert "final List<double?> serieNumeros;" in codigo_dart
    assert "final List<int?> serieInteiros;" in codigo_dart
    assert "final List<ItemFilho?> serieRefs;" in codigo_dart
    assert "final Map<String, double?> mapaNumeros;" in codigo_dart
    assert "final Map<String, ItemFilho?> mapaRefs;" in codigo_dart
    assert "final ItemFilho? refAnulavel;" in codigo_dart
    assert "??" not in codigo_dart

    import shutil
    import subprocess

    binario_dart = shutil.which("dart")
    assert binario_dart is not None
    (tmp_path / "teste_anulaveis.dart").write_text(codigo_dart, encoding="utf-8")
    arq_main = tmp_path / "main_anulaveis.dart"
    arq_main.write_text(
        """
import 'teste_anulaveis.dart';

void main() {
  final env = EnvelopeAnulavel(
    serieNumeros: <double?>[22.5, null, 0.0],
    serieInteiros: <int?>[0, null, 61],
    serieEnums: <String>['ok', 'parcial'],
    serieRefs: <ItemFilho?>[const ItemFilho(id: 'a'), null],
    mapaNumeros: <String, double?>{'p1': 1.5, 'p2': null},
    mapaRefs: <String, ItemFilho?>{'p1': const ItemFilho(id: 'b'), 'p2': null},
    refAnulavel: null,
  );
  final mapa = env.toJson();
  final rec = EnvelopeAnulavel.fromJson(mapa);
  if (rec.serieNumeros[0] != 22.5 || rec.serieNumeros[1] != null) throw StateError('serieNumeros');
  if (rec.serieInteiros[0] != 0 || rec.serieInteiros[1] != null) throw StateError('serieInteiros');
  if (rec.serieRefs[0]?.id != 'a' || rec.serieRefs[1] != null) throw StateError('serieRefs');
  if (rec.mapaNumeros['p1'] != 1.5 || rec.mapaNumeros['p2'] != null) throw StateError('mapaNumeros');
  if (rec.mapaRefs['p1']?.id != 'b' || rec.mapaRefs['p2'] != null) throw StateError('mapaRefs');
  if (rec.refAnulavel != null) throw StateError('refAnulavel');
}
""",
        encoding="utf-8",
    )
    resultado = subprocess.run(
        [binario_dart, "run", str(arq_main)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert resultado.returncode == 0, f"Erro no Dart: {resultado.stderr}\n{resultado.stdout}"


def test_gerador_openapi_falha_fail_fast_em_composicao_anyof_oneof_nao_suportada() -> None:
    yaml_invalido = """
openapi: 3.1.0
info:
  title: Composicao Nao Suportada
  version: 1.0.0
paths: {}
components:
  schemas:
    Invalido:
      type: object
      properties:
        campo:
          anyOf:
            - type: string
            - type: integer
"""
    with pytest.raises(ErroEspecificacaoOpenApiInvalida, match=r"anyOf|oneOf"):
        inspecionar_especificacao_openapi(yaml_invalido, nome_modulo="invalido")


def test_contrato_clima_dinamico_define_rotas_binarias_e_schemas_datalake_r2() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "clima_dinamico.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="clima_dinamico")

    assert spec.url_servidor_padrao == "https://dinamico.arestaclimb.com"
    rotas = {(r.metodo, r.caminho) for r in spec.rotas}
    assert ("GET", "/v1/indice.binarypb") in rotas
    assert ("GET", "/v1/picos/{pico_id}/previsao.binarypb") not in rotas
    assert ("GET", "/v2/consenso/indice.json") in rotas
    assert ("GET", "/v2/consenso/shards/{shard_id}.binarypb") in rotas

    schemas = {s.nome: s for s in spec.schemas}
    assert {
        "CoordenadaPicoSnapshotR2",
        "SeriePrevisaoHistoricoR2",
        "RodadaPrevisaoPicoR2",
        "ArquivoDiarioPrevisoesR2",
        "ObservacaoCemadenPicoR2",
        "ObservacaoRadarPicoR2",
        "TickTempoRealObservacaoR2",
        "QuadroPardigObservacaoR2",
        "AlertaInmetHistoricoR2",
        "ArquivoDiarioObservacoesR2",
    }.issubset(schemas.keys())

    props_coord = {p.nome: p for p in schemas["CoordenadaPicoSnapshotR2"].propriedades}
    assert props_coord["altitude_m"].anulavel is True

    props_obs = {p.nome: p for p in schemas["ArquivoDiarioObservacoesR2"].propriedades}
    assert {"pardig_completo", "picos_coordenadas", "ticks_tempo_real", "quadros_pardig"}.issubset(
        props_obs.keys()
    )

    props_prev = {p.nome: p for p in schemas["ArquivoDiarioPrevisoesR2"].propriedades}
    assert {"versao_schema", "data_utc", "picos_coordenadas", "rodadas"}.issubset(props_prev.keys())


def test_contrato_clima_dinamico_pea_0035_expoe_campos_ensemble_e_completude_opcionais(
    tmp_path: Path,
) -> None:
    import shutil
    import subprocess

    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "clima_dinamico.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="clima_dinamico")

    schemas = {s.nome: s for s in spec.schemas}
    serie_schema = schemas["SeriePrevisaoHistoricoR2"]
    props_serie = {p.nome: p for p in serie_schema.propriedades}

    novos_campos_serie = {
        "temp_p10_c",
        "temp_p50_c",
        "temp_p90_c",
        "chuva_p10_mm",
        "chuva_p25_mm",
        "chuva_p50_mm",
        "chuva_p75_mm",
        "chuva_p90_mm",
        "chuva_imerg_mm",
        "chuva_imerg_p50_mm",
        "chuva_imerg_p90_mm",
        "vento_p90_kmh",
        "cobertura_nuvens_pct",
        "nuvens_baixas_pct",
        "radiacao_solar_direta_wm2",
        "pressao_nivel_mar_hpa",
    }
    assert novos_campos_serie.issubset(props_serie.keys())
    for nome_campo in novos_campos_serie:
        prop = props_serie[nome_campo]
        assert prop.obrigatoria is False, f"{nome_campo} deve ser opcional em versao_schema=1"
        assert prop.eh_lista is True
        assert prop.tipo.categoria == "lista"
        assert prop.tipo.subtipo is not None
        assert prop.tipo.subtipo.tipo_primitivo == "number"
        assert prop.tipo.subtipo.anulavel is True

    prev_schema = schemas["ArquivoDiarioPrevisoesR2"]
    props_prev = {p.nome: p for p in prev_schema.propriedades}
    assert "weathernext_completo" in props_prev
    assert props_prev["weathernext_completo"].tipo_base == "boolean"
    assert props_prev["weathernext_completo"].obrigatoria is False

    # Gera bindings frescos em tmp_path (sem depender de artefato pré-commitado)
    codigo_py = gerar_codigo_python_openapi(spec)
    assert "temp_p10_c: NotRequired[list[float | None]]" in codigo_py
    assert "chuva_imerg_p90_mm: NotRequired[list[float | None]]" in codigo_py
    assert "pressao_nivel_mar_hpa: NotRequired[list[float | None]]" in codigo_py
    assert "weathernext_completo: NotRequired[bool]" in codigo_py

    codigo_ts = gerar_codigo_ts_openapi(spec)
    assert "temp_p10_c?: (number | null)[];" in codigo_ts
    assert "chuva_imerg_p90_mm?: (number | null)[];" in codigo_ts
    assert "pressao_nivel_mar_hpa?: (number | null)[];" in codigo_ts
    assert "weathernext_completo?: boolean;" in codigo_ts

    codigo_dart = gerar_codigo_dart_openapi(spec)
    binario_dart = shutil.which("dart")
    assert binario_dart is not None
    (tmp_path / "clima_dinamico.dart").write_text(codigo_dart, encoding="utf-8")
    arq_main = tmp_path / "main_clima_dinamico.dart"
    arq_main.write_text(
        """
import 'clima_dinamico.dart';

void main() {
  final serieWn = SeriePrevisaoHistoricoR2.fromJson(<String, dynamic>{
    'fonte_id': 'weathernext_3',
    'nome_fonte': 'Google DeepMind WeatherNext 3 (0.1°)',
    'coletado_em': '2026-12-22T08:15:00Z',
    'rodada_modelo_utc': '2026-12-22T00:00:00Z',
    'inicio_utc': '2026-12-22T01:00:00Z',
    'passo_horas': 1,
    'horizonte_horas': 360,
    'resolucao_nativa_horas': 1,
    'temp_p10_c': <Object?>[18, null, 20.5],
    'chuva_p90_mm': <Object?>[0, 1.4, null],
    'chuva_imerg_mm': <Object?>[0.0, 0.8, null],
    'pressao_nivel_mar_hpa': <Object?>[1013, 1012.5, null],
  });
  final jsonWn = serieWn.toJson();
  if (serieWn.tempP10C?[0] != 18.0 || serieWn.tempP10C?[1] != null) {
    throw StateError('tempP10C invalido');
  }
  if (serieWn.pressaoNivelMarHpa?[0] != 1013.0 || serieWn.pressaoNivelMarHpa?[2] != null) {
    throw StateError('pressaoNivelMarHpa invalido');
  }
  if (jsonWn.containsKey('umidade_pct') || jsonWn.containsKey('vento_p90_kmh')) {
    throw StateError('campos omitidos nao podem vazar no toJson');
  }

  final arqSemFlag = ArquivoDiarioPrevisoesR2.fromJson(<String, dynamic>{
    'versao_schema': 1,
    'data_utc': '2026-12-21',
    'gerado_em': '2026-12-22T08:03:00Z',
    'picos_coordenadas': <Object?>[],
    'rodadas': <Object?>[],
  });
  if (arqSemFlag.weathernextCompleto != null ||
      arqSemFlag.toJson().containsKey('weathernext_completo')) {
    throw StateError('weathernext_completo deve permanecer ausente quando omitido');
  }

  final arqComFlag = ArquivoDiarioPrevisoesR2.fromJson(<String, dynamic>{
    'versao_schema': 1,
    'data_utc': '2026-12-22',
    'gerado_em': '2026-12-23T08:03:00Z',
    'weathernext_completo': true,
    'picos_coordenadas': <Object?>[],
    'rodadas': <Object?>[],
  });
  if (arqComFlag.weathernextCompleto != true ||
      arqComFlag.toJson()['weathernext_completo'] != true) {
    throw StateError('weathernext_completo=true invalido');
  }
}
""",
        encoding="utf-8",
    )
    resultado = subprocess.run(
        [binario_dart, "run", str(arq_main)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert resultado.returncode == 0, f"Erro no Dart: {resultado.stderr}\n{resultado.stdout}"


def test_contrato_perfil_pea_0036_remove_excluir_minha_conta_em_corte_limpo() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "perfil.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="perfil")

    assert spec.versao == "3.0.0"
    assert "excluir_minha_conta" not in conteudo
    assert "excluir_minha_conta" not in gerar_codigo_python_openapi(spec)


def test_contrato_perfil_pea_0036_define_rpcs_carencia_e_bloqueio_403_em_upsert() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "perfil.yaml").read_text(encoding="utf-8")
    dados_brutos = yaml.safe_load(conteudo)
    assert isinstance(dados_brutos, dict)

    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="perfil")
    rotas = {(r.metodo, r.caminho, r.operation_id) for r in spec.rotas}
    assert (
        "POST",
        "/rest/v1/rpc/agendar_exclusao_minha_conta",
        "agendar_exclusao_minha_conta",
    ) in rotas
    assert (
        "POST",
        "/rest/v1/rpc/cancelar_exclusao_minha_conta",
        "cancelar_exclusao_minha_conta",
    ) in rotas
    # Rotas administrativas `service_role` e de setup de teste não devem poluir `perfil.yaml`
    assert all(
        op_id
        not in {
            "criar_usuario_admin_auth",
            "obter_usuario_admin_auth",
            "obter_schema_openapi_postgrest",
            "purgar_conta_agendada",
            "processar_exclusoes_agendadas",
        }
        for _, _, op_id in rotas
    )
    assert "403" in dados_brutos["paths"]["/rest/v1/perfis"]["post"]["responses"]
    assert (
        "404"
        in dados_brutos["paths"]["/rest/v1/rpc/cancelar_exclusao_minha_conta"]["post"]["responses"]
    )

    props_perfil_yaml = dados_brutos["components"]["schemas"]["LinhaPerfilPublico"]["properties"]
    assert props_perfil_yaml["exclusao_agendada_em"].get("readOnly") is True
    assert props_perfil_yaml["exclusao_agendada_em"].get("format") == "date-time"
    assert (
        dados_brutos["components"]["schemas"]["RespostaAgendamentoExclusaoConta"]["properties"][
            "exclusao_agendada_em"
        ].get("format")
        == "date-time"
    )

    schemas = {s.nome: s for s in spec.schemas}
    props_perfil = {p.nome: p for p in schemas["LinhaPerfilPublico"].propriedades}
    assert props_perfil["exclusao_agendada_em"].obrigatoria is False
    assert props_perfil["exclusao_agendada_em"].anulavel is True
    assert props_perfil["idioma_preferido"].obrigatoria is False
    assert props_perfil["idioma_preferido"].anulavel is True


def test_contrato_perfil_admin_pea_0036_isola_rotas_service_role_e_saude() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "perfil_admin.yaml").read_text(encoding="utf-8")
    dados_brutos = yaml.safe_load(conteudo)
    assert isinstance(dados_brutos, dict)

    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="perfil_admin")
    rotas = {(r.metodo, r.caminho, r.operation_id) for r in spec.rotas}
    assert ("GET", "/auth/v1/admin/users/{user_id}", "obter_usuario_admin_auth") in rotas
    assert ("GET", "/rest/v1/", "obter_schema_openapi_postgrest") in rotas
    assert ("POST", "/rest/v1/rpc/purgar_conta_agendada", "purgar_conta_agendada") in rotas
    assert (
        "POST",
        "/functions/v1/processar-exclusoes-agendadas",
        "processar_exclusoes_agendadas",
    ) in rotas
    assert all(op_id != "criar_usuario_admin_auth" for _, _, op_id in rotas)

    assert (
        dados_brutos["components"]["schemas"]["ParametrosPurgarContaAgendada"]["properties"][
            "p_user_id"
        ].get("format")
        == "uuid"
    )

    respostas_proc = dados_brutos["paths"]["/functions/v1/processar-exclusoes-agendadas"]["post"][
        "responses"
    ]
    assert {"200", "401", "500", "503"}.issubset(respostas_proc.keys())

    schemas = {s.nome: s for s in spec.schemas}
    assert {
        "UsuarioAdminAuth",
        "ParametrosPurgarContaAgendada",
        "RequisicaoProcessarExclusoesAgendadas",
        "RespostaProcessarExclusoesAgendadas",
        "ErroProcessarExclusoesAgendadas",
    }.issubset(schemas.keys())

    props_resp_proc = {
        p.nome: p for p in schemas["RespostaProcessarExclusoesAgendadas"].propriedades
    }
    assert "saude_r2_ok" not in props_resp_proc
    assert {
        "modo",
        "verificado_em",
        "total_vencidas",
        "purgadas",
        "canceladas_antes_purga",
        "adiadas_erro_r2",
        "emails_enviados",
        "emails_com_falha",
    } == set(props_resp_proc.keys())
    assert props_resp_proc["modo"].valores_enum == ("execucao", "saude")


def test_contrato_perfil_pea_0036_dart_omite_exclusao_nula_e_preserva_preenchida(
    tmp_path: Path,
) -> None:
    import shutil
    import subprocess

    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "perfil.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="perfil")

    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Binário 'dart' obrigatório no PATH."
    (tmp_path / "perfil.dart").write_text(gerar_codigo_dart_openapi(spec), encoding="utf-8")
    arq_dart = tmp_path / "main_perfil_pea_0036.dart"
    arq_dart.write_text(
        """
import 'perfil.dart';

void main() {
  if (rotaAgendarExclusaoMinhaConta != '/rest/v1/rpc/agendar_exclusao_minha_conta') {
    throw StateError('rotaAgendarExclusaoMinhaConta invalida');
  }
  if (rotaCancelarExclusaoMinhaConta != '/rest/v1/rpc/cancelar_exclusao_minha_conta') {
    throw StateError('rotaCancelarExclusaoMinhaConta invalida');
  }
  final perfilAtivo = LinhaPerfilPublico.fromJson(<String, dynamic>{
    'autor_id_publico': 'hv7YWgTBQGyWOX',
    'autor_nome_publico': 'Tonico',
    'avatar_url': null,
    'clube_associacao': null,
  });
  if (perfilAtivo.exclusaoAgendadaEm != null || perfilAtivo.idiomaPreferido != null) {
    throw StateError('Campos ausentes no fromJson devem ser null');
  }
  final jsonAtivo = perfilAtivo.toJson();
  if (jsonAtivo.containsKey('exclusao_agendada_em')) {
    throw StateError('exclusao_agendada_em nulo deve ser omitido no toJson');
  }
  if (jsonAtivo.containsKey('idioma_preferido')) {
    throw StateError('idioma_preferido nulo deve ser omitido no toJson');
  }

  final perfilAgendado = LinhaPerfilPublico.fromJson(<String, dynamic>{
    'autor_id_publico': 'hv7YWgTBQGyWOX',
    'autor_nome_publico': 'Tonico',
    'avatar_url': null,
    'clube_associacao': null,
    'exclusao_agendada_em': '2026-12-31T00:00:00Z',
    'idioma_preferido': 'pt-BR',
  });
  final jsonAgendado = perfilAgendado.toJson();
  if (jsonAgendado['exclusao_agendada_em'] != '2026-12-31T00:00:00Z') {
    throw StateError('exclusao_agendada_em preenchido deve ser preservado');
  }
  if (jsonAgendado['idioma_preferido'] != 'pt-BR') {
    throw StateError('idioma_preferido preenchido deve ser preservado');
  }

  final respAgendamento = RespostaAgendamentoExclusaoConta.fromJson(<String, dynamic>{
    'exclusao_agendada_em': '2026-12-31T00:00:00Z',
  });
  if (respAgendamento.exclusaoAgendadaEm != '2026-12-31T00:00:00Z') {
    throw StateError('RespostaAgendamentoExclusaoConta invalida');
  }
}
""",
        encoding="utf-8",
    )
    res_dart = subprocess.run(
        [binario_dart, "run", str(arq_dart)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_dart.returncode == 0, f"Erro no Dart: {res_dart.stderr}\n{res_dart.stdout}"


def test_contrato_perfil_e_perfil_admin_pea_0036_typescript_verifica_tipos_no_deno_check(
    tmp_path: Path,
) -> None:
    import shutil
    import subprocess

    raiz_api = Path(__file__).resolve().parent.parent
    spec_perfil = inspecionar_especificacao_openapi(
        (raiz_api / "openapi" / "perfil.yaml").read_text(encoding="utf-8"),
        nome_modulo="perfil",
    )
    spec_admin = inspecionar_especificacao_openapi(
        (raiz_api / "openapi" / "perfil_admin.yaml").read_text(encoding="utf-8"),
        nome_modulo="perfil_admin",
    )

    binario_deno = shutil.which("deno")
    assert binario_deno is not None, "Binário 'deno' obrigatório no PATH."
    (tmp_path / "perfil.ts").write_text(gerar_codigo_ts_openapi(spec_perfil), encoding="utf-8")
    (tmp_path / "perfil_admin.ts").write_text(gerar_codigo_ts_openapi(spec_admin), encoding="utf-8")
    arq_ts = tmp_path / "main_perfil_pea_0036.ts"
    arq_ts.write_text(
        """
import {
  LinhaPerfilPublico,
  RespostaAgendamentoExclusaoConta,
  ROTA_AGENDAR_EXCLUSAO_MINHA_CONTA,
  ROTA_CANCELAR_EXCLUSAO_MINHA_CONTA,
} from "./perfil.ts";
import {
  ErroProcessarExclusoesAgendadas,
  ParametrosPurgarContaAgendada,
  RequisicaoProcessarExclusoesAgendadas,
  RespostaProcessarExclusoesAgendadas,
  ROTA_OBTER_SCHEMA_OPENAPI_POSTGREST,
  ROTA_OBTER_USUARIO_ADMIN_AUTH,
  ROTA_PROCESSAR_EXCLUSOES_AGENDADAS,
  ROTA_PURGAR_CONTA_AGENDADA,
  UsuarioAdminAuth,
} from "./perfil_admin.ts";

const perfil: LinhaPerfilPublico = {
  autor_id_publico: "hv7YWgTBQGyWOX",
  autor_nome_publico: "Tonico",
  avatar_url: null,
  clube_associacao: null,
  exclusao_agendada_em: null,
  idioma_preferido: "pt",
};
const ag: RespostaAgendamentoExclusaoConta = { exclusao_agendada_em: "2026-12-31T00:00:00Z" };
const usuarioAdmin: UsuarioAdminAuth = { id: "00000000-0000-0000-0000-000000000001", email: "a@b.c" };
const params: ParametrosPurgarContaAgendada = { p_user_id: usuarioAdmin.id };
const req: RequisicaoProcessarExclusoesAgendadas = { dry_run: true };
const resp: RespostaProcessarExclusoesAgendadas = {
  modo: "saude",
  verificado_em: "2026-12-24T04:15:00Z",
  total_vencidas: 0,
  purgadas: 0,
  canceladas_antes_purga: 0,
  adiadas_erro_r2: 0,
  emails_enviados: 0,
  emails_com_falha: 0,
};
const err: ErroProcessarExclusoesAgendadas = { erro: "DEPENDENCIA_INDISPONIVEL", mensagem: "R2 fora" };
if (
  ROTA_AGENDAR_EXCLUSAO_MINHA_CONTA !== "/rest/v1/rpc/agendar_exclusao_minha_conta" ||
  ROTA_CANCELAR_EXCLUSAO_MINHA_CONTA !== "/rest/v1/rpc/cancelar_exclusao_minha_conta" ||
  ROTA_OBTER_USUARIO_ADMIN_AUTH !== "/auth/v1/admin/users/{user_id}" ||
  ROTA_OBTER_SCHEMA_OPENAPI_POSTGREST !== "/rest/v1/" ||
  ROTA_PURGAR_CONTA_AGENDADA !== "/rest/v1/rpc/purgar_conta_agendada" ||
  ROTA_PROCESSAR_EXCLUSOES_AGENDADAS !== "/functions/v1/processar-exclusoes-agendadas" ||
  !perfil.autor_id_publico || !ag.exclusao_agendada_em || !params.p_user_id ||
  !req.dry_run || resp.modo !== "saude" || !err.erro
) {
  throw new Error("Contrato TS perfil/perfil_admin invalido");
}
""",
        encoding="utf-8",
    )
    res_deno = subprocess.run(
        [binario_deno, "run", "--check", str(arq_ts)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_deno.returncode == 0, f"Erro no Deno: {res_deno.stderr}\n{res_deno.stdout}"


def test_contrato_midia_perfil_pea_0036_bloqueia_403_sem_expor_rotas_admin() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "midia_perfil.yaml").read_text(encoding="utf-8")
    dados_brutos = yaml.safe_load(conteudo)
    assert isinstance(dados_brutos, dict)

    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="midia_perfil")
    assert spec.versao == "1.1.0"

    rotas = {(r.metodo, r.caminho, r.operation_id) for r in spec.rotas}
    assert all("/admin/" not in caminho for _, caminho, _ in rotas)
    assert all(
        op_id not in {"remover_midia_perfil_admin", "verificar_saude_admin_midia_perfil"}
        for _, _, op_id in rotas
    )
    assert "403" in dados_brutos["paths"]["/api/v1/perfil/midia/avatar.webp"]["put"]["responses"]
    assert "403" in dados_brutos["paths"]["/api/v1/perfil/midia"]["delete"]["responses"]

    schemas = {s.nome: s for s in spec.schemas}
    assert "RespostaSaudeAdminMidiaPerfil" not in schemas


def test_contrato_interacoes_comunidade_documenta_marcador_sistema_desvinculado() -> None:
    from .identidade_perfil import AUTOR_ID_SISTEMA_DESVINCULADO, AUTOR_NOME_SISTEMA_DESVINCULADO

    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "interacoes_comunidade.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="interacoes_comunidade")
    assert spec.nome_modulo == "interacoes_comunidade"
    assert AUTOR_ID_SISTEMA_DESVINCULADO in conteudo
    assert AUTOR_NOME_SISTEMA_DESVINCULADO in conteudo


def test_contrato_interacoes_comunidade_corte_limpo_pico_id_e_sem_status() -> None:
    import re

    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "interacoes_comunidade.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="interacoes_comunidade")
    conteudo_min = conteudo.lower()

    for termo_legado in (
        "fila_interacoes",
        "buffer transitório",
        "leitura pública",
        "pendente",
        "processado",
        "linhafilainteracaopostgrest",
    ):
        assert termo_legado not in conteudo_min

    rotas = {(r.metodo, r.operation_id, r.caminho) for r in spec.rotas}
    assert ("GET", "listar_interacoes_comunidade", "/rest/v1/interacoes_comunidade") in rotas
    assert ("POST", "inserir_interacao_comunidade", "/rest/v1/interacoes_comunidade") in rotas
    assert ("PATCH", "atualizar_interacao_comunidade", "/rest/v1/interacoes_comunidade") in rotas
    assert ("DELETE", "excluir_interacao_comunidade", "/rest/v1/interacoes_comunidade") in rotas

    doc_bruto = yaml.safe_load(conteudo)
    linha_schema = doc_bruto["components"]["schemas"]["LinhaInteracaoComunidadePostgrest"]
    assert "pico_id" in linha_schema["required"]
    assert "status" not in linha_schema["properties"]
    padrao_pico = re.compile(linha_schema["properties"]["pico_id"]["pattern"])
    assert padrao_pico.match("br_mg_serra_do_cipo")
    assert padrao_pico.match("serra_smoke_ci")
    assert not padrao_pico.match("../etc/passwd")
    assert not padrao_pico.match("")
    assert "AtualizacaoComentarioComunidadePostgrest" in doc_bruto["components"]["schemas"]
    assert "AtualizacaoAlertaComunidadePostgrest" in doc_bruto["components"]["schemas"]


def test_contrato_clima_renomeia_orquestrador_para_atualizar_dados_dinamicos() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "clima.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="clima")

    assert "sincronizar-clima-picos" not in conteudo
    assert "sincronizar_clima_picos" not in conteudo
    assert "RespostaSincronizarClimaPicos" not in conteudo

    rotas = {(r.metodo, r.operation_id, r.caminho) for r in spec.rotas}
    assert ("POST", "atualizar_dados_dinamicos", "/functions/v1/atualizar-dados-dinamicos") in rotas

    doc_bruto = yaml.safe_load(conteudo)
    resp_schema = doc_bruto["components"]["schemas"]["RespostaAtualizarDadosDinamicos"]
    assert resp_schema["required"] == ["sucesso"]
    for metrica in (
        "comunidade_picos_processados",
        "comunidade_picos_publicados",
        "comunidade_picos_removidos",
        "comunidade_picos_sem_mudanca",
        "comunidade_falhas",
        "licenca_dinamico_publicada",
    ):
        assert metrica in resp_schema["properties"]


def test_contrato_clima_dinamico_expoe_comunidade_yaml_e_licenca_bipartida() -> None:
    import re

    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "clima_dinamico.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="clima_dinamico")

    rotas = {(r.metodo, r.operation_id, r.caminho) for r in spec.rotas}
    assert ("GET", "obter_comunidade_pico", "/v1/picos/{pico_id}/comunidade.binarypb") in rotas
    assert ("GET", "obter_comunidade_pico_yaml", "/v1/picos/{pico_id}/comunidade.yaml") in rotas
    assert ("GET", "obter_licenca_dinamico", "/LICENCA.txt") in rotas

    doc_bruto = yaml.safe_load(conteudo)
    assert "/v1/picos/{pico_id}/previsao.binarypb" not in doc_bruto["paths"]
    for rota in (
        "/v1/picos/{pico_id}/comunidade.binarypb",
        "/v1/picos/{pico_id}/comunidade.yaml",
    ):
        param_pico = next(
            p for p in doc_bruto["paths"][rota]["get"]["parameters"] if p["name"] == "pico_id"
        )
        padrao = re.compile(param_pico["schema"]["pattern"])
        assert padrao.match("br_mg_serra_do_cipo")
        assert not padrao.match("../fora")

    descricao = doc_bruto["info"]["description"]
    assert "ODbL 1.0" in descricao
    assert "LICENCA.txt" in descricao
    assert "fontes meteorológicas" in descricao.lower()
    assert "previsao.*" not in descricao
    for fonte in (
        "ECMWF",
        "NOAA/NCEP",
        "DWD",
        "UKMO",
        "MET Norway",
        "WeatherNext 3",
        "PARDIG",
        "MERGE",
        "IMERG",
        "GOES-19 GLM",
        "CEMADEN",
        "INMET",
        "RainViewer",
        "FIRMS",
    ):
        assert fonte in descricao, f"Fonte ausente na delimitação de licença: {fonte}"


def test_contrato_clima_dinamico_pea_0040_define_todos_os_schemas_v2_e_preserva_v1() -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "clima_dinamico.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="clima_dinamico")
    doc_bruto = yaml.safe_load(conteudo)
    assert isinstance(doc_bruto, dict)

    assert spec.versao == "3.0.0"
    assert "PEA-0040" in spec.titulo
    assert "PMA-0068" in spec.titulo
    assert "v2/calibracao/previsoes/" in doc_bruto["info"]["description"]

    # Rotas públicas (corte limpo de previsao.binarypb + rotas de consenso ONNX v2)
    rotas = {(r.metodo, r.caminho) for r in spec.rotas}
    assert rotas == {
        ("GET", "/LICENCA.txt"),
        ("GET", "/v1/indice.binarypb"),
        ("GET", "/v1/sem_wn3/indice.binarypb"),
        ("GET", "/v1/picos/{pico_id}/comunidade.binarypb"),
        ("GET", "/v1/picos/{pico_id}/comunidade.yaml"),
        ("GET", "/v2/consenso/indice.json"),
        ("GET", "/v2/consenso/sem_wn3/indice.json"),
        ("GET", "/v2/consenso/shards/{shard_id}.binarypb"),
        ("GET", "/v2/consenso/sem_wn3/shards/{shard_id}.binarypb"),
        ("GET", "/v2/consenso/shards/{shard_id}.json"),
        ("GET", "/v2/consenso/sem_wn3/shards/{shard_id}.json"),
        ("GET", "/v2/meta/estado_consenso.binarypb"),
        ("GET", "/v2/meta/estado_consenso_sem_wn3.binarypb"),
    }

    schemas_brutos = doc_bruto["components"]["schemas"]
    schemas = {s.nome: {p.nome: p for p in s.propriedades} for s in spec.schemas}

    novos_schemas_v2 = {
        "SerieCelulaPrevisaoR2",
        "MicroArquivoPrevisaoR2",
        "SnapshotCemadenNacionalR2",
        "FocoIncendioCompactoR2",
        "ResumoBolhasIncendioR2",
        "MicroArquivoTempoRealR2",
        "MicroArquivoRadarCalibracaoR2",
        "EstacaoCadastroCemadenR2",
        "SnapshotCadastroCemadenR2",
        "MicroArquivoPardigR2",
        "MicroArquivoAvisosInmetR2",
        "PontoCatalogoDiaR2",
        "CatalogoPontosDiaR2",
        "EntradaTarArquivoFrio",
        "PacoteTarArquivoFrio",
        "IndiceTarArquivoFrio",
        "EstadoSincronizacaoInmetAnoR2",
        "EstadoArquivamentoFrioR2",
    }
    assert novos_schemas_v2.issubset(schemas.keys())

    # Todos os documentos v2 raiz declaram versao_schema com const: 2
    for nome_doc_v2 in (
        "MicroArquivoPrevisaoR2",
        "MicroArquivoTempoRealR2",
        "MicroArquivoRadarCalibracaoR2",
        "SnapshotCadastroCemadenR2",
        "MicroArquivoPardigR2",
        "MicroArquivoAvisosInmetR2",
        "CatalogoPontosDiaR2",
        "IndiceTarArquivoFrio",
        "EstadoArquivamentoFrioR2",
    ):
        prop_versao_bruta = schemas_brutos[nome_doc_v2]["properties"]["versao_schema"]
        assert prop_versao_bruta["type"] == "integer"
        assert prop_versao_bruta["const"] == 2
        assert schemas[nome_doc_v2]["versao_schema"].obrigatoria is True

    # SerieCelulaPrevisaoR2 herda todos os campos de SeriePrevisaoHistoricoR2 + metadados de célula
    campos_v1_serie = set(schemas["SeriePrevisaoHistoricoR2"].keys())
    campos_v2_serie = set(schemas["SerieCelulaPrevisaoR2"].keys())
    assert campos_v1_serie.issubset(campos_v2_serie)
    assert {"latitude_celula", "longitude_celula", "altitude_modelo_m"}.issubset(campos_v2_serie)
    assert schemas["SerieCelulaPrevisaoR2"]["altitude_modelo_m"].obrigatoria is True
    assert schemas["SerieCelulaPrevisaoR2"]["altitude_modelo_m"].anulavel is True

    # MicroArquivoPrevisaoR2 restringe fonte_id aos 8 modelos de previsão e escopo publico/calibracao
    prev_v2 = schemas["MicroArquivoPrevisaoR2"]
    assert set(prev_v2["fonte_id"].valores_enum) == {
        "open_meteo_ecmwf_ifs",
        "open_meteo_ecmwf_aifs",
        "open_meteo_gfs",
        "open_meteo_icon",
        "open_meteo_ukmo",
        "open_meteo_gem",
        "met_norway",
        "weathernext_3",
    }
    assert prev_v2["escopo"].valores_enum == ("publico", "calibracao")
    assert prev_v2["migrado_de_v1"].obrigatoria is False
    assert prev_v2["previsoes_por_celula"].tipo.categoria == "mapa"
    assert prev_v2["previsoes_por_celula"].tipo.subtipo is not None
    assert prev_v2["previsoes_por_celula"].tipo.subtipo.ref_schema == "SerieCelulaPrevisaoR2"

    # SnapshotCemadenNacionalR2 colunar completo (12 vetores + ufs_falhas)
    cemaden_nac = schemas["SnapshotCemadenNacionalR2"]
    assert set(cemaden_nac.keys()) == {
        "idestacao",
        "mm_10m",
        "acc_1h",
        "acc_3h",
        "acc_6h",
        "acc_12h",
        "acc_24h",
        "acc_48h",
        "acc_72h",
        "acc_96h",
        "idade_min",
        "leitura_em",
        "ufs_falhas",
    }
    assert all(p.obrigatoria for p in cemaden_nac.values())
    assert cemaden_nac["mm_10m"].tipo.subtipo is not None
    assert cemaden_nac["mm_10m"].tipo.subtipo.anulavel is True
    assert cemaden_nac["leitura_em"].tipo.subtipo is not None
    assert cemaden_nac["leitura_em"].tipo.subtipo.anulavel is True

    # MicroArquivoTempoRealR2 exige bolhas_incendio_resumo anulável (proibição de falso zero)
    tr = schemas["MicroArquivoTempoRealR2"]
    assert tr["bolhas_incendio_resumo"].obrigatoria is True
    assert tr["bolhas_incendio_resumo"].anulavel is True
    assert tr["bolhas_incendio_resumo"].ref_schema == "ResumoBolhasIncendioR2"

    # ResumoBolhasIncendioR2 suporta rastreabilidade opcional de fonte e instante
    resumo_inc = schemas["ResumoBolhasIncendioR2"]
    assert resumo_inc["fonte_satelite"].obrigatoria is False
    assert resumo_inc["fonte_satelite"].anulavel is True
    assert resumo_inc["coletado_em"].obrigatoria is False

    # EstacaoCadastroCemadenR2 aceita codestacao/cidade/idtipoestacao/tipoestacao nulos
    est_cad = schemas["EstacaoCadastroCemadenR2"]
    for campo_nulo in ("codestacao", "cidade", "idtipoestacao", "tipoestacao"):
        assert est_cad[campo_nulo].obrigatoria is True
        assert est_cad[campo_nulo].anulavel is True

    # PontoCatalogoDiaR2 traz escopo_por_fonte opcional mapeando para publico | calibracao
    ponto_cat = schemas["PontoCatalogoDiaR2"]
    assert ponto_cat["tipo"].valores_enum == (
        "pico_publico",
        "estacao_cemaden",
        "estacao_inmet",
        "residencia_camera",
    )
    assert ponto_cat["escopo_por_fonte"].obrigatoria is False
    assert ponto_cat["escopo_por_fonte"].tipo.categoria == "mapa"
    assert ponto_cat["escopo_por_fonte"].tipo.subtipo is not None
    assert ponto_cat["escopo_por_fonte"].tipo.subtipo.valores_enum == ("publico", "calibracao")

    # IndiceTarArquivoFrio tipado com PacoteTarArquivoFrio e EntradaTarArquivoFrio
    ind_frio = schemas["IndiceTarArquivoFrio"]
    assert ind_frio["pacotes"].tipo.categoria == "mapa"
    assert ind_frio["pacotes"].tipo.subtipo is not None
    assert ind_frio["pacotes"].tipo.subtipo.ref_schema == "PacoteTarArquivoFrio"
    pacote_frio = schemas["PacoteTarArquivoFrio"]
    assert set(pacote_frio.keys()) == {
        "drive_file_id",
        "nome_arquivo",
        "tamanho_bytes",
        "sha256",
        "entradas",
    }
    entrada_frio = schemas["EntradaTarArquivoFrio"]
    assert set(entrada_frio.keys()) == {"caminho", "offset_dados", "tamanho_bytes"}


def test_contrato_clima_dinamico_pea_0040_roundtrip_python_typescript_e_dart(
    tmp_path: Path,
) -> None:
    import shutil
    import subprocess

    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "clima_dinamico.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="clima_dinamico")

    # 1. Python: sintaxe executável e anotações esperadas
    codigo_py = gerar_codigo_python_openapi(spec)
    assert "class MicroArquivoPrevisaoR2(TypedDict):" in codigo_py
    assert "class IndiceTarArquivoFrio(TypedDict):" in codigo_py
    assert "bolhas_incendio_resumo: ResumoBolhasIncendioR2 | None" in codigo_py
    assert 'escopo_por_fonte: NotRequired[dict[str, Literal["publico", "calibracao"]]]' in codigo_py
    escopo_py: dict[str, object] = {}
    exec(codigo_py, escopo_py)
    assert "MicroArquivoTempoRealR2" in escopo_py
    assert "EstadoArquivamentoFrioR2" in escopo_py

    # 2. TypeScript: typecheck real no Deno exercitando todos os contratos v2
    binario_deno = shutil.which("deno")
    assert binario_deno is not None, "Binário 'deno' obrigatório no PATH."
    (tmp_path / "clima_dinamico.ts").write_text(gerar_codigo_ts_openapi(spec), encoding="utf-8")
    arq_ts = tmp_path / "verificar_pea_0040.ts"
    arq_ts.write_text(
        """
import {
  CatalogoPontosDiaR2,
  EstadoArquivamentoFrioR2,
  IndiceTarArquivoFrio,
  MicroArquivoAvisosInmetR2,
  MicroArquivoPardigR2,
  MicroArquivoPrevisaoR2,
  MicroArquivoRadarCalibracaoR2,
  MicroArquivoTempoRealR2,
  SnapshotCadastroCemadenR2,
} from "./clima_dinamico.ts";

const previsao: MicroArquivoPrevisaoR2 = {
  versao_schema: 2,
  data_utc: "2026-12-25",
  coletado_em: "2026-12-25T06:03:00Z",
  fonte_id: "open_meteo_ecmwf_ifs",
  grade_graus: 0.09,
  escopo: "publico",
  previsoes_por_celula: {
    "g0.09:-20.340,-43.560": {
      fonte_id: "open_meteo_ecmwf_ifs",
      nome_fonte: "ECMWF IFS 9 km",
      coletado_em: "2026-12-25T06:03:00Z",
      rodada_modelo_utc: "2026-12-25T00:00:00Z",
      inicio_utc: "2026-12-25T01:00:00Z",
      passo_horas: 1,
      horizonte_horas: 360,
      resolucao_nativa_horas: 3,
      latitude_celula: -20.34,
      longitude_celula: -43.56,
      altitude_modelo_m: 1180.5,
      temp_c: [21.4, null],
      chuva_mm: [0.0, 1.2],
    },
  },
};

const tempoRealMigrado: MicroArquivoTempoRealR2 = {
  versao_schema: 2,
  data_utc: "2026-12-20",
  coletado_em: "2026-12-20T14:10:00Z",
  migrado_de_v1: true,
  cemaden_nacional: {
    idestacao: [9410],
    mm_10m: [0.2],
    acc_1h: [1.4],
    acc_3h: [null],
    acc_6h: [null],
    acc_12h: [null],
    acc_24h: [8.6],
    acc_48h: [null],
    acc_72h: [null],
    acc_96h: [null],
    idade_min: [6.0],
    leitura_em: ["2026-12-20T14:04:00Z"],
    ufs_falhas: [],
  },
  radar_por_pico: {
    br_mg_serra_do_cipo: { coberto: true, baixa_altitude: false, taxa_mm_h: 1.5 },
  },
  bolhas_incendio_resumo: null,
};

const tempoRealComFocos: MicroArquivoTempoRealR2 = {
  ...tempoRealMigrado,
  migrado_de_v1: undefined,
  bolhas_incendio_resumo: {
    total_focos: 1,
    fonte_satelite: "NASA_FIRMS_VIIRS_375M",
    coletado_em: "2026-12-25T06:00:00Z",
    focos: [{ lat: -19.5, lon: -43.6, frp_mw: 12.4, confianca: "nominal" }],
  },
};

const radarCal: MicroArquivoRadarCalibracaoR2 = {
  versao_schema: 2,
  data_utc: "2026-12-25",
  coletado_em: "2026-12-25T06:10:00Z",
  radar_por_ponto: {
    cal_mg_sete_lagoas_g2: { coberto: true, baixa_altitude: false, taxa_mm_h: 0.0 },
  },
};

const cadastroCemaden: SnapshotCadastroCemadenR2 = {
  versao_schema: 2,
  data_utc: "2026-12-25",
  coletado_em: "2026-12-25T06:03:00Z",
  total_estacoes: 1,
  estacoes: [
    {
      idestacao: 19562,
      codestacao: null,
      nomeestacao: "G2-316720202A",
      uf: "MG",
      cidade: null,
      latitude: -19.45,
      longitude: -44.24,
      idtipoestacao: 1,
      tipoestacao: "Pluviometrica",
      status: 0,
    },
  ],
};

const pardig: MicroArquivoPardigR2 = {
  versao_schema: 2,
  data_utc: "2026-12-25",
  quadro_utc: "2026-12-25T05:45:00Z",
  coletado_em: "2026-12-25T06:03:00Z",
  escopo: "calibracao",
  precipitacao_mm_por_ponto: { cal_mg_sete_lagoas_g2: 0.4, cal_mg_bh_jaragua_inmet: null },
};

const avisos: MicroArquivoAvisosInmetR2 = {
  versao_schema: 2,
  data_utc: "2026-12-25",
  coletado_em: "2026-12-25T06:03:00Z",
  hash_avisos: "abc123",
  alertas: [],
};

const catalogoCal: CatalogoPontosDiaR2 = {
  versao_schema: 2,
  data_utc: "2026-12-25",
  gerado_em: "2026-12-25T06:03:00Z",
  escopo: "calibracao",
  pontos: [
    {
      id: "cal_mg_sete_lagoas_g2",
      tipo: "estacao_cemaden",
      rotulo: "Sete Lagoas G2",
      uf: "MG",
      latitude: -19.45,
      longitude: -44.24,
      altitude_m: 760.0,
      estacao_cemaden_id: 19562,
      estacao_inmet_codigo: "A569",
      celulas_por_fonte: { open_meteo_ecmwf_ifs: "g0.09:-19.440,-44.280" },
      escopo_por_fonte: {
        open_meteo_ecmwf_ifs: "calibracao",
        open_meteo_ecmwf_aifs: "publico",
      },
    },
  ],
};

const indiceFrio: IndiceTarArquivoFrio = {
  versao_schema: 2,
  data_utc: "2026-12-01",
  gerado_em: "2026-12-16T06:00:00Z",
  pacotes: {
    previsoes: {
      drive_file_id: "1AbCdEf",
      nome_arquivo: "previsoes_2026-12-01.tar",
      tamanho_bytes: 1048576,
      sha256: "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
      entradas: [
        {
          caminho: "previsoes/open_meteo_ecmwf_ifs_20261201T000000Z.json.gz",
          offset_dados: 512,
          tamanho_bytes: 14200,
        },
      ],
    },
  },
};

const estadoFrio: EstadoArquivamentoFrioR2 = {
  versao_schema: 2,
  atualizado_em: "2026-12-25T07:00:00Z",
  ultima_data_arquivada_drive_utc: "2026-12-10",
  datas_arquivadas_drive: ["2026-12-09", "2026-12-10"],
  inmet_por_ano: {
    "2026": {
      ano: 2026,
      last_modified: "Mon, 01 Dec 2026 10:00:00 GMT",
      content_length: 94371840,
      etag: "\\"abc\\"",
      sha256: "deadbeef",
      drive_file_id: "1InmetZip",
      nome_arquivo: "inmet_2026_20261201.zip",
      sincronizado_em: "2026-12-02T07:00:05Z",
    },
  },
};

if (
  previsao.versao_schema !== 2 ||
  tempoRealMigrado.bolhas_incendio_resumo !== null ||
  tempoRealComFocos.bolhas_incendio_resumo?.total_focos !== 1 ||
  radarCal.versao_schema !== 2 ||
  cadastroCemaden.estacoes[0].codestacao !== null ||
  pardig.escopo !== "calibracao" ||
  avisos.hash_avisos !== "abc123" ||
  catalogoCal.pontos[0].escopo_por_fonte?.open_meteo_ecmwf_aifs !== "publico" ||
  indiceFrio.pacotes.previsoes.entradas[0].offset_dados !== 512 ||
  estadoFrio.inmet_por_ano["2026"].ano !== 2026
) {
  throw new Error("Contratos v2 TS invalidos");
}
""",
        encoding="utf-8",
    )
    res_deno = subprocess.run(
        [binario_deno, "run", "--check", str(arq_ts)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_deno.returncode == 0, f"Erro no Deno: {res_deno.stderr}\n{res_deno.stdout}"

    # 3. Dart: round-trip real fromJson/toJson na VM Dart
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Binário 'dart' obrigatório no PATH."
    (tmp_path / "clima_dinamico.dart").write_text(gerar_codigo_dart_openapi(spec), encoding="utf-8")
    arq_dart = tmp_path / "verificar_pea_0040.dart"
    arq_dart.write_text(
        """
import 'clima_dinamico.dart';

void main() {
  // MicroArquivoTempoRealR2 com bolhas_incendio_resumo nulo (migracao v1 -> v2 / sem coleta)
  final trNulo = MicroArquivoTempoRealR2.fromJson(<String, dynamic>{
    'versao_schema': 2,
    'data_utc': '2026-12-20',
    'coletado_em': '2026-12-20T14:10:00Z',
    'migrado_de_v1': true,
    'cemaden_nacional': <String, dynamic>{
      'idestacao': <Object?>[9410],
      'mm_10m': <Object?>[0.2],
      'acc_1h': <Object?>[null],
      'acc_3h': <Object?>[null],
      'acc_6h': <Object?>[null],
      'acc_12h': <Object?>[null],
      'acc_24h': <Object?>[12],
      'acc_48h': <Object?>[null],
      'acc_72h': <Object?>[null],
      'acc_96h': <Object?>[null],
      'idade_min': <Object?>[5],
      'leitura_em': <Object?>['2026-12-20T14:05:00Z'],
      'ufs_falhas': <Object?>['RR'],
    },
    'radar_por_pico': <String, dynamic>{},
    'bolhas_incendio_resumo': null,
  });
  final jsonTrNulo = trNulo.toJson();
  if (!jsonTrNulo.containsKey('bolhas_incendio_resumo') ||
      jsonTrNulo['bolhas_incendio_resumo'] != null) {
    throw StateError('bolhas_incendio_resumo obrigatorio anulavel deve emitir null explicito');
  }
  if (trNulo.cemadenNacional.acc24h[0] != 12.0 || trNulo.cemadenNacional.acc1h[0] != null) {
    throw StateError('cemadenNacional colunar invalido');
  }

  // MicroArquivoPrevisaoR2 sem migrado_de_v1 (opcional omitido) e altitude_modelo_m nulo
  final prev = MicroArquivoPrevisaoR2.fromJson(<String, dynamic>{
    'versao_schema': 2,
    'data_utc': '2026-12-25',
    'coletado_em': '2026-12-25T06:03:00Z',
    'fonte_id': 'open_meteo_ecmwf_ifs',
    'grade_graus': 0.09,
    'escopo': 'publico',
    'previsoes_por_celula': <String, dynamic>{
      'g0.09:-20.340,-43.560': <String, dynamic>{
        'fonte_id': 'open_meteo_ecmwf_ifs',
        'nome_fonte': 'ECMWF IFS 9 km',
        'coletado_em': '2026-12-25T06:03:00Z',
        'rodada_modelo_utc': '2026-12-25T00:00:00Z',
        'inicio_utc': '2026-12-25T01:00:00Z',
        'passo_horas': 1,
        'horizonte_horas': 360,
        'resolucao_nativa_horas': 3,
        'latitude_celula': -20.34,
        'longitude_celula': -43.56,
        'altitude_modelo_m': null,
      },
    },
  });
  final jsonPrev = prev.toJson();
  if (jsonPrev.containsKey('migrado_de_v1')) {
    throw StateError('migrado_de_v1 opcional nulo deve ser omitido');
  }

  // CatalogoPontosDiaR2 com escopo_por_fonte e IndiceTarArquivoFrio
  final cat = CatalogoPontosDiaR2.fromJson(<String, dynamic>{
    'versao_schema': 2,
    'data_utc': '2026-12-25',
    'gerado_em': '2026-12-25T06:03:00Z',
    'escopo': 'calibracao',
    'pontos': <Object?>[
      <String, dynamic>{
        'id': 'cal_mg_sete_lagoas_g2',
        'tipo': 'estacao_cemaden',
        'latitude': -19.45,
        'longitude': -44.24,
        'altitude_m': null,
        'celulas_por_fonte': <String, dynamic>{'open_meteo_ecmwf_ifs': 'g0.09:-19.440,-44.280'},
        'escopo_por_fonte': <String, dynamic>{'open_meteo_ecmwf_ifs': 'calibracao'},
      },
    ],
  });
  if (cat.pontos[0].escopoPorFonte?['open_meteo_ecmwf_ifs'] != 'calibracao') {
    throw StateError('escopoPorFonte invalido');
  }

  final ind = IndiceTarArquivoFrio.fromJson(<String, dynamic>{
    'versao_schema': 2,
    'data_utc': '2026-12-01',
    'gerado_em': '2026-12-16T06:00:00Z',
    'pacotes': <String, dynamic>{
      'previsoes': <String, dynamic>{
        'drive_file_id': '1AbCdEf',
        'nome_arquivo': 'previsoes_2026-12-01.tar',
        'tamanho_bytes': 1024,
        'sha256': 'abcd',
        'entradas': <Object?>[
          <String, dynamic>{
            'caminho': 'previsoes/open_meteo_ecmwf_ifs_20261201T000000Z.json.gz',
            'offset_dados': 512,
            'tamanho_bytes': 256,
          },
        ],
      },
    },
  });
  final indRec = IndiceTarArquivoFrio.fromJson(ind.toJson());
  if (indRec.pacotes['previsoes']?.entradas[0].offsetDados != 512) {
    throw StateError('IndiceTarArquivoFrio round-trip falhou');
  }

  final est = EstadoArquivamentoFrioR2.fromJson(<String, dynamic>{
    'versao_schema': 2,
    'atualizado_em': '2026-12-25T07:00:00Z',
    'ultima_data_arquivada_drive_utc': null,
    'inmet_por_ano': <String, dynamic>{},
  });
  if (est.ultimaDataArquivadaDriveUtc != null) {
    throw StateError('ultimaDataArquivadaDriveUtc deveria ser null');
  }
}
""",
        encoding="utf-8",
    )
    res_dart = subprocess.run(
        [binario_dart, "run", str(arq_dart)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_dart.returncode == 0, f"Erro no Dart: {res_dart.stderr}\n{res_dart.stdout}"


def _carregar_contrato_painel() -> tuple[EspecificacaoOpenApi, dict[str, Any]]:
    raiz_api = Path(__file__).resolve().parent.parent
    conteudo = (raiz_api / "openapi" / "painel.yaml").read_text(encoding="utf-8")
    spec = inspecionar_especificacao_openapi(conteudo, nome_modulo="painel")
    return spec, yaml.safe_load(conteudo)


def test_contrato_painel_expoe_rotas_schemas_query_params_e_enums_canonicos_pea_0044() -> None:
    spec, doc_bruto = _carregar_contrato_painel()

    assert spec.url_servidor_padrao == "https://painel.arestaclimb.com"

    rotas = {(r.metodo, r.operation_id, r.caminho) for r in spec.rotas}
    assert rotas == {
        ("GET", "obter_robots_txt_painel", "/robots.txt"),
        ("GET", "obter_saude_painel_api", "/health"),
        ("GET", "obter_sessao_painel", "/api/v1/painel/sessao"),
        ("GET", "listar_contas_painel", "/api/v1/painel/admin/contas"),
        ("PUT", "salvar_conta_painel", "/api/v1/painel/admin/contas"),
        ("DELETE", "revogar_conta_painel", "/api/v1/painel/admin/contas/{conta_id}"),
        ("GET", "obter_saude_backends", "/api/v1/painel/saude/backends"),
        ("GET", "obter_erros_sentry", "/api/v1/painel/erros/sentry"),
        ("GET", "obter_analytics_panorama", "/api/v1/painel/analytics/panorama"),
        ("GET", "obter_analytics_croqui", "/api/v1/painel/analytics/croquis/{croqui_id}"),
        ("GET", "listar_feedbacks_croqui", "/api/v1/painel/croquis/{croqui_id}/feedbacks"),
        ("GET", "obter_saude_clima_painel", "/api/v1/painel/clima/saude"),
        ("GET", "listar_epochs_clima", "/api/v1/painel/clima/epochs"),
        ("GET", "obter_conteudo_epoch_clima", "/api/v1/painel/clima/epochs/conteudo"),
        ("GET", "listar_dados_abertos", "/api/v1/painel/dados-abertos/listar"),
        ("GET", "obter_objeto_dados_abertos", "/api/v1/painel/dados-abertos/objeto"),
        ("POST", "ingerir_metricas_vm_gcp", "/api/v1/painel/ingestao/vm-gcp"),
        ("POST", "ingerir_saude_clima", "/api/v1/painel/ingestao/saude-clima"),
    }

    conteudo_epoch_200 = doc_bruto["paths"]["/api/v1/painel/clima/epochs/conteudo"]["get"][
        "responses"
    ]["200"]["content"]
    assert "application/json" in conteudo_epoch_200
    assert "application/gzip" in conteudo_epoch_200
    assert (
        conteudo_epoch_200["application/json"]["schema"]["$ref"]
        == "#/components/schemas/RespostaEpochAtualClima"
    )
    assert conteudo_epoch_200["application/gzip"]["schema"]["format"] == "binary"

    schemas = {s.nome: {p.nome: p for p in s.propriedades} for s in spec.schemas}
    schemas_brutos = doc_bruto["components"]["schemas"]

    # Todos os 6 schemas dedicados de query parameters devem estar presentes
    for schema_query in (
        "ParametrosConsultaPeriodoPainel",
        "ParametrosConsultaErrosSentry",
        "ParametrosConsultaAnalyticsPainel",
        "ParametrosConteudoEpochClima",
        "ParametrosListarDadosAbertos",
        "ParametrosObjetoDadosAbertos",
    ):
        assert schema_query in schemas
        assert len(schemas[schema_query]) >= 1

    # Enums de status climático devem incluir "falha" (paridade com saude_fontes.ts)
    estados_clima_esperados = ("ok", "parcial", "falha", "indisponivel")
    assert schemas["EstadoFonteClimaLog"]["status"].valores_enum == estados_clima_esperados
    assert schemas["ResumoSaudeFonteClima"]["status_atual"].valores_enum == estados_clima_esperados

    # Enums anuláveis devem incluir null explicitamente no YAML (JSON Schema 2020-12 / OpenAPI 3.1)
    enums_anulaveis = (
        ("RespostaSessaoPainel", "papel"),
        ("ItemArquivoEpochClima", "pacote_cold"),
        ("ParametrosConsultaErrosSentry", "ambiente"),
        ("ParametrosConteudoEpochClima", "pacote"),
        ("ParametrosConteudoEpochClima", "escopo_primario"),
    )
    for nome_schema, nome_campo in enums_anulaveis:
        prop_bruta = schemas_brutos[nome_schema]["properties"][nome_campo]
        assert "null" in prop_bruta["type"]
        assert None in prop_bruta["enum"]
        assert schemas[nome_schema][nome_campo].anulavel is True

    # Paridade com auditar_saude_infra_clima e sondas sem status HTTP sintético
    assert schemas["ResultadoSondaAlvo"]["status"].anulavel is True
    assert schemas["FalhaHttpBancoSupabase"]["status_code"].anulavel is True
    assert "FalhaCronBancoSupabase" in schemas
    assert {"runid", "jobid", "jobname", "status", "return_message", "start_time"}.issubset(
        schemas["FalhaCronBancoSupabase"].keys()
    )
    assert schemas["EstadoBancoSupabase"]["maior_runid_cron"].anulavel is True
    assert schemas["EstadoBancoSupabase"]["falhas_cron"].ref_schema == "FalhaCronBancoSupabase"
    assert schemas["RespostaSaudeBackends"]["banco_supabase"].anulavel is True

    # Resolução nos dois escopos para pontos climáticos e picos mais acessados
    ponto_clima = schemas["ResumoPontoClimaPainel"]
    assert ponto_clima["tipo"].valores_enum == (
        "pico_publico",
        "estacao_cemaden",
        "estacao_inmet",
        "residencia_camera",
    )
    assert ponto_clima["celulas_por_fonte"].obrigatoria is True
    assert ponto_clima["escopo_por_fonte"].obrigatoria is False
    assert schemas["ItemArquivoEpochClima"]["camada"].valores_enum == ("atual", "hot", "cold")
    assert schemas["ItemArquivoEpochClima"]["categoria"].valores_enum == (
        "previsao",
        "tempo_real",
        "radar_calibracao",
        "cemaden_cadastro",
        "avisos_inmet",
        "pardig",
        "catalogo",
        "indice_atual",
    )
    assert schemas["DiaEpochsClima"]["camada"].valores_enum == ("atual", "hot", "cold")
    assert schemas["IssueAbertaSentry"]["servico"].anulavel is True

    # Panorama deve expor telemetria independente dos dois sites Umami (arestaclimb.com e aresta.cc)
    panorama = schemas["RespostaAnalyticsPanorama"]
    assert panorama["umami_web"].ref_schema == "ResumoUmamiWebPainel"
    assert panorama["umami_web"].anulavel is True
    assert panorama["umami_erro"].anulavel is True
    assert panorama["umami_aresta_cc"].ref_schema == "ResumoUmamiWebPainel"
    assert panorama["umami_aresta_cc"].anulavel is True
    assert panorama["umami_aresta_cc"].obrigatoria is True
    assert panorama["umami_aresta_cc_erro"].anulavel is True
    assert panorama["umami_aresta_cc_erro"].obrigatoria is True

    # ContaPainel deve expor flag de admin protegido (bloqueio contra remoção/rebaixamento)
    conta_painel = schemas["ContaPainel"]
    assert conta_painel["protegido"].obrigatoria is True
    assert conta_painel["protegido"].anulavel is False

    # Artefatos gerados commitados devem coincidir exatamente com o gerador (anti-drift no CI)
    raiz_api = Path(__file__).resolve().parent.parent
    assert (raiz_api / "openapi" / "generated" / "ts" / "painel.ts").read_text(
        encoding="utf-8"
    ) == gerar_codigo_ts_openapi(spec)
    assert (raiz_api / "openapi" / "generated" / "python" / "painel.py").read_text(
        encoding="utf-8"
    ) == gerar_codigo_python_openapi(spec)
    assert (raiz_api / "openapi" / "generated" / "dart" / "painel.dart").read_text(
        encoding="utf-8"
    ) == gerar_codigo_dart_openapi(spec)

    # Panorama e Croqui: ausência de dados / falhas explícitas sem fallback silencioso
    panorama = schemas["RespostaAnalyticsPanorama"]
    assert panorama["umami_web"].anulavel is True
    assert panorama["umami_erro"].anulavel is True
    assert panorama["fonte_ga4_indisponivel"].anulavel is True
    assert panorama["picos_mais_acessados"].ref_schema == "ItemPicoMaisAcessadoPainel"
    assert schemas["RespostaAnalyticsCroqui"]["fonte_ga4_indisponivel"].anulavel is True


def test_roundtrip_multilinguagem_contrato_painel_pea_0044(tmp_path: Path) -> None:
    import shutil
    import subprocess

    spec, _ = _carregar_contrato_painel()

    # 1. Python: módulo compilado e importável em memória
    codigo_py = gerar_codigo_python_openapi(spec)
    ns: dict[str, Any] = {}
    exec(compile(codigo_py, "painel.py", "exec"), ns)
    assert ns["URL_SERVIDOR_PADRAO"] == "https://painel.arestaclimb.com"
    assert ns["ROTA_OBTER_ROBOTS_TXT_PAINEL"] == "/robots.txt"
    assert ns["ROTA_OBTER_SAUDE_PAINEL_API"] == "/health"
    assert ns["ROTA_OBTER_CONTEUDO_EPOCH_CLIMA"] == "/api/v1/painel/clima/epochs/conteudo"
    assert "ParametrosConteudoEpochClima" in ns
    assert "FalhaCronBancoSupabase" in ns

    # 2. TypeScript: checagem real com Deno
    binario_deno = shutil.which("deno")
    assert binario_deno is not None, "Binário 'deno' obrigatório no PATH."
    (tmp_path / "painel.ts").write_text(gerar_codigo_ts_openapi(spec), encoding="utf-8")
    arq_ts = tmp_path / "verificar_painel_pea_0044.ts"
    arq_ts.write_text(
        """
import {
  EstadoBancoSupabase,
  ParametrosConteudoEpochClima,
  RespostaAnalyticsPanorama,
  RespostaSaudeBackends,
  RespostaSessaoPainel,
  ResumoPontoClimaPainel,
  ROTA_LISTAR_FEEDBACKS_CROQUI,
  ROTA_OBTER_CONTEUDO_EPOCH_CLIMA,
  ROTA_OBTER_ROBOTS_TXT_PAINEL,
  ROTA_OBTER_SAUDE_PAINEL_API,
  URL_SERVIDOR_PADRAO,
} from "./painel.ts";

const sessaoNegada: RespostaSessaoPainel = {
  autenticado: true,
  autorizado: false,
  papel: null,
  croquis_permitidos: [],
  email: "visitante@arestaclimb.com",
};

const banco: EstadoBancoSupabase = {
  tamanho_banco_bytes: 52428800,
  maior_id_http_response: 100,
  maior_runid_cron: 42,
  falhas_http: [
    {
      id: 99,
      status_code: null,
      timed_out: true,
      error_msg: "timeout",
      content: null,
      created: "2026-12-26T00:00:00Z",
    },
  ],
  falhas_cron: [
    {
      runid: 41,
      jobid: 7,
      jobname: "sincronizar-clima",
      status: "failed",
      return_message: "timeout",
      start_time: "2026-12-26T00:00:00Z",
    },
  ],
  coletado_em: "2026-12-26T00:05:00Z",
};

const saude: RespostaSaudeBackends = {
  inicio: "2026-12-25",
  fim: "2026-12-26",
  resumo_alvos: [],
  logs_uptime: [
    {
      ts: "2026-12-26T00:05:00Z",
      alvos: {
        "aresta-catalogo": { ok: false, status: null, ms: 5000, erro: "AbortError" },
      },
      db_bytes: 52428800,
    },
  ],
  logs_vm_gcp: [],
  banco_supabase: banco,
};

const paramsEpoch: ParametrosConteudoEpochClima = {
  camada: "cold",
  data: "2026-12-01",
  pacote: "calibracao",
  arquivo: "calibracao/previsoes/open_meteo_ecmwf_ifs_20261201T000000Z.json.gz",
  ponto_id: "cal_mg_sete_lagoas",
  fonte_id: "open_meteo_ecmwf_ifs",
  celula_id: "g0.09:-19.440,-44.280",
  escopo_primario: "calibracao",
};

const ponto: ResumoPontoClimaPainel = {
  id: "cal_mg_sete_lagoas",
  rotulo: "Sete Lagoas (CEMADEN)",
  escopo: "calibracao",
  tipo: "estacao_cemaden",
  uf: "MG",
  latitude: -19.45,
  longitude: -44.24,
  altitude_m: null,
  estacao_cemaden_id: 9410,
  estacao_inmet_codigo: null,
  celulas_por_fonte: { open_meteo_ecmwf_ifs: "g0.09:-19.440,-44.280" },
  escopo_por_fonte: { open_meteo_ecmwf_ifs: "calibracao" },
};

const panorama: RespostaAnalyticsPanorama = {
  inicio: "2026-12-01",
  fim: "2026-12-26",
  historico_normalizado: true,
  latencia_pendente_cadastro_ga4: true,
  fonte_ga4_indisponivel: null,
  umami_web: null,
  umami_erro: "timeout",
  umami_aresta_cc: null,
  umami_aresta_cc_erro: null,
  escaladores_ativos: { valor_atual: 120, valor_anterior: 100, variacao_pct: 20 },
  tempo_sessao_segundos: { valor_atual: 185.5, valor_anterior: 170.0, variacao_pct: 9.1 },
  eventos_por_sessao: { valor_atual: 6.4, valor_anterior: 6.0, variacao_pct: 6.7 },
  croquis_abertos: { valor_atual: 410, valor_anterior: 390, variacao_pct: 5.1 },
  setores_visualizados: { valor_atual: 900, valor_anterior: 850, variacao_pct: 5.9 },
  escaladas_consultadas: { valor_atual: 1500, valor_anterior: 1400, variacao_pct: 7.1 },
  sessoes_por_dia: [],
  picos_mais_acessados: [
    {
      id_croqui: "br_mg_cipoclimb",
      rotulo: "Serra do Cipó",
      sessoes: 55,
      aberturas: 120,
      percentual_sessoes: 45.8,
    },
  ],
  novos_escaladores_por_dia: [],
  distribuicao_plataforma: [],
  distribuicao_versao_por_dia: [],
  uso_por_aba: [],
  aberturas_online_vs_offline: [],
  origens_home: [],
  latencia_por_tier: [],
};

if (
  URL_SERVIDOR_PADRAO !== "https://painel.arestaclimb.com" ||
  ROTA_OBTER_ROBOTS_TXT_PAINEL !== "/robots.txt" ||
  ROTA_OBTER_SAUDE_PAINEL_API !== "/health" ||
  ROTA_OBTER_CONTEUDO_EPOCH_CLIMA !== "/api/v1/painel/clima/epochs/conteudo" ||
  ROTA_LISTAR_FEEDBACKS_CROQUI !== "/api/v1/painel/croquis/{croqui_id}/feedbacks" ||
  sessaoNegada.papel !== null ||
  saude.logs_uptime[0].alvos["aresta-catalogo"].status !== null ||
  paramsEpoch.escopo_primario !== "calibracao" ||
  ponto.escopo_por_fonte?.open_meteo_ecmwf_ifs !== "calibracao" ||
  panorama.umami_web !== null
) {
  throw new Error("Contrato painel.ts inválido");
}
""",
        encoding="utf-8",
    )
    res_deno = subprocess.run(
        [binario_deno, "run", "--check", str(arq_ts)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_deno.returncode == 0, f"Erro no Deno: {res_deno.stderr}\n{res_deno.stdout}"

    # 3. Dart: round-trip real fromJson/toJson na VM Dart
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Binário 'dart' obrigatório no PATH."
    (tmp_path / "painel.dart").write_text(gerar_codigo_dart_openapi(spec), encoding="utf-8")
    arq_dart = tmp_path / "verificar_painel_pea_0044.dart"
    arq_dart.write_text(
        """
import 'painel.dart';

void main() {
  final sessao = RespostaSessaoPainel.fromJson(<String, dynamic>{
    'autenticado': true,
    'autorizado': false,
    'papel': null,
    'croquis_permitidos': <Object?>[],
    'email': 'teste@arestaclimb.com',
  });
  final jsonSessao = sessao.toJson();
  if (!jsonSessao.containsKey('papel') || jsonSessao['papel'] != null) {
    throw StateError('papel obrigatório anulável deve emitir null explícito');
  }

  final sonda = ResultadoSondaAlvo.fromJson(<String, dynamic>{
    'ok': false,
    'status': null,
    'ms': 5000,
  });
  final jsonSonda = sonda.toJson();
  if (jsonSonda.containsKey('erro')) {
    throw StateError('erro opcional ausente deve ser omitido em toJson');
  }
  if (!jsonSonda.containsKey('status') || jsonSonda['status'] != null) {
    throw StateError('status obrigatório anulável deve emitir null explícito');
  }

  final ponto = ResumoPontoClimaPainel.fromJson(<String, dynamic>{
    'id': 'cal_mg_sete_lagoas',
    'rotulo': 'Sete Lagoas',
    'escopo': 'calibracao',
    'tipo': 'estacao_cemaden',
    'uf': 'MG',
    'latitude': -19.45,
    'longitude': -44.24,
    'altitude_m': null,
    'estacao_cemaden_id': 9410,
    'estacao_inmet_codigo': null,
    'celulas_por_fonte': <String, dynamic>{'open_meteo_ecmwf_ifs': 'g0.09:-19.440,-44.280'},
    'escopo_por_fonte': <String, dynamic>{'open_meteo_ecmwf_ifs': 'publico'},
  });
  final pontoRec = ResumoPontoClimaPainel.fromJson(ponto.toJson());
  if (pontoRec.escopoPorFonte?['open_meteo_ecmwf_ifs'] != 'publico') {
    throw StateError('Round-trip de ResumoPontoClimaPainel falhou');
  }

  final saude = RespostaSaudeBackends.fromJson(<String, dynamic>{
    'inicio': '2026-12-25',
    'fim': '2026-12-26',
    'resumo_alvos': <Object?>[],
    'logs_uptime': <Object?>[],
    'logs_vm_gcp': <Object?>[],
    'banco_supabase': null,
  });
  if (!saude.toJson().containsKey('banco_supabase') || saude.bancoSupabase != null) {
    throw StateError('banco_supabase obrigatório anulável falhou');
  }
}
""",
        encoding="utf-8",
    )
    res_dart = subprocess.run(
        [binario_dart, "run", str(arq_dart)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_dart.returncode == 0, f"Erro no Dart: {res_dart.stderr}\n{res_dart.stdout}"


def test_contratos_pma_0055_otp_hook_app_links_e_fixalog_com_roundtrip_multilinguagem(
    tmp_path: Path,
) -> None:
    import shutil
    import subprocess

    raiz_api = Path(__file__).resolve().parent.parent
    dir_openapi = raiz_api / "openapi"

    # 1. perfil.yaml: DadosOtpEmailAuth, RequisicaoOtpEmailAuth.data e MetadadosUsuarioAuth.idioma_preferido
    spec_perfil = inspecionar_especificacao_openapi(
        (dir_openapi / "perfil.yaml").read_text(encoding="utf-8"),
        nome_modulo="perfil",
    )
    schemas_perfil = {s.nome: {p.nome: p for p in s.propriedades} for s in spec_perfil.schemas}
    assert "DadosOtpEmailAuth" in schemas_perfil
    assert schemas_perfil["DadosOtpEmailAuth"]["idioma_preferido"].obrigatoria is False
    assert schemas_perfil["RequisicaoOtpEmailAuth"]["data"].obrigatoria is False
    assert schemas_perfil["RequisicaoOtpEmailAuth"]["data"].ref_schema == "DadosOtpEmailAuth"
    assert schemas_perfil["MetadadosUsuarioAuth"]["idioma_preferido"].obrigatoria is False
    assert schemas_perfil["MetadadosUsuarioAuth"]["idioma_preferido"].anulavel is True

    # 2. perfil_admin.yaml: /functions/v1/enviar-email-auth (POST hook + GET saude)
    raw_admin = yaml.safe_load((dir_openapi / "perfil_admin.yaml").read_text(encoding="utf-8"))
    rota_hook = raw_admin["paths"]["/functions/v1/enviar-email-auth"]
    assert rota_hook["post"]["operationId"] == "enviar_email_auth_hook"
    assert set(rota_hook["post"]["responses"].keys()) >= {"200", "400", "401", "500"}
    assert rota_hook["get"]["operationId"] == "verificar_saude_enviar_email_auth"
    assert set(rota_hook["get"]["responses"].keys()) >= {"200", "401", "500", "503"}

    spec_admin = inspecionar_especificacao_openapi(
        (dir_openapi / "perfil_admin.yaml").read_text(encoding="utf-8"),
        nome_modulo="perfil_admin",
    )
    schemas_admin = {s.nome: {p.nome: p for p in s.propriedades} for s in spec_admin.schemas}
    assert schemas_admin["UsuarioHookEnviarEmailAuth"]["id"].obrigatoria is True
    assert schemas_admin["UsuarioHookEnviarEmailAuth"]["email"].anulavel is True
    assert schemas_admin["UsuarioHookEnviarEmailAuth"]["new_email"].anulavel is True
    assert schemas_admin["UsuarioHookEnviarEmailAuth"]["user_metadata"].obrigatoria is False
    assert schemas_admin["UsuarioHookEnviarEmailAuth"]["user_metadata"].anulavel is True
    assert (
        schemas_admin["UsuarioHookEnviarEmailAuth"]["user_metadata"].ref_schema
        == "MetadadosUsuarioHookAuth"
    )
    assert schemas_admin["DadosEmailHookEnviarEmailAuth"]["email_action_type"].obrigatoria is True
    assert schemas_admin["DadosEmailHookEnviarEmailAuth"]["email_action_type"].valores_enum == ()
    for campo_opt in (
        "token",
        "token_hash",
        "token_new",
        "token_hash_new",
        "redirect_to",
        "site_url",
        "old_email",
    ):
        assert schemas_admin["DadosEmailHookEnviarEmailAuth"][campo_opt].obrigatoria is False
        assert schemas_admin["DadosEmailHookEnviarEmailAuth"][campo_opt].anulavel is True
    assert "RespostaHookEnviarEmailAuth" in schemas_admin
    assert "RespostaSaudeEnviarEmailAuth" in schemas_admin
    assert "ErroEnviarEmailAuth" in schemas_admin

    # 3. app_links.yaml: servidor app.arestaclimb.com, 3 rotas /{idioma}/croquis*, ?lang= e MetadadosRotaLink.idioma
    raw_links = yaml.safe_load((dir_openapi / "app_links.yaml").read_text(encoding="utf-8"))
    urls_servidores = [s["url"] for s in raw_links["servers"]]
    assert urls_servidores == [
        "https://arestaclimb.com",
        "https://aresta.cc",
        "https://app.arestaclimb.com",
    ]
    prefixos_esperados = ["en", "es", "fr", "de", "it", "nl", "ja", "ar"]
    for caminho_loc, op_esperada in (
        ("/{idioma}/croquis", "listar_vitrine_croquis_idioma"),
        ("/{idioma}/croquis/{uid}", "redirecionar_vitrine_uid_idioma"),
        ("/{idioma}/croquis/{uid}/{slug}", "exibir_entidade_vitrine_idioma"),
    ):
        op = raw_links["paths"][caminho_loc]["get"]
        assert op["operationId"] == op_esperada
        param_idioma = next(p for p in op["parameters"] if p["name"] == "idioma")
        assert param_idioma["in"] == "path"
        assert param_idioma["schema"]["enum"] == prefixos_esperados

    for caminho_sem_prefixo in (
        "/croquis",
        "/croquis/{uid}",
        "/croquis/{uid}/{slug}",
        "/{uid}",
        "/{prefixo}/{uid}",
    ):
        params = raw_links["paths"][caminho_sem_prefixo]["get"].get("parameters", [])
        param_lang = next((p for p in params if p["name"] == "lang"), None)
        assert param_lang is not None, f"Query param 'lang' ausente em {caminho_sem_prefixo}"
        assert param_lang["in"] == "query"
        assert param_lang["required"] is False

    spec_links = inspecionar_especificacao_openapi(
        (dir_openapi / "app_links.yaml").read_text(encoding="utf-8"),
        nome_modulo="app_links",
    )
    schemas_links = {s.nome: {p.nome: p for p in s.propriedades} for s in spec_links.schemas}
    assert schemas_links["MetadadosRotaLink"]["idioma"].obrigatoria is False
    assert schemas_links["MetadadosRotaLink"]["idioma"].anulavel is True

    # 4. fixalog.yaml: ?lang= e 202/451 em /v/{id}; ?v=, ?lang= e 302 em /v/{id}/pdf
    raw_fix = yaml.safe_load((dir_openapi / "fixalog.yaml").read_text(encoding="utf-8"))
    op_v = raw_fix["paths"]["/v/{id}"]["get"]
    assert any(p["name"] == "lang" and p["in"] == "query" for p in op_v["parameters"])
    assert {"200", "202", "404", "451"}.issubset(set(op_v["responses"].keys()))
    op_pdf = raw_fix["paths"]["/v/{id}/pdf"]["get"]
    assert any(p["name"] == "v" and p["in"] == "query" for p in op_pdf["parameters"])
    assert any(p["name"] == "lang" and p["in"] == "query" for p in op_pdf["parameters"])
    assert "302" in op_pdf["responses"]

    # 5. Execução real de round-trip em Dart e TypeScript para perfil e perfil_admin
    (tmp_path / "perfil.dart").write_text(gerar_codigo_dart_openapi(spec_perfil), encoding="utf-8")
    (tmp_path / "perfil_admin.dart").write_text(
        gerar_codigo_dart_openapi(spec_admin), encoding="utf-8"
    )
    arq_dart = tmp_path / "teste_pma_0055.dart"
    arq_dart.write_text(
        """
import 'perfil.dart';
import 'perfil_admin.dart';

void main() {
  final reqSemDados = RequisicaoOtpEmailAuth(email: 'a@b.com', createUser: true);
  if (reqSemDados.toJson().containsKey('data')) {
    throw StateError('data opcional ausente deve ser omitido em toJson');
  }
  final reqComIdioma = RequisicaoOtpEmailAuth(
    email: 'a@b.com',
    createUser: true,
    data: DadosOtpEmailAuth(idiomaPreferido: 'ja'),
  );
  final recOtp = RequisicaoOtpEmailAuth.fromJson(reqComIdioma.toJson());
  if (recOtp.data?.idiomaPreferido != 'ja') {
    throw StateError('Round-trip de DadosOtpEmailAuth falhou');
  }

  // Payload real de login OTP (user_metadata null e campos *_new ausentes)
  final eventoOtp = EventoHookEnviarEmailAuth.fromJson(<String, dynamic>{
    'user': <String, dynamic>{'id': 'u-1', 'email': 'u@a.com', 'user_metadata': null},
    'email_data': <String, dynamic>{'email_action_type': 'magiclink', 'token': '123456'},
  });
  if (eventoOtp.user.userMetadata != null || eventoOtp.emailData.token != '123456') {
    throw StateError('Falha ao desserializar EventoHookEnviarEmailAuth para OTP');
  }

  // Payload real de email_change duplo
  final eventoTroca = EventoHookEnviarEmailAuth.fromJson(<String, dynamic>{
    'user': <String, dynamic>{
      'id': 'u-2',
      'email': 'atual@a.com',
      'new_email': 'novo@a.com',
      'user_metadata': <String, dynamic>{'idioma_preferido': 'ar'},
    },
    'email_data': <String, dynamic>{
      'email_action_type': 'email_change',
      'token': '111111',
      'token_hash_new': 'hash-atual',
      'token_new': '222222',
      'token_hash': 'hash-novo',
    },
  });
  if (eventoTroca.user.newEmail != 'novo@a.com' ||
      eventoTroca.user.userMetadata?.idiomaPreferido != 'ar' ||
      eventoTroca.emailData.tokenHashNew != 'hash-atual' ||
      eventoTroca.emailData.tokenNew != '222222') {
    throw StateError('Falha no round-trip de email_change duplo');
  }

  final respVazia = RespostaHookEnviarEmailAuth.fromJson(<String, dynamic>{});
  if (respVazia.toJson().isNotEmpty) {
    throw StateError('RespostaHookEnviarEmailAuth vazia deve serializar {}');
  }
}
""",
        encoding="utf-8",
    )
    binario_dart = shutil.which("dart")
    assert binario_dart is not None
    res_dart = subprocess.run([binario_dart, "run", str(arq_dart)], capture_output=True, text=True)
    assert res_dart.returncode == 0, f"Erro Dart PMA-0055: {res_dart.stderr}\n{res_dart.stdout}"

    (tmp_path / "perfil.ts").write_text(gerar_codigo_ts_openapi(spec_perfil), encoding="utf-8")
    (tmp_path / "perfil_admin.ts").write_text(gerar_codigo_ts_openapi(spec_admin), encoding="utf-8")
    (tmp_path / "app_links.ts").write_text(gerar_codigo_ts_openapi(spec_links), encoding="utf-8")
    arq_ts = tmp_path / "teste_pma_0055.ts"
    arq_ts.write_text(
        """
import { type RequisicaoOtpEmailAuth } from "./perfil.ts";
import {
  ROTA_ENVIAR_EMAIL_AUTH_HOOK,
  ROTA_VERIFICAR_SAUDE_ENVIAR_EMAIL_AUTH,
  type EventoHookEnviarEmailAuth,
  type RespostaHookEnviarEmailAuth,
  type RespostaSaudeEnviarEmailAuth,
  type ErroEnviarEmailAuth,
} from "./perfil_admin.ts";
import {
  ROTA_LISTAR_VITRINE_CROQUIS_IDIOMA,
  ROTA_REDIRECIONAR_VITRINE_UID_IDIOMA,
  ROTA_EXIBIR_ENTIDADE_VITRINE_IDIOMA,
  type MetadadosRotaLink,
} from "./app_links.ts";

const req: RequisicaoOtpEmailAuth = {
  email: "escalador@arestaclimb.com",
  create_user: true,
  data: { idioma_preferido: "de" },
};
const evento: EventoHookEnviarEmailAuth = {
  user: { id: "u-1", email: "a@b.com", user_metadata: null },
  email_data: { email_action_type: "email_change", token: "123456", token_new: "654321" },
};
const resp: RespostaHookEnviarEmailAuth = {};
const saude: RespostaSaudeEnviarEmailAuth = {
  modo: "saude",
  verificado_em: "2026-12-28T00:00:00Z",
  resend_configurado: true,
  hook_secret_configurado: true,
};
const erro: ErroEnviarEmailAuth = { erro: "assinatura_invalida", codigo: "401" };
const meta: MetadadosRotaLink = {
  uid: "abc",
  prefixo: null,
  abrir_mapa: false,
  origem_link: null,
  utm_source: null,
  utm_medium: null,
  idioma: "ja",
};
if (
  ROTA_ENVIAR_EMAIL_AUTH_HOOK !== "/functions/v1/enviar-email-auth" ||
  ROTA_VERIFICAR_SAUDE_ENVIAR_EMAIL_AUTH !== "/functions/v1/enviar-email-auth" ||
  ROTA_LISTAR_VITRINE_CROQUIS_IDIOMA !== "/{idioma}/croquis" ||
  ROTA_REDIRECIONAR_VITRINE_UID_IDIOMA !== "/{idioma}/croquis/{uid}" ||
  ROTA_EXIBIR_ENTIDADE_VITRINE_IDIOMA !== "/{idioma}/croquis/{uid}/{slug}" ||
  !req.data ||
  !evento.user.id ||
  Object.keys(resp).length !== 0 ||
  !saude.resend_configurado ||
  !erro.erro ||
  meta.idioma !== "ja"
) {
  throw new Error("Contrato TS PMA-0055 divergente");
}
""",
        encoding="utf-8",
    )
    binario_deno = shutil.which("deno")
    assert binario_deno is not None
    res_deno = subprocess.run(
        [binario_deno, "run", "--check", str(arq_ts)], capture_output=True, text=True
    )
    assert res_deno.returncode == 0, f"Erro Deno PMA-0055: {res_deno.stderr}\n{res_deno.stdout}"


def test_contrato_serving_yaml_parametriza_versao_serving_com_pattern_estrito() -> None:
    """Valida servidor, rotas e padrão `^v[1-9][0-9]*$` de `openapi/serving.yaml`."""
    import re

    raiz_api = Path(__file__).resolve().parent.parent
    conteudo_serving = (raiz_api / "openapi" / "serving.yaml").read_text(encoding="utf-8")
    spec_serving = inspecionar_especificacao_openapi(conteudo_serving, nome_modulo="serving")
    assert spec_serving.url_servidor_padrao == "https://serving.arestaclimb.com"
    rotas_serving = {(r.metodo, r.operation_id, r.caminho) for r in spec_serving.rotas}
    assert rotas_serving == {
        ("GET", "obter_indice_serving", "/{versao_serving}/indice.binarypb"),
        ("GET", "obter_catalogo_picos_parceiros", "/{versao_serving}/picos_parceiros.binarypb"),
    }
    doc_serving = yaml.safe_load(conteudo_serving)
    for rota_srv in (
        "/{versao_serving}/indice.binarypb",
        "/{versao_serving}/picos_parceiros.binarypb",
    ):
        param_v = next(
            p
            for p in doc_serving["paths"][rota_srv]["get"]["parameters"]
            if p["name"] == "versao_serving"
        )
        padrao_v = re.compile(param_v["schema"]["pattern"])
        assert padrao_v.match("v4")
        assert padrao_v.match("v12")
        assert not padrao_v.match("4")
        assert not padrao_v.match("v0")
        assert not padrao_v.match("../x")
        assert "304" in doc_serving["paths"][rota_srv]["get"]["responses"]


def test_contrato_clima_dinamico_valida_patterns_de_shard_id_e_query_sha256() -> None:
    """Valida regex `^s[0-9]{2,}$` em `{shard_id}`, `^[0-9a-f]{64}$` em `?v=` e `If-None-Match`."""
    import re

    raiz_api = Path(__file__).resolve().parent.parent
    doc_din = yaml.safe_load(
        (raiz_api / "openapi" / "clima_dinamico.yaml").read_text(encoding="utf-8")
    )
    for rota_shard in (
        "/v2/consenso/shards/{shard_id}.binarypb",
        "/v2/consenso/sem_wn3/shards/{shard_id}.binarypb",
        "/v2/consenso/shards/{shard_id}.json",
        "/v2/consenso/sem_wn3/shards/{shard_id}.json",
    ):
        params = {p["name"]: p for p in doc_din["paths"][rota_shard]["get"]["parameters"]}
        padrao_shard = re.compile(params["shard_id"]["schema"]["pattern"])
        assert padrao_shard.match("s00")
        assert padrao_shard.match("s39")
        assert padrao_shard.match("s100")
        assert not padrao_shard.match("0")
        assert not padrao_shard.match("s0")
        assert not padrao_shard.match("../x")

        padrao_hash = re.compile(params["v"]["schema"]["pattern"])
        assert padrao_hash.match("9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08")
        assert not padrao_hash.match("abc123")
        assert not padrao_hash.match("ZZZZ" * 16)
        assert "If-None-Match" in params
        assert "304" in doc_din["paths"][rota_shard]["get"]["responses"]


def test_contrato_indice_consenso_json_valida_payload_literal_com_jsonschema() -> None:
    """
    Valida via `jsonschema` (Draft 2020-12) o payload literal do Anexo Técnico §3.2 da PMA-0068
    contra `IndiceConsensoClimaJson`, incluindo `NaN -> null` e ausência de `sha256` duplicado.
    """
    import jsonschema  # type: ignore[import-untyped]
    from referencing import Registry
    from referencing.jsonschema import DRAFT202012

    raiz_api = Path(__file__).resolve().parent.parent
    conteudo_din = (raiz_api / "openapi" / "clima_dinamico.yaml").read_text(encoding="utf-8")
    doc_din = yaml.safe_load(conteudo_din)
    spec_din = inspecionar_especificacao_openapi(conteudo_din, nome_modulo="clima_dinamico")

    schemas_din = {s.nome: {p.nome: p for p in s.propriedades} for s in spec_din.schemas}
    assert set(schemas_din["MetadadoShardConsensoJson"].keys()) == {"url"}
    assert "croqui_uid" not in schemas_din["ResumoConsensoPicoMapaJson"]
    assert set(schemas_din["ResumoDiaConsensoMapaJson"].keys()) == {
        "p_chuva_2mm",
        "chuva_mm",
        "p_raio_25km",
        "t_min_c",
        "t_max_c",
    }

    recurso_raiz = DRAFT202012.create_resource(doc_din)
    registro = Registry().with_resource("urn:aresta:clima_dinamico", recurso_raiz)
    validador = jsonschema.Draft202012Validator(
        {"$ref": "urn:aresta:clima_dinamico#/components/schemas/IndiceConsensoClimaJson"},
        registry=registro,
    )
    payload_valido = {
        "versao_schema": 2,
        "gerado_em": "2026-12-31T14:08:12Z",
        "data_inicial_local": "2026-12-31",
        "inclui_weathernext_3": True,
        "degradado": False,
        "licenca_url": "https://dinamico.arestaclimb.com/LICENCA.txt",
        "shards": {
            "0": {
                "url": "https://dinamico.arestaclimb.com/v2/consenso/shards/s00.json?v=9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08"
            }
        },
        "picos": {
            "V1StGXR8_Z5jdH": {
                "shard_id": 0,
                "chuva_passada_24h_mm": None,
                "chuva_passada_72h_mm": 12.8,
                "dias": [
                    {
                        "p_chuva_2mm": 0.12,
                        "chuva_mm": None,
                        "p_raio_25km": 0.08,
                        "t_min_c": 16.2,
                        "t_max_c": 27.5,
                    }
                ],
            }
        },
    }
    validador.validate(payload_valido)

    # Garante que `proveniencia: "indefinido"` é rejeitado no ShardConsensoClimaJson
    validador_bloco = jsonschema.Draft202012Validator(
        {"$ref": "urn:aresta:clima_dinamico#/components/schemas/BlocoChuvaObservada6hJson"},
        registry=registro,
    )
    with pytest.raises(jsonschema.ValidationError):
        validador_bloco.validate(
            {
                "inicio_utc_s": 1798704000,
                "mm": None,
                "prob_0p2mm": None,
                "prob_2mm": None,
                "prob_10mm": None,
                "proveniencia": "indefinido",
            }
        )


def test_contrato_pma_0068_consenso_json_nulos_compila_e_executa_em_ts_deno(
    tmp_path: Path,
) -> None:
    """Valida tipagem e execução real em TypeScript (Deno) dos contratos JSON e `serving.ts` com `null`."""
    import shutil
    import subprocess

    raiz_api = Path(__file__).resolve().parent.parent
    dir_gen = tmp_path / "gen"
    compilar_arquivos_openapi(raiz_api / "openapi", dir_gen)
    sha = "9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08"
    arq_ts = tmp_path / "validar_consenso_json.ts"
    arq_ts.write_text(
        f"""
import {{
  IndiceConsensoClimaJson,
  ROTA_OBTER_INDICE_CONSENSO_JSON,
  ROTA_OBTER_SHARD_CONSENSO_BINARYPB,
  ShardConsensoClimaJson,
}} from "./gen/ts/clima_dinamico.ts";
import {{
  ROTA_OBTER_CATALOGO_PICOS_PARCEIROS,
  ROTA_OBTER_INDICE_SERVING,
  URL_SERVIDOR_PADRAO as URL_SERVING,
}} from "./gen/ts/serving.ts";

const indice: IndiceConsensoClimaJson = {{
  versao_schema: 2,
  gerado_em: "2026-12-31T14:08:12Z",
  data_inicial_local: "2026-12-31",
  inclui_weathernext_3: true,
  degradado: false,
  licenca_url: "https://dinamico.arestaclimb.com/LICENCA.txt",
  shards: {{
    "0": {{ url: "https://dinamico.arestaclimb.com/v2/consenso/shards/s00.json?v={sha}" }},
  }},
  picos: {{
    V1StGXR8_Z5jdH: {{
      shard_id: 0,
      chuva_passada_24h_mm: null,
      chuva_passada_72h_mm: 12.8,
      dias: [{{ p_chuva_2mm: 0.12, chuva_mm: null, p_raio_25km: 0.08, t_min_c: 16.2, t_max_c: 27.5 }}],
    }},
  }},
}};

const shard: ShardConsensoClimaJson = {{
  versao_schema: 2,
  shard_id: 0,
  gerado_em: "2026-12-31T14:08:12Z",
  inclui_weathernext_3: true,
  versao_modelos: "a1b2c3d4",
  picos: {{
    V1StGXR8_Z5jdH: {{
      gerado_em: "2026-12-31T14:08:12Z",
      degradado: false,
      chuva_passada_24h_mm: 1.4,
      chuva_passada_48h_mm: null,
      chuva_passada_72h_mm: 12.8,
      chuva_passada_120h_mm: null,
      chuva_passada_6h: [
        {{ inicio_utc_s: 1798704000, mm: null, prob_0p2mm: null, prob_2mm: null, prob_10mm: null, proveniencia: "indisponivel" }},
      ],
      atmosfera_passada_3h: {{
        timestamp_utc_s: [1798704000],
        temp_c: [null],
        ponto_orvalho_c: [null],
        umidade_pct: [null],
        vpd_kpa: [null],
        vento_kmh: [null],
        direcao_vento_graus: [null],
        radiacao_solar_wm2: [0.0],
        transmissividade_solar: [null],
        evaporacao_potencial_mm_h: [null],
      }},
      chuva_futura_6h: [
        {{ inicio_utc_s: 1798725600, mm_esperado: 0.3, mm_p90: 2.1, prob_0p2mm: 0.32, prob_2mm: 0.12, prob_10mm: 0.01 }},
      ],
      chuva_futura_24h: [
        {{ data_local: "2026-12-31", mm_esperado: 0.8, mm_p90: 4.5, prob_0p2mm: 0.41, prob_2mm: 0.15, prob_10mm: 0.02 }},
      ],
      atmosfera_futura: {{
        timestamp_utc_s: [1798725600],
        temp_c: [25.0],
        ponto_orvalho_c: [14.0],
        umidade_pct: [50.5],
        vpd_kpa: [1.56],
        vento_kmh: [12.0],
        direcao_vento_graus: [90.0],
        radiacao_solar_wm2: [710.0],
        transmissividade_solar: [0.74],
        evaporacao_potencial_mm_h: [0.55],
      }},
      raios_futuros_6h: [
        {{ inicio_utc_s: 1798725600, prob_raio_25km_n2: 0.18, prob_raio_15km_n2: 0.09, prob_tempestade_25km_n10: 0.05 }},
      ],
      raios_diurnos: [
        {{ data_local: "2026-12-31", prob_raio_25km_n2: 0.22, prob_raio_15km_n2: 0.11, prob_tempestade_25km_n10: 0.06 }},
      ],
    }},
  }},
}};

if (
  URL_SERVING !== "https://serving.arestaclimb.com" ||
  ROTA_OBTER_INDICE_SERVING !== "/{{versao_serving}}/indice.binarypb" ||
  ROTA_OBTER_CATALOGO_PICOS_PARCEIROS !== "/{{versao_serving}}/picos_parceiros.binarypb" ||
  ROTA_OBTER_INDICE_CONSENSO_JSON !== "/v2/consenso/indice.json" ||
  ROTA_OBTER_SHARD_CONSENSO_BINARYPB !== "/v2/consenso/shards/{{shard_id}}.binarypb" ||
  indice.picos.V1StGXR8_Z5jdH.chuva_passada_24h_mm !== null ||
  shard.picos.V1StGXR8_Z5jdH.atmosfera_passada_3h.temp_c[0] !== null
) {{
  throw new Error("Contrato TS PMA-0068 divergente");
}}
""",
        encoding="utf-8",
    )
    binario_deno = shutil.which("deno")
    assert binario_deno is not None
    res_deno = subprocess.run(
        [binario_deno, "run", "--check", str(arq_ts)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_deno.returncode == 0, f"Erro Deno PMA-0068: {res_deno.stderr}\n{res_deno.stdout}"


def test_contrato_pma_0068_consenso_json_nulos_desserializa_em_dart(tmp_path: Path) -> None:
    """Valida desserialização real em Dart de `IndiceConsensoClimaJson` e `ShardConsensoClimaJson` com `null`."""
    import shutil
    import subprocess

    raiz_api = Path(__file__).resolve().parent.parent
    dir_gen = tmp_path / "gen"
    compilar_arquivos_openapi(raiz_api / "openapi", dir_gen)
    sha = "9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08"
    arq_dart = tmp_path / "validar_consenso_json.dart"
    arq_dart.write_text(
        f"""
import 'gen/dart/clima_dinamico.dart';
import 'gen/dart/serving.dart';

void main() {{
  final ind = IndiceConsensoClimaJson.fromJson(<String, dynamic>{{
    'versao_schema': 2,
    'gerado_em': '2026-12-31T14:08:12Z',
    'data_inicial_local': '2026-12-31',
    'inclui_weathernext_3': true,
    'degradado': false,
    'licenca_url': 'https://dinamico.arestaclimb.com/LICENCA.txt',
    'shards': <String, dynamic>{{
      '0': <String, dynamic>{{'url': 'https://dinamico.arestaclimb.com/v2/consenso/shards/s00.json?v={sha}'}},
    }},
    'picos': <String, dynamic>{{
      'V1StGXR8_Z5jdH': <String, dynamic>{{
        'shard_id': 0,
        'chuva_passada_24h_mm': null,
        'chuva_passada_72h_mm': 12.8,
        'dias': <dynamic>[
          <String, dynamic>{{'p_chuva_2mm': 0.12, 'chuva_mm': null, 'p_raio_25km': 0.08, 't_min_c': 16.2, 't_max_c': 27.5}},
        ],
      }},
    }},
  }});
  final shard = ShardConsensoClimaJson.fromJson(<String, dynamic>{{
    'versao_schema': 2,
    'shard_id': 0,
    'gerado_em': '2026-12-31T14:08:12Z',
    'inclui_weathernext_3': true,
    'versao_modelos': 'a1b2c3d4',
    'picos': <String, dynamic>{{
      'V1StGXR8_Z5jdH': <String, dynamic>{{
        'gerado_em': '2026-12-31T14:08:12Z',
        'degradado': false,
        'chuva_passada_24h_mm': 1.4,
        'chuva_passada_48h_mm': null,
        'chuva_passada_72h_mm': 12.8,
        'chuva_passada_120h_mm': null,
        'chuva_passada_6h': <dynamic>[
          <String, dynamic>{{'inicio_utc_s': 1798704000, 'mm': null, 'prob_0p2mm': null, 'prob_2mm': null, 'prob_10mm': null, 'proveniencia': 'indisponivel'}},
        ],
        'atmosfera_passada_3h': <String, dynamic>{{
          'timestamp_utc_s': <dynamic>[1798704000],
          'temp_c': <dynamic>[null],
          'ponto_orvalho_c': <dynamic>[null],
          'umidade_pct': <dynamic>[null],
          'vpd_kpa': <dynamic>[null],
          'vento_kmh': <dynamic>[null],
          'direcao_vento_graus': <dynamic>[null],
          'radiacao_solar_wm2': <dynamic>[0.0],
          'transmissividade_solar': <dynamic>[null],
          'evaporacao_potencial_mm_h': <dynamic>[null],
        }},
        'chuva_futura_6h': <dynamic>[],
        'chuva_futura_24h': <dynamic>[],
        'atmosfera_futura': <String, dynamic>{{
          'timestamp_utc_s': <dynamic>[1798725600],
          'temp_c': <dynamic>[25.0],
          'ponto_orvalho_c': <dynamic>[14.0],
          'umidade_pct': <dynamic>[50.5],
          'vpd_kpa': <dynamic>[1.56],
          'vento_kmh': <dynamic>[12.0],
          'direcao_vento_graus': <dynamic>[90.0],
          'radiacao_solar_wm2': <dynamic>[710.0],
          'transmissividade_solar': <dynamic>[0.74],
          'evaporacao_potencial_mm_h': <dynamic>[0.55],
        }},
        'raios_futuros_6h': <dynamic>[],
        'raios_diurnos': <dynamic>[],
      }},
    }},
  }});
  if (rotaObterCatalogoPicosParceiros != '/{{versao_serving}}/picos_parceiros.binarypb' ||
      ind.picos['V1StGXR8_Z5jdH']!.chuvaPassada24hMm != null ||
      ind.picos['V1StGXR8_Z5jdH']!.dias.first.chuvaMm != null ||
      shard.picos['V1StGXR8_Z5jdH']!.atmosferaPassada3h.tempC.first != null) {{
    throw StateError('Contrato Dart PMA-0068 divergente');
  }}
}}
""",
        encoding="utf-8",
    )
    binario_dart = shutil.which("dart")
    assert binario_dart is not None
    res_dart = subprocess.run(
        [binario_dart, "run", str(arq_dart)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_dart.returncode == 0, f"Erro Dart PMA-0068: {res_dart.stderr}\n{res_dart.stdout}"


def test_todos_artefatos_openapi_versionados_sincronizados_com_gerador(tmp_path: Path) -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    dir_openapi = raiz_api / "openapi"
    dir_versionado = dir_openapi / "generated"

    compilar_arquivos_openapi(dir_openapi, tmp_path)

    for subpasta in ("python", "dart", "ts"):
        esperados = sorted((tmp_path / subpasta).glob("*"))
        versionados = sorted((dir_versionado / subpasta).glob("*"))
        assert [p.name for p in versionados] == [p.name for p in esperados], (
            f"Conjunto de arquivos divergente em openapi/generated/{subpasta}"
        )
        for arq_esperado in esperados:
            arq_atual = dir_versionado / subpasta / arq_esperado.name
            assert arq_atual.read_text(encoding="utf-8") == arq_esperado.read_text(
                encoding="utf-8"
            ), f"Artefato desatualizado: openapi/generated/{subpasta}/{arq_esperado.name}"
