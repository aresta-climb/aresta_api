# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

from __future__ import annotations

from pathlib import Path

import pytest

import build
from aresta_api.src.validador_paridade import ErroParidadeContrato


class ExecutorProtocFake:
    """Fake determinístico para o compilador `protoc` em testes de comportamento."""

    def __init__(self, codigo_saida: int = 0) -> None:
        self.codigo_saida = codigo_saida
        self.chamadas: list[list[str]] = []

    def __call__(self, argumentos: list[str]) -> int:
        self.chamadas.append(list(argumentos))
        return self.codigo_saida


def _criar_proto_minimo(diretorio_raiz: Path) -> tuple[Path, Path]:
    dir_proto = diretorio_raiz / "proto"
    dir_proto.mkdir(parents=True, exist_ok=True)
    arq_proto = dir_proto / "dummy.proto"
    arq_proto.write_text('syntax = "proto3";\nmessage Dummy { string id = 1; }\n', encoding="utf-8")
    return dir_proto, arq_proto


def test_generate_protos_executa_cache_e_regera_quando_proto_muda(tmp_path: Path) -> None:
    dir_proto, arq_proto = _criar_proto_minimo(tmp_path)
    dir_gerados = dir_proto / "generated"
    executor = ExecutorProtocFake(codigo_saida=0)

    build.generate_protos(argv=[], diretorio_raiz=tmp_path, executar_protoc=executor)

    assert len(executor.chamadas) == 1
    assert any(arg.startswith("--mypy_out=") for arg in executor.chamadas[0])
    assert any(arg.startswith("--python_out=") for arg in executor.chamadas[0])
    assert any(arg.startswith("--dart_out=") for arg in executor.chamadas[0])
    assert (dir_gerados / ".protos_hash").exists()
    assert (dir_gerados / "__init__.py").exists()

    (dir_gerados / "dummy_pb2.py").write_text("# dummy", encoding="utf-8")
    (dir_gerados / "dummy_pb2.pyi").write_text("# dummy pyi", encoding="utf-8")

    build.generate_protos(argv=[], diretorio_raiz=tmp_path, executar_protoc=executor)
    assert len(executor.chamadas) == 1

    arq_proto.write_text(
        arq_proto.read_text(encoding="utf-8") + "// Edição\n",
        encoding="utf-8",
    )
    build.generate_protos(argv=[], diretorio_raiz=tmp_path, executar_protoc=executor)
    assert len(executor.chamadas) == 2


def test_generate_protos_flag_forcar_ignora_cache(tmp_path: Path) -> None:
    dir_proto, _ = _criar_proto_minimo(tmp_path)
    dir_gerados = dir_proto / "generated"
    executor = ExecutorProtocFake(codigo_saida=0)

    build.generate_protos(argv=[], diretorio_raiz=tmp_path, executar_protoc=executor)
    (dir_gerados / "dummy_pb2.py").write_text("# dummy", encoding="utf-8")
    build.generate_protos(argv=[], diretorio_raiz=tmp_path, executar_protoc=executor)
    assert len(executor.chamadas) == 1

    build.generate_protos(argv=["-f"], diretorio_raiz=tmp_path, executar_protoc=executor)
    assert len(executor.chamadas) == 2

    build.generate_protos(argv=["--force"], diretorio_raiz=tmp_path, executar_protoc=executor)
    assert len(executor.chamadas) == 3


def test_generate_protos_encerra_quando_nao_ha_arquivos_proto(tmp_path: Path) -> None:
    (tmp_path / "proto").mkdir()
    executor = ExecutorProtocFake(codigo_saida=0)

    with pytest.raises(SystemExit) as cm:
        build.generate_protos(argv=[], diretorio_raiz=tmp_path, executar_protoc=executor)
    assert cm.value.code == 1
    assert executor.chamadas == []


def test_generate_protos_propaga_erro_do_protoc(tmp_path: Path) -> None:
    _criar_proto_minimo(tmp_path)
    executor = ExecutorProtocFake(codigo_saida=1)

    with pytest.raises(SystemExit) as cm:
        build.generate_protos(argv=[], diretorio_raiz=tmp_path, executar_protoc=executor)
    assert cm.value.code == 1
    assert len(executor.chamadas) == 1


