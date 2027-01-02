# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

from __future__ import annotations

import json
import shutil
import subprocess
from pathlib import Path

import pytest

from aresta_api.proto.generated import beta_pb2, croqui_pb2, indice_pb2, traducao_croqui_pb2
from aresta_api.src.gerador_proto_ts import (
    ErroGeracaoProtoTs,
    compilar_protos_para_ts,
)


def _executar_deno(argumentos: list[str]) -> str:
    bin_deno = shutil.which("deno")
    assert bin_deno is not None, "Executável 'deno' não encontrado no PATH"
    proc = subprocess.run(
        [bin_deno, *argumentos],
        capture_output=True,
        text=True,
        check=True,
    )
    return proc.stdout.strip()


def test_compilar_protos_para_ts_decodifica_croqui_e_indice_reais_no_deno(
    tmp_path: Path,
) -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    dir_proto = raiz_api / "proto"
    dir_saida_ts = tmp_path / "ts"

    arquivos_gerados = compilar_protos_para_ts(dir_proto, dir_saida_ts)
    nomes_gerados = {p.name for p in arquivos_gerados}
    assert {
        "leitor_wire.ts",
        "beta.ts",
        "croqui.ts",
        "croqui_experimental.ts",
        "indice.ts",
        "serving.ts",
    }.issubset(nomes_gerados)

    # Constrói um Croqui real rico usando o runtime oficial do Google Protobuf
    croqui = croqui_pb2.Croqui()
    croqui.id = "br_mg_serra_do_cipo"
    croqui.uid = "CROQUI12345678"
    croqui.nome = "Serra do Cipó"
    croqui.descricao = "Parque clássico de calcário."
    croqui.creditos.extend(["Autor Um", "Autora Dois"])
    croqui.publicar_croqui = True

    pico = croqui.picos.add()
    pico.nome = "Serra do Cipó"
    pico.descricao = "Calcário com <small>setores na sombra</small>."
    pico.cidade = "Santana do Riacho"
    pico.estado = "MG"
    pico.localizacao.latitude = -193456780
    pico.localizacao.longitude = -436123450
    pico.nome_associacao = "ACECMG"
    pico.url_filiacao_associacao = "https://acecmg.org"
    pat = pico.patrocinadores.add()
    pat.nome = "Loja Rocha"
    pat.mensagem = "Apoio local"
    pat.url_link = "https://lojarocha.com"
    pico.precomputados.total_escaladas = 3
    pico.precomputados.total_setores = 1
    pico.precomputados.total_esportivas = 1
    pico.precomputados.total_boulders = 1
    pico.precomputados.total_moveis = 1

    no_malha = pico.malha_estrada.conteudo.nos.add()
    no_malha.no_osm_id = 9876543210123
    no_malha.latitude_e7 = -193400000
    no_malha.longitude_e7 = -436100000
    no_malha.distancia_metros = 1500

    elem_setor = pico.setores_ou_grupos.add()
    setor = elem_setor.setor.conteudo
    setor.uid = "SETOR123456789"
    setor.nome = "Setor Vale da Lua"
    setor.descricao = "Parede negativa fresca à tarde."
    setor.sinal_de_celular = True
    setor.amigavel_a_criancas = True

    mapa = setor.mapas.add()
    mapa.largura_mapa = 1200
    mapa.altura_mapa = 800
    poi = mapa.pontos_de_interesse.add()
    poi.uid = "POI12345678901"
    poi.poligono.coordenadas.extend([10, 20, -30, 40])
    ref = mapa.referencias.add()
    ref.alvo_uid = "ESCALA12345678"
    ref.ajuste_de_camera.zoom = 1.75

    via = setor.escaladas.add()
    via.uid = "ESCALA12345678"
    via.via_esportiva.nome = "Rapa Nui"
    via.via_esportiva.destaque = True
    via.via_esportiva.dificuldade = croqui_pb2.GrauVia.BR_7B
    via.via_esportiva.tipo_parede = croqui_pb2.TipoParede.NEGATIVO
    via.via_esportiva.extensao = 25
    via.via_esportiva.quantidade_protecoes_intermediarias = 10
    via.via_esportiva.quantidade_protecoes_parada = 2
    via.via_esportiva.tipo_ancoragem = "Parabolt Duplo com Argola"
    via.via_esportiva.conquistadores.extend(["Fulano Silva", "Beltrano Souza"])
    via.via_esportiva.data_abertura = "2004-07"
    via.via_esportiva.descricao = "Crux de resistência no teto."
    beta = via.betas.add()
    beta.url = "https://youtube.com/watch?v=123"
    beta.titulo = "Beta Rapa Nui"
    beta.fonte = beta_pb2.FonteMidia.YOUTUBE

    boulder = setor.escaladas.add()
    boulder.uid = "BOULDR12345678"
    boulder.boulder.nome = " Teto Solar "
    boulder.boulder.dificuldade = croqui_pb2.GrauBoulder.V6

    indice = indice_pb2.Indice()
    indice.versao_catalogo = "abcdef0123456789"
    res_croqui = indice.croquis.add()
    res_croqui.id = "br_mg_serra_do_cipo"
    res_croqui.croqui_uid = "CROQUI12345678"
    res_croqui.nome = "Serra do Cipó"
    res_croqui.timestamp_update.seconds = 1764288000
    res_croqui.timestamp_update.nanos = 0

    arq_croqui_bin = tmp_path / "croqui.binarypb"
    arq_indice_bin = tmp_path / "indice.binarypb"
    arq_croqui_bin.write_bytes(croqui.SerializeToString())
    arq_indice_bin.write_bytes(indice.SerializeToString())

    script_verificacao = tmp_path / "verificar.ts"
    script_verificacao.write_text(
        f"""
import {{ decodificarCroqui, GrauVia_GrauVia, TipoParede_TipoParede }} from "./ts/croqui.ts";
import {{ decodificarIndice }} from "./ts/indice.ts";
import {{ LeitorWire }} from "./ts/leitor_wire.ts";

const bytesCroqui = await Deno.readFile({json.dumps(arq_croqui_bin.as_posix())});
const bytesIndice = await Deno.readFile({json.dumps(arq_indice_bin.as_posix())});

const croqui = decodificarCroqui(bytesCroqui);
const indice = decodificarIndice(bytesIndice);

// Verifica pulo de campos desconhecidos (varint, 64-bit, length-delimited, 32-bit)
const leitorExtras = new LeitorWire(new Uint8Array([
  (99 << 3) | 0, 150, 1,
  (98 << 3) | 1, 1, 2, 3, 4, 5, 6, 7, 8,
  (97 << 3) | 2, 2, 65, 66,
  (96 << 3) | 5, 1, 2, 3, 4,
]));
while (leitorExtras.possuiMaisBytes()) {{
  const [ _, wireType ] = leitorExtras.lerTag();
  leitorExtras.pularCampo(wireType);
}}

let erroWireInvalido = false;
try {{
  new LeitorWire(new Uint8Array([0])).pularCampo(7);
}} catch {{
  erroWireInvalido = true;
}}

console.log(JSON.stringify({{
  id: croqui.id,
  uid: croqui.uid,
  creditos: croqui.creditos,
  lat: croqui.picos[0].localizacao?.latitude,
  lon: croqui.picos[0].localizacao?.longitude,
  osmId: croqui.picos[0].malha_estrada?.conteudo?.nos[0].no_osm_id,
  coordsPoligono: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.mapas[0].pontos_de_interesse[0].poligono?.coordenadas,
  zoom: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.mapas[0].referencias[0].ajuste_de_camera?.zoom,
  viaNome: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.escaladas[0].via_esportiva?.nome,
  viaGrauIgual7B: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.escaladas[0].via_esportiva?.dificuldade === GrauVia_GrauVia.BR_7B,
  viaParedeNegativa: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.escaladas[0].via_esportiva?.tipo_parede === TipoParede_TipoParede.NEGATIVO,
  viaExtensao: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.escaladas[0].via_esportiva?.extensao,
  viaCosturas: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.escaladas[0].via_esportiva?.quantidade_protecoes_intermediarias,
  viaConquistadores: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.escaladas[0].via_esportiva?.conquistadores,
  betaUrl: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.escaladas[0].betas[0].url,
  boulderNome: croqui.picos[0].setores_ou_grupos[0].setor?.conteudo?.escaladas[1].boulder?.nome,
  indiceVersao: indice.versao_catalogo,
  indiceSeconds: indice.croquis[0].timestamp_update?.seconds,
  erroWireInvalido,
}}));
""",
        encoding="utf-8",
    )

    saida = _executar_deno(["run", "--allow-read", str(script_verificacao)])
    dados = json.loads(saida)
    assert dados == {
        "id": "br_mg_serra_do_cipo",
        "uid": "CROQUI12345678",
        "creditos": ["Autor Um", "Autora Dois"],
        "lat": -193456780,
        "lon": -436123450,
        "osmId": 9876543210123,
        "coordsPoligono": [10, 20, -30, 40],
        "zoom": 1.75,
        "viaNome": "Rapa Nui",
        "viaGrauIgual7B": True,
        "viaParedeNegativa": True,
        "viaExtensao": 25,
        "viaCosturas": 10,
        "viaConquistadores": ["Fulano Silva", "Beltrano Souza"],
        "betaUrl": "https://youtube.com/watch?v=123",
        "boulderNome": " Teto Solar ",
        "indiceVersao": "abcdef0123456789",
        "indiceSeconds": 1764288000,
        "erroWireInvalido": True,
    }


