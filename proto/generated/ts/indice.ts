// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



import { Coordenada, codificarCoordenadaEscritor, decodificarCoordenadaLeitor } from "./croqui.ts";
import { EscritorWire, codificarTimestampProtobufEscritor } from "./escritor_wire.ts";
import { LeitorWire, TimestampProtobuf, decodificarTimestampProtobufLeitor } from "./leitor_wire.ts";

export interface Indice {
  croquis: ResumoCroqui[];
  versao_catalogo: string;
}

export function decodificarIndiceLeitor(leitor: LeitorWire): Indice {
  const msg: Indice = {
    croquis: [],
    versao_catalogo: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 2:
        msg.croquis.push(decodificarResumoCroquiLeitor(leitor.criarSubleitor()));
        break;
      case 3:
        msg.versao_catalogo = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarIndice(bytes: Uint8Array): Indice {
  return decodificarIndiceLeitor(new LeitorWire(bytes));
}

export function codificarIndiceEscritor(
  msg: Indice,
  escritor: EscritorWire,
): void {
  for (const item of msg.croquis) {
    escritor.escreverSubmensagem(2, (sub) => codificarResumoCroquiEscritor(item, sub));
  }
  if (msg.versao_catalogo.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.versao_catalogo);
  }
}

export function codificarIndice(msg: Indice): Uint8Array {
  const escritor = new EscritorWire();
  codificarIndiceEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PrecomputadosResumoCroqui {
  total_escaladas: number;
  total_setores: number;
  total_grupos: number;
  total_esportivas: number;
  total_moveis: number;
  total_boulders: number;
  total_multiplas_enfiadas: number;
  total_highlines: number;
  tamanho_download_bytes: number;
  nota_qualidade: number;
}

export function decodificarPrecomputadosResumoCroquiLeitor(leitor: LeitorWire): PrecomputadosResumoCroqui {
  const msg: PrecomputadosResumoCroqui = {
    total_escaladas: 0,
    total_setores: 0,
    total_grupos: 0,
    total_esportivas: 0,
    total_moveis: 0,
    total_boulders: 0,
    total_multiplas_enfiadas: 0,
    total_highlines: 0,
    tamanho_download_bytes: 0,
    nota_qualidade: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.total_escaladas = leitor.lerInt32();
        break;
      case 2:
        msg.total_setores = leitor.lerInt32();
        break;
      case 3:
        msg.total_grupos = leitor.lerInt32();
        break;
      case 4:
        msg.total_esportivas = leitor.lerInt32();
        break;
      case 5:
        msg.total_moveis = leitor.lerInt32();
        break;
      case 6:
        msg.total_boulders = leitor.lerInt32();
        break;
      case 7:
        msg.total_multiplas_enfiadas = leitor.lerInt32();
        break;
      case 8:
        msg.total_highlines = leitor.lerInt32();
        break;
      case 9:
        msg.tamanho_download_bytes = leitor.lerInt64();
        break;
      case 10:
        msg.nota_qualidade = leitor.lerInt32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPrecomputadosResumoCroqui(bytes: Uint8Array): PrecomputadosResumoCroqui {
  return decodificarPrecomputadosResumoCroquiLeitor(new LeitorWire(bytes));
}

export function codificarPrecomputadosResumoCroquiEscritor(
  msg: PrecomputadosResumoCroqui,
  escritor: EscritorWire,
): void {
  if (msg.total_escaladas !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.total_escaladas);
  }
  if (msg.total_setores !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.total_setores);
  }
  if (msg.total_grupos !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.total_grupos);
  }
  if (msg.total_esportivas !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.total_esportivas);
  }
  if (msg.total_moveis !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.total_moveis);
  }
  if (msg.total_boulders !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.total_boulders);
  }
  if (msg.total_multiplas_enfiadas !== 0) {
    escritor.escreverTag(7, 0);
    escritor.escreverInt32(msg.total_multiplas_enfiadas);
  }
  if (msg.total_highlines !== 0) {
    escritor.escreverTag(8, 0);
    escritor.escreverInt32(msg.total_highlines);
  }
  if (msg.tamanho_download_bytes !== 0) {
    escritor.escreverTag(9, 0);
    escritor.escreverInt64(msg.tamanho_download_bytes);
  }
  if (msg.nota_qualidade !== 0) {
    escritor.escreverTag(10, 0);
    escritor.escreverInt32(msg.nota_qualidade);
  }
}