def test_compilar_contratos_sql_e_openapi_com_paridade_e_cache(tmp_path: Path) -> None:
    dir_sql = tmp_path / "sql"
    dir_openapi = tmp_path / "openapi"
    dir_sql.mkdir()
    dir_openapi.mkdir()

    (dir_sql / "catalogo.sql").write_text(
        """
CREATE TABLE IF NOT EXISTS catalogo_croquis (
    croqui_uid TEXT PRIMARY KEY,
    id_slug TEXT NOT NULL,
    nome TEXT NOT NULL,
    cidade TEXT,
    estado TEXT
);
CREATE TABLE IF NOT EXISTS catalogo_aresta (
    uid TEXT PRIMARY KEY,
    tipo TEXT NOT NULL,
    croqui_uid TEXT NOT NULL,
    nome TEXT NOT NULL,
    escalada_grau TEXT,
    escalada_tipo TEXT,
    setor_uid TEXT,
    grupo_uid TEXT
);
CREATE TABLE IF NOT EXISTS catalogo_nos_estrada (
    no_osm_id INTEGER PRIMARY KEY,
    latitude_e7 INTEGER NOT NULL,
    longitude_e7 INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS catalogo_distancias_estrada (
    croqui_uid TEXT PRIMARY KEY,
    no_osm_id INTEGER NOT NULL,
    distancia_metros INTEGER NOT NULL,
    na_borda INTEGER NOT NULL DEFAULT 0
);
""",
        encoding="utf-8",
    )

    (dir_openapi / "catalogo.yaml").write_text(
        """
openapi: 3.1.0
info:
  title: Catalogo
  version: 1.0.0
servers:
  - url: https://catalogo.arestaclimb.com
paths: {}
components:
  schemas:
    CatalogoCroqui:
      type: object
      required: [croqui_uid, id_slug, nome, cidade, estado]
      properties:
        croqui_uid: { type: string }
        id_slug: { type: string }
        nome: { type: string }
        cidade: { type: [string, "null"] }
        estado: { type: [string, "null"] }
    CatalogoEntidade:
      type: object
      required: [uid, tipo, croqui_uid, nome, escalada_grau, escalada_tipo, setor_uid, grupo_uid]
      properties:
        uid: { type: string }
        tipo: { type: string }
        croqui_uid: { type: string }
        nome: { type: string }
        escalada_grau: { type: [string, "null"] }
        escalada_tipo: { type: [string, "null"] }
        setor_uid: { type: [string, "null"] }
        grupo_uid: { type: [string, "null"] }
    CatalogoNoEstrada:
      type: object
      required: [no_osm_id, latitude_e7, longitude_e7]
      properties:
        no_osm_id: { type: integer }
        latitude_e7: { type: integer }
        longitude_e7: { type: integer }
    CatalogoDistanciaEstrada:
      type: object
      required: [croqui_uid, no_osm_id, distancia_metros]
      properties:
        croqui_uid: { type: string }
        no_osm_id: { type: integer }
        distancia_metros: { type: integer }
        na_borda: { type: integer }
""",
        encoding="utf-8",
    )

    # 1ª compilação gera artefatos e hashes mesmo sem tmp_path/src
    build.compilar_contratos_sql_e_openapi(diretorio_raiz=tmp_path, forcar=False)
    assert (dir_sql / "generated" / "python" / "catalogo_sql.py").exists()
    assert (dir_openapi / "generated" / "python" / "catalogo.py").exists()
    assert (dir_sql / "generated" / ".sql_hash").exists()
    assert (dir_openapi / "generated" / ".openapi_hash").exists()

    # 2ª compilação com mesmo hash reutiliza o cache
    build.compilar_contratos_sql_e_openapi(diretorio_raiz=tmp_path, forcar=False)

    # 3ª compilação com forcar=True regera tudo
    build.compilar_contratos_sql_e_openapi(diretorio_raiz=tmp_path, forcar=True)


def test_compilar_contratos_invalida_cache_openapi_quando_gerador_em_src_muda(
    tmp_path: Path,
) -> None:
    dir_sql = tmp_path / "sql"
    dir_openapi = tmp_path / "openapi"
    dir_src = tmp_path / "src"
    dir_sql.mkdir()
    dir_openapi.mkdir()
    dir_src.mkdir()

    (dir_openapi / "exemplo.yaml").write_text(
        """
openapi: 3.1.0
info:
  title: Exemplo
  version: 1.0.0
servers:
  - url: https://arestaclimb.com
paths: {}
components:
  schemas: {}
""",
        encoding="utf-8",
    )
    arq_idiomas_local = dir_src / "idiomas_oficiais.py"
    arq_idiomas_local.write_text("# versao 1\n", encoding="utf-8")

    build.compilar_contratos_sql_e_openapi(diretorio_raiz=tmp_path, forcar=False)
    arq_hash = dir_openapi / "generated" / ".openapi_hash"
    hash_v1 = arq_hash.read_text(encoding="utf-8").strip()

    # Alterar idiomas_oficiais.py sem tocar em nenhum .yaml invalida .openapi_hash
    arq_idiomas_local.write_text("# versao 2\n", encoding="utf-8")
    build.compilar_contratos_sql_e_openapi(diretorio_raiz=tmp_path, forcar=False)
    hash_v2 = arq_hash.read_text(encoding="utf-8").strip()
    assert hash_v2 != hash_v1