def test_compilar_protos_para_ts_suporta_escalares_adicionais_e_unpacked(
    tmp_path: Path,
) -> None:
    dir_proto = tmp_path / "proto"
    dir_proto.mkdir()
    (dir_proto / "tipos_comuns.proto").write_text(
        """
syntax = "proto3";
package teste;
enum StatusAmostra {
  STATUS_INDEFINIDO = 0;
  STATUS_ATIVO = 1;
  STATUS_ARQUIVADO = 2;
}
""",
        encoding="utf-8",
    )
    (dir_proto / "amostra.proto").write_text(
        """
syntax = "proto3";
package teste;
import "tipos_comuns.proto";
message Amostra {
  double taxa = 1;
  uint32 contador = 2;
  uint64 total_grande = 3;
  sint64 saldo = 4;
  bytes payload = 5;
  repeated int32 numeros = 6 [packed = false];
  repeated sint32 deltas_packed = 7;
  repeated bool flags_packed = 8;
  repeated float pesos_packed = 9;
  repeated double taxas_packed = 10;
  fixed32 hash32 = 11;
  sfixed32 offset32 = 12;
  fixed64 hash64 = 13;
  sfixed64 offset64 = 14;
  StatusAmostra status_atual = 15;
  repeated StatusAmostra historico_status = 16;
  oneof escolha {
    string texto_escolha = 17;
    StatusAmostra status_escolha = 18;
  }
}
""",
        encoding="utf-8",
    )
    dir_ts = tmp_path / "ts"
    compilar_protos_para_ts(dir_proto, dir_ts)

    script_ts = tmp_path / "testar_amostra.ts"
    script_ts.write_text(
        """
import { decodificarAmostra } from "./ts/amostra.ts";
import { StatusAmostra } from "./ts/tipos_comuns.ts";

// Wire manual:
// campo 6 (int32 unpacked): tag=(6<<3)|0=48, val=7 e tag=48, val=-1
// campo 7 (sint32 packed): tag=(7<<3)|2=58, len=2, zigzag(-5)=9, zigzag(4)=8
// campo 8 (bool packed): tag=(8<<3)|2=66, len=2, 1, 0
// campo 5 (bytes): tag=(5<<3)|2=42, len=3, 9, 8, 7
// campo 4 (sint64): tag=(4<<3)|0=32, zigzag(-100)=199,1
// campo 15 (StatusAmostra): tag=(15<<3)|0=120, val=1
// campo 16 (repeated StatusAmostra packed + unpacked): tag=(16<<3)|2=130,1, len=2, 1, 2 e tag=128,1, val=1
// campo 17 -> sobrescrito por campo 18 no oneof: tag=(17<<3)|2=138,1, len=2, 65,66 e tag=(18<<3)|0=144,1, val=2
const bytes = new Uint8Array([
  48, 7,
  48, 255, 255, 255, 255, 255, 255, 255, 255, 255, 1,
  58, 2, 9, 8,
  66, 2, 1, 0,
  42, 3, 9, 8, 7,
  32, 199, 1,
  120, 1,
  130, 1, 2, 1, 2,
  128, 1, 1,
  138, 1, 2, 65, 66,
  144, 1, 2,
]);
const msg = decodificarAmostra(bytes);
console.log(JSON.stringify({
  numeros: msg.numeros,
  deltas: msg.deltas_packed,
  flags: msg.flags_packed,
  payload: Array.from(msg.payload),
  saldo: msg.saldo,
  statusAtivo: msg.status_atual === StatusAmostra.STATUS_ATIVO,
  historicoStatus: msg.historico_status,
  temTextoEscolha: "texto_escolha" in msg,
  statusEscolha: msg.status_escolha,
}));
""",
        encoding="utf-8",
    )
    saida = _executar_deno(["run", str(script_ts)])
    assert json.loads(saida) == {
        "numeros": [7, -1],
        "deltas": [-5, 4],
        "flags": [True, False],
        "payload": [9, 8, 7],
        "saldo": -100,
        "statusAtivo": True,
        "historicoStatus": [1, 2, 1],
        "temTextoEscolha": False,
        "statusEscolha": 2,
    }


def test_compilar_protos_para_ts_falha_quando_diretorio_vazio_ou_proto_invalido(
    tmp_path: Path,
) -> None:
    dir_vazio = tmp_path / "vazio"
    dir_vazio.mkdir()
    with pytest.raises(ErroGeracaoProtoTs, match=r"Nenhum arquivo \.proto"):
        compilar_protos_para_ts(dir_vazio, tmp_path / "saida1")

    dir_invalido = tmp_path / "invalido"
    dir_invalido.mkdir()
    (dir_invalido / "quebrado.proto").write_text("isto nao eh proto valido {{{", encoding="utf-8")
    with pytest.raises(ErroGeracaoProtoTs, match="Falha ao compilar FileDescriptorSet"):
        compilar_protos_para_ts(dir_invalido, tmp_path / "saida2")