export function codificarPrecomputadosResumoCroqui(msg: PrecomputadosResumoCroqui): Uint8Array {
  const escritor = new EscritorWire();
  codificarPrecomputadosResumoCroquiEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ResumoCroqui {
  id: string;
  croqui_uid: string;
  nome: string;
  resumo: string;
  cidade: string;
  estado: string;
  descricao: string;
  caminho_relativo: string;
  checksum_sha256_croqui: string;
  checksum_sha256_thumbnail: string;
  timestamp_update?: TimestampProtobuf;
  localizacao?: Coordenada;
  precomputados?: PrecomputadosResumoCroqui;
}

export function decodificarResumoCroquiLeitor(leitor: LeitorWire): ResumoCroqui {
  const msg: ResumoCroqui = {
    id: "",
    croqui_uid: "",
    nome: "",
    resumo: "",
    cidade: "",
    estado: "",
    descricao: "",
    caminho_relativo: "",
    checksum_sha256_croqui: "",
    checksum_sha256_thumbnail: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.id = leitor.lerString();
        break;
      case 12:
        msg.croqui_uid = leitor.lerString();
        break;
      case 2:
        msg.nome = leitor.lerString();
        break;
      case 13:
        msg.resumo = leitor.lerString();
        break;
      case 14:
        msg.cidade = leitor.lerString();
        break;
      case 15:
        msg.estado = leitor.lerString();
        break;
      case 3:
        msg.descricao = leitor.lerString();
        break;
      case 5:
        msg.caminho_relativo = leitor.lerString();
        break;
      case 6:
        msg.checksum_sha256_croqui = leitor.lerString();
        break;
      case 8:
        msg.checksum_sha256_thumbnail = leitor.lerString();
        break;
      case 9:
        msg.timestamp_update = decodificarTimestampProtobufLeitor(leitor.criarSubleitor());
        break;
      case 10:
        msg.localizacao = decodificarCoordenadaLeitor(leitor.criarSubleitor());
        break;
      case 11:
        msg.precomputados = decodificarPrecomputadosResumoCroquiLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarResumoCroqui(bytes: Uint8Array): ResumoCroqui {
  return decodificarResumoCroquiLeitor(new LeitorWire(bytes));
}

export function codificarResumoCroquiEscritor(
  msg: ResumoCroqui,
  escritor: EscritorWire,
): void {
  if (msg.id.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.id);
  }
  if (msg.nome.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.descricao);
  }
  if (msg.caminho_relativo.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.caminho_relativo);
  }
  if (msg.checksum_sha256_croqui.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.checksum_sha256_croqui);
  }
  if (msg.checksum_sha256_thumbnail.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.checksum_sha256_thumbnail);
  }
  if (msg.timestamp_update !== undefined) {
    const valor = msg.timestamp_update;
    escritor.escreverSubmensagem(9, (sub) => codificarTimestampProtobufEscritor(valor, sub));
  }
  if (msg.localizacao !== undefined) {
    const valor = msg.localizacao;
    escritor.escreverSubmensagem(10, (sub) => codificarCoordenadaEscritor(valor, sub));
  }
  if (msg.precomputados !== undefined) {
    const valor = msg.precomputados;
    escritor.escreverSubmensagem(11, (sub) => codificarPrecomputadosResumoCroquiEscritor(valor, sub));
  }
  if (msg.croqui_uid.length > 0) {
    escritor.escreverTag(12, 2);
    escritor.escreverString(msg.croqui_uid);
  }
  if (msg.resumo.length > 0) {
    escritor.escreverTag(13, 2);
    escritor.escreverString(msg.resumo);
  }
  if (msg.cidade.length > 0) {
    escritor.escreverTag(14, 2);
    escritor.escreverString(msg.cidade);
  }
  if (msg.estado.length > 0) {
    escritor.escreverTag(15, 2);
    escritor.escreverString(msg.estado);
  }
}

export function codificarResumoCroqui(msg: ResumoCroqui): Uint8Array {
  const escritor = new EscritorWire();
  codificarResumoCroquiEscritor(msg, escritor);
  return escritor.finalizar();
}