def test_compilar_contratos_sql_e_openapi_falha_quando_paridade_diverge(tmp_path: Path) -> None:
    dir_sql = tmp_path / "sql"
    dir_openapi = tmp_path / "openapi"
    dir_sql.mkdir()
    dir_openapi.mkdir()

    (dir_sql / "catalogo.sql").write_text(
        "CREATE TABLE catalogo_croquis (croqui_uid TEXT PRIMARY KEY, estado TEXT);",
        encoding="utf-8",
    )
    (dir_openapi / "catalogo.yaml").write_text(
        """
openapi: 3.1.0
info:
  title: Catalogo
  version: 1.0.0
paths: {}
components:
  schemas:
    CatalogoCroqui:
      type: object
      required: [croqui_uid, uf]
      properties:
        croqui_uid: { type: string }
        uf: { type: [string, "null"] }
""",
        encoding="utf-8",
    )

    with pytest.raises(ErroParidadeContrato, match="Divergência de colunas"):
        build.compilar_contratos_sql_e_openapi(diretorio_raiz=tmp_path, forcar=True)


def test_compilar_contratos_sql_e_openapi_ignora_quando_diretorios_ausentes(tmp_path: Path) -> None:
    build.compilar_contratos_sql_e_openapi(diretorio_raiz=tmp_path, forcar=False)
    assert not (tmp_path / "sql").exists()


def test_compilar_contratos_sql_e_openapi_com_fixalog_real(tmp_path: Path) -> None:
    raiz_real = Path(__file__).resolve().parent
    dir_sql = tmp_path / "sql"
    dir_openapi = tmp_path / "openapi"
    dir_sql.mkdir()
    dir_openapi.mkdir()
    (dir_sql / "fixalog_d1.sql").write_text(
        (raiz_real / "sql" / "fixalog_d1.sql").read_text(encoding="utf-8"),
        encoding="utf-8",
    )
    (dir_openapi / "fixalog.yaml").write_text(
        (raiz_real / "openapi" / "fixalog.yaml").read_text(encoding="utf-8"),
        encoding="utf-8",
    )
    build.compilar_contratos_sql_e_openapi(diretorio_raiz=tmp_path, forcar=True)
    assert (dir_sql / "generated" / "dart" / "fixalog_d1_sql.dart").exists()
    assert (dir_sql / "generated" / "ts" / "fixalog_d1_sql.ts").exists()
    assert (dir_sql / "generated" / "python" / "fixalog_d1_sql.py").exists()
    assert (dir_openapi / "generated" / "dart" / "fixalog.dart").exists()
    assert (dir_openapi / "generated" / "ts" / "fixalog.ts").exists()
    assert (dir_openapi / "generated" / "python" / "fixalog.py").exists()


def test_compilar_contratos_proto_ts_com_cache_e_diretorio_ausente(tmp_path: Path) -> None:
    build.compilar_contratos_proto_ts(diretorio_raiz=tmp_path, forcar=False)

    dir_proto = tmp_path / "proto"
    dir_proto.mkdir()
    build.compilar_contratos_proto_ts(diretorio_raiz=tmp_path, forcar=False)

    (dir_proto / "exemplo.proto").write_text(
        'syntax = "proto3";\nmessage Exemplo { string uid = 1; }\n',
        encoding="utf-8",
    )
    build.compilar_contratos_proto_ts(diretorio_raiz=tmp_path, forcar=False)
    dir_ts = dir_proto / "generated" / "ts"
    assert (dir_ts / "leitor_wire.ts").exists()
    assert (dir_ts / "escritor_wire.ts").exists()
    assert (dir_ts / "exemplo.ts").exists()
    assert (dir_ts / ".protos_ts_hash").exists()

    build.compilar_contratos_proto_ts(diretorio_raiz=tmp_path, forcar=False)
    (dir_ts / "escritor_wire.ts").unlink()
    build.compilar_contratos_proto_ts(diretorio_raiz=tmp_path, forcar=False)
    assert (dir_ts / "escritor_wire.ts").exists()
    build.compilar_contratos_proto_ts(diretorio_raiz=tmp_path, forcar=True)


def test_main_orquestra_todos_geradores_em_diretorio_temporario_real(tmp_path: Path) -> None:
    dir_proto, _ = _criar_proto_minimo(tmp_path)
    dir_sql = tmp_path / "sql"
    dir_openapi = tmp_path / "openapi"
    dir_sql.mkdir()
    dir_openapi.mkdir()
    (dir_sql / "amostra.sql").write_text(
        "CREATE TABLE amostra (id TEXT PRIMARY KEY);",
        encoding="utf-8",
    )
    (dir_openapi / "amostra.yaml").write_text(
        """
openapi: 3.1.0
info:
  title: Amostra
  version: 1.0.0
servers:
  - url: https://arestaclimb.com
paths: {}
components:
  schemas: {}
""",
        encoding="utf-8",
    )

    executor = ExecutorProtocFake(codigo_saida=0)
    build.main(argv=[], diretorio_raiz=tmp_path, executar_protoc=executor)
    assert len(executor.chamadas) == 1
    assert (dir_proto / "generated" / "ts" / "dummy.ts").exists()
    assert (dir_sql / "generated" / "python" / "amostra_sql.py").exists()
    assert (dir_openapi / "generated" / "python" / "amostra.py").exists()

    (dir_proto / "generated" / "dummy_pb2.py").write_text("# dummy", encoding="utf-8")
    build.main(argv=["-f"], diretorio_raiz=tmp_path, executar_protoc=executor)
    assert len(executor.chamadas) == 2