def test_escritor_wire_ts_round_trip_completo_com_python_para_todos_os_tipos_e_casos_de_borda(
    tmp_path: Path,
) -> None:
    """
    Valida paridade binária TS -> Python -> TS cobrindo todos os tipos escalares,
    inteiros negativos/64-bit, ZigZag >= 2^30, float/double NaN e -0.0, [packed = false],
    EXPANDED em edition 2023, oneof com valor default, submensagem singular vazia e Timestamp.
    """
    dir_proto = tmp_path / "proto"
    dir_proto.mkdir()
    (dir_proto / "amostra_wire.proto").write_text(
        """
edition = "2023";
option features.field_presence = IMPLICIT;
option features.repeated_field_encoding = EXPANDED;
package teste_wire;
import "google/protobuf/timestamp.proto";

message SubVazia {
  int32 valor = 1;
}

message TipoStatus {
  enum Enum {
    INDEFINIDO = 0;
    ATIVO = 1;
    PAUSADO = 2;
  }
}

message AmostraWire {
  double taxa_double = 1;
  float taxa_float = 2;
  float valor_nan = 3;
  float zero_negativo = 4;
  int32 negativo32 = 5;
  uint32 positivo32 = 6;
  int64 grande64 = 7;
  uint64 ugrande64 = 8;
  sint32 zigzag32_alto = 9;
  sint64 zigzag64_neg = 10;
  fixed32 fixo32 = 11;
  sfixed32 sfixo32 = 12;
  fixed64 fixo64 = 13;
  sfixed64 sfixo64 = 14;
  bool ativo = 15;
  string texto = 16;
  bytes binario = 17;
  TipoStatus.Enum status = 18;
  repeated int32 expandidos = 19;
  repeated sint32 deltas_packed = 20 [features.repeated_field_encoding = PACKED];
  repeated float serie_float = 21 [features.repeated_field_encoding = PACKED];
  repeated TipoStatus.Enum lista_status = 22 [features.repeated_field_encoding = PACKED];
  repeated string tags = 23;
  SubVazia sub_vazia = 24;
  google.protobuf.Timestamp carimbo = 25;
  oneof escolha {
    string texto_vazio_ativo = 26;
    int32 numero_zero_ativo = 27;
  }
}
""",
        encoding="utf-8",
    )

    dir_ts = tmp_path / "ts"
    arquivos = compilar_protos_para_ts(dir_proto, dir_ts)
    nomes = {p.name for p in arquivos}
    assert {"leitor_wire.ts", "escritor_wire.ts", "amostra_wire.ts"}.issubset(nomes)

    # Também compila para Python com grpc_tools.protoc para validar round-trip real
    from importlib.resources import files

    from grpc_tools import protoc as _protoc

    dir_py = tmp_path / "py"
    dir_py.mkdir()
    wkt = str(files("grpc_tools").joinpath("_proto"))
    assert (
        _protoc.main(
            [
                "grpc_tools.protoc",
                f"-I{dir_proto}",
                f"-I{wkt}",
                f"--python_out={dir_py}",
                str(dir_proto / "amostra_wire.proto"),
            ]
        )
        == 0
    )

    arq_bin_ts = tmp_path / "amostra_ts.bin"
    script_ts = tmp_path / "emitir.ts"
    script_ts.write_text(
        f"""
import {{ codificarAmostraWire, decodificarAmostraWire, TipoStatus_Enum }} from "./ts/amostra_wire.ts";
import {{ codificarTimestampProtobuf, EscritorWire }} from "./ts/escritor_wire.ts";
import {{ decodificarTimestampProtobufLeitor, LeitorWire }} from "./ts/leitor_wire.ts";

// Verifica que capacidadeInicial <= 0 não entra em loop infinito ao expandir buffer
const escritorZero = new EscritorWire(0);
escritorZero.escreverString("ok");
const bytesZero = escritorZero.finalizar();

// Verifica codificarTimestampProtobuf com seconds e nanos não-zero
const bytesTsNaoZero = codificarTimestampProtobuf({{ seconds: 1766150400, nanos: 123456789 }});
const tsRec = decodificarTimestampProtobufLeitor(new LeitorWire(bytesTsNaoZero));
if (tsRec.seconds !== 1766150400 || tsRec.nanos !== 123456789 || bytesZero.length === 0) {{
  throw new Error("Falha em EscritorWire(0) ou codificarTimestampProtobuf");
}}

const bytes = codificarAmostraWire({{
  taxa_double: -19.5622616,
  taxa_float: 1.5,
  valor_nan: Number.NaN,
  zero_negativo: -0.0,
  negativo32: -42,
  positivo32: 3000000000,
  grande64: 9876543210123,
  ugrande64: 9876543210999,
  zigzag32_alto: -1500000000,
  zigzag64_neg: -9876543210123,
  fixo32: 4000000000,
  sfixo32: -123456,
  fixo64: 9007199254740000,
  sfixo64: -9007199254740000,
  ativo: true,
  texto: "Serra do Cipó 🧗",
  binario: new Uint8Array([0, 255, 16]),
  status: TipoStatus_Enum.ATIVO,
  expandidos: [7, -1, 0],
  deltas_packed: [-1, 0, 61],
  serie_float: [22.5, Number.NaN, 0.0],
  lista_status: [TipoStatus_Enum.ATIVO, TipoStatus_Enum.PAUSADO],
  tags: ["mg", "calcario"],
  sub_vazia: {{ valor: 0 }},
  carimbo: {{ seconds: 0, nanos: 0 }},
  texto_vazio_ativo: "",
}});

await Deno.writeFile({json.dumps(arq_bin_ts.as_posix())}, bytes);
const rec = decodificarAmostraWire(bytes);
console.log(JSON.stringify({{
  nanOk: Number.isNaN(rec.valor_nan),
  zeroNegOk: Object.is(rec.zero_negativo, -0),
  neg32: rec.negativo32,
  grande64: rec.grande64,
  zigzag32: rec.zigzag32_alto,
  zigzag64: rec.zigzag64_neg,
  subVaziaPresente: rec.sub_vazia !== undefined,
  carimboPresente: rec.carimbo !== undefined,
  textoVazioOneof: rec.texto_vazio_ativo,
  expandidos: rec.expandidos,
  deltas: rec.deltas_packed,
}}));
""",
        encoding="utf-8",
    )
    saida = _executar_deno(["run", "--allow-write", str(script_ts)])
    assert json.loads(saida) == {
        "nanOk": True,
        "zeroNegOk": True,
        "neg32": -42,
        "grande64": 9876543210123,
        "zigzag32": -1500000000,
        "zigzag64": -9876543210123,
        "subVaziaPresente": True,
        "carimboPresente": True,
        "textoVazioOneof": "",
        "expandidos": [7, -1, 0],
        "deltas": [-1, 0, 61],
    }

    # Decodifica os bytes produzidos pelo TS com o runtime oficial Python do Google Protobuf
    import importlib.util
    import math

    spec_mod = importlib.util.spec_from_file_location(
        "amostra_wire_pb2", dir_py / "amostra_wire_pb2.py"
    )
    assert spec_mod is not None
    assert spec_mod.loader is not None
    mod_pb = importlib.util.module_from_spec(spec_mod)
    spec_mod.loader.exec_module(mod_pb)

    bytes_ts = arq_bin_ts.read_bytes()
    msg_py = mod_pb.AmostraWire()
    msg_py.ParseFromString(bytes_ts)
    assert math.isnan(msg_py.valor_nan)
    assert math.copysign(1.0, msg_py.zero_negativo) == -1.0
    assert msg_py.negativo32 == -42
    assert msg_py.grande64 == 9876543210123
    assert msg_py.zigzag32_alto == -1500000000
    assert msg_py.zigzag64_neg == -9876543210123
    assert msg_py.texto == "Serra do Cipó 🧗"
    assert list(msg_py.expandidos) == [7, -1, 0]
    assert list(msg_py.deltas_packed) == [-1, 0, 61]
    assert math.isnan(msg_py.serie_float[1])
    assert msg_py.HasField("sub_vazia")
    assert msg_py.HasField("carimbo")
    assert msg_py.WhichOneof("escolha") == "texto_vazio_ativo"
    assert msg_py.texto_vazio_ativo == ""
    # Paridade binária byte a byte: TS == Python!
    assert msg_py.SerializeToString() == bytes_ts


