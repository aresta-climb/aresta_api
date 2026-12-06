# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

from __future__ import annotations

import json
import shutil
import subprocess
from pathlib import Path

import pytest

from aresta_api.proto.generated import beta_pb2, croqui_pb2, indice_pb2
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
    trilha = setor.trilhas.add()
    trilha.nome = "Trilha Principal"
    trilha.tempo_aproximacao = "15 min"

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