def test_dinamico_e_picos_parceiros_paridade_binaria_tripla_ts_python_e_dart(
    tmp_path: Path,
) -> None:
    """
    Valida paridade binária real (incluindo SHA-256 e `float32 NaN`) entre TypeScript (Deno),
    Python e Dart para `IndiceDinamico`, `ShardConsensoClima`, `EstadoConsensoClima`
    (`proto/dinamico.proto`) e `CatalogoPicosParceiros` (`proto/picos_parceiros.proto`).
    """
    import hashlib
    import math
    import os

    from aresta_api.proto.generated import dinamico_pb2, picos_parceiros_pb2

    raiz_api = Path(__file__).resolve().parent.parent
    dir_ts = tmp_path / "ts"
    compilar_protos_para_ts(raiz_api / "proto", dir_ts)

    # Garante que os tipos legados foram removidos do módulo TypeScript gerado
    conteudo_din_ts = (dir_ts / "dinamico.ts").read_text(encoding="utf-8")
    assert "PrevisaoPicoDetalhada" not in conteudo_din_ts
    assert "SeriePrevisaoFonte" not in conteudo_din_ts
    assert "ResumoDiaPrevisao" not in conteudo_din_ts

    arq_shard_ts = tmp_path / "shard_consenso_ts.binarypb"
    arq_estado_ts = tmp_path / "estado_consenso_ts.binarypb"
    arq_indice_ts = tmp_path / "indice_dinamico_ts.binarypb"
    arq_parceiros_ts = tmp_path / "picos_parceiros_ts.binarypb"
    script_ts = tmp_path / "emitir_dinamico_v2.ts"
    script_ts.write_text(
        f"""
import {{
  codificarEstadoConsensoClima,
  codificarIndiceDinamico,
  codificarShardConsensoClima,
  decodificarEstadoConsensoClima,
  decodificarIndiceDinamico,
  decodificarShardConsensoClima,
  FonteDeslocamentoChuva_Enum,
  NivelAlertaInmet_Enum,
  SeloProvenienciaChuvaPassada_Enum,
  StatusMedicaoChuvaDinamico_Enum,
  StatusSaudeFonteDinamica_Enum,
  TipoArtefatoDinamico_Enum,
}} from "./ts/dinamico.ts";
import {{
  codificarCatalogoPicosParceiros,
  decodificarCatalogoPicosParceiros,
}} from "./ts/picos_parceiros.ts";

const bytesShard = codificarShardConsensoClima({{
  shard_id: 2,
  gerado_em: "2026-12-31T14:08:12Z",
  inclui_weathernext_3: true,
  versao_modelos: "a1b2c3d4",
  picos: [
    {{
      croqui_uid: "V1StGXR8_Z5jdH",
      gerado_em: "2026-12-31T14:08:12Z",
      degradado: false,
      chuva_passada_24h_mm: 1.5,
      chuva_passada_48h_mm: 4.0,
      chuva_passada_72h_mm: 12.5,
      chuva_passada_120h_mm: Number.NaN,
      chuva_passada_6h: [
        {{
          inicio_utc_s: 1798704000,
          mm: 1.5,
          prob_0p2mm: 0.75,
          prob_2mm: 0.25,
          prob_10mm: 0.0,
          proveniencia: SeloProvenienciaChuvaPassada_Enum.HIBRIDO_CEMADEN,
        }},
      ],
      atmosfera_passada_3h: {{
        timestamp_utc_s: [1798704000, 1798714800],
        temp_c: [22.5, Number.NaN],
        ponto_orvalho_c: [15.0, Number.NaN],
        umidade_pct: [62.5, Number.NaN],
        vpd_kpa: [1.0, Number.NaN],
        vento_kmh: [10.0, Number.NaN],
        direcao_vento_graus: [90.0, Number.NaN],
        radiacao_solar_wm2: [500.0, 0.0],
        transmissividade_solar: [0.625, Number.NaN],
        evaporacao_potencial_mm_h: [0.375, 0.0],
      }},
      chuva_futura_6h: [
        {{
          inicio_utc_s: 1798725600,
          mm_esperado: 0.5,
          mm_p90: 2.0,
          prob_0p2mm: 0.5,
          prob_2mm: 0.125,
          prob_10mm: 0.0,
        }},
      ],
      chuva_futura_24h: [
        {{
          data_local: "2026-12-31",
          mm_esperado: 1.0,
          mm_p90: 4.0,
          prob_0p2mm: 0.5,
          prob_2mm: 0.25,
          prob_10mm: 0.0,
        }},
      ],
      atmosfera_futura: {{
        timestamp_utc_s: [1798725600, 1798729200],
        temp_c: [25.0, 26.5],
        ponto_orvalho_c: [14.0, 13.5],
        umidade_pct: [50.0, 45.0],
        vpd_kpa: [1.5, 1.75],
        vento_kmh: [12.0, 14.0],
        direcao_vento_graus: [90.0, 95.0],
        radiacao_solar_wm2: [700.0, 800.0],
        transmissividade_solar: [0.75, 0.75],
        evaporacao_potencial_mm_h: [0.5, 0.625],
      }},
      raios_futuros_6h: [
        {{
          inicio_utc_s: 1798725600,
          prob_raio_25km_n2: 0.25,
          prob_raio_15km_n2: 0.125,
          prob_tempestade_25km_n10: 0.0625,
        }},
      ],
      raios_diurnos: [
        {{
          data_local: "2026-12-31",
          prob_raio_25km_n2: 0.25,
          prob_raio_15km_n2: 0.125,
          prob_tempestade_25km_n10: 0.0625,
        }},
      ],
    }},
  ],
}});

const digestBuf = await crypto.subtle.digest("SHA-256", bytesShard);
const shaHex = Array.from(new Uint8Array(digestBuf))
  .map((b) => b.toString(16).padStart(2, "0"))
  .join("");

const estadoObj = {{
  gerado_em: "2026-12-31T14:08:12Z",
  data_inicial_local: "2026-12-31",
  inclui_weathernext_3: true,
  degradado: false,
  total_pilares_ativos: 12,
  fontes_ausentes: [],
  saude_fontes: [
    {{
      fonte_id: "weathernext_3",
      status: StatusSaudeFonteDinamica_Enum.OK,
      verificado_em: "2026-12-31T14:08:00Z",
      ultima_coleta_valida_em: "2026-12-31T14:00:00Z",
      detalhe: "gcs zarr v3 ok",
    }},
  ],
  shards: [
    {{
      shard_id: 2,
      caminho_relativo_versionado: `v2/consenso/shards/s02.binarypb?v=${{shaHex}}`,
    }},
  ],
  resumos_picos: [
    {{
      croqui_uid: "V1StGXR8_Z5jdH",
      shard_id: 2,
      chuva_passada_24h_mm: 1.5,
      chuva_passada_72h_mm: 12.5,
      dias: [
        {{
          prob_chuva_2mm: 0.125,
          chuva_mm: 1.0,
          prob_raio_25km_n2: 0.25,
          temp_min_c: 16.0,
          temp_max_c: 27.5,
        }},
      ],
    }},
  ],
}};
const bytesEstado = codificarEstadoConsensoClima(estadoObj);

const bytesIndice = codificarIndiceDinamico({{
  gerado_em: "2026-12-31T14:10:00Z",
  bolhas_chuva: [
    {{
      id: "chuva-1",
      lat: -19.35,
      lon: -43.61,
      intensidade_mm_h: 3.5,
      deslocamento_rumo_graus: 45,
      deslocamento_kmh: 18,
      fonte_deslocamento: FonteDeslocamentoChuva_Enum.RADAR,
      contorno_externo_lon_lat_graus: [-43.7, -19.4, -43.5, -19.4, -43.6, -19.3],
      nucleos_intensos: [{{ lon_lat_graus: [-43.65, -19.36, -43.58, -19.36, -43.61, -19.33] }}],
      rastros_passados: [{{ horas_atras: 1, contorno_lon_lat_graus: [-43.8, -19.5, -43.6, -19.5, -43.7, -19.4] }}],
    }},
  ],
  bolhas_incendio: [],
  chuva_24h_por_pico: [
    {{
      pico_id: "br_mg_serra_do_cipo",
      status: StatusMedicaoChuvaDinamico_Enum.MEDIDO,
      mm: 0.0,
      estacao_nome: "Santana do Riacho",
      distancia_km: 7.2,
      leitura_em: "2026-12-31T14:00:00Z",
    }},
  ],
  picos_sob_radar: ["br_mg_serra_do_cipo"],
  saude_fontes: estadoObj.saude_fontes,
  resumos_picos: [
    {{
      pico_id: "br_mg_serra_do_cipo",
      atualizado_em: "2026-12-31T14:10:00Z",
      alerta_inmet_maximo: NivelAlertaInmet_Enum.PERIGO_POTENCIAL,
      arquivos: [
        {{
          tipo: TipoArtefatoDinamico_Enum.COMUNIDADE,
          caminho_relativo: "v1/picos/br_mg_serra_do_cipo/comunidade.binarypb",
          checksum_sha256: shaHex,
        }},
      ],
      alertas_inmet: [
        {{
          id_aviso: "INMET-001",
          nivel: NivelAlertaInmet_Enum.PERIGO_POTENCIAL,
          evento: "Chuvas Intensas",
          inicio_utc: "2026-12-31T15:00:00Z",
          fim_utc: "2027-01-01T13:00:00Z",
          descricao: "Chuva entre 20 e 30 mm/h.",
          riscos: ["Corte de energia", "Alagamentos"],
        }},
      ],
    }},
  ],
  consenso_gerado_em: estadoObj.gerado_em,
  consenso_data_inicial_local: estadoObj.data_inicial_local,
  consenso_degradado: false,
  shards_consenso: estadoObj.shards,
  consensos_picos: estadoObj.resumos_picos,
}});

const bytesParceiros = codificarCatalogoPicosParceiros({{
  gerado_em: "2026-12-31T14:00:00Z",
  picos: [
    {{
      uid: "PrcUid12345678",
      nome: "Pedra do Baú",
      cidade: "São Bento do Sapucaí",
      estado: "SP",
      pais_iso2: "BR",
      latitude: -22.6889,
      longitude: -45.6594,
      altitude_m: 1950.5,
      origem: "dapraescalar",
    }},
  ],
}});

await Deno.writeFile({json.dumps(arq_shard_ts.as_posix())}, bytesShard);
await Deno.writeFile({json.dumps(arq_estado_ts.as_posix())}, bytesEstado);
await Deno.writeFile({json.dumps(arq_indice_ts.as_posix())}, bytesIndice);
await Deno.writeFile({json.dumps(arq_parceiros_ts.as_posix())}, bytesParceiros);
const recShard = decodificarShardConsensoClima(bytesShard);
const recEstado = decodificarEstadoConsensoClima(bytesEstado);
const recIndice = decodificarIndiceDinamico(bytesIndice);
const recParceiros = decodificarCatalogoPicosParceiros(bytesParceiros);
console.log(JSON.stringify({{
  shaHex,
  nanPreservado: Number.isNaN(recShard.picos[0].chuva_passada_120h_mm) && Number.isNaN(recShard.picos[0].atmosfera_passada_3h?.temp_c[1]),
  shardIdEstado: recEstado.shards[0].shard_id,
  alertaInmet: recIndice.resumos_picos[0].alertas_inmet[0].id_aviso,
  parceiroUid: recParceiros.picos[0].uid,
}}));
""",
        encoding="utf-8",
    )
    saida_ts = json.loads(_executar_deno(["run", "--allow-write", str(script_ts)]))
    assert saida_ts["nanPreservado"] is True
    assert saida_ts["shardIdEstado"] == 2
    assert saida_ts["alertaInmet"] == "INMET-001"
    assert saida_ts["parceiroUid"] == "PrcUid12345678"

    bytes_shard_ts = arq_shard_ts.read_bytes()
    bytes_estado_ts = arq_estado_ts.read_bytes()
    bytes_ind_ts = arq_indice_ts.read_bytes()
    bytes_parc_ts = arq_parceiros_ts.read_bytes()

    # 1. Paridade binária TS -> Python
    shard_py = dinamico_pb2.ShardConsensoClima()
    shard_py.ParseFromString(bytes_shard_ts)
    assert shard_py.shard_id == 2
    assert math.isnan(shard_py.picos[0].chuva_passada_120h_mm)
    assert math.isnan(shard_py.picos[0].atmosfera_passada_3h.temp_c[1])
    assert list(shard_py.picos[0].atmosfera_futura.timestamp_utc_s) == [1798725600, 1798729200]
    assert shard_py.SerializeToString() == bytes_shard_ts
    assert hashlib.sha256(shard_py.SerializeToString()).hexdigest() == saida_ts["shaHex"]

    estado_py = dinamico_pb2.EstadoConsensoClima()
    estado_py.ParseFromString(bytes_estado_ts)
    assert estado_py.total_pilares_ativos == 12
    assert estado_py.SerializeToString() == bytes_estado_ts

    ind_py = dinamico_pb2.IndiceDinamico()
    ind_py.ParseFromString(bytes_ind_ts)
    assert ind_py.consenso_data_inicial_local == "2026-12-31"
    assert ind_py.shards_consenso[0].caminho_relativo_versionado == (
        f"v2/consenso/shards/s02.binarypb?v={saida_ts['shaHex']}"
    )
    assert ind_py.resumos_picos[0].alertas_inmet[0].id_aviso == "INMET-001"
    assert ind_py.SerializeToString() == bytes_ind_ts

    parc_py = picos_parceiros_pb2.CatalogoPicosParceiros()
    parc_py.ParseFromString(bytes_parc_ts)
    assert parc_py.picos[0].uid == "PrcUid12345678"
    assert parc_py.picos[0].latitude == -22.6889
    assert parc_py.SerializeToString() == bytes_parc_ts

    # 2. Paridade binária TS/Python -> Dart (round-trip byte-a-byte)
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Executável 'dart' não encontrado no PATH"
    candidatos_pkg = [
        Path(p) / "global_packages" / "protoc_plugin" / ".dart_tool" / "package_config.json"
        for p in (
            os.environ.get("PUB_CACHE"),
            str(Path(os.environ["LOCALAPPDATA"]) / "Pub" / "Cache")
            if "LOCALAPPDATA" in os.environ
            else None,
            str(Path.home() / ".pub-cache"),
        )
        if p
    ]
    candidatos_pkg.append(raiz_api.parent.parent / ".dart_tool" / "package_config.json")
    pkg_config = next((c for c in candidatos_pkg if c.exists()), None)
    assert pkg_config is not None, (
        f"package_config.json com package:protobuf não encontrado em: {candidatos_pkg}"
    )

    arq_shard_dart = tmp_path / "shard_consenso_dart.binarypb"
    arq_estado_dart = tmp_path / "estado_consenso_dart.binarypb"
    arq_ind_dart = tmp_path / "indice_dinamico_dart.binarypb"
    arq_parc_dart = tmp_path / "picos_parceiros_dart.binarypb"
    arq_dart = tmp_path / "validar_dinamico_v2.dart"
    arq_dart.write_text(
        f"""
import 'dart:io';
import '{(raiz_api / "proto" / "generated" / "dinamico.pb.dart").as_uri()}';
import '{(raiz_api / "proto" / "generated" / "picos_parceiros.pb.dart").as_uri()}';

void main() {{
  final shard = ShardConsensoClima.fromBuffer(File({json.dumps(arq_shard_ts.as_posix())}).readAsBytesSync());
  final estado = EstadoConsensoClima.fromBuffer(File({json.dumps(arq_estado_ts.as_posix())}).readAsBytesSync());
  final ind = IndiceDinamico.fromBuffer(File({json.dumps(arq_indice_ts.as_posix())}).readAsBytesSync());
  final parc = CatalogoPicosParceiros.fromBuffer(File({json.dumps(arq_parceiros_ts.as_posix())}).readAsBytesSync());

  if (!shard.picos.first.chuvaPassada120hMm.isNaN ||
      !shard.picos.first.atmosferaPassada3h.tempC[1].isNaN) {{
    throw StateError('NaN nao preservado no Dart');
  }}
  if (shard.picos.first.chuvaPassada6h.first.proveniencia !=
      SeloProvenienciaChuvaPassada_Enum.HIBRIDO_CEMADEN) {{
    throw StateError('Proveniencia divergente no Dart');
  }}
  if (ind.shardsConsenso.first.caminhoRelativoVersionado !=
      'v2/consenso/shards/s02.binarypb?v={saida_ts["shaHex"]}') {{
    throw StateError('Caminho versionado do shard divergente no Dart');
  }}
  if (ind.resumosPicos.first.alertasInmet.first.idAviso != 'INMET-001') {{
    throw StateError('Alerta INMET ausente no IndiceDinamico Dart');
  }}
  if (parc.picos.first.uid != 'PrcUid12345678') {{
    throw StateError('Pico parceiro divergente no Dart');
  }}
  File({json.dumps(arq_shard_dart.as_posix())}).writeAsBytesSync(shard.writeToBuffer());
  File({json.dumps(arq_estado_dart.as_posix())}).writeAsBytesSync(estado.writeToBuffer());
  File({json.dumps(arq_ind_dart.as_posix())}).writeAsBytesSync(ind.writeToBuffer());
  File({json.dumps(arq_parc_dart.as_posix())}).writeAsBytesSync(parc.writeToBuffer());
}}
""",
        encoding="utf-8",
    )
    proc_dart = subprocess.run(
        [binario_dart, "run", f"--packages={pkg_config}", str(arq_dart)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert proc_dart.returncode == 0, f"Erro Dart: {proc_dart.stderr}\n{proc_dart.stdout}"
    assert arq_shard_dart.read_bytes() == bytes_shard_ts
    assert arq_estado_dart.read_bytes() == bytes_estado_ts
    assert arq_ind_dart.read_bytes() == bytes_ind_ts
    assert arq_parc_dart.read_bytes() == bytes_parc_ts


def test_pacote_traducao_croqui_paridade_tripla_ts_python_e_dart(tmp_path: Path) -> None:
    """
    Valida paridade binária e semântica real entre TypeScript (Deno), Python e Dart
    para `PacoteTraducaoCroqui` em `traducao_croqui.proto` (mapas `Record<string, string>`
    e `Record<string, TraducaoEntidade>`, UTF-8 CJK/RTL, `PrecomputadosTraducaoCroqui` e
    presença `IMPLICIT`).
    """
    import os

    raiz_api = Path(__file__).resolve().parent.parent
    dir_ts = tmp_path / "ts"
    compilar_protos_para_ts(raiz_api / "proto", dir_ts)

    # Garante separação em traducao_croqui.ts e que nenhuma submensagem sintética *_Entry vazou
    conteudo_croqui_ts = (dir_ts / "croqui.ts").read_text(encoding="utf-8")
    assert "PacoteTraducaoCroqui" not in conteudo_croqui_ts
    assert "idiomas_traducao_disponiveis: string[];" in conteudo_croqui_ts

    conteudo_trad_ts = (dir_ts / "traducao_croqui.ts").read_text(encoding="utf-8")
    assert "CamposEntry" not in conteudo_trad_ts
    assert "EntidadesEntry" not in conteudo_trad_ts
    assert "campos: Record<string, string>;" in conteudo_trad_ts
    assert "entidades: Record<string, TraducaoEntidade>;" in conteudo_trad_ts

    arq_ts_bin = tmp_path / "traducao_ja_ts.binarypb"
    script_ts = tmp_path / "emitir_traducao.ts"
    script_ts.write_text(
        f"""
import {{
  codificarPacoteTraducaoCroqui,
  decodificarPacoteTraducaoCroqui,
  OrigemTraducaoPacote_Enum,
}} from "./ts/traducao_croqui.ts";

const bytesPacote = codificarPacoteTraducaoCroqui({{
  croqui_uid: "Cj7ql1orkaqEyg",
  idioma: "ja",
  idioma_original: "pt-BR",
  precomputados: {{
    origem_geral: OrigemTraducaoPacote_Enum.MISTA_IA_E_HUMANA,
    contem_traducao_desatualizada: true,
    total_campos_traduzidos: 3,
    total_campos_desatualizados: 1,
  }},
  entidades: {{
    "ViaUid12345678": {{
      campos: {{
        descricao: "石灰岩のオーバーハングにある技術的な核心。",
        tipo_ancoragem: "リング付きダブルボルト",
      }},
    }},
    "Cj7ql1orkaqEyg": {{
      campos: {{
        resumo: "ミナスジェライス州の石灰岩エリア (العربية).",
      }},
    }},
  }},
}});

await Deno.writeFile({json.dumps(arq_ts_bin.as_posix())}, bytesPacote);
const rec = decodificarPacoteTraducaoCroqui(bytesPacote);
console.log(JSON.stringify({{
  idioma: rec.idioma,
  resumo: rec.entidades["Cj7ql1orkaqEyg"].campos["resumo"],
  desatualizada: rec.precomputados?.contem_traducao_desatualizada,
  origemGeral: rec.precomputados?.origem_geral,
}}));
""",
        encoding="utf-8",
    )
    saida_ts = json.loads(_executar_deno(["run", "--allow-write", str(script_ts)]))
    assert saida_ts == {
        "idioma": "ja",
        "resumo": "ミナスジェライス州の石灰岩エリア (العربية).",
        "desatualizada": True,
        "origemGeral": 2,
    }

    bytes_ts = arq_ts_bin.read_bytes()

    # 1. Validação em Python com paridade binária determinística
    pacote_py = traducao_croqui_pb2.PacoteTraducaoCroqui()
    pacote_py.ParseFromString(bytes_ts)
    assert pacote_py.croqui_uid == "Cj7ql1orkaqEyg"
    assert pacote_py.idioma == "ja"
    assert pacote_py.idioma_original == "pt-BR"
    assert (
        pacote_py.precomputados.origem_geral
        == traducao_croqui_pb2.OrigemTraducaoPacote.MISTA_IA_E_HUMANA
    )
    assert pacote_py.precomputados.contem_traducao_desatualizada is True
    assert pacote_py.precomputados.total_campos_traduzidos == 3
    assert pacote_py.precomputados.total_campos_desatualizados == 1
    assert (
        pacote_py.entidades["Cj7ql1orkaqEyg"].campos["resumo"]
        == "ミナスジェライス州の石灰岩エリア (العربية)."
    )
    assert (
        pacote_py.entidades["ViaUid12345678"].campos["tipo_ancoragem"] == "リング付きダブルボルト"
    )
    assert pacote_py.SerializeToString(deterministic=True) == bytes_ts

    # 2. Validação real em Dart (TS -> Dart -> round-trip lido de volta pelo Python!)
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Executável 'dart' não encontrado no PATH"
    candidatos_pkg = [
        Path(p) / "global_packages" / "protoc_plugin" / ".dart_tool" / "package_config.json"
        for p in (
            os.environ.get("PUB_CACHE"),
            str(Path(os.environ["LOCALAPPDATA"]) / "Pub" / "Cache")
            if "LOCALAPPDATA" in os.environ
            else None,
            str(Path.home() / ".pub-cache"),
        )
        if p
    ]
    candidatos_pkg.append(raiz_api.parent.parent / ".dart_tool" / "package_config.json")
    pkg_config = next((c for c in candidatos_pkg if c.exists()), None)
    assert pkg_config is not None

    arq_dart_bin = tmp_path / "traducao_ja_dart.binarypb"
    arq_dart = tmp_path / "validar_traducao.dart"
    arq_dart.write_text(
        f"""
import 'dart:io';
import '{(raiz_api / "proto" / "generated" / "traducao_croqui.pb.dart").as_uri()}';

void main() {{
  final pacote = PacoteTraducaoCroqui.fromBuffer(
    File({json.dumps(arq_ts_bin.as_posix())}).readAsBytesSync(),
  );
  final texto = pacote.entidades['ViaUid12345678']?.campos['tipo_ancoragem'];
  if (pacote.idioma != 'ja' ||
      texto != 'リング付きダブルボルト' ||
      pacote.precomputados.origemGeral != OrigemTraducaoPacote_Enum.MISTA_IA_E_HUMANA ||
      !pacote.precomputados.contemTraducaoDesatualizada) {{
    throw StateError('PacoteTraducaoCroqui divergente no Dart');
  }}
  File({json.dumps(arq_dart_bin.as_posix())}).writeAsBytesSync(pacote.writeToBuffer());
}}
""",
        encoding="utf-8",
    )
    proc_dart = subprocess.run(
        [binario_dart, "run", f"--packages={pkg_config}", str(arq_dart)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert proc_dart.returncode == 0, f"Erro Dart: {proc_dart.stderr}\n{proc_dart.stdout}"
    pacote_de_dart = traducao_croqui_pb2.PacoteTraducaoCroqui()
    pacote_de_dart.ParseFromString(arq_dart_bin.read_bytes())
    assert pacote_de_dart == pacote_py


def test_compilar_protos_para_ts_suporta_map_string_casos_de_borda_e_rejeita_chave_nao_string(
    tmp_path: Path,
) -> None:
    """
    Valida casos de borda wire de `map<string, V>` (valor mensagem, escalar e enum;
    chave vazia `""`; ausência de tag 2; chaves duplicadas last-wins; chave `__proto__`;
    campos desconhecidos dentro da entrada; ordenação determinística) e rejeição fail-fast
    de chave de mapa não-string.
    """
    dir_proto = tmp_path / "proto_mapas"
    dir_proto.mkdir()
    (dir_proto / "mapas.proto").write_text(
        """
syntax = "proto3";
package teste;

enum NivelMapa {
  NIVEL_INDEFINIDO = 0;
  NIVEL_ALTO = 2;
}

message ItemMapa {
  string titulo = 1;
}

message ContainerMapas {
  map<string, ItemMapa> por_msg = 1;
  map<string, string> por_texto = 2;
  map<string, NivelMapa> por_enum = 3;
  map<string, int32> por_int = 4;
}
""",
        encoding="utf-8",
    )
    dir_ts = tmp_path / "ts_mapas"
    compilar_protos_para_ts(dir_proto, dir_ts)

    script_ts = tmp_path / "testar_mapas.ts"
    script_ts.write_text(
        """
import {
  codificarContainerMapas,
  decodificarContainerMapas,
  NivelMapa,
} from "./ts_mapas/mapas.ts";
import { EscritorWire } from "./ts_mapas/escritor_wire.ts";

// 1. Round-trip com chave vazia "", chave numérica "10"/"2", e valores default/preenchidos
const orig = {
  por_msg: {
    "": { titulo: "" },
    "10": { titulo: "Dez" },
    "2": { titulo: "Dois" },
  },
  por_texto: { "": "", b: "beta", a: "alfa" },
  por_enum: { alto: NivelMapa.NIVEL_ALTO, padrao: NivelMapa.NIVEL_INDEFINIDO },
  por_int: { zero: 0, cinco: 5 },
};
const bytesOrig = codificarContainerMapas(orig);
const bytesReordenado = codificarContainerMapas({
  por_msg: {
    "2": { titulo: "Dois" },
    "": { titulo: "" },
    "10": { titulo: "Dez" },
  },
  por_texto: { a: "alfa", "": "", b: "beta" },
  por_enum: { padrao: NivelMapa.NIVEL_INDEFINIDO, alto: NivelMapa.NIVEL_ALTO },
  por_int: { cinco: 5, zero: 0 },
});
const bytesDeterministicos =
  bytesOrig.length === bytesReordenado.length &&
  bytesOrig.every((b, idx) => b === bytesReordenado[idx]);
const recOrig = decodificarContainerMapas(bytesOrig);

// 2. Wire manual testando:
//    - ausência de tag 2 (valor default materializado em msg, string, enum e int32)
//    - chaves duplicadas (last-wins)
//    - chave "__proto__" (sem poluir Object.prototype)
//    - tag desconhecida (campo 99) dentro da submensagem de entrada
const esc = new EscritorWire();
// por_msg: chave "vazio" sem tag 2 e com tag desconhecida 99
esc.escreverSubmensagem(1, (sub) => {
  sub.escreverTag(1, 2);
  sub.escreverString("vazio");
  sub.escreverTag(99, 0);
  sub.escreverInt32(42);
});
// por_msg: duplicata "dup" -> primeira "um", segunda "dois" (last-wins)
esc.escreverSubmensagem(1, (sub) => {
  sub.escreverTag(1, 2);
  sub.escreverString("dup");
  sub.escreverSubmensagem(2, (v) => {
    v.escreverTag(1, 2);
    v.escreverString("um");
  });
});
esc.escreverSubmensagem(1, (sub) => {
  sub.escreverTag(1, 2);
  sub.escreverString("dup");
  sub.escreverSubmensagem(2, (v) => {
    v.escreverTag(1, 2);
    v.escreverString("dois");
  });
});
// por_msg: chave "__proto__"
esc.escreverSubmensagem(1, (sub) => {
  sub.escreverTag(1, 2);
  sub.escreverString("__proto__");
  sub.escreverSubmensagem(2, (v) => {
    v.escreverTag(1, 2);
    v.escreverString("seguro");
  });
});
// por_texto sem tag 2
esc.escreverSubmensagem(2, (sub) => {
  sub.escreverTag(1, 2);
  sub.escreverString("sem_val");
});
// por_enum sem tag 2
esc.escreverSubmensagem(3, (sub) => {
  sub.escreverTag(1, 2);
  sub.escreverString("sem_enum");
});
// por_int sem tag 2
esc.escreverSubmensagem(4, (sub) => {
  sub.escreverTag(1, 2);
  sub.escreverString("sem_int");
});

const recWire = decodificarContainerMapas(esc.finalizar());
const descProto = Object.getOwnPropertyDescriptor(recWire.por_msg, "__proto__");
const protoPoluido = ({} as Record<string, unknown>)["titulo"] !== undefined;

console.log(JSON.stringify({
  bytesDeterministicos,
  chaveVaziaMsg: recOrig.por_msg[""].titulo,
  chaveVaziaTexto: recOrig.por_texto[""],
  enumAlto: recOrig.por_enum["alto"],
  intCinco: recOrig.por_int["cinco"],
  chavesOrdenadas: Object.keys(recOrig.por_msg),
  semTag2MsgTitulo: recWire.por_msg["vazio"].titulo,
  dupLastWins: recWire.por_msg["dup"].titulo,
  protoOwnTitulo: descProto?.value?.titulo ?? null,
  protoPoluido,
  semTag2Texto: recWire.por_texto["sem_val"],
  semTag2Enum: recWire.por_enum["sem_enum"],
  semTag2Int: recWire.por_int["sem_int"],
}));
""",
        encoding="utf-8",
    )
    saida = json.loads(_executar_deno(["run", str(script_ts)]))
    assert saida == {
        "bytesDeterministicos": True,
        "chaveVaziaMsg": "",
        "chaveVaziaTexto": "",
        "enumAlto": 2,
        "intCinco": 5,
        "chavesOrdenadas": ["2", "10", ""],
        "semTag2MsgTitulo": "",
        "dupLastWins": "dois",
        "protoOwnTitulo": "seguro",
        "protoPoluido": False,
        "semTag2Texto": "",
        "semTag2Enum": 0,
        "semTag2Int": 0,
    }

    # Fail-fast para chave de mapa não-string (ex.: map<int32, string>)
    dir_invalido = tmp_path / "proto_mapa_int"
    dir_invalido.mkdir()
    (dir_invalido / "invalido.proto").write_text(
        """
syntax = "proto3";
package teste;
message MapaInt {
  map<int32, string> itens = 1;
}
""",
        encoding="utf-8",
    )
    with pytest.raises(ErroGeracaoProtoTs, match="map<string"):
        compilar_protos_para_ts(dir_invalido, tmp_path / "ts_invalido")


def test_presenca_explicita_edition_2023_com_heranca_e_sobrescrita_implicit(
    tmp_path: Path,
) -> None:
    """
    Valida que o gerador TS respeita `features.field_presence = EXPLICIT` em arquivos/mensagens
    Edition 2023 (distinguindo `0`/`""`/`false` de `undefined`) e honra sobrescrita
    `features.field_presence = IMPLICIT` em submensagens e campos.
    """
    dir_proto = tmp_path / "proto_presenca"
    dir_proto.mkdir()
    (dir_proto / "presenca.proto").write_text(
        """
edition = "2023";
option features.field_presence = EXPLICIT;
package teste;

message Nivel {
  enum Enum {
    INDEFINIDO = 0;
    BAIXO = 1;
  }
}

message MensagemExplicita {
  int32 delta = 1;
  string nota = 2;
  bool ativo = 3;
  Nivel.Enum nivel = 4;
  int32 contador_implicito = 5 [features.field_presence = IMPLICIT];

  message SubMensagem {
    int32 codigo = 1 [features.field_presence = IMPLICIT];
    int32 opcional_interno = 2;
  }

  SubMensagem sub = 6;
}
""",
        encoding="utf-8",
    )

    dir_ts = tmp_path / "ts_presenca"
    compilar_protos_para_ts(dir_proto, dir_ts)

    conteudo_ts = (dir_ts / "presenca.ts").read_text(encoding="utf-8")
    assert "  delta?: number;" in conteudo_ts
    assert "  nota?: string;" in conteudo_ts
    assert "  ativo?: boolean;" in conteudo_ts
    assert "  nivel?: Nivel_Enum;" in conteudo_ts
    assert "  contador_implicito: number;" in conteudo_ts
    assert "  codigo: number;" in conteudo_ts
    assert "  opcional_interno?: number;" in conteudo_ts

    script_ts = tmp_path / "rodar_presenca.ts"
    script_ts.write_text(
        """
import {
  codificarMensagemExplicita,
  decodificarMensagemExplicita,
  Nivel_Enum,
} from "./ts_presenca/presenca.ts";

const bytesPresentes = codificarMensagemExplicita({
  delta: 0,
  nota: "",
  ativo: false,
  nivel: Nivel_Enum.INDEFINIDO,
  contador_implicito: 0,
  sub: { codigo: 0, opcional_interno: 0 },
});
const recPresentes = decodificarMensagemExplicita(bytesPresentes);

const bytesAusentes = codificarMensagemExplicita({
  contador_implicito: 7,
  sub: { codigo: 3 },
});
const recAusentes = decodificarMensagemExplicita(bytesAusentes);

console.log(JSON.stringify({
  deltaPresente: recPresentes.delta,
  notaPresente: recPresentes.nota,
  ativoPresente: recPresentes.ativo,
  nivelPresente: recPresentes.nivel,
  subOpcionalPresente: recPresentes.sub?.opcional_interno,
  deltaAusente: recAusentes.delta === undefined,
  notaAusente: recAusentes.nota === undefined,
  ativoAusente: recAusentes.ativo === undefined,
  nivelAusente: recAusentes.nivel === undefined,
  contadorAusente: recAusentes.contador_implicito,
  subCodigo: recAusentes.sub?.codigo,
  subOpcionalAusente: recAusentes.sub?.opcional_interno === undefined,
}));
""",
        encoding="utf-8",
    )
    saida = json.loads(_executar_deno(["run", "--check", str(script_ts)]))
    assert saida == {
        "deltaPresente": 0,
        "notaPresente": "",
        "ativoPresente": False,
        "nivelPresente": 0,
        "subOpcionalPresente": 0,
        "deltaAusente": True,
        "notaAusente": True,
        "ativoAusente": True,
        "nivelAusente": True,
        "contadorAusente": 7,
        "subCodigo": 3,
        "subOpcionalAusente": True,
    }


def test_presenca_explicita_proto3_optional_distingue_zero_e_vazio_de_ausente(
    tmp_path: Path,
) -> None:
    """
    Valida que campos `optional` em `syntax = "proto3"` (`proto3_optional`) preservam
    presença explícita no TypeScript gerado para `0`, `""`, `false` e enum `0` vs `undefined`.
    """
    dir_proto = tmp_path / "proto3_opt"
    dir_proto.mkdir()
    (dir_proto / "opt.proto").write_text(
        """
syntax = "proto3";
package teste;

enum Cor {
  COR_INDEFINIDA = 0;
  VERDE = 1;
}

message Config {
  optional int32 delta = 1;
  optional string rotulo = 2;
  optional bool ligado = 3;
  optional Cor cor = 4;
  int32 normal = 5;
}
""",
        encoding="utf-8",
    )

    dir_ts = tmp_path / "ts_opt"
    compilar_protos_para_ts(dir_proto, dir_ts)

    script_ts = tmp_path / "rodar_opt.ts"
    script_ts.write_text(
        """
import { codificarConfig, decodificarConfig, Cor } from "./ts_opt/opt.ts";

const comZeros = decodificarConfig(codificarConfig({
  delta: 0,
  rotulo: "",
  ligado: false,
  cor: Cor.COR_INDEFINIDA,
  normal: 0,
}));
const semOpcionais = decodificarConfig(codificarConfig({ normal: 9 }));

console.log(JSON.stringify({
  comZerosDelta: comZeros.delta,
  comZerosRotulo: comZeros.rotulo,
  comZerosLigado: comZeros.ligado,
  comZerosCor: comZeros.cor,
  semDelta: semOpcionais.delta === undefined,
  semRotulo: semOpcionais.rotulo === undefined,
  semLigado: semOpcionais.ligado === undefined,
  semCor: semOpcionais.cor === undefined,
  normal: semOpcionais.normal,
}));
""",
        encoding="utf-8",
    )
    saida = json.loads(_executar_deno(["run", "--check", str(script_ts)]))
    assert saida == {
        "comZerosDelta": 0,
        "comZerosRotulo": "",
        "comZerosLigado": False,
        "comZerosCor": 0,
        "semDelta": True,
        "semRotulo": True,
        "semLigado": True,
        "semCor": True,
        "normal": 9,
    }


def test_presenca_explicita_nao_regressao_tipagem_modulos_existentes(tmp_path: Path) -> None:
    """
    Garante que o padrão raiz `padrao_pai = False` preserva os escalares obrigatórios nos
    módulos Edition 2023 existentes (`croqui.ts`, `indice.ts`, `beta.ts`, `serving.ts`,
    `croqui_experimental.ts`), sem convertê-los em opcionais (`?:`).
    """
    raiz_api = Path(__file__).resolve().parent.parent
    dir_ts = tmp_path / "ts_existentes"
    compilar_protos_para_ts(raiz_api / "proto", dir_ts)

    assert "  id: string;" in (dir_ts / "indice.ts").read_text(encoding="utf-8")
    assert "  nome: string;" in (dir_ts / "indice.ts").read_text(encoding="utf-8")
    assert "  uid: string;" in (dir_ts / "croqui.ts").read_text(encoding="utf-8")
    assert "  url: string;" in (dir_ts / "beta.ts").read_text(encoding="utf-8")
    assert "  versao_catalogo: string;" in (dir_ts / "indice.ts").read_text(encoding="utf-8")


def test_comunidade_pico_paridade_tripla_ts_python_e_dart(tmp_path: Path) -> None:
    """
    Valida paridade binária e semântica real entre TypeScript (Deno), Python e Dart
    para `ComunidadePico`, incluindo `VotoGrauComunidade.delta_grau = 0` vs ausente
    (`features.field_presence = EXPLICIT`) e `TipoArtefatoDinamico.COMUNIDADE = 2`.
    """
    import os

    from proto.generated import dinamico_pb2

    raiz_api = Path(__file__).resolve().parent.parent
    dir_ts = tmp_path / "ts_comunidade"
    compilar_protos_para_ts(raiz_api / "proto", dir_ts)

    arq_com_ts = tmp_path / "comunidade_pico_ts.binarypb"
    script_ts = tmp_path / "emitir_comunidade.ts"
    script_ts.write_text(
        f"""
import {{
  CategoriaAlertaComunidade_Enum,
  codificarComunidadePico,
  decodificarComunidadePico,
  TipoArtefatoDinamico_Enum,
  TipoAscensaoComunidade_Enum,
}} from "./ts_comunidade/dinamico.ts";

const bytesComunidade = codificarComunidadePico({{
  pico_id: "br_mg_serra_do_cipo",
  gerado_em: "2026-12-24T04:00:00Z",
  escaladas: [
    {{
      escalada_uid: "escUid12345678",
      votos_grau: [
        {{
          autor_id_publico: "autorAlpha1234",
          delta_grau: 0,
          grau_sugerido: 25,
          tipo_ascensao: TipoAscensaoComunidade_Enum.A_VISTA,
          criado_em: "2026-12-24T03:00:00Z",
        }},
        {{
          autor_id_publico: "autorBeta12345",
          tipo_ascensao: TipoAscensaoComunidade_Enum.FLASH,
          criado_em: "2026-12-24T03:10:00Z",
        }},
      ],
      comentarios: [
        {{
          uid: "11111111-1111-4111-8111-111111111111",
          autor_id_publico: "autorAlpha1234",
          autor_nome_publico: "Renato",
          autor_avatar_url: "https://serving.arestaclimb.com/perfil/autorAlpha1234/avatar.webp?v=1",
          tipo_ascensao: TipoAscensaoComunidade_Enum.A_VISTA,
          texto: "Crux protegido com grampo novo.",
          criado_em: "2026-12-24T03:00:00Z",
        }},
      ],
      alertas_ativos: [
        {{
          uid: "alertaUid12345",
          categoria: CategoriaAlertaComunidade_Enum.FAUNA,
          detalhe: "Marimbondos na P2",
          autor_id_publico: "autorAlpha1234",
          autor_nome_publico: "Renato",
          criado_em: "2026-12-24T03:05:00Z",
          confirmadores_uids: ["autorAlpha1234", "autorBeta12345"],
        }},
      ],
    }},
  ],
}});

await Deno.writeFile({json.dumps(arq_com_ts.as_posix())}, bytesComunidade);
const rec = decodificarComunidadePico(bytesComunidade);
console.log(JSON.stringify({{
  enumComunidade: TipoArtefatoDinamico_Enum.COMUNIDADE,
  voto0Delta: rec.escaladas[0].votos_grau[0].delta_grau,
  voto0Grau: rec.escaladas[0].votos_grau[0].grau_sugerido,
  voto1DeltaAusente: rec.escaladas[0].votos_grau[1].delta_grau === undefined,
  voto1GrauAusente: rec.escaladas[0].votos_grau[1].grau_sugerido === undefined,
  confirmadores: rec.escaladas[0].alertas_ativos[0].confirmadores_uids,
}}));
""",
        encoding="utf-8",
    )
    saida_ts = json.loads(_executar_deno(["run", "--check", "--allow-write", str(script_ts)]))
    assert saida_ts == {
        "enumComunidade": 2,
        "voto0Delta": 0,
        "voto0Grau": 25,
        "voto1DeltaAusente": True,
        "voto1GrauAusente": True,
        "confirmadores": ["autorAlpha1234", "autorBeta12345"],
    }

    bytes_ts = arq_com_ts.read_bytes()

    # Python: paridade byte-a-byte e distinção HasField("delta_grau")
    com_py = dinamico_pb2.ComunidadePico()
    com_py.ParseFromString(bytes_ts)
    assert com_py.pico_id == "br_mg_serra_do_cipo"
    voto0, voto1 = com_py.escaladas[0].votos_grau
    assert voto0.HasField("delta_grau")
    assert voto0.delta_grau == 0
    assert voto0.HasField("grau_sugerido")
    assert voto0.grau_sugerido == 25
    assert not voto1.HasField("delta_grau")
    assert not voto1.HasField("grau_sugerido")
    assert com_py.SerializeToString() == bytes_ts

    # Dart: paridade byte-a-byte e distinção hasDeltaGrau()
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Executável 'dart' não encontrado no PATH"
    candidatos_pkg = [
        Path(p) / "global_packages" / "protoc_plugin" / ".dart_tool" / "package_config.json"
        for p in (
            os.environ.get("PUB_CACHE"),
            str(Path(os.environ["LOCALAPPDATA"]) / "Pub" / "Cache")
            if "LOCALAPPDATA" in os.environ
            else None,
            str(Path.home() / ".pub-cache"),
        )
        if p
    ]
    candidatos_pkg.append(raiz_api.parent.parent / ".dart_tool" / "package_config.json")
    pkg_config = next((c for c in candidatos_pkg if c.exists()), None)
    assert pkg_config is not None

    arq_com_dart = tmp_path / "comunidade_pico_dart.binarypb"
    arq_dart = tmp_path / "validar_comunidade.dart"
    arq_dart.write_text(
        f"""
import 'dart:io';
import '{(raiz_api / "proto" / "generated" / "dinamico.pb.dart").as_uri()}';

void main() {{
  final com = ComunidadePico.fromBuffer(File({json.dumps(arq_com_ts.as_posix())}).readAsBytesSync());
  final voto0 = com.escaladas.first.votosGrau[0];
  final voto1 = com.escaladas.first.votosGrau[1];
  if (!voto0.hasDeltaGrau() || voto0.deltaGrau != 0) {{
    throw StateError('delta_grau == 0 nao preservado no Dart');
  }}
  if (voto1.hasDeltaGrau() || voto1.hasGrauSugerido()) {{
    throw StateError('ausencia de delta_grau/grau_sugerido nao preservada no Dart');
  }}
  if (TipoArtefatoDinamico_Enum.COMUNIDADE.value != 2) {{
    throw StateError('TipoArtefatoDinamico.COMUNIDADE divergente no Dart');
  }}
  File({json.dumps(arq_com_dart.as_posix())}).writeAsBytesSync(com.writeToBuffer());
}}
""",
        encoding="utf-8",
    )
    proc_dart = subprocess.run(
        [binario_dart, "run", f"--packages={pkg_config}", str(arq_dart)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert proc_dart.returncode == 0, f"Erro Dart: {proc_dart.stderr}\n{proc_dart.stdout}"
    assert arq_com_dart.read_bytes() == bytes_ts
