// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



import { ColecaoCuradoriaBetas, MidiaBeta, codificarColecaoCuradoriaBetasEscritor, codificarMidiaBetaEscritor, decodificarColecaoCuradoriaBetasLeitor, decodificarMidiaBetaLeitor } from "./beta.ts";
import { EscritorWire } from "./escritor_wire.ts";
import { LeitorWire } from "./leitor_wire.ts";

export const TipoConteudo_Enum = {
  INDEFINIDO: 0,
  INLINE: 1,
  CAMINHO: 2,
} as const;
export type TipoConteudo_Enum = number;

export const CampoFormatoUi_Enum = {
  INDEFINIDO: 0,
  INLINE: 1,
  INVISIVEL: 2,
  TEXTO_CURTO: 3,
  TEXTO_LONGO: 4,
  MARKDOWN: 5,
  LATITUDE_E7: 6,
  LONGITUDE_E7: 7,
  IMAGEM: 8,
  NOME_ARQUIVO: 9,
} as const;
export type CampoFormatoUi_Enum = number;

export const MensagemFormatoUi_Enum = {
  INDEFINIDO: 0,
  SEPARADO: 1,
  INLINE: 2,
  ONEOF: 3,
  INVISIVEL: 4,
  ONEOF_CONTEUDO: 5,
  MAPA: 6,
  COORDENADA: 7,
  TRANSPARENTE: 8,
} as const;
export type MensagemFormatoUi_Enum = number;

export const Croqui_StatusDesenhoExtraivel_Enum = {
  INDEFINIDO: 0,
  NAO_TEM_DESENHO: 1,
  TEM_DESENHO_MAS_NAO_EXTRAIDO: 2,
  DESENHO_EXTRAIDO: 3,
} as const;
export type Croqui_StatusDesenhoExtraivel_Enum = number;

export const ModalidadeTrecho_Enum = {
  INDEFINIDO: 0,
  ESTRADA_PAVIMENTADA: 1,
  ESTRADA_TERRA: 2,
  ESTRADA_4X4: 3,
  TRILHA_FACIL: 4,
  TRILHA_INGREME: 5,
  TREPA_PEDRA_CABO: 6,
  RAPEL: 7,
} as const;
export type ModalidadeTrecho_Enum = number;

export const SentidoTrecho_Enum = {
  BIDIRECIONAL: 0,
  APENAS_ORIGEM_DESTINO: 1,
} as const;
export type SentidoTrecho_Enum = number;

export const TipoAcessoVeiculo_Enum = {
  INDEFINIDO: 0,
  PASSEIO: 1,
  ALTO: 2,
  QUATRO_POR_QUATRO: 3,
} as const;
export type TipoAcessoVeiculo_Enum = number;

export const TipoMarco_Enum = {
  INDEFINIDO: 0,
  ORIENTACAO_BIFURCACAO: 1,
  ANCORAGEM_RAPEL: 2,
  TRECHO_TECNICO: 3,
  PORTEIRA: 4,
  AGUA: 5,
  PERIGO: 6,
  SINAL_CELULAR: 7,
} as const;
export type TipoMarco_Enum = number;

export const CategoriaFeicaoOsm_Enum = {
  INDEFINIDO: 0,
  HIDROGRAFIA: 1,
  AGUA: 2,
  ROCHA_FALECIA: 3,
  MATA_VEGETACAO: 4,
  LIMITE_PARQUE: 5,
  VIA_PAVIMENTADA: 6,
  VIA_TERRA: 7,
  CAMINHO_TRILHA: 8,
} as const;
export type CategoriaFeicaoOsm_Enum = number;

export const LinhaTrajeto_EstiloTraco = {
  TRACEJADO: 0,
  SOLIDO: 1,
  PONTILHADO: 2,
  CAMINHADA: 3,
} as const;
export type LinhaTrajeto_EstiloTraco = number;

export const NoTrajeto_TipoNo = {
  PASSAGEM: 0,
  CIRCULO_IDENTIFICADOR: 1,
  INICIO_AGACHADO: 2,
  PROTECAO_FIXA: 3,
  PARADA_INTERMEDIARIA: 4,
  TOP_PARADA: 5,
  CRUX: 6,
  PROTECAO_MOVEL: 7,
  PROTECAO_PITON: 8,
  PROTECAO_FITA: 9,
  BURACO_CLIFF: 10,
  FIM_TOP: 11,
  SETA_DIRECIONAL: 12,
} as const;
export type NoTrajeto_TipoNo = number;

export const ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas = {
  INDEFINIDO: 0,
  TODA_FIXA: 1,
  MISTA: 2,
  TODA_MOVEL: 3,
} as const;
export type ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas = number;

export const TipoParede_TipoParede = {
  INDEFINIDO: 0,
  POSITIVO: 1,
  VERTICAL: 2,
  NEGATIVO: 3,
} as const;
export type TipoParede_TipoParede = number;

export const GrauVia_GrauVia = {
  INDEFINIDO: 0,
  PROJETO: 1,
  BR_1: 2,
  BR_1_BARRA_1SUP: 35,
  BR_1SUP: 3,
  FR_1: 3,
  US_5_0: 3,
  BR_1SUP_BARRA_2: 36,
  BR_2: 4,
  FR_2A: 4,
  US_5_2: 4,
  BR_2_BARRA_2SUP: 37,
  BR_2SUP: 5,
  FR_2C: 5,
  US_5_3: 5,
  BR_2SUP_BARRA_3: 38,
  BR_3: 6,
  FR_3B: 6,
  US_5_5: 6,
  BR_3_BARRA_3SUP: 39,
  BR_3SUP: 7,
  FR_4A: 7,
  US_5_6: 7,
  BR_3SUP_BARRA_4: 40,
  BR_4: 8,
  FR_4B_MAIS: 8,
  US_5_7: 8,
  BR_4_BARRA_4SUP: 41,
  BR_4SUP: 9,
  FR_5A_MAIS: 9,
  US_5_9: 9,
  BR_4SUP_BARRA_5: 42,
  BR_5: 10,
  FR_5C: 10,
  US_5_10A: 10,
  BR_5_BARRA_5SUP: 43,
  BR_5SUP: 11,
  FR_6A_MAIS: 11,
  US_5_10B: 11,
  BR_5SUP_BARRA_6: 44,
  BR_6: 12,
  FR_6B: 12,
  US_5_10C: 12,
  BR_6_BARRA_6SUP: 45,
  BR_6SUP: 13,
  FR_6B_MAIS: 13,
  US_5_10D: 13,
  BR_6SUP_BARRA_7A: 46,
  BR_7A: 14,
  FR_6C: 14,
  US_5_11A: 14,
  BR_7A_BARRA_7B: 47,
  BR_7B: 17,
  FR_6C_MAIS: 17,
  US_5_11c: 17,
  BR_7B_BARRA_7C: 48,
  BR_7C: 18,
  FR_7A: 18,
  US_5_11D: 18,
  BR_7C_BARRA_8A: 49,
  BR_8A: 19,
  FR_7A_MAIS: 19,
  US_5_12A: 19,
  BR_8A_BARRA_8B: 50,
  BR_8B: 20,
  FR_7B: 20,
  US_5_12B: 20,
  BR_8B_BARRA_8C: 51,
  BR_8C: 21,
  FR_7B_MAIS: 21,
  US_5_12C: 21,
  BR_8C_BARRA_9A: 52,
  BR_9A: 22,
  FR_7C: 22,
  US_5_12D: 22,
  BR_9A_BARRA_9B: 53,
  BR_9B: 23,
  FR_7C_MAIS: 23,
  US_5_13A: 23,
  BR_9B_BARRA_9C: 54,
  BR_9C: 24,
  FR_8A: 24,
  US_5_13B: 24,
  BR_9C_BARRA_10A: 55,
  BR_10A: 25,
  FR_8A_MAIS: 25,
  US_5_13C: 25,
  BR_10A_BARRA_10B: 56,
  BR_10B: 26,
  FR_8B: 26,
  US_5_13D: 26,
  BR_10B_BARRA_10C: 57,
  BR_10C: 27,
  FR_8B_MAIS: 27,
  US_5_14A: 27,
  BR_10C_BARRA_11A: 58,
  BR_11A: 28,
  FR_8C: 28,
  US_5_14B: 28,
  BR_11A_BARRA_11B: 59,
  BR_11B: 29,
  FR_8C_MAIS: 29,
  US_5_14C: 29,
  BR_11B_BARRA_11C: 60,
  BR_11C: 30,
  FR_9A: 30,
  US_5_14D: 30,
  BR_11C_BARRA_12A: 61,
  BR_12A: 31,
  FR_9A_MAIS: 31,
  US_5_15A: 31,
  BR_12A_BARRA_12B: 62,
  BR_12B: 32,
  FR_9B: 32,
  US_5_15B: 32,
  BR_12B_BARRA_12C: 63,
  BR_12C: 33,
  FR_9B_MAIS: 33,
  US_5_15C: 33,
  BR_12C_BARRA_13A: 64,
  BR_13A: 34,
  FR_9C: 34,
  US_5_15D: 34,
} as const;
export type GrauVia_GrauVia = number;

export const GrauBoulder_GrauBoulder = {
  INDEFINIDO: 0,
  PROJETO: 38,
  VB: 1,
  VB_BARRA_V0: 20,
  V0: 2,
  V0_BARRA_V1: 21,
  V1: 3,
  V1_BARRA_V2: 22,
  V2: 4,
  V2_BARRA_V3: 23,
  V3: 5,
  V3_BARRA_V4: 24,
  V4: 6,
  V4_BARRA_V5: 25,
  V5: 7,
  V5_BARRA_V6: 26,
  V6: 8,
  V6_BARRA_V7: 27,
  V7: 9,
  V7_BARRA_V8: 28,
  V8: 10,
  V8_BARRA_V9: 29,
  V9: 11,
  V9_BARRA_V10: 30,
  V10: 12,
  V10_BARRA_V11: 31,
  V11: 13,
  V11_BARRA_V12: 32,
  V12: 14,
  V12_BARRA_V13: 33,
  V13: 15,
  V13_BARRA_V14: 34,
  V14: 16,
  V14_BARRA_V15: 35,
  V15: 17,
  V15_BARRA_V16: 36,
  V16: 18,
  V16_BARRA_V17: 37,
  V17: 19,
} as const;
export type GrauBoulder_GrauBoulder = number;

export const GrauArtificial_GrauArtificial = {
  INDEFINIDO: 0,
  A0: 1,
  A0_MAIS: 2,
  A1: 3,
  A1_MAIS: 4,
  A2: 5,
  A2_MAIS: 6,
  A3: 7,
  A3_MAIS: 8,
  A4: 9,
  A4_MAIS: 10,
  A5: 11,
  A5_MAIS: 12,
} as const;
export type GrauArtificial_GrauArtificial = number;

export const GrauDuracao_GrauDuracao = {
  INDEFINIDO: 0,
  D1: 1,
  D2: 2,
  D3: 3,
  D4: 4,
  D5: 5,
  D6: 6,
  D7: 7,
} as const;
export type GrauDuracao_GrauDuracao = number;

export const GrauExposicao_GrauExposicao = {
  INDEFINIDO: 0,
  E1: 1,
  E2: 2,
  E3: 3,
  E4: 4,
  E5: 5,
} as const;
export type GrauExposicao_GrauExposicao = number;

export const OrigemTraducao_Enum = {
  INDEFINIDO: 0,
  IA: 1,
  HUMANO: 2,
} as const;
export type OrigemTraducao_Enum = number;

export interface TipoConteudo {

}

export function decodificarTipoConteudoLeitor(leitor: LeitorWire): TipoConteudo {
  const msg: TipoConteudo = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarTipoConteudo(bytes: Uint8Array): TipoConteudo {
  return decodificarTipoConteudoLeitor(new LeitorWire(bytes));
}

export function codificarTipoConteudoEscritor(
  msg: TipoConteudo,
  escritor: EscritorWire,
): void {
}

export function codificarTipoConteudo(msg: TipoConteudo): Uint8Array {
  const escritor = new EscritorWire();
  codificarTipoConteudoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface CampoFormatoUi {

}

export function decodificarCampoFormatoUiLeitor(leitor: LeitorWire): CampoFormatoUi {
  const msg: CampoFormatoUi = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCampoFormatoUi(bytes: Uint8Array): CampoFormatoUi {
  return decodificarCampoFormatoUiLeitor(new LeitorWire(bytes));
}

export function codificarCampoFormatoUiEscritor(
  msg: CampoFormatoUi,
  escritor: EscritorWire,
): void {
}

export function codificarCampoFormatoUi(msg: CampoFormatoUi): Uint8Array {
  const escritor = new EscritorWire();
  codificarCampoFormatoUiEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface MensagemFormatoUi {

}

export function decodificarMensagemFormatoUiLeitor(leitor: LeitorWire): MensagemFormatoUi {
  const msg: MensagemFormatoUi = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMensagemFormatoUi(bytes: Uint8Array): MensagemFormatoUi {
  return decodificarMensagemFormatoUiLeitor(new LeitorWire(bytes));
}

export function codificarMensagemFormatoUiEscritor(
  msg: MensagemFormatoUi,
  escritor: EscritorWire,
): void {
}

export function codificarMensagemFormatoUi(msg: MensagemFormatoUi): Uint8Array {
  const escritor = new EscritorWire();
  codificarMensagemFormatoUiEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Croqui_StatusDesenhoExtraivel {

}

export function decodificarCroqui_StatusDesenhoExtraivelLeitor(leitor: LeitorWire): Croqui_StatusDesenhoExtraivel {
  const msg: Croqui_StatusDesenhoExtraivel = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCroqui_StatusDesenhoExtraivel(bytes: Uint8Array): Croqui_StatusDesenhoExtraivel {
  return decodificarCroqui_StatusDesenhoExtraivelLeitor(new LeitorWire(bytes));
}

export function codificarCroqui_StatusDesenhoExtraivelEscritor(
  msg: Croqui_StatusDesenhoExtraivel,
  escritor: EscritorWire,
): void {
}

export function codificarCroqui_StatusDesenhoExtraivel(msg: Croqui_StatusDesenhoExtraivel): Uint8Array {
  const escritor = new EscritorWire();
  codificarCroqui_StatusDesenhoExtraivelEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Croqui {
  uid: string;
  nome: string;
  cidade: string;
  estado: string;
  resumo: string;
  localizacao?: Coordenada;
  url_google_maps: string;
  caminho_thumbnail: string;
  creditos: string[];
  publicar_croqui: boolean;
  idioma_original: string;
  paginas?: PaginasCroqui;
  mapas_gerais?: ArquivoMapas;
  mapa_navegacao?: ArquivoMapaNavegacao;
  setores_ou_grupos: SetorOuGrupo[];
  id: string;
  nome_associacao: string;
  url_filiacao_associacao: string;
  chave_pix_manutencao: string;
  patrocinadores: Patrocinador[];
  revisado_manualmente: boolean;
  revisado_bounding_circle: boolean;
  status_desenho_extraivel: Croqui_StatusDesenhoExtraivel_Enum;
  precomputados?: PrecomputadosCroqui;
  malha_estrada?: ArquivoMalhaEstrada;
  curadoria_betas?: ArquivoCuradoriaBetas;
  arquivos_externos: ArquivoExterno[];
  ultima_migracao: number;
  descricao: string;
  picos: Pico[];
  botoes: Botao[];
}

export function decodificarCroquiLeitor(leitor: LeitorWire): Croqui {
  const msg: Croqui = {
    uid: "",
    nome: "",
    cidade: "",
    estado: "",
    resumo: "",
    url_google_maps: "",
    caminho_thumbnail: "",
    creditos: [],
    publicar_croqui: false,
    idioma_original: "",
    setores_ou_grupos: [],
    id: "",
    nome_associacao: "",
    url_filiacao_associacao: "",
    chave_pix_manutencao: "",
    patrocinadores: [],
    revisado_manualmente: false,
    revisado_bounding_circle: false,
    status_desenho_extraivel: 0,
    arquivos_externos: [],
    ultima_migracao: 0,
    descricao: "",
    picos: [],
    botoes: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 17:
        msg.uid = leitor.lerString();
        break;
      case 2:
        msg.nome = leitor.lerString();
        break;
      case 19:
        msg.cidade = leitor.lerString();
        break;
      case 20:
        msg.estado = leitor.lerString();
        break;
      case 21:
        msg.resumo = leitor.lerString();
        break;
      case 22:
        msg.localizacao = decodificarCoordenadaLeitor(leitor.criarSubleitor());
        break;
      case 23:
        msg.url_google_maps = leitor.lerString();
        break;
      case 8:
        msg.caminho_thumbnail = leitor.lerString();
        break;
      case 4:
        msg.creditos.push(leitor.lerString());
        break;
      case 16:
        msg.publicar_croqui = leitor.lerBool();
        break;
      case 34:
        msg.idioma_original = leitor.lerString();
        break;
      case 33:
        msg.paginas = decodificarPaginasCroquiLeitor(leitor.criarSubleitor());
        break;
      case 24:
        msg.mapas_gerais = decodificarArquivoMapasLeitor(leitor.criarSubleitor());
        break;
      case 25:
        msg.mapa_navegacao = decodificarArquivoMapaNavegacaoLeitor(leitor.criarSubleitor());
        break;
      case 26:
        msg.setores_ou_grupos.push(decodificarSetorOuGrupoLeitor(leitor.criarSubleitor()));
        break;
      case 1:
        msg.id = leitor.lerString();
        break;
      case 27:
        msg.nome_associacao = leitor.lerString();
        break;
      case 28:
        msg.url_filiacao_associacao = leitor.lerString();
        break;
      case 29:
        msg.chave_pix_manutencao = leitor.lerString();
        break;
      case 30:
        msg.patrocinadores.push(decodificarPatrocinadorLeitor(leitor.criarSubleitor()));
        break;
      case 9:
        msg.revisado_manualmente = leitor.lerBool();
        break;
      case 11:
        msg.revisado_bounding_circle = leitor.lerBool();
        break;
      case 13:
        msg.status_desenho_extraivel = leitor.lerInt32();
        break;
      case 31:
        msg.precomputados = decodificarPrecomputadosCroquiLeitor(leitor.criarSubleitor());
        break;
      case 32:
        msg.malha_estrada = decodificarArquivoMalhaEstradaLeitor(leitor.criarSubleitor());
        break;
      case 18:
        msg.curadoria_betas = decodificarArquivoCuradoriaBetasLeitor(leitor.criarSubleitor());
        break;
      case 7:
        msg.arquivos_externos.push(decodificarArquivoExternoLeitor(leitor.criarSubleitor()));
        break;
      case 15:
        msg.ultima_migracao = leitor.lerInt32();
        break;
      case 3:
        msg.descricao = leitor.lerString();
        break;
      case 6:
        msg.picos.push(decodificarPicoLeitor(leitor.criarSubleitor()));
        break;
      case 14:
        msg.botoes.push(decodificarBotaoLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCroqui(bytes: Uint8Array): Croqui {
  return decodificarCroquiLeitor(new LeitorWire(bytes));
}

export function codificarCroquiEscritor(
  msg: Croqui,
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
  for (const item of msg.creditos) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(item);
  }
  for (const item of msg.picos) {
    escritor.escreverSubmensagem(6, (sub) => codificarPicoEscritor(item, sub));
  }
  for (const item of msg.arquivos_externos) {
    escritor.escreverSubmensagem(7, (sub) => codificarArquivoExternoEscritor(item, sub));
  }
  if (msg.caminho_thumbnail.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.caminho_thumbnail);
  }
  if (msg.revisado_manualmente) {
    escritor.escreverTag(9, 0);
    escritor.escreverBool(msg.revisado_manualmente);
  }
  if (msg.revisado_bounding_circle) {
    escritor.escreverTag(11, 0);
    escritor.escreverBool(msg.revisado_bounding_circle);
  }
  if (msg.status_desenho_extraivel !== 0) {
    escritor.escreverTag(13, 0);
    escritor.escreverInt32(msg.status_desenho_extraivel);
  }
  for (const item of msg.botoes) {
    escritor.escreverSubmensagem(14, (sub) => codificarBotaoEscritor(item, sub));
  }
  if (msg.ultima_migracao !== 0) {
    escritor.escreverTag(15, 0);
    escritor.escreverInt32(msg.ultima_migracao);
  }
  if (msg.publicar_croqui) {
    escritor.escreverTag(16, 0);
    escritor.escreverBool(msg.publicar_croqui);
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(17, 2);
    escritor.escreverString(msg.uid);
  }
  if (msg.curadoria_betas !== undefined) {
    const valor = msg.curadoria_betas;
    escritor.escreverSubmensagem(18, (sub) => codificarArquivoCuradoriaBetasEscritor(valor, sub));
  }
  if (msg.cidade.length > 0) {
    escritor.escreverTag(19, 2);
    escritor.escreverString(msg.cidade);
  }
  if (msg.estado.length > 0) {
    escritor.escreverTag(20, 2);
    escritor.escreverString(msg.estado);
  }
  if (msg.resumo.length > 0) {
    escritor.escreverTag(21, 2);
    escritor.escreverString(msg.resumo);
  }
  if (msg.localizacao !== undefined) {
    const valor = msg.localizacao;
    escritor.escreverSubmensagem(22, (sub) => codificarCoordenadaEscritor(valor, sub));
  }
  if (msg.url_google_maps.length > 0) {
    escritor.escreverTag(23, 2);
    escritor.escreverString(msg.url_google_maps);
  }
  if (msg.mapas_gerais !== undefined) {
    const valor = msg.mapas_gerais;
    escritor.escreverSubmensagem(24, (sub) => codificarArquivoMapasEscritor(valor, sub));
  }
  if (msg.mapa_navegacao !== undefined) {
    const valor = msg.mapa_navegacao;
    escritor.escreverSubmensagem(25, (sub) => codificarArquivoMapaNavegacaoEscritor(valor, sub));
  }
  for (const item of msg.setores_ou_grupos) {
    escritor.escreverSubmensagem(26, (sub) => codificarSetorOuGrupoEscritor(item, sub));
  }
  if (msg.nome_associacao.length > 0) {
    escritor.escreverTag(27, 2);
    escritor.escreverString(msg.nome_associacao);
  }
  if (msg.url_filiacao_associacao.length > 0) {
    escritor.escreverTag(28, 2);
    escritor.escreverString(msg.url_filiacao_associacao);
  }
  if (msg.chave_pix_manutencao.length > 0) {
    escritor.escreverTag(29, 2);
    escritor.escreverString(msg.chave_pix_manutencao);
  }
  for (const item of msg.patrocinadores) {
    escritor.escreverSubmensagem(30, (sub) => codificarPatrocinadorEscritor(item, sub));
  }
  if (msg.precomputados !== undefined) {
    const valor = msg.precomputados;
    escritor.escreverSubmensagem(31, (sub) => codificarPrecomputadosCroquiEscritor(valor, sub));
  }
  if (msg.malha_estrada !== undefined) {
    const valor = msg.malha_estrada;
    escritor.escreverSubmensagem(32, (sub) => codificarArquivoMalhaEstradaEscritor(valor, sub));
  }
  if (msg.paginas !== undefined) {
    const valor = msg.paginas;
    escritor.escreverSubmensagem(33, (sub) => codificarPaginasCroquiEscritor(valor, sub));
  }
  if (msg.idioma_original.length > 0) {
    escritor.escreverTag(34, 2);
    escritor.escreverString(msg.idioma_original);
  }
}

export function codificarCroqui(msg: Croqui): Uint8Array {
  const escritor = new EscritorWire();
  codificarCroquiEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PaginaTexto {
  uid: string;
  titulo: string;
  subtitulo: string;
  conteudo?: ArquivoMarkdown;
}

export function decodificarPaginaTextoLeitor(leitor: LeitorWire): PaginaTexto {
  const msg: PaginaTexto = {
    uid: "",
    titulo: "",
    subtitulo: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.uid = leitor.lerString();
        break;
      case 2:
        msg.titulo = leitor.lerString();
        break;
      case 3:
        msg.subtitulo = leitor.lerString();
        break;
      case 4:
        msg.conteudo = decodificarArquivoMarkdownLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPaginaTexto(bytes: Uint8Array): PaginaTexto {
  return decodificarPaginaTextoLeitor(new LeitorWire(bytes));
}

export function codificarPaginaTextoEscritor(
  msg: PaginaTexto,
  escritor: EscritorWire,
): void {
  if (msg.uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.uid);
  }
  if (msg.titulo.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.titulo);
  }
  if (msg.subtitulo.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.subtitulo);
  }
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(4, (sub) => codificarArquivoMarkdownEscritor(valor, sub));
  }
}

export function codificarPaginaTexto(msg: PaginaTexto): Uint8Array {
  const escritor = new EscritorWire();
  codificarPaginaTextoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface SecaoPaginas {
  conteudo?: ArquivoMarkdown;
  subpaginas: PaginaTexto[];
}

export function decodificarSecaoPaginasLeitor(leitor: LeitorWire): SecaoPaginas {
  const msg: SecaoPaginas = {
    subpaginas: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.conteudo = decodificarArquivoMarkdownLeitor(leitor.criarSubleitor());
        break;
      case 2:
        msg.subpaginas.push(decodificarPaginaTextoLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarSecaoPaginas(bytes: Uint8Array): SecaoPaginas {
  return decodificarSecaoPaginasLeitor(new LeitorWire(bytes));
}

export function codificarSecaoPaginasEscritor(
  msg: SecaoPaginas,
  escritor: EscritorWire,
): void {
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(1, (sub) => codificarArquivoMarkdownEscritor(valor, sub));
  }
  for (const item of msg.subpaginas) {
    escritor.escreverSubmensagem(2, (sub) => codificarPaginaTextoEscritor(item, sub));
  }
}

export function codificarSecaoPaginas(msg: SecaoPaginas): Uint8Array {
  const escritor = new EscritorWire();
  codificarSecaoPaginasEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PaginasCroqui {
  regras?: SecaoPaginas;
  explorar?: SecaoPaginas;
  comunidade?: SecaoPaginas;
}

export function decodificarPaginasCroquiLeitor(leitor: LeitorWire): PaginasCroqui {
  const msg: PaginasCroqui = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 5:
        msg.regras = decodificarSecaoPaginasLeitor(leitor.criarSubleitor());
        break;
      case 6:
        msg.explorar = decodificarSecaoPaginasLeitor(leitor.criarSubleitor());
        break;
      case 7:
        msg.comunidade = decodificarSecaoPaginasLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPaginasCroqui(bytes: Uint8Array): PaginasCroqui {
  return decodificarPaginasCroquiLeitor(new LeitorWire(bytes));
}

export function codificarPaginasCroquiEscritor(
  msg: PaginasCroqui,
  escritor: EscritorWire,
): void {
  if (msg.regras !== undefined) {
    const valor = msg.regras;
    escritor.escreverSubmensagem(5, (sub) => codificarSecaoPaginasEscritor(valor, sub));
  }
  if (msg.explorar !== undefined) {
    const valor = msg.explorar;
    escritor.escreverSubmensagem(6, (sub) => codificarSecaoPaginasEscritor(valor, sub));
  }
  if (msg.comunidade !== undefined) {
    const valor = msg.comunidade;
    escritor.escreverSubmensagem(7, (sub) => codificarSecaoPaginasEscritor(valor, sub));
  }
}

export function codificarPaginasCroqui(msg: PaginasCroqui): Uint8Array {
  const escritor = new EscritorWire();
  codificarPaginasCroquiEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Botao {
  uid: string;
  texto: string;
  destino?: DestinoBotao;
}

export function decodificarBotaoLeitor(leitor: LeitorWire): Botao {
  const msg: Botao = {
    uid: "",
    texto: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 3:
        msg.uid = leitor.lerString();
        break;
      case 1:
        msg.texto = leitor.lerString();
        break;
      case 2:
        msg.destino = decodificarDestinoBotaoLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBotao(bytes: Uint8Array): Botao {
  return decodificarBotaoLeitor(new LeitorWire(bytes));
}

export function codificarBotaoEscritor(
  msg: Botao,
  escritor: EscritorWire,
): void {
  if (msg.texto.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.texto);
  }
  if (msg.destino !== undefined) {
    const valor = msg.destino;
    escritor.escreverSubmensagem(2, (sub) => codificarDestinoBotaoEscritor(valor, sub));
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.uid);
  }
}

export function codificarBotao(msg: Botao): Uint8Array {
  const escritor = new EscritorWire();
  codificarBotaoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface DestinoBotao {
  secao_textual?: ArquivoMarkdown;
}

export function decodificarDestinoBotaoLeitor(leitor: LeitorWire): DestinoBotao {
  const msg: DestinoBotao = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.secao_textual = decodificarArquivoMarkdownLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarDestinoBotao(bytes: Uint8Array): DestinoBotao {
  return decodificarDestinoBotaoLeitor(new LeitorWire(bytes));
}

export function codificarDestinoBotaoEscritor(
  msg: DestinoBotao,
  escritor: EscritorWire,
): void {
  if (msg.secao_textual !== undefined) {
    const valor = msg.secao_textual;
    escritor.escreverSubmensagem(1, (sub) => codificarArquivoMarkdownEscritor(valor, sub));
  }
}

export function codificarDestinoBotao(msg: DestinoBotao): Uint8Array {
  const escritor = new EscritorWire();
  codificarDestinoBotaoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivoExterno {
  caminho: string;
  checksum_sha256: string;
}

export function decodificarArquivoExternoLeitor(leitor: LeitorWire): ArquivoExterno {
  const msg: ArquivoExterno = {
    caminho: "",
    checksum_sha256: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.caminho = leitor.lerString();
        break;
      case 2:
        msg.checksum_sha256 = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivoExterno(bytes: Uint8Array): ArquivoExterno {
  return decodificarArquivoExternoLeitor(new LeitorWire(bytes));
}

export function codificarArquivoExternoEscritor(
  msg: ArquivoExterno,
  escritor: EscritorWire,
): void {
  if (msg.caminho.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho);
  }
  if (msg.checksum_sha256.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.checksum_sha256);
  }
}

export function codificarArquivoExterno(msg: ArquivoExterno): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivoExternoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface MetadadosArquivoNoEditor {
  caminho_original: string;
  caminho_novo: string;
  dados_json_originais: string;
}

export function decodificarMetadadosArquivoNoEditorLeitor(leitor: LeitorWire): MetadadosArquivoNoEditor {
  const msg: MetadadosArquivoNoEditor = {
    caminho_original: "",
    caminho_novo: "",
    dados_json_originais: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.caminho_original = leitor.lerString();
        break;
      case 2:
        msg.caminho_novo = leitor.lerString();
        break;
      case 4:
        msg.dados_json_originais = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMetadadosArquivoNoEditor(bytes: Uint8Array): MetadadosArquivoNoEditor {
  return decodificarMetadadosArquivoNoEditorLeitor(new LeitorWire(bytes));
}

export function codificarMetadadosArquivoNoEditorEscritor(
  msg: MetadadosArquivoNoEditor,
  escritor: EscritorWire,
): void {
  if (msg.caminho_original.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho_original);
  }
  if (msg.caminho_novo.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.caminho_novo);
  }
  if (msg.dados_json_originais.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.dados_json_originais);
  }
}

export function codificarMetadadosArquivoNoEditor(msg: MetadadosArquivoNoEditor): Uint8Array {
  const escritor = new EscritorWire();
  codificarMetadadosArquivoNoEditorEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivoMarkdown {
  caminho?: string;
  conteudo?: string;
}

export function decodificarArquivoMarkdownLeitor(leitor: LeitorWire): ArquivoMarkdown {
  const msg: ArquivoMarkdown = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 2:
        delete msg.conteudo;
        msg.caminho = leitor.lerString();
        break;
      case 3:
        delete msg.caminho;
        msg.conteudo = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivoMarkdown(bytes: Uint8Array): ArquivoMarkdown {
  return decodificarArquivoMarkdownLeitor(new LeitorWire(bytes));
}

export function codificarArquivoMarkdownEscritor(
  msg: ArquivoMarkdown,
  escritor: EscritorWire,
): void {
  if (msg.caminho !== undefined) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.caminho);
  }
  if (msg.conteudo !== undefined) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.conteudo);
  }
}

export function codificarArquivoMarkdown(msg: ArquivoMarkdown): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivoMarkdownEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PrecomputadosSetor {
  total_escaladas: number;
  total_esportivas: number;
  total_moveis: number;
  total_boulders: number;
  total_multiplas_enfiadas: number;
  total_highlines: number;
}

export function decodificarPrecomputadosSetorLeitor(leitor: LeitorWire): PrecomputadosSetor {
  const msg: PrecomputadosSetor = {
    total_escaladas: 0,
    total_esportivas: 0,
    total_moveis: 0,
    total_boulders: 0,
    total_multiplas_enfiadas: 0,
    total_highlines: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.total_escaladas = leitor.lerInt32();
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
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPrecomputadosSetor(bytes: Uint8Array): PrecomputadosSetor {
  return decodificarPrecomputadosSetorLeitor(new LeitorWire(bytes));
}

export function codificarPrecomputadosSetorEscritor(
  msg: PrecomputadosSetor,
  escritor: EscritorWire,
): void {
  if (msg.total_escaladas !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.total_escaladas);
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
}

export function codificarPrecomputadosSetor(msg: PrecomputadosSetor): Uint8Array {
  const escritor = new EscritorWire();
  codificarPrecomputadosSetorEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PrecomputadosGrupo {
  total_escaladas: number;
  total_esportivas: number;
  total_moveis: number;
  total_boulders: number;
  total_multiplas_enfiadas: number;
  total_highlines: number;
}

export function decodificarPrecomputadosGrupoLeitor(leitor: LeitorWire): PrecomputadosGrupo {
  const msg: PrecomputadosGrupo = {
    total_escaladas: 0,
    total_esportivas: 0,
    total_moveis: 0,
    total_boulders: 0,
    total_multiplas_enfiadas: 0,
    total_highlines: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.total_escaladas = leitor.lerInt32();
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
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPrecomputadosGrupo(bytes: Uint8Array): PrecomputadosGrupo {
  return decodificarPrecomputadosGrupoLeitor(new LeitorWire(bytes));
}

export function codificarPrecomputadosGrupoEscritor(
  msg: PrecomputadosGrupo,
  escritor: EscritorWire,
): void {
  if (msg.total_escaladas !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.total_escaladas);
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
}

export function codificarPrecomputadosGrupo(msg: PrecomputadosGrupo): Uint8Array {
  const escritor = new EscritorWire();
  codificarPrecomputadosGrupoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PrecomputadosCroqui {
  total_escaladas: number;
  total_setores: number;
  total_grupos: number;
  total_esportivas: number;
  total_moveis: number;
  total_boulders: number;
  total_multiplas_enfiadas: number;
  total_highlines: number;
}

export function decodificarPrecomputadosCroquiLeitor(leitor: LeitorWire): PrecomputadosCroqui {
  const msg: PrecomputadosCroqui = {
    total_escaladas: 0,
    total_setores: 0,
    total_grupos: 0,
    total_esportivas: 0,
    total_moveis: 0,
    total_boulders: 0,
    total_multiplas_enfiadas: 0,
    total_highlines: 0,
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
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPrecomputadosCroqui(bytes: Uint8Array): PrecomputadosCroqui {
  return decodificarPrecomputadosCroquiLeitor(new LeitorWire(bytes));
}

export function codificarPrecomputadosCroquiEscritor(
  msg: PrecomputadosCroqui,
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
}

export function codificarPrecomputadosCroqui(msg: PrecomputadosCroqui): Uint8Array {
  const escritor = new EscritorWire();
  codificarPrecomputadosCroquiEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface NoMalhaEstrada {
  no_osm_id: number;
  latitude_e7: number;
  longitude_e7: number;
  distancia_metros: number;
  na_borda: boolean;
  duracao_minutos: number;
}

export function decodificarNoMalhaEstradaLeitor(leitor: LeitorWire): NoMalhaEstrada {
  const msg: NoMalhaEstrada = {
    no_osm_id: 0,
    latitude_e7: 0,
    longitude_e7: 0,
    distancia_metros: 0,
    na_borda: false,
    duracao_minutos: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.no_osm_id = leitor.lerInt64();
        break;
      case 2:
        msg.latitude_e7 = leitor.lerSint32();
        break;
      case 3:
        msg.longitude_e7 = leitor.lerSint32();
        break;
      case 4:
        msg.distancia_metros = leitor.lerInt32();
        break;
      case 5:
        msg.na_borda = leitor.lerBool();
        break;
      case 6:
        msg.duracao_minutos = leitor.lerInt32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarNoMalhaEstrada(bytes: Uint8Array): NoMalhaEstrada {
  return decodificarNoMalhaEstradaLeitor(new LeitorWire(bytes));
}

export function codificarNoMalhaEstradaEscritor(
  msg: NoMalhaEstrada,
  escritor: EscritorWire,
): void {
  if (msg.no_osm_id !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt64(msg.no_osm_id);
  }
  if (msg.latitude_e7 !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverSint32(msg.latitude_e7);
  }
  if (msg.longitude_e7 !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverSint32(msg.longitude_e7);
  }
  if (msg.distancia_metros !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.distancia_metros);
  }
  if (msg.na_borda) {
    escritor.escreverTag(5, 0);
    escritor.escreverBool(msg.na_borda);
  }
  if (msg.duracao_minutos !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.duracao_minutos);
  }
}

export function codificarNoMalhaEstrada(msg: NoMalhaEstrada): Uint8Array {
  const escritor = new EscritorWire();
  codificarNoMalhaEstradaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface MalhaEstrada {
  latitude_referencia_e7: number;
  longitude_referencia_e7: number;
  nos: NoMalhaEstrada[];
  versao: number;
}

export function decodificarMalhaEstradaLeitor(leitor: LeitorWire): MalhaEstrada {
  const msg: MalhaEstrada = {
    latitude_referencia_e7: 0,
    longitude_referencia_e7: 0,
    nos: [],
    versao: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.latitude_referencia_e7 = leitor.lerSint32();
        break;
      case 2:
        msg.longitude_referencia_e7 = leitor.lerSint32();
        break;
      case 3:
        msg.nos.push(decodificarNoMalhaEstradaLeitor(leitor.criarSubleitor()));
        break;
      case 4:
        msg.versao = leitor.lerInt32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMalhaEstrada(bytes: Uint8Array): MalhaEstrada {
  return decodificarMalhaEstradaLeitor(new LeitorWire(bytes));
}

export function codificarMalhaEstradaEscritor(
  msg: MalhaEstrada,
  escritor: EscritorWire,
): void {
  if (msg.latitude_referencia_e7 !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverSint32(msg.latitude_referencia_e7);
  }
  if (msg.longitude_referencia_e7 !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverSint32(msg.longitude_referencia_e7);
  }
  for (const item of msg.nos) {
    escritor.escreverSubmensagem(3, (sub) => codificarNoMalhaEstradaEscritor(item, sub));
  }
  if (msg.versao !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.versao);
  }
}

export function codificarMalhaEstrada(msg: MalhaEstrada): Uint8Array {
  const escritor = new EscritorWire();
  codificarMalhaEstradaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Pico {
  nome: string;
  descricao: string;
  cidade: string;
  estado: string;
  localizacao?: Coordenada;
  url_google_maps: string;
  nome_associacao: string;
  url_filiacao_associacao: string;
  chave_pix_manutencao: string;
  patrocinadores: Patrocinador[];
  setores_ou_grupos: SetorOuGrupo[];
  mapas_gerais?: ArquivoMapas;
  precomputados?: PrecomputadosCroqui;
  malha_estrada?: ArquivoMalhaEstrada;
  mapa_navegacao?: ArquivoMapaNavegacao;
}

export function decodificarPicoLeitor(leitor: LeitorWire): Pico {
  const msg: Pico = {
    nome: "",
    descricao: "",
    cidade: "",
    estado: "",
    url_google_maps: "",
    nome_associacao: "",
    url_filiacao_associacao: "",
    chave_pix_manutencao: "",
    patrocinadores: [],
    setores_ou_grupos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 2:
        msg.descricao = leitor.lerString();
        break;
      case 14:
        msg.cidade = leitor.lerString();
        break;
      case 3:
        msg.estado = leitor.lerString();
        break;
      case 4:
        msg.localizacao = decodificarCoordenadaLeitor(leitor.criarSubleitor());
        break;
      case 5:
        msg.url_google_maps = leitor.lerString();
        break;
      case 6:
        msg.nome_associacao = leitor.lerString();
        break;
      case 7:
        msg.url_filiacao_associacao = leitor.lerString();
        break;
      case 8:
        msg.chave_pix_manutencao = leitor.lerString();
        break;
      case 9:
        msg.patrocinadores.push(decodificarPatrocinadorLeitor(leitor.criarSubleitor()));
        break;
      case 11:
        msg.setores_ou_grupos.push(decodificarSetorOuGrupoLeitor(leitor.criarSubleitor()));
        break;
      case 12:
        msg.mapas_gerais = decodificarArquivoMapasLeitor(leitor.criarSubleitor());
        break;
      case 13:
        msg.precomputados = decodificarPrecomputadosCroquiLeitor(leitor.criarSubleitor());
        break;
      case 15:
        msg.malha_estrada = decodificarArquivoMalhaEstradaLeitor(leitor.criarSubleitor());
        break;
      case 16:
        msg.mapa_navegacao = decodificarArquivoMapaNavegacaoLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPico(bytes: Uint8Array): Pico {
  return decodificarPicoLeitor(new LeitorWire(bytes));
}

export function codificarPicoEscritor(
  msg: Pico,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.descricao);
  }
  if (msg.estado.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.estado);
  }
  if (msg.localizacao !== undefined) {
    const valor = msg.localizacao;
    escritor.escreverSubmensagem(4, (sub) => codificarCoordenadaEscritor(valor, sub));
  }
  if (msg.url_google_maps.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.url_google_maps);
  }
  if (msg.nome_associacao.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.nome_associacao);
  }
  if (msg.url_filiacao_associacao.length > 0) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(msg.url_filiacao_associacao);
  }
  if (msg.chave_pix_manutencao.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.chave_pix_manutencao);
  }
  for (const item of msg.patrocinadores) {
    escritor.escreverSubmensagem(9, (sub) => codificarPatrocinadorEscritor(item, sub));
  }
  for (const item of msg.setores_ou_grupos) {
    escritor.escreverSubmensagem(11, (sub) => codificarSetorOuGrupoEscritor(item, sub));
  }
  if (msg.mapas_gerais !== undefined) {
    const valor = msg.mapas_gerais;
    escritor.escreverSubmensagem(12, (sub) => codificarArquivoMapasEscritor(valor, sub));
  }
  if (msg.precomputados !== undefined) {
    const valor = msg.precomputados;
    escritor.escreverSubmensagem(13, (sub) => codificarPrecomputadosCroquiEscritor(valor, sub));
  }
  if (msg.cidade.length > 0) {
    escritor.escreverTag(14, 2);
    escritor.escreverString(msg.cidade);
  }
  if (msg.malha_estrada !== undefined) {
    const valor = msg.malha_estrada;
    escritor.escreverSubmensagem(15, (sub) => codificarArquivoMalhaEstradaEscritor(valor, sub));
  }
  if (msg.mapa_navegacao !== undefined) {
    const valor = msg.mapa_navegacao;
    escritor.escreverSubmensagem(16, (sub) => codificarArquivoMapaNavegacaoEscritor(valor, sub));
  }
}

export function codificarPico(msg: Pico): Uint8Array {
  const escritor = new EscritorWire();
  codificarPicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivoMapaNavegacao {
  caminho?: string;
  conteudo?: MapaNavegacao;
}

export function decodificarArquivoMapaNavegacaoLeitor(leitor: LeitorWire): ArquivoMapaNavegacao {
  const msg: ArquivoMapaNavegacao = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        delete msg.conteudo;
        msg.caminho = leitor.lerString();
        break;
      case 2:
        delete msg.caminho;
        msg.conteudo = decodificarMapaNavegacaoLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivoMapaNavegacao(bytes: Uint8Array): ArquivoMapaNavegacao {
  return decodificarArquivoMapaNavegacaoLeitor(new LeitorWire(bytes));
}

export function codificarArquivoMapaNavegacaoEscritor(
  msg: ArquivoMapaNavegacao,
  escritor: EscritorWire,
): void {
  if (msg.caminho !== undefined) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho);
  }
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(2, (sub) => codificarMapaNavegacaoEscritor(valor, sub));
  }
}

export function codificarArquivoMapaNavegacao(msg: ArquivoMapaNavegacao): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivoMapaNavegacaoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface MapaNavegacao {
  trechos: TrechoNavegacao[];
  estacionamentos: Estacionamento[];
  destinos: PontoDestinoEscalada[];
  marcos: MarcoNavegacao[];
  base_vetorial?: ArquivoBaseVetorial;
}

export function decodificarMapaNavegacaoLeitor(leitor: LeitorWire): MapaNavegacao {
  const msg: MapaNavegacao = {
    trechos: [],
    estacionamentos: [],
    destinos: [],
    marcos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.trechos.push(decodificarTrechoNavegacaoLeitor(leitor.criarSubleitor()));
        break;
      case 2:
        msg.estacionamentos.push(decodificarEstacionamentoLeitor(leitor.criarSubleitor()));
        break;
      case 3:
        msg.destinos.push(decodificarPontoDestinoEscaladaLeitor(leitor.criarSubleitor()));
        break;
      case 4:
        msg.marcos.push(decodificarMarcoNavegacaoLeitor(leitor.criarSubleitor()));
        break;
      case 5:
        msg.base_vetorial = decodificarArquivoBaseVetorialLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMapaNavegacao(bytes: Uint8Array): MapaNavegacao {
  return decodificarMapaNavegacaoLeitor(new LeitorWire(bytes));
}

export function codificarMapaNavegacaoEscritor(
  msg: MapaNavegacao,
  escritor: EscritorWire,
): void {
  for (const item of msg.trechos) {
    escritor.escreverSubmensagem(1, (sub) => codificarTrechoNavegacaoEscritor(item, sub));
  }
  for (const item of msg.estacionamentos) {
    escritor.escreverSubmensagem(2, (sub) => codificarEstacionamentoEscritor(item, sub));
  }
  for (const item of msg.destinos) {
    escritor.escreverSubmensagem(3, (sub) => codificarPontoDestinoEscaladaEscritor(item, sub));
  }
  for (const item of msg.marcos) {
    escritor.escreverSubmensagem(4, (sub) => codificarMarcoNavegacaoEscritor(item, sub));
  }
  if (msg.base_vetorial !== undefined) {
    const valor = msg.base_vetorial;
    escritor.escreverSubmensagem(5, (sub) => codificarArquivoBaseVetorialEscritor(valor, sub));
  }
}

export function codificarMapaNavegacao(msg: MapaNavegacao): Uint8Array {
  const escritor = new EscritorWire();
  codificarMapaNavegacaoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ModalidadeTrecho {

}

export function decodificarModalidadeTrechoLeitor(leitor: LeitorWire): ModalidadeTrecho {
  const msg: ModalidadeTrecho = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarModalidadeTrecho(bytes: Uint8Array): ModalidadeTrecho {
  return decodificarModalidadeTrechoLeitor(new LeitorWire(bytes));
}

export function codificarModalidadeTrechoEscritor(
  msg: ModalidadeTrecho,
  escritor: EscritorWire,
): void {
}

export function codificarModalidadeTrecho(msg: ModalidadeTrecho): Uint8Array {
  const escritor = new EscritorWire();
  codificarModalidadeTrechoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface SentidoTrecho {

}

export function decodificarSentidoTrechoLeitor(leitor: LeitorWire): SentidoTrecho {
  const msg: SentidoTrecho = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarSentidoTrecho(bytes: Uint8Array): SentidoTrecho {
  return decodificarSentidoTrechoLeitor(new LeitorWire(bytes));
}

export function codificarSentidoTrechoEscritor(
  msg: SentidoTrecho,
  escritor: EscritorWire,
): void {
}

export function codificarSentidoTrecho(msg: SentidoTrecho): Uint8Array {
  const escritor = new EscritorWire();
  codificarSentidoTrechoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PrecomputadosTrecho {
  extensao_metros: number;
  subida_ida_metros: number;
  descida_ida_metros: number;
  duracao_ida_segundos: number;
  duracao_volta_segundos: number;
  cotas_metros: number[];
}

export function decodificarPrecomputadosTrechoLeitor(leitor: LeitorWire): PrecomputadosTrecho {
  const msg: PrecomputadosTrecho = {
    extensao_metros: 0,
    subida_ida_metros: 0,
    descida_ida_metros: 0,
    duracao_ida_segundos: 0,
    duracao_volta_segundos: 0,
    cotas_metros: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.extensao_metros = leitor.lerInt32();
        break;
      case 2:
        msg.subida_ida_metros = leitor.lerInt32();
        break;
      case 3:
        msg.descida_ida_metros = leitor.lerInt32();
        break;
      case 4:
        msg.duracao_ida_segundos = leitor.lerInt32();
        break;
      case 5:
        msg.duracao_volta_segundos = leitor.lerInt32();
        break;
      case 6:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.cotas_metros.push(sub.lerSint32());
        } else {
          msg.cotas_metros.push(leitor.lerSint32());
        }
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPrecomputadosTrecho(bytes: Uint8Array): PrecomputadosTrecho {
  return decodificarPrecomputadosTrechoLeitor(new LeitorWire(bytes));
}

export function codificarPrecomputadosTrechoEscritor(
  msg: PrecomputadosTrecho,
  escritor: EscritorWire,
): void {
  if (msg.extensao_metros !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.extensao_metros);
  }
  if (msg.subida_ida_metros !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.subida_ida_metros);
  }
  if (msg.descida_ida_metros !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.descida_ida_metros);
  }
  if (msg.duracao_ida_segundos !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.duracao_ida_segundos);
  }
  if (msg.duracao_volta_segundos !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.duracao_volta_segundos);
  }
  if (msg.cotas_metros.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.cotas_metros) sub.escreverSint32(item);
    escritor.escreverTag(6, 2);
    escritor.escreverBytes(sub.finalizar());
  }
}

export function codificarPrecomputadosTrecho(msg: PrecomputadosTrecho): Uint8Array {
  const escritor = new EscritorWire();
  codificarPrecomputadosTrechoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface TrechoNavegacao {
  uid: string;
  nome: string;
  modalidade: ModalidadeTrecho_Enum;
  sentido: SentidoTrecho_Enum;
  pontos: Coordenada[];
  ocultar_exportacao_osm: boolean;
  precomputados?: PrecomputadosTrecho;
}

export function decodificarTrechoNavegacaoLeitor(leitor: LeitorWire): TrechoNavegacao {
  const msg: TrechoNavegacao = {
    uid: "",
    nome: "",
    modalidade: 0,
    sentido: 0,
    pontos: [],
    ocultar_exportacao_osm: false,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 7:
        msg.uid = leitor.lerString();
        break;
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 2:
        msg.modalidade = leitor.lerInt32();
        break;
      case 3:
        msg.sentido = leitor.lerInt32();
        break;
      case 4:
        msg.pontos.push(decodificarCoordenadaLeitor(leitor.criarSubleitor()));
        break;
      case 5:
        msg.ocultar_exportacao_osm = leitor.lerBool();
        break;
      case 6:
        msg.precomputados = decodificarPrecomputadosTrechoLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarTrechoNavegacao(bytes: Uint8Array): TrechoNavegacao {
  return decodificarTrechoNavegacaoLeitor(new LeitorWire(bytes));
}

export function codificarTrechoNavegacaoEscritor(
  msg: TrechoNavegacao,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.modalidade !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.modalidade);
  }
  if (msg.sentido !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.sentido);
  }
  for (const item of msg.pontos) {
    escritor.escreverSubmensagem(4, (sub) => codificarCoordenadaEscritor(item, sub));
  }
  if (msg.ocultar_exportacao_osm) {
    escritor.escreverTag(5, 0);
    escritor.escreverBool(msg.ocultar_exportacao_osm);
  }
  if (msg.precomputados !== undefined) {
    const valor = msg.precomputados;
    escritor.escreverSubmensagem(6, (sub) => codificarPrecomputadosTrechoEscritor(valor, sub));
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(msg.uid);
  }
}

export function codificarTrechoNavegacao(msg: TrechoNavegacao): Uint8Array {
  const escritor = new EscritorWire();
  codificarTrechoNavegacaoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface TipoAcessoVeiculo {

}

export function decodificarTipoAcessoVeiculoLeitor(leitor: LeitorWire): TipoAcessoVeiculo {
  const msg: TipoAcessoVeiculo = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarTipoAcessoVeiculo(bytes: Uint8Array): TipoAcessoVeiculo {
  return decodificarTipoAcessoVeiculoLeitor(new LeitorWire(bytes));
}

export function codificarTipoAcessoVeiculoEscritor(
  msg: TipoAcessoVeiculo,
  escritor: EscritorWire,
): void {
}

export function codificarTipoAcessoVeiculo(msg: TipoAcessoVeiculo): Uint8Array {
  const escritor = new EscritorWire();
  codificarTipoAcessoVeiculoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Estacionamento {
  uid: string;
  nome: string;
  localizacao?: Coordenada;
  tipo_veiculo: TipoAcessoVeiculo_Enum;
  url_google_maps: string;
  descricao: string;
}

export function decodificarEstacionamentoLeitor(leitor: LeitorWire): Estacionamento {
  const msg: Estacionamento = {
    uid: "",
    nome: "",
    tipo_veiculo: 0,
    url_google_maps: "",
    descricao: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 6:
        msg.uid = leitor.lerString();
        break;
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 2:
        msg.localizacao = decodificarCoordenadaLeitor(leitor.criarSubleitor());
        break;
      case 3:
        msg.tipo_veiculo = leitor.lerInt32();
        break;
      case 4:
        msg.url_google_maps = leitor.lerString();
        break;
      case 5:
        msg.descricao = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarEstacionamento(bytes: Uint8Array): Estacionamento {
  return decodificarEstacionamentoLeitor(new LeitorWire(bytes));
}

export function codificarEstacionamentoEscritor(
  msg: Estacionamento,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.localizacao !== undefined) {
    const valor = msg.localizacao;
    escritor.escreverSubmensagem(2, (sub) => codificarCoordenadaEscritor(valor, sub));
  }
  if (msg.tipo_veiculo !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.tipo_veiculo);
  }
  if (msg.url_google_maps.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.url_google_maps);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.descricao);
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.uid);
  }
}

export function codificarEstacionamento(msg: Estacionamento): Uint8Array {
  const escritor = new EscritorWire();
  codificarEstacionamentoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PontoDestinoEscalada {
  alvo_uid: string;
  localizacao?: Coordenada;
  poligono_area: Coordenada[];
  variantes_conflito: VarianteConflitoWaypoint[];
}

export function decodificarPontoDestinoEscaladaLeitor(leitor: LeitorWire): PontoDestinoEscalada {
  const msg: PontoDestinoEscalada = {
    alvo_uid: "",
    poligono_area: [],
    variantes_conflito: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.alvo_uid = leitor.lerString();
        break;
      case 2:
        msg.localizacao = decodificarCoordenadaLeitor(leitor.criarSubleitor());
        break;
      case 3:
        msg.poligono_area.push(decodificarCoordenadaLeitor(leitor.criarSubleitor()));
        break;
      case 4:
        msg.variantes_conflito.push(decodificarVarianteConflitoWaypointLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPontoDestinoEscalada(bytes: Uint8Array): PontoDestinoEscalada {
  return decodificarPontoDestinoEscaladaLeitor(new LeitorWire(bytes));
}

export function codificarPontoDestinoEscaladaEscritor(
  msg: PontoDestinoEscalada,
  escritor: EscritorWire,
): void {
  if (msg.alvo_uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.alvo_uid);
  }
  if (msg.localizacao !== undefined) {
    const valor = msg.localizacao;
    escritor.escreverSubmensagem(2, (sub) => codificarCoordenadaEscritor(valor, sub));
  }
  for (const item of msg.poligono_area) {
    escritor.escreverSubmensagem(3, (sub) => codificarCoordenadaEscritor(item, sub));
  }
  for (const item of msg.variantes_conflito) {
    escritor.escreverSubmensagem(4, (sub) => codificarVarianteConflitoWaypointEscritor(item, sub));
  }
}

export function codificarPontoDestinoEscalada(msg: PontoDestinoEscalada): Uint8Array {
  const escritor = new EscritorWire();
  codificarPontoDestinoEscaladaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface TipoMarco {

}

export function decodificarTipoMarcoLeitor(leitor: LeitorWire): TipoMarco {
  const msg: TipoMarco = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarTipoMarco(bytes: Uint8Array): TipoMarco {
  return decodificarTipoMarcoLeitor(new LeitorWire(bytes));
}

export function codificarTipoMarcoEscritor(
  msg: TipoMarco,
  escritor: EscritorWire,
): void {
}

export function codificarTipoMarco(msg: TipoMarco): Uint8Array {
  const escritor = new EscritorWire();
  codificarTipoMarcoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface VarianteConflitoWaypoint {
  arquivo_origem: string;
  titulo: string;
  descricao: string;
  localizacao_original?: Coordenada;
}

export function decodificarVarianteConflitoWaypointLeitor(leitor: LeitorWire): VarianteConflitoWaypoint {
  const msg: VarianteConflitoWaypoint = {
    arquivo_origem: "",
    titulo: "",
    descricao: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.arquivo_origem = leitor.lerString();
        break;
      case 2:
        msg.titulo = leitor.lerString();
        break;
      case 3:
        msg.descricao = leitor.lerString();
        break;
      case 4:
        msg.localizacao_original = decodificarCoordenadaLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarVarianteConflitoWaypoint(bytes: Uint8Array): VarianteConflitoWaypoint {
  return decodificarVarianteConflitoWaypointLeitor(new LeitorWire(bytes));
}

export function codificarVarianteConflitoWaypointEscritor(
  msg: VarianteConflitoWaypoint,
  escritor: EscritorWire,
): void {
  if (msg.arquivo_origem.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.arquivo_origem);
  }
  if (msg.titulo.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.titulo);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.descricao);
  }
  if (msg.localizacao_original !== undefined) {
    const valor = msg.localizacao_original;
    escritor.escreverSubmensagem(4, (sub) => codificarCoordenadaEscritor(valor, sub));
  }
}

export function codificarVarianteConflitoWaypoint(msg: VarianteConflitoWaypoint): Uint8Array {
  const escritor = new EscritorWire();
  codificarVarianteConflitoWaypointEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface MarcoNavegacao {
  localizacao?: Coordenada;
  tipo: TipoMarco_Enum;
  titulo: string;
  descricao: string;
  caminho_foto: string;
  variantes_conflito: VarianteConflitoWaypoint[];
  uid: string;
}

export function decodificarMarcoNavegacaoLeitor(leitor: LeitorWire): MarcoNavegacao {
  const msg: MarcoNavegacao = {
    tipo: 0,
    titulo: "",
    descricao: "",
    caminho_foto: "",
    variantes_conflito: [],
    uid: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.localizacao = decodificarCoordenadaLeitor(leitor.criarSubleitor());
        break;
      case 2:
        msg.tipo = leitor.lerInt32();
        break;
      case 3:
        msg.titulo = leitor.lerString();
        break;
      case 4:
        msg.descricao = leitor.lerString();
        break;
      case 5:
        msg.caminho_foto = leitor.lerString();
        break;
      case 6:
        msg.variantes_conflito.push(decodificarVarianteConflitoWaypointLeitor(leitor.criarSubleitor()));
        break;
      case 7:
        msg.uid = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMarcoNavegacao(bytes: Uint8Array): MarcoNavegacao {
  return decodificarMarcoNavegacaoLeitor(new LeitorWire(bytes));
}

export function codificarMarcoNavegacaoEscritor(
  msg: MarcoNavegacao,
  escritor: EscritorWire,
): void {
  if (msg.localizacao !== undefined) {
    const valor = msg.localizacao;
    escritor.escreverSubmensagem(1, (sub) => codificarCoordenadaEscritor(valor, sub));
  }
  if (msg.tipo !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.tipo);
  }
  if (msg.titulo.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.titulo);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.descricao);
  }
  if (msg.caminho_foto.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.caminho_foto);
  }
  for (const item of msg.variantes_conflito) {
    escritor.escreverSubmensagem(6, (sub) => codificarVarianteConflitoWaypointEscritor(item, sub));
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(msg.uid);
  }
}

export function codificarMarcoNavegacao(msg: MarcoNavegacao): Uint8Array {
  const escritor = new EscritorWire();
  codificarMarcoNavegacaoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivoBaseVetorial {
  caminho?: string;
  conteudo?: BaseContextoVetorial;
}

export function decodificarArquivoBaseVetorialLeitor(leitor: LeitorWire): ArquivoBaseVetorial {
  const msg: ArquivoBaseVetorial = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        delete msg.conteudo;
        msg.caminho = leitor.lerString();
        break;
      case 2:
        delete msg.caminho;
        msg.conteudo = decodificarBaseContextoVetorialLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivoBaseVetorial(bytes: Uint8Array): ArquivoBaseVetorial {
  return decodificarArquivoBaseVetorialLeitor(new LeitorWire(bytes));
}

export function codificarArquivoBaseVetorialEscritor(
  msg: ArquivoBaseVetorial,
  escritor: EscritorWire,
): void {
  if (msg.caminho !== undefined) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho);
  }
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(2, (sub) => codificarBaseContextoVetorialEscritor(valor, sub));
  }
}

export function codificarArquivoBaseVetorial(msg: ArquivoBaseVetorial): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivoBaseVetorialEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface CaixaGeografica {
  min_latitude_e7: number;
  min_longitude_e7: number;
  max_latitude_e7: number;
  max_longitude_e7: number;
}

export function decodificarCaixaGeograficaLeitor(leitor: LeitorWire): CaixaGeografica {
  const msg: CaixaGeografica = {
    min_latitude_e7: 0,
    min_longitude_e7: 0,
    max_latitude_e7: 0,
    max_longitude_e7: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.min_latitude_e7 = leitor.lerSint32();
        break;
      case 2:
        msg.min_longitude_e7 = leitor.lerSint32();
        break;
      case 3:
        msg.max_latitude_e7 = leitor.lerSint32();
        break;
      case 4:
        msg.max_longitude_e7 = leitor.lerSint32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCaixaGeografica(bytes: Uint8Array): CaixaGeografica {
  return decodificarCaixaGeograficaLeitor(new LeitorWire(bytes));
}

export function codificarCaixaGeograficaEscritor(
  msg: CaixaGeografica,
  escritor: EscritorWire,
): void {
  if (msg.min_latitude_e7 !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverSint32(msg.min_latitude_e7);
  }
  if (msg.min_longitude_e7 !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverSint32(msg.min_longitude_e7);
  }
  if (msg.max_latitude_e7 !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverSint32(msg.max_latitude_e7);
  }
  if (msg.max_longitude_e7 !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverSint32(msg.max_longitude_e7);
  }
}

export function codificarCaixaGeografica(msg: CaixaGeografica): Uint8Array {
  const escritor = new EscritorWire();
  codificarCaixaGeograficaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface CategoriaFeicaoOsm {

}

export function decodificarCategoriaFeicaoOsmLeitor(leitor: LeitorWire): CategoriaFeicaoOsm {
  const msg: CategoriaFeicaoOsm = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCategoriaFeicaoOsm(bytes: Uint8Array): CategoriaFeicaoOsm {
  return decodificarCategoriaFeicaoOsmLeitor(new LeitorWire(bytes));
}

export function codificarCategoriaFeicaoOsmEscritor(
  msg: CategoriaFeicaoOsm,
  escritor: EscritorWire,
): void {
}

export function codificarCategoriaFeicaoOsm(msg: CategoriaFeicaoOsm): Uint8Array {
  const escritor = new EscritorWire();
  codificarCategoriaFeicaoOsmEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface FeicaoLinearCompacta {
  categoria: CategoriaFeicaoOsm_Enum;
  nome: string;
  lat_inicial_e7: number;
  lon_inicial_e7: number;
  deltas_lat_lon_e7: number[];
}

export function decodificarFeicaoLinearCompactaLeitor(leitor: LeitorWire): FeicaoLinearCompacta {
  const msg: FeicaoLinearCompacta = {
    categoria: 0,
    nome: "",
    lat_inicial_e7: 0,
    lon_inicial_e7: 0,
    deltas_lat_lon_e7: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.categoria = leitor.lerInt32();
        break;
      case 2:
        msg.nome = leitor.lerString();
        break;
      case 3:
        msg.lat_inicial_e7 = leitor.lerSint32();
        break;
      case 4:
        msg.lon_inicial_e7 = leitor.lerSint32();
        break;
      case 5:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.deltas_lat_lon_e7.push(sub.lerSint32());
        } else {
          msg.deltas_lat_lon_e7.push(leitor.lerSint32());
        }
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarFeicaoLinearCompacta(bytes: Uint8Array): FeicaoLinearCompacta {
  return decodificarFeicaoLinearCompactaLeitor(new LeitorWire(bytes));
}

export function codificarFeicaoLinearCompactaEscritor(
  msg: FeicaoLinearCompacta,
  escritor: EscritorWire,
): void {
  if (msg.categoria !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.categoria);
  }
  if (msg.nome.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.lat_inicial_e7 !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverSint32(msg.lat_inicial_e7);
  }
  if (msg.lon_inicial_e7 !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverSint32(msg.lon_inicial_e7);
  }
  if (msg.deltas_lat_lon_e7.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.deltas_lat_lon_e7) sub.escreverSint32(item);
    escritor.escreverTag(5, 2);
    escritor.escreverBytes(sub.finalizar());
  }
}

export function codificarFeicaoLinearCompacta(msg: FeicaoLinearCompacta): Uint8Array {
  const escritor = new EscritorWire();
  codificarFeicaoLinearCompactaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PoligonoCompacto {
  categoria: CategoriaFeicaoOsm_Enum;
  nome: string;
  lat_inicial_e7: number;
  lon_inicial_e7: number;
  deltas_lat_lon_e7: number[];
}

export function decodificarPoligonoCompactoLeitor(leitor: LeitorWire): PoligonoCompacto {
  const msg: PoligonoCompacto = {
    categoria: 0,
    nome: "",
    lat_inicial_e7: 0,
    lon_inicial_e7: 0,
    deltas_lat_lon_e7: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.categoria = leitor.lerInt32();
        break;
      case 2:
        msg.nome = leitor.lerString();
        break;
      case 3:
        msg.lat_inicial_e7 = leitor.lerSint32();
        break;
      case 4:
        msg.lon_inicial_e7 = leitor.lerSint32();
        break;
      case 5:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.deltas_lat_lon_e7.push(sub.lerSint32());
        } else {
          msg.deltas_lat_lon_e7.push(leitor.lerSint32());
        }
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPoligonoCompacto(bytes: Uint8Array): PoligonoCompacto {
  return decodificarPoligonoCompactoLeitor(new LeitorWire(bytes));
}

export function codificarPoligonoCompactoEscritor(
  msg: PoligonoCompacto,
  escritor: EscritorWire,
): void {
  if (msg.categoria !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.categoria);
  }
  if (msg.nome.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.lat_inicial_e7 !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverSint32(msg.lat_inicial_e7);
  }
  if (msg.lon_inicial_e7 !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverSint32(msg.lon_inicial_e7);
  }
  if (msg.deltas_lat_lon_e7.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.deltas_lat_lon_e7) sub.escreverSint32(item);
    escritor.escreverTag(5, 2);
    escritor.escreverBytes(sub.finalizar());
  }
}

export function codificarPoligonoCompacto(msg: PoligonoCompacto): Uint8Array {
  const escritor = new EscritorWire();
  codificarPoligonoCompactoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface CurvaNivelCompacta {
  cota_metros: number;
  mestra: boolean;
  lat_inicial_e7: number;
  lon_inicial_e7: number;
  deltas_lat_lon_e7: number[];
}

export function decodificarCurvaNivelCompactaLeitor(leitor: LeitorWire): CurvaNivelCompacta {
  const msg: CurvaNivelCompacta = {
    cota_metros: 0,
    mestra: false,
    lat_inicial_e7: 0,
    lon_inicial_e7: 0,
    deltas_lat_lon_e7: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.cota_metros = leitor.lerSint32();
        break;
      case 2:
        msg.mestra = leitor.lerBool();
        break;
      case 3:
        msg.lat_inicial_e7 = leitor.lerSint32();
        break;
      case 4:
        msg.lon_inicial_e7 = leitor.lerSint32();
        break;
      case 5:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.deltas_lat_lon_e7.push(sub.lerSint32());
        } else {
          msg.deltas_lat_lon_e7.push(leitor.lerSint32());
        }
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCurvaNivelCompacta(bytes: Uint8Array): CurvaNivelCompacta {
  return decodificarCurvaNivelCompactaLeitor(new LeitorWire(bytes));
}

export function codificarCurvaNivelCompactaEscritor(
  msg: CurvaNivelCompacta,
  escritor: EscritorWire,
): void {
  if (msg.cota_metros !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverSint32(msg.cota_metros);
  }
  if (msg.mestra) {
    escritor.escreverTag(2, 0);
    escritor.escreverBool(msg.mestra);
  }
  if (msg.lat_inicial_e7 !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverSint32(msg.lat_inicial_e7);
  }
  if (msg.lon_inicial_e7 !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverSint32(msg.lon_inicial_e7);
  }
  if (msg.deltas_lat_lon_e7.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.deltas_lat_lon_e7) sub.escreverSint32(item);
    escritor.escreverTag(5, 2);
    escritor.escreverBytes(sub.finalizar());
  }
}

export function codificarCurvaNivelCompacta(msg: CurvaNivelCompacta): Uint8Array {
  const escritor = new EscritorWire();
  codificarCurvaNivelCompactaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BaseContextoVetorial {
  envelope?: CaixaGeografica;
  versao: number;
  feicoes_lineares: FeicaoLinearCompacta[];
  poligonos: PoligonoCompacto[];
  curvas_nivel: CurvaNivelCompacta[];
}

export function decodificarBaseContextoVetorialLeitor(leitor: LeitorWire): BaseContextoVetorial {
  const msg: BaseContextoVetorial = {
    versao: 0,
    feicoes_lineares: [],
    poligonos: [],
    curvas_nivel: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.envelope = decodificarCaixaGeograficaLeitor(leitor.criarSubleitor());
        break;
      case 2:
        msg.versao = leitor.lerInt32();
        break;
      case 3:
        msg.feicoes_lineares.push(decodificarFeicaoLinearCompactaLeitor(leitor.criarSubleitor()));
        break;
      case 4:
        msg.poligonos.push(decodificarPoligonoCompactoLeitor(leitor.criarSubleitor()));
        break;
      case 5:
        msg.curvas_nivel.push(decodificarCurvaNivelCompactaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBaseContextoVetorial(bytes: Uint8Array): BaseContextoVetorial {
  return decodificarBaseContextoVetorialLeitor(new LeitorWire(bytes));
}

export function codificarBaseContextoVetorialEscritor(
  msg: BaseContextoVetorial,
  escritor: EscritorWire,
): void {
  if (msg.envelope !== undefined) {
    const valor = msg.envelope;
    escritor.escreverSubmensagem(1, (sub) => codificarCaixaGeograficaEscritor(valor, sub));
  }
  if (msg.versao !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.versao);
  }
  for (const item of msg.feicoes_lineares) {
    escritor.escreverSubmensagem(3, (sub) => codificarFeicaoLinearCompactaEscritor(item, sub));
  }
  for (const item of msg.poligonos) {
    escritor.escreverSubmensagem(4, (sub) => codificarPoligonoCompactoEscritor(item, sub));
  }
  for (const item of msg.curvas_nivel) {
    escritor.escreverSubmensagem(5, (sub) => codificarCurvaNivelCompactaEscritor(item, sub));
  }
}

export function codificarBaseContextoVetorial(msg: BaseContextoVetorial): Uint8Array {
  const escritor = new EscritorWire();
  codificarBaseContextoVetorialEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivoMalhaEstrada {
  caminho?: string;
  conteudo?: MalhaEstrada;
}

export function decodificarArquivoMalhaEstradaLeitor(leitor: LeitorWire): ArquivoMalhaEstrada {
  const msg: ArquivoMalhaEstrada = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        delete msg.conteudo;
        msg.caminho = leitor.lerString();
        break;
      case 2:
        delete msg.caminho;
        msg.conteudo = decodificarMalhaEstradaLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivoMalhaEstrada(bytes: Uint8Array): ArquivoMalhaEstrada {
  return decodificarArquivoMalhaEstradaLeitor(new LeitorWire(bytes));
}

export function codificarArquivoMalhaEstradaEscritor(
  msg: ArquivoMalhaEstrada,
  escritor: EscritorWire,
): void {
  if (msg.caminho !== undefined) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho);
  }
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(2, (sub) => codificarMalhaEstradaEscritor(valor, sub));
  }
}

export function codificarArquivoMalhaEstrada(msg: ArquivoMalhaEstrada): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivoMalhaEstradaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ColecaoDeMapas {
  mapas: Mapa[];
}

export function decodificarColecaoDeMapasLeitor(leitor: LeitorWire): ColecaoDeMapas {
  const msg: ColecaoDeMapas = {
    mapas: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.mapas.push(decodificarMapaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarColecaoDeMapas(bytes: Uint8Array): ColecaoDeMapas {
  return decodificarColecaoDeMapasLeitor(new LeitorWire(bytes));
}

export function codificarColecaoDeMapasEscritor(
  msg: ColecaoDeMapas,
  escritor: EscritorWire,
): void {
  for (const item of msg.mapas) {
    escritor.escreverSubmensagem(1, (sub) => codificarMapaEscritor(item, sub));
  }
}

export function codificarColecaoDeMapas(msg: ColecaoDeMapas): Uint8Array {
  const escritor = new EscritorWire();
  codificarColecaoDeMapasEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivoMapas {
  caminho?: string;
  conteudo?: ColecaoDeMapas;
}

export function decodificarArquivoMapasLeitor(leitor: LeitorWire): ArquivoMapas {
  const msg: ArquivoMapas = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        delete msg.conteudo;
        msg.caminho = leitor.lerString();
        break;
      case 2:
        delete msg.caminho;
        msg.conteudo = decodificarColecaoDeMapasLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivoMapas(bytes: Uint8Array): ArquivoMapas {
  return decodificarArquivoMapasLeitor(new LeitorWire(bytes));
}

export function codificarArquivoMapasEscritor(
  msg: ArquivoMapas,
  escritor: EscritorWire,
): void {
  if (msg.caminho !== undefined) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho);
  }
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(2, (sub) => codificarColecaoDeMapasEscritor(valor, sub));
  }
}

export function codificarArquivoMapas(msg: ArquivoMapas): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivoMapasEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivoCuradoriaBetas {
  caminho?: string;
  conteudo?: ColecaoCuradoriaBetas;
}

export function decodificarArquivoCuradoriaBetasLeitor(leitor: LeitorWire): ArquivoCuradoriaBetas {
  const msg: ArquivoCuradoriaBetas = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        delete msg.conteudo;
        msg.caminho = leitor.lerString();
        break;
      case 2:
        delete msg.caminho;
        msg.conteudo = decodificarColecaoCuradoriaBetasLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivoCuradoriaBetas(bytes: Uint8Array): ArquivoCuradoriaBetas {
  return decodificarArquivoCuradoriaBetasLeitor(new LeitorWire(bytes));
}

export function codificarArquivoCuradoriaBetasEscritor(
  msg: ArquivoCuradoriaBetas,
  escritor: EscritorWire,
): void {
  if (msg.caminho !== undefined) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho);
  }
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(2, (sub) => codificarColecaoCuradoriaBetasEscritor(valor, sub));
  }
}

export function codificarArquivoCuradoriaBetas(msg: ArquivoCuradoriaBetas): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivoCuradoriaBetasEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface SetorOuGrupo {
  setor?: ArquivoSetor;
  grupo?: ArquivoGrupo;
}

export function decodificarSetorOuGrupoLeitor(leitor: LeitorWire): SetorOuGrupo {
  const msg: SetorOuGrupo = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        delete msg.grupo;
        msg.setor = decodificarArquivoSetorLeitor(leitor.criarSubleitor());
        break;
      case 2:
        delete msg.setor;
        msg.grupo = decodificarArquivoGrupoLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarSetorOuGrupo(bytes: Uint8Array): SetorOuGrupo {
  return decodificarSetorOuGrupoLeitor(new LeitorWire(bytes));
}

export function codificarSetorOuGrupoEscritor(
  msg: SetorOuGrupo,
  escritor: EscritorWire,
): void {
  if (msg.setor !== undefined) {
    const valor = msg.setor;
    escritor.escreverSubmensagem(1, (sub) => codificarArquivoSetorEscritor(valor, sub));
  }
  if (msg.grupo !== undefined) {
    const valor = msg.grupo;
    escritor.escreverSubmensagem(2, (sub) => codificarArquivoGrupoEscritor(valor, sub));
  }
}

export function codificarSetorOuGrupo(msg: SetorOuGrupo): Uint8Array {
  const escritor = new EscritorWire();
  codificarSetorOuGrupoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivoSetor {
  caminho?: string;
  conteudo?: Setor;
}

export function decodificarArquivoSetorLeitor(leitor: LeitorWire): ArquivoSetor {
  const msg: ArquivoSetor = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        delete msg.conteudo;
        msg.caminho = leitor.lerString();
        break;
      case 2:
        delete msg.caminho;
        msg.conteudo = decodificarSetorLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivoSetor(bytes: Uint8Array): ArquivoSetor {
  return decodificarArquivoSetorLeitor(new LeitorWire(bytes));
}

export function codificarArquivoSetorEscritor(
  msg: ArquivoSetor,
  escritor: EscritorWire,
): void {
  if (msg.caminho !== undefined) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho);
  }
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(2, (sub) => codificarSetorEscritor(valor, sub));
  }
}

export function codificarArquivoSetor(msg: ArquivoSetor): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivoSetorEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivoGrupo {
  caminho?: string;
  conteudo?: Grupo;
}

export function decodificarArquivoGrupoLeitor(leitor: LeitorWire): ArquivoGrupo {
  const msg: ArquivoGrupo = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        delete msg.conteudo;
        msg.caminho = leitor.lerString();
        break;
      case 2:
        delete msg.caminho;
        msg.conteudo = decodificarGrupoLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivoGrupo(bytes: Uint8Array): ArquivoGrupo {
  return decodificarArquivoGrupoLeitor(new LeitorWire(bytes));
}

export function codificarArquivoGrupoEscritor(
  msg: ArquivoGrupo,
  escritor: EscritorWire,
): void {
  if (msg.caminho !== undefined) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho);
  }
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(2, (sub) => codificarGrupoEscritor(valor, sub));
  }
}

export function codificarArquivoGrupo(msg: ArquivoGrupo): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivoGrupoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Grupo {
  uid: string;
  nome: string;
  caminho_imagem_capa: string;
  descricao: string;
  mapas: Mapa[];
  setores: ArquivoSetor[];
  precomputados?: PrecomputadosGrupo;
}

export function decodificarGrupoLeitor(leitor: LeitorWire): Grupo {
  const msg: Grupo = {
    uid: "",
    nome: "",
    caminho_imagem_capa: "",
    descricao: "",
    mapas: [],
    setores: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 10:
        msg.uid = leitor.lerString();
        break;
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 5:
        msg.caminho_imagem_capa = leitor.lerString();
        break;
      case 2:
        msg.descricao = leitor.lerString();
        break;
      case 3:
        msg.mapas.push(decodificarMapaLeitor(leitor.criarSubleitor()));
        break;
      case 4:
        msg.setores.push(decodificarArquivoSetorLeitor(leitor.criarSubleitor()));
        break;
      case 9:
        msg.precomputados = decodificarPrecomputadosGrupoLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarGrupo(bytes: Uint8Array): Grupo {
  return decodificarGrupoLeitor(new LeitorWire(bytes));
}

export function codificarGrupoEscritor(
  msg: Grupo,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.descricao);
  }
  for (const item of msg.mapas) {
    escritor.escreverSubmensagem(3, (sub) => codificarMapaEscritor(item, sub));
  }
  for (const item of msg.setores) {
    escritor.escreverSubmensagem(4, (sub) => codificarArquivoSetorEscritor(item, sub));
  }
  if (msg.caminho_imagem_capa.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.caminho_imagem_capa);
  }
  if (msg.precomputados !== undefined) {
    const valor = msg.precomputados;
    escritor.escreverSubmensagem(9, (sub) => codificarPrecomputadosGrupoEscritor(valor, sub));
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(10, 2);
    escritor.escreverString(msg.uid);
  }
}

export function codificarGrupo(msg: Grupo): Uint8Array {
  const escritor = new EscritorWire();
  codificarGrupoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Setor {
  uid: string;
  nome: string;
  caminho_imagem_capa: string;
  descricao: string;
  sinal_de_celular: boolean;
  amigavel_a_criancas: boolean;
  amigavel_a_bebes: boolean;
  mapas: Mapa[];
  escaladas: Escalada[];
  precomputados?: PrecomputadosSetor;
}

export function decodificarSetorLeitor(leitor: LeitorWire): Setor {
  const msg: Setor = {
    uid: "",
    nome: "",
    caminho_imagem_capa: "",
    descricao: "",
    sinal_de_celular: false,
    amigavel_a_criancas: false,
    amigavel_a_bebes: false,
    mapas: [],
    escaladas: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 16:
        msg.uid = leitor.lerString();
        break;
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 5:
        msg.caminho_imagem_capa = leitor.lerString();
        break;
      case 9:
        msg.descricao = leitor.lerString();
        break;
      case 6:
        msg.sinal_de_celular = leitor.lerBool();
        break;
      case 7:
        msg.amigavel_a_criancas = leitor.lerBool();
        break;
      case 8:
        msg.amigavel_a_bebes = leitor.lerBool();
        break;
      case 13:
        msg.mapas.push(decodificarMapaLeitor(leitor.criarSubleitor()));
        break;
      case 11:
        msg.escaladas.push(decodificarEscaladaLeitor(leitor.criarSubleitor()));
        break;
      case 15:
        msg.precomputados = decodificarPrecomputadosSetorLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarSetor(bytes: Uint8Array): Setor {
  return decodificarSetorLeitor(new LeitorWire(bytes));
}

export function codificarSetorEscritor(
  msg: Setor,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.caminho_imagem_capa.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.caminho_imagem_capa);
  }
  if (msg.sinal_de_celular) {
    escritor.escreverTag(6, 0);
    escritor.escreverBool(msg.sinal_de_celular);
  }
  if (msg.amigavel_a_criancas) {
    escritor.escreverTag(7, 0);
    escritor.escreverBool(msg.amigavel_a_criancas);
  }
  if (msg.amigavel_a_bebes) {
    escritor.escreverTag(8, 0);
    escritor.escreverBool(msg.amigavel_a_bebes);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(9, 2);
    escritor.escreverString(msg.descricao);
  }
  for (const item of msg.escaladas) {
    escritor.escreverSubmensagem(11, (sub) => codificarEscaladaEscritor(item, sub));
  }
  for (const item of msg.mapas) {
    escritor.escreverSubmensagem(13, (sub) => codificarMapaEscritor(item, sub));
  }
  if (msg.precomputados !== undefined) {
    const valor = msg.precomputados;
    escritor.escreverSubmensagem(15, (sub) => codificarPrecomputadosSetorEscritor(valor, sub));
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(16, 2);
    escritor.escreverString(msg.uid);
  }
}

export function codificarSetor(msg: Setor): Uint8Array {
  const escritor = new EscritorWire();
  codificarSetorEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Mapa_PontoDeInteresse {
  uid: string;
  id: string;
  label: string;
  rotulo: string;
  texto_visivel: string;
  tamanho_fonte: number;
  cor: string;
  preenchido: boolean;
  circulo?: BoundingCirculo;
  quadrado?: BoundingQuadrado;
  retangulo?: BoundingRetangulo;
  poligono?: BoundingPoligono;
  linha?: LinhaTrajeto;
}

export function decodificarMapa_PontoDeInteresseLeitor(leitor: LeitorWire): Mapa_PontoDeInteresse {
  const msg: Mapa_PontoDeInteresse = {
    uid: "",
    id: "",
    label: "",
    rotulo: "",
    texto_visivel: "",
    tamanho_fonte: 0,
    cor: "",
    preenchido: false,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 13:
        msg.uid = leitor.lerString();
        break;
      case 1:
        msg.id = leitor.lerString();
        break;
      case 2:
        msg.label = leitor.lerString();
        break;
      case 12:
        msg.rotulo = leitor.lerString();
        break;
      case 11:
        msg.texto_visivel = leitor.lerString();
        break;
      case 14:
        msg.tamanho_fonte = leitor.lerInt32();
        break;
      case 10:
        msg.cor = leitor.lerString();
        break;
      case 15:
        msg.preenchido = leitor.lerBool();
        break;
      case 6:
        delete msg.quadrado;
        delete msg.retangulo;
        delete msg.poligono;
        delete msg.linha;
        msg.circulo = decodificarBoundingCirculoLeitor(leitor.criarSubleitor());
        break;
      case 8:
        delete msg.circulo;
        delete msg.retangulo;
        delete msg.poligono;
        delete msg.linha;
        msg.quadrado = decodificarBoundingQuadradoLeitor(leitor.criarSubleitor());
        break;
      case 3:
        delete msg.circulo;
        delete msg.quadrado;
        delete msg.poligono;
        delete msg.linha;
        msg.retangulo = decodificarBoundingRetanguloLeitor(leitor.criarSubleitor());
        break;
      case 7:
        delete msg.circulo;
        delete msg.quadrado;
        delete msg.retangulo;
        delete msg.linha;
        msg.poligono = decodificarBoundingPoligonoLeitor(leitor.criarSubleitor());
        break;
      case 9:
        delete msg.circulo;
        delete msg.quadrado;
        delete msg.retangulo;
        delete msg.poligono;
        msg.linha = decodificarLinhaTrajetoLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMapa_PontoDeInteresse(bytes: Uint8Array): Mapa_PontoDeInteresse {
  return decodificarMapa_PontoDeInteresseLeitor(new LeitorWire(bytes));
}

export function codificarMapa_PontoDeInteresseEscritor(
  msg: Mapa_PontoDeInteresse,
  escritor: EscritorWire,
): void {
  if (msg.id.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.id);
  }
  if (msg.label.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.label);
  }
  if (msg.retangulo !== undefined) {
    const valor = msg.retangulo;
    escritor.escreverSubmensagem(3, (sub) => codificarBoundingRetanguloEscritor(valor, sub));
  }
  if (msg.circulo !== undefined) {
    const valor = msg.circulo;
    escritor.escreverSubmensagem(6, (sub) => codificarBoundingCirculoEscritor(valor, sub));
  }
  if (msg.poligono !== undefined) {
    const valor = msg.poligono;
    escritor.escreverSubmensagem(7, (sub) => codificarBoundingPoligonoEscritor(valor, sub));
  }
  if (msg.quadrado !== undefined) {
    const valor = msg.quadrado;
    escritor.escreverSubmensagem(8, (sub) => codificarBoundingQuadradoEscritor(valor, sub));
  }
  if (msg.linha !== undefined) {
    const valor = msg.linha;
    escritor.escreverSubmensagem(9, (sub) => codificarLinhaTrajetoEscritor(valor, sub));
  }
  if (msg.cor.length > 0) {
    escritor.escreverTag(10, 2);
    escritor.escreverString(msg.cor);
  }
  if (msg.texto_visivel.length > 0) {
    escritor.escreverTag(11, 2);
    escritor.escreverString(msg.texto_visivel);
  }
  if (msg.rotulo.length > 0) {
    escritor.escreverTag(12, 2);
    escritor.escreverString(msg.rotulo);
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(13, 2);
    escritor.escreverString(msg.uid);
  }
  if (msg.tamanho_fonte !== 0) {
    escritor.escreverTag(14, 0);
    escritor.escreverInt32(msg.tamanho_fonte);
  }
  if (msg.preenchido) {
    escritor.escreverTag(15, 0);
    escritor.escreverBool(msg.preenchido);
  }
}

export function codificarMapa_PontoDeInteresse(msg: Mapa_PontoDeInteresse): Uint8Array {
  const escritor = new EscritorWire();
  codificarMapa_PontoDeInteresseEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Mapa_AjusteDeCamera {
  foco_id_indice: number;
  posicao_vertical: number;
  posicao_horizontal: number;
  zoom: number;
}

export function decodificarMapa_AjusteDeCameraLeitor(leitor: LeitorWire): Mapa_AjusteDeCamera {
  const msg: Mapa_AjusteDeCamera = {
    foco_id_indice: 0,
    posicao_vertical: 0,
    posicao_horizontal: 0,
    zoom: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.foco_id_indice = leitor.lerInt32();
        break;
      case 2:
        msg.posicao_vertical = leitor.lerInt32();
        break;
      case 3:
        msg.posicao_horizontal = leitor.lerInt32();
        break;
      case 4:
        msg.zoom = leitor.lerFloat();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMapa_AjusteDeCamera(bytes: Uint8Array): Mapa_AjusteDeCamera {
  return decodificarMapa_AjusteDeCameraLeitor(new LeitorWire(bytes));
}

export function codificarMapa_AjusteDeCameraEscritor(
  msg: Mapa_AjusteDeCamera,
  escritor: EscritorWire,
): void {
  if (msg.foco_id_indice !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.foco_id_indice);
  }
  if (msg.posicao_vertical !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.posicao_vertical);
  }
  if (msg.posicao_horizontal !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.posicao_horizontal);
  }
  if (!Object.is(msg.zoom, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.zoom);
  }
}

export function codificarMapa_AjusteDeCamera(msg: Mapa_AjusteDeCamera): Uint8Array {
  const escritor = new EscritorWire();
  codificarMapa_AjusteDeCameraEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Mapa_Referencia {
  alvo_uid: string;
  pontos_uids: string[];
  ids: string[];
  grupo: string;
  setor: string;
  escalada: string;
  ajuste_de_camera?: Mapa_AjusteDeCamera;
}

export function decodificarMapa_ReferenciaLeitor(leitor: LeitorWire): Mapa_Referencia {
  const msg: Mapa_Referencia = {
    alvo_uid: "",
    pontos_uids: [],
    ids: [],
    grupo: "",
    setor: "",
    escalada: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 7:
        msg.alvo_uid = leitor.lerString();
        break;
      case 8:
        msg.pontos_uids.push(leitor.lerString());
        break;
      case 1:
        msg.ids.push(leitor.lerString());
        break;
      case 2:
        msg.grupo = leitor.lerString();
        break;
      case 3:
        msg.setor = leitor.lerString();
        break;
      case 4:
        msg.escalada = leitor.lerString();
        break;
      case 6:
        msg.ajuste_de_camera = decodificarMapa_AjusteDeCameraLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMapa_Referencia(bytes: Uint8Array): Mapa_Referencia {
  return decodificarMapa_ReferenciaLeitor(new LeitorWire(bytes));
}

export function codificarMapa_ReferenciaEscritor(
  msg: Mapa_Referencia,
  escritor: EscritorWire,
): void {
  for (const item of msg.ids) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(item);
  }
  if (msg.grupo.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.grupo);
  }
  if (msg.setor.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.setor);
  }
  if (msg.escalada.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.escalada);
  }
  if (msg.ajuste_de_camera !== undefined) {
    const valor = msg.ajuste_de_camera;
    escritor.escreverSubmensagem(6, (sub) => codificarMapa_AjusteDeCameraEscritor(valor, sub));
  }
  if (msg.alvo_uid.length > 0) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(msg.alvo_uid);
  }
  for (const item of msg.pontos_uids) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(item);
  }
}

export function codificarMapa_Referencia(msg: Mapa_Referencia): Uint8Array {
  const escritor = new EscritorWire();
  codificarMapa_ReferenciaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Mapa {
  caminho_imagem_mapa: string;
  largura_mapa: number;
  altura_mapa: number;
  pontos_de_interesse: Mapa_PontoDeInteresse[];
  referencias: Mapa_Referencia[];
}

export function decodificarMapaLeitor(leitor: LeitorWire): Mapa {
  const msg: Mapa = {
    caminho_imagem_mapa: "",
    largura_mapa: 0,
    altura_mapa: 0,
    pontos_de_interesse: [],
    referencias: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.caminho_imagem_mapa = leitor.lerString();
        break;
      case 2:
        msg.largura_mapa = leitor.lerInt32();
        break;
      case 3:
        msg.altura_mapa = leitor.lerInt32();
        break;
      case 4:
        msg.pontos_de_interesse.push(decodificarMapa_PontoDeInteresseLeitor(leitor.criarSubleitor()));
        break;
      case 6:
        msg.referencias.push(decodificarMapa_ReferenciaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMapa(bytes: Uint8Array): Mapa {
  return decodificarMapaLeitor(new LeitorWire(bytes));
}

export function codificarMapaEscritor(
  msg: Mapa,
  escritor: EscritorWire,
): void {
  if (msg.caminho_imagem_mapa.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho_imagem_mapa);
  }
  if (msg.largura_mapa !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.largura_mapa);
  }
  if (msg.altura_mapa !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.altura_mapa);
  }
  for (const item of msg.pontos_de_interesse) {
    escritor.escreverSubmensagem(4, (sub) => codificarMapa_PontoDeInteresseEscritor(item, sub));
  }
  for (const item of msg.referencias) {
    escritor.escreverSubmensagem(6, (sub) => codificarMapa_ReferenciaEscritor(item, sub));
  }
}

export function codificarMapa(msg: Mapa): Uint8Array {
  const escritor = new EscritorWire();
  codificarMapaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BoundingCirculo {
  x: number;
  y: number;
  raio: number;
}

export function decodificarBoundingCirculoLeitor(leitor: LeitorWire): BoundingCirculo {
  const msg: BoundingCirculo = {
    x: 0,
    y: 0,
    raio: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.x = leitor.lerInt32();
        break;
      case 2:
        msg.y = leitor.lerInt32();
        break;
      case 3:
        msg.raio = leitor.lerInt32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBoundingCirculo(bytes: Uint8Array): BoundingCirculo {
  return decodificarBoundingCirculoLeitor(new LeitorWire(bytes));
}

export function codificarBoundingCirculoEscritor(
  msg: BoundingCirculo,
  escritor: EscritorWire,
): void {
  if (msg.x !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.x);
  }
  if (msg.y !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.y);
  }
  if (msg.raio !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.raio);
  }
}

export function codificarBoundingCirculo(msg: BoundingCirculo): Uint8Array {
  const escritor = new EscritorWire();
  codificarBoundingCirculoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BoundingQuadrado {
  x: number;
  y: number;
  lado: number;
}

export function decodificarBoundingQuadradoLeitor(leitor: LeitorWire): BoundingQuadrado {
  const msg: BoundingQuadrado = {
    x: 0,
    y: 0,
    lado: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.x = leitor.lerInt32();
        break;
      case 2:
        msg.y = leitor.lerInt32();
        break;
      case 3:
        msg.lado = leitor.lerInt32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBoundingQuadrado(bytes: Uint8Array): BoundingQuadrado {
  return decodificarBoundingQuadradoLeitor(new LeitorWire(bytes));
}

export function codificarBoundingQuadradoEscritor(
  msg: BoundingQuadrado,
  escritor: EscritorWire,
): void {
  if (msg.x !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.x);
  }
  if (msg.y !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.y);
  }
  if (msg.lado !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.lado);
  }
}

export function codificarBoundingQuadrado(msg: BoundingQuadrado): Uint8Array {
  const escritor = new EscritorWire();
  codificarBoundingQuadradoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BoundingRetangulo {
  x: number;
  y: number;
  comprimento: number;
  largura: number;
  angulo_graus_x100: number;
}

export function decodificarBoundingRetanguloLeitor(leitor: LeitorWire): BoundingRetangulo {
  const msg: BoundingRetangulo = {
    x: 0,
    y: 0,
    comprimento: 0,
    largura: 0,
    angulo_graus_x100: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.x = leitor.lerInt32();
        break;
      case 2:
        msg.y = leitor.lerInt32();
        break;
      case 5:
        msg.comprimento = leitor.lerInt32();
        break;
      case 6:
        msg.largura = leitor.lerInt32();
        break;
      case 7:
        msg.angulo_graus_x100 = leitor.lerSint32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBoundingRetangulo(bytes: Uint8Array): BoundingRetangulo {
  return decodificarBoundingRetanguloLeitor(new LeitorWire(bytes));
}

export function codificarBoundingRetanguloEscritor(
  msg: BoundingRetangulo,
  escritor: EscritorWire,
): void {
  if (msg.x !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.x);
  }
  if (msg.y !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.y);
  }
  if (msg.comprimento !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.comprimento);
  }
  if (msg.largura !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.largura);
  }
  if (msg.angulo_graus_x100 !== 0) {
    escritor.escreverTag(7, 0);
    escritor.escreverSint32(msg.angulo_graus_x100);
  }
}

export function codificarBoundingRetangulo(msg: BoundingRetangulo): Uint8Array {
  const escritor = new EscritorWire();
  codificarBoundingRetanguloEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BoundingPoligono {
  coordenadas: number[];
}

export function decodificarBoundingPoligonoLeitor(leitor: LeitorWire): BoundingPoligono {
  const msg: BoundingPoligono = {
    coordenadas: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.coordenadas.push(sub.lerInt32());
        } else {
          msg.coordenadas.push(leitor.lerInt32());
        }
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBoundingPoligono(bytes: Uint8Array): BoundingPoligono {
  return decodificarBoundingPoligonoLeitor(new LeitorWire(bytes));
}

export function codificarBoundingPoligonoEscritor(
  msg: BoundingPoligono,
  escritor: EscritorWire,
): void {
  if (msg.coordenadas.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.coordenadas) sub.escreverInt32(item);
    escritor.escreverTag(1, 2);
    escritor.escreverBytes(sub.finalizar());
  }
}

export function codificarBoundingPoligono(msg: BoundingPoligono): Uint8Array {
  const escritor = new EscritorWire();
  codificarBoundingPoligonoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface LinhaTrajeto {
  estilo: LinhaTrajeto_EstiloTraco;
  espessura: number;
  conteudo?: DadosConteudoLinha;
  compilado?: DadosCompiladosLinha;
}

export function decodificarLinhaTrajetoLeitor(leitor: LeitorWire): LinhaTrajeto {
  const msg: LinhaTrajeto = {
    estilo: 0,
    espessura: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.estilo = leitor.lerInt32();
        break;
      case 4:
        msg.espessura = leitor.lerInt32();
        break;
      case 2:
        delete msg.compilado;
        msg.conteudo = decodificarDadosConteudoLinhaLeitor(leitor.criarSubleitor());
        break;
      case 3:
        delete msg.conteudo;
        msg.compilado = decodificarDadosCompiladosLinhaLeitor(leitor.criarSubleitor());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarLinhaTrajeto(bytes: Uint8Array): LinhaTrajeto {
  return decodificarLinhaTrajetoLeitor(new LeitorWire(bytes));
}

export function codificarLinhaTrajetoEscritor(
  msg: LinhaTrajeto,
  escritor: EscritorWire,
): void {
  if (msg.estilo !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.estilo);
  }
  if (msg.conteudo !== undefined) {
    const valor = msg.conteudo;
    escritor.escreverSubmensagem(2, (sub) => codificarDadosConteudoLinhaEscritor(valor, sub));
  }
  if (msg.compilado !== undefined) {
    const valor = msg.compilado;
    escritor.escreverSubmensagem(3, (sub) => codificarDadosCompiladosLinhaEscritor(valor, sub));
  }
  if (msg.espessura !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.espessura);
  }
}

export function codificarLinhaTrajeto(msg: LinhaTrajeto): Uint8Array {
  const escritor = new EscritorWire();
  codificarLinhaTrajetoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface DadosConteudoLinha {
  nos: NoTrajeto[];
}

export function decodificarDadosConteudoLinhaLeitor(leitor: LeitorWire): DadosConteudoLinha {
  const msg: DadosConteudoLinha = {
    nos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.nos.push(decodificarNoTrajetoLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarDadosConteudoLinha(bytes: Uint8Array): DadosConteudoLinha {
  return decodificarDadosConteudoLinhaLeitor(new LeitorWire(bytes));
}

export function codificarDadosConteudoLinhaEscritor(
  msg: DadosConteudoLinha,
  escritor: EscritorWire,
): void {
  for (const item of msg.nos) {
    escritor.escreverSubmensagem(1, (sub) => codificarNoTrajetoEscritor(item, sub));
  }
}

export function codificarDadosConteudoLinha(msg: DadosConteudoLinha): Uint8Array {
  const escritor = new EscritorWire();
  codificarDadosConteudoLinhaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface NoTrajeto {
  x: number;
  y: number;
  tipo: NoTrajeto_TipoNo;
  rotulo: string;
  raio: number;
  tamanho_fonte: number;
  cor: string;
}

export function decodificarNoTrajetoLeitor(leitor: LeitorWire): NoTrajeto {
  const msg: NoTrajeto = {
    x: 0,
    y: 0,
    tipo: 0,
    rotulo: "",
    raio: 0,
    tamanho_fonte: 0,
    cor: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.x = leitor.lerInt32();
        break;
      case 2:
        msg.y = leitor.lerInt32();
        break;
      case 3:
        msg.tipo = leitor.lerInt32();
        break;
      case 4:
        msg.rotulo = leitor.lerString();
        break;
      case 5:
        msg.raio = leitor.lerInt32();
        break;
      case 6:
        msg.tamanho_fonte = leitor.lerInt32();
        break;
      case 7:
        msg.cor = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarNoTrajeto(bytes: Uint8Array): NoTrajeto {
  return decodificarNoTrajetoLeitor(new LeitorWire(bytes));
}

export function codificarNoTrajetoEscritor(
  msg: NoTrajeto,
  escritor: EscritorWire,
): void {
  if (msg.x !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.x);
  }
  if (msg.y !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.y);
  }
  if (msg.tipo !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.tipo);
  }
  if (msg.rotulo.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.rotulo);
  }
  if (msg.raio !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.raio);
  }
  if (msg.tamanho_fonte !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.tamanho_fonte);
  }
  if (msg.cor.length > 0) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(msg.cor);
  }
}

export function codificarNoTrajeto(msg: NoTrajeto): Uint8Array {
  const escritor = new EscritorWire();
  codificarNoTrajetoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface DadosCompiladosLinha {
  caminho_svg: string;
  caixa_delimitadora?: BoundingRetangulo;
  marcadores: MarcadorCompilado[];
}

export function decodificarDadosCompiladosLinhaLeitor(leitor: LeitorWire): DadosCompiladosLinha {
  const msg: DadosCompiladosLinha = {
    caminho_svg: "",
    marcadores: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.caminho_svg = leitor.lerString();
        break;
      case 2:
        msg.caixa_delimitadora = decodificarBoundingRetanguloLeitor(leitor.criarSubleitor());
        break;
      case 3:
        msg.marcadores.push(decodificarMarcadorCompiladoLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarDadosCompiladosLinha(bytes: Uint8Array): DadosCompiladosLinha {
  return decodificarDadosCompiladosLinhaLeitor(new LeitorWire(bytes));
}

export function codificarDadosCompiladosLinhaEscritor(
  msg: DadosCompiladosLinha,
  escritor: EscritorWire,
): void {
  if (msg.caminho_svg.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho_svg);
  }
  if (msg.caixa_delimitadora !== undefined) {
    const valor = msg.caixa_delimitadora;
    escritor.escreverSubmensagem(2, (sub) => codificarBoundingRetanguloEscritor(valor, sub));
  }
  for (const item of msg.marcadores) {
    escritor.escreverSubmensagem(3, (sub) => codificarMarcadorCompiladoEscritor(item, sub));
  }
}

export function codificarDadosCompiladosLinha(msg: DadosCompiladosLinha): Uint8Array {
  const escritor = new EscritorWire();
  codificarDadosCompiladosLinhaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface MarcadorCompilado {
  x: number;
  y: number;
  angulo_graus_x100: number;
  tipo: NoTrajeto_TipoNo;
  rotulo: string;
  raio: number;
  tamanho_fonte: number;
  cor: string;
}

export function decodificarMarcadorCompiladoLeitor(leitor: LeitorWire): MarcadorCompilado {
  const msg: MarcadorCompilado = {
    x: 0,
    y: 0,
    angulo_graus_x100: 0,
    tipo: 0,
    rotulo: "",
    raio: 0,
    tamanho_fonte: 0,
    cor: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.x = leitor.lerInt32();
        break;
      case 2:
        msg.y = leitor.lerInt32();
        break;
      case 3:
        msg.angulo_graus_x100 = leitor.lerSint32();
        break;
      case 4:
        msg.tipo = leitor.lerInt32();
        break;
      case 5:
        msg.rotulo = leitor.lerString();
        break;
      case 6:
        msg.raio = leitor.lerInt32();
        break;
      case 7:
        msg.tamanho_fonte = leitor.lerInt32();
        break;
      case 8:
        msg.cor = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMarcadorCompilado(bytes: Uint8Array): MarcadorCompilado {
  return decodificarMarcadorCompiladoLeitor(new LeitorWire(bytes));
}

export function codificarMarcadorCompiladoEscritor(
  msg: MarcadorCompilado,
  escritor: EscritorWire,
): void {
  if (msg.x !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.x);
  }
  if (msg.y !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.y);
  }
  if (msg.angulo_graus_x100 !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverSint32(msg.angulo_graus_x100);
  }
  if (msg.tipo !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.tipo);
  }
  if (msg.rotulo.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.rotulo);
  }
  if (msg.raio !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.raio);
  }
  if (msg.tamanho_fonte !== 0) {
    escritor.escreverTag(7, 0);
    escritor.escreverInt32(msg.tamanho_fonte);
  }
  if (msg.cor.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.cor);
  }
}

export function codificarMarcadorCompilado(msg: MarcadorCompilado): Uint8Array {
  const escritor = new EscritorWire();
  codificarMarcadorCompiladoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Escalada {
  uid: string;
  via_esportiva?: ViaEsportiva;
  via_movel?: ViaMovel;
  boulder?: Boulder;
  via_multiplas_enfiadas?: ViaMultiplasEnfiadas;
  highline?: Highline;
  betas: MidiaBeta[];
  mapas: Mapa[];
}

export function decodificarEscaladaLeitor(leitor: LeitorWire): Escalada {
  const msg: Escalada = {
    uid: "",
    betas: [],
    mapas: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 8:
        msg.uid = leitor.lerString();
        break;
      case 1:
        delete msg.via_movel;
        delete msg.boulder;
        delete msg.via_multiplas_enfiadas;
        delete msg.highline;
        msg.via_esportiva = decodificarViaEsportivaLeitor(leitor.criarSubleitor());
        break;
      case 2:
        delete msg.via_esportiva;
        delete msg.boulder;
        delete msg.via_multiplas_enfiadas;
        delete msg.highline;
        msg.via_movel = decodificarViaMovelLeitor(leitor.criarSubleitor());
        break;
      case 3:
        delete msg.via_esportiva;
        delete msg.via_movel;
        delete msg.via_multiplas_enfiadas;
        delete msg.highline;
        msg.boulder = decodificarBoulderLeitor(leitor.criarSubleitor());
        break;
      case 4:
        delete msg.via_esportiva;
        delete msg.via_movel;
        delete msg.boulder;
        delete msg.highline;
        msg.via_multiplas_enfiadas = decodificarViaMultiplasEnfiadasLeitor(leitor.criarSubleitor());
        break;
      case 5:
        delete msg.via_esportiva;
        delete msg.via_movel;
        delete msg.boulder;
        delete msg.via_multiplas_enfiadas;
        msg.highline = decodificarHighlineLeitor(leitor.criarSubleitor());
        break;
      case 6:
        msg.betas.push(decodificarMidiaBetaLeitor(leitor.criarSubleitor()));
        break;
      case 7:
        msg.mapas.push(decodificarMapaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarEscalada(bytes: Uint8Array): Escalada {
  return decodificarEscaladaLeitor(new LeitorWire(bytes));
}

export function codificarEscaladaEscritor(
  msg: Escalada,
  escritor: EscritorWire,
): void {
  if (msg.via_esportiva !== undefined) {
    const valor = msg.via_esportiva;
    escritor.escreverSubmensagem(1, (sub) => codificarViaEsportivaEscritor(valor, sub));
  }
  if (msg.via_movel !== undefined) {
    const valor = msg.via_movel;
    escritor.escreverSubmensagem(2, (sub) => codificarViaMovelEscritor(valor, sub));
  }
  if (msg.boulder !== undefined) {
    const valor = msg.boulder;
    escritor.escreverSubmensagem(3, (sub) => codificarBoulderEscritor(valor, sub));
  }
  if (msg.via_multiplas_enfiadas !== undefined) {
    const valor = msg.via_multiplas_enfiadas;
    escritor.escreverSubmensagem(4, (sub) => codificarViaMultiplasEnfiadasEscritor(valor, sub));
  }
  if (msg.highline !== undefined) {
    const valor = msg.highline;
    escritor.escreverSubmensagem(5, (sub) => codificarHighlineEscritor(valor, sub));
  }
  for (const item of msg.betas) {
    escritor.escreverSubmensagem(6, (sub) => codificarMidiaBetaEscritor(item, sub));
  }
  for (const item of msg.mapas) {
    escritor.escreverSubmensagem(7, (sub) => codificarMapaEscritor(item, sub));
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.uid);
  }
}

export function codificarEscalada(msg: Escalada): Uint8Array {
  const escritor = new EscritorWire();
  codificarEscaladaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ViaEsportiva {
  nome: string;
  destaque: boolean;
  dificuldade: GrauVia_GrauVia;
  dificuldade_artificial: GrauArtificial_GrauArtificial;
  exposicao: GrauExposicao_GrauExposicao;
  tipo_parede: TipoParede_TipoParede;
  extensao: number;
  quantidade_protecoes_intermediarias: number;
  quantidade_protecoes_parada: number;
  tipo_ancoragem: string;
  conquistadores: string[];
  data_abertura: string;
  data_manutencao: string;
  descricao: string;
  url_video_beta: string;
  chave_pix_manutencao: string;
}

export function decodificarViaEsportivaLeitor(leitor: LeitorWire): ViaEsportiva {
  const msg: ViaEsportiva = {
    nome: "",
    destaque: false,
    dificuldade: 0,
    dificuldade_artificial: 0,
    exposicao: 0,
    tipo_parede: 0,
    extensao: 0,
    quantidade_protecoes_intermediarias: 0,
    quantidade_protecoes_parada: 0,
    tipo_ancoragem: "",
    conquistadores: [],
    data_abertura: "",
    data_manutencao: "",
    descricao: "",
    url_video_beta: "",
    chave_pix_manutencao: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 18:
        msg.destaque = leitor.lerBool();
        break;
      case 2:
        msg.dificuldade = leitor.lerInt32();
        break;
      case 3:
        msg.dificuldade_artificial = leitor.lerInt32();
        break;
      case 4:
        msg.exposicao = leitor.lerInt32();
        break;
      case 5:
        msg.tipo_parede = leitor.lerInt32();
        break;
      case 6:
        msg.extensao = leitor.lerInt32();
        break;
      case 7:
        msg.quantidade_protecoes_intermediarias = leitor.lerInt32();
        break;
      case 8:
        msg.quantidade_protecoes_parada = leitor.lerInt32();
        break;
      case 9:
        msg.tipo_ancoragem = leitor.lerString();
        break;
      case 10:
        msg.conquistadores.push(leitor.lerString());
        break;
      case 11:
        msg.data_abertura = leitor.lerString();
        break;
      case 12:
        msg.data_manutencao = leitor.lerString();
        break;
      case 13:
        msg.descricao = leitor.lerString();
        break;
      case 14:
        msg.url_video_beta = leitor.lerString();
        break;
      case 15:
        msg.chave_pix_manutencao = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarViaEsportiva(bytes: Uint8Array): ViaEsportiva {
  return decodificarViaEsportivaLeitor(new LeitorWire(bytes));
}

export function codificarViaEsportivaEscritor(
  msg: ViaEsportiva,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.dificuldade !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.dificuldade);
  }
  if (msg.dificuldade_artificial !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.dificuldade_artificial);
  }
  if (msg.exposicao !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.exposicao);
  }
  if (msg.tipo_parede !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.tipo_parede);
  }
  if (msg.extensao !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.extensao);
  }
  if (msg.quantidade_protecoes_intermediarias !== 0) {
    escritor.escreverTag(7, 0);
    escritor.escreverInt32(msg.quantidade_protecoes_intermediarias);
  }
  if (msg.quantidade_protecoes_parada !== 0) {
    escritor.escreverTag(8, 0);
    escritor.escreverInt32(msg.quantidade_protecoes_parada);
  }
  if (msg.tipo_ancoragem.length > 0) {
    escritor.escreverTag(9, 2);
    escritor.escreverString(msg.tipo_ancoragem);
  }
  for (const item of msg.conquistadores) {
    escritor.escreverTag(10, 2);
    escritor.escreverString(item);
  }
  if (msg.data_abertura.length > 0) {
    escritor.escreverTag(11, 2);
    escritor.escreverString(msg.data_abertura);
  }
  if (msg.data_manutencao.length > 0) {
    escritor.escreverTag(12, 2);
    escritor.escreverString(msg.data_manutencao);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(13, 2);
    escritor.escreverString(msg.descricao);
  }
  if (msg.url_video_beta.length > 0) {
    escritor.escreverTag(14, 2);
    escritor.escreverString(msg.url_video_beta);
  }
  if (msg.chave_pix_manutencao.length > 0) {
    escritor.escreverTag(15, 2);
    escritor.escreverString(msg.chave_pix_manutencao);
  }
  if (msg.destaque) {
    escritor.escreverTag(18, 0);
    escritor.escreverBool(msg.destaque);
  }
}

export function codificarViaEsportiva(msg: ViaEsportiva): Uint8Array {
  const escritor = new EscritorWire();
  codificarViaEsportivaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ViaMovel {
  nome: string;
  destaque: boolean;
  dificuldade: GrauVia_GrauVia;
  dificuldade_artificial: GrauArtificial_GrauArtificial;
  dificuldade_artificial_em_livre: GrauVia_GrauVia;
  exposicao: GrauExposicao_GrauExposicao;
  tipo_parede: TipoParede_TipoParede;
  extensao: number;
  quantidade_protecoes_intermediarias: number;
  quantidade_protecoes_parada: number;
  protecoes_moveis: string;
  tipo_ancoragem: string;
  conquistadores: string[];
  data_abertura: string;
  data_manutencao: string;
  descricao: string;
  url_video_beta: string;
  chave_pix_manutencao: string;
}

export function decodificarViaMovelLeitor(leitor: LeitorWire): ViaMovel {
  const msg: ViaMovel = {
    nome: "",
    destaque: false,
    dificuldade: 0,
    dificuldade_artificial: 0,
    dificuldade_artificial_em_livre: 0,
    exposicao: 0,
    tipo_parede: 0,
    extensao: 0,
    quantidade_protecoes_intermediarias: 0,
    quantidade_protecoes_parada: 0,
    protecoes_moveis: "",
    tipo_ancoragem: "",
    conquistadores: [],
    data_abertura: "",
    data_manutencao: "",
    descricao: "",
    url_video_beta: "",
    chave_pix_manutencao: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 20:
        msg.destaque = leitor.lerBool();
        break;
      case 2:
        msg.dificuldade = leitor.lerInt32();
        break;
      case 17:
        msg.dificuldade_artificial = leitor.lerInt32();
        break;
      case 18:
        msg.dificuldade_artificial_em_livre = leitor.lerInt32();
        break;
      case 3:
        msg.exposicao = leitor.lerInt32();
        break;
      case 4:
        msg.tipo_parede = leitor.lerInt32();
        break;
      case 5:
        msg.extensao = leitor.lerInt32();
        break;
      case 6:
        msg.quantidade_protecoes_intermediarias = leitor.lerInt32();
        break;
      case 7:
        msg.quantidade_protecoes_parada = leitor.lerInt32();
        break;
      case 8:
        msg.protecoes_moveis = leitor.lerString();
        break;
      case 9:
        msg.tipo_ancoragem = leitor.lerString();
        break;
      case 10:
        msg.conquistadores.push(leitor.lerString());
        break;
      case 11:
        msg.data_abertura = leitor.lerString();
        break;
      case 12:
        msg.data_manutencao = leitor.lerString();
        break;
      case 13:
        msg.descricao = leitor.lerString();
        break;
      case 14:
        msg.url_video_beta = leitor.lerString();
        break;
      case 15:
        msg.chave_pix_manutencao = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarViaMovel(bytes: Uint8Array): ViaMovel {
  return decodificarViaMovelLeitor(new LeitorWire(bytes));
}

export function codificarViaMovelEscritor(
  msg: ViaMovel,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.dificuldade !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.dificuldade);
  }
  if (msg.exposicao !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.exposicao);
  }
  if (msg.tipo_parede !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.tipo_parede);
  }
  if (msg.extensao !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.extensao);
  }
  if (msg.quantidade_protecoes_intermediarias !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.quantidade_protecoes_intermediarias);
  }
  if (msg.quantidade_protecoes_parada !== 0) {
    escritor.escreverTag(7, 0);
    escritor.escreverInt32(msg.quantidade_protecoes_parada);
  }
  if (msg.protecoes_moveis.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.protecoes_moveis);
  }
  if (msg.tipo_ancoragem.length > 0) {
    escritor.escreverTag(9, 2);
    escritor.escreverString(msg.tipo_ancoragem);
  }
  for (const item of msg.conquistadores) {
    escritor.escreverTag(10, 2);
    escritor.escreverString(item);
  }
  if (msg.data_abertura.length > 0) {
    escritor.escreverTag(11, 2);
    escritor.escreverString(msg.data_abertura);
  }
  if (msg.data_manutencao.length > 0) {
    escritor.escreverTag(12, 2);
    escritor.escreverString(msg.data_manutencao);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(13, 2);
    escritor.escreverString(msg.descricao);
  }
  if (msg.url_video_beta.length > 0) {
    escritor.escreverTag(14, 2);
    escritor.escreverString(msg.url_video_beta);
  }
  if (msg.chave_pix_manutencao.length > 0) {
    escritor.escreverTag(15, 2);
    escritor.escreverString(msg.chave_pix_manutencao);
  }
  if (msg.dificuldade_artificial !== 0) {
    escritor.escreverTag(17, 0);
    escritor.escreverInt32(msg.dificuldade_artificial);
  }
  if (msg.dificuldade_artificial_em_livre !== 0) {
    escritor.escreverTag(18, 0);
    escritor.escreverInt32(msg.dificuldade_artificial_em_livre);
  }
  if (msg.destaque) {
    escritor.escreverTag(20, 0);
    escritor.escreverBool(msg.destaque);
  }
}

export function codificarViaMovel(msg: ViaMovel): Uint8Array {
  const escritor = new EscritorWire();
  codificarViaMovelEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Boulder {
  nome: string;
  destaque: boolean;
  dificuldade: GrauBoulder_GrauBoulder;
  tipo_parede: TipoParede_TipoParede;
  conquistadores: string[];
  data_abertura: string;
  descricao: string;
  url_video_beta: string;
  chave_pix_manutencao: string;
}

export function decodificarBoulderLeitor(leitor: LeitorWire): Boulder {
  const msg: Boulder = {
    nome: "",
    destaque: false,
    dificuldade: 0,
    tipo_parede: 0,
    conquistadores: [],
    data_abertura: "",
    descricao: "",
    url_video_beta: "",
    chave_pix_manutencao: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 11:
        msg.destaque = leitor.lerBool();
        break;
      case 2:
        msg.dificuldade = leitor.lerInt32();
        break;
      case 3:
        msg.tipo_parede = leitor.lerInt32();
        break;
      case 4:
        msg.conquistadores.push(leitor.lerString());
        break;
      case 5:
        msg.data_abertura = leitor.lerString();
        break;
      case 6:
        msg.descricao = leitor.lerString();
        break;
      case 7:
        msg.url_video_beta = leitor.lerString();
        break;
      case 8:
        msg.chave_pix_manutencao = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBoulder(bytes: Uint8Array): Boulder {
  return decodificarBoulderLeitor(new LeitorWire(bytes));
}

export function codificarBoulderEscritor(
  msg: Boulder,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.dificuldade !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.dificuldade);
  }
  if (msg.tipo_parede !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.tipo_parede);
  }
  for (const item of msg.conquistadores) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(item);
  }
  if (msg.data_abertura.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.data_abertura);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.descricao);
  }
  if (msg.url_video_beta.length > 0) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(msg.url_video_beta);
  }
  if (msg.chave_pix_manutencao.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.chave_pix_manutencao);
  }
  if (msg.destaque) {
    escritor.escreverTag(11, 0);
    escritor.escreverBool(msg.destaque);
  }
}

export function codificarBoulder(msg: Boulder): Uint8Array {
  const escritor = new EscritorWire();
  codificarBoulderEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ViaMultiplasEnfiadas {
  nome: string;
  destaque: boolean;
  dificuldade_media: GrauVia_GrauVia;
  dificuldade_maxima: GrauVia_GrauVia;
  dificuldade_artificial: GrauArtificial_GrauArtificial;
  dificuldade_artificial_em_livre: GrauVia_GrauVia;
  exposicao: GrauExposicao_GrauExposicao;
  duracao: GrauDuracao_GrauDuracao;
  numero_enfiadas: number;
  comprimento_total: number;
  comprimento_maior_enfiada: number;
  quantidade_costuras_intermediarias: number;
  quantidade_equipamentos_parada: number;
  tipo_via_multiplas_enfiadas: ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas;
  equipamento_recomendado: string;
  enfiadas: Escalada[];
  descricao: string;
  conquistadores: string[];
  data_abertura: string;
  data_manutencao: string;
  url_video_beta: string;
  chave_pix_manutencao: string;
}

export function decodificarViaMultiplasEnfiadasLeitor(leitor: LeitorWire): ViaMultiplasEnfiadas {
  const msg: ViaMultiplasEnfiadas = {
    nome: "",
    destaque: false,
    dificuldade_media: 0,
    dificuldade_maxima: 0,
    dificuldade_artificial: 0,
    dificuldade_artificial_em_livre: 0,
    exposicao: 0,
    duracao: 0,
    numero_enfiadas: 0,
    comprimento_total: 0,
    comprimento_maior_enfiada: 0,
    quantidade_costuras_intermediarias: 0,
    quantidade_equipamentos_parada: 0,
    tipo_via_multiplas_enfiadas: 0,
    equipamento_recomendado: "",
    enfiadas: [],
    descricao: "",
    conquistadores: [],
    data_abertura: "",
    data_manutencao: "",
    url_video_beta: "",
    chave_pix_manutencao: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 25:
        msg.destaque = leitor.lerBool();
        break;
      case 2:
        msg.dificuldade_media = leitor.lerInt32();
        break;
      case 3:
        msg.dificuldade_maxima = leitor.lerInt32();
        break;
      case 4:
        msg.dificuldade_artificial = leitor.lerInt32();
        break;
      case 5:
        msg.dificuldade_artificial_em_livre = leitor.lerInt32();
        break;
      case 6:
        msg.exposicao = leitor.lerInt32();
        break;
      case 7:
        msg.duracao = leitor.lerInt32();
        break;
      case 8:
        msg.numero_enfiadas = leitor.lerInt32();
        break;
      case 9:
        msg.comprimento_total = leitor.lerInt32();
        break;
      case 10:
        msg.comprimento_maior_enfiada = leitor.lerInt32();
        break;
      case 22:
        msg.quantidade_costuras_intermediarias = leitor.lerInt32();
        break;
      case 23:
        msg.quantidade_equipamentos_parada = leitor.lerInt32();
        break;
      case 11:
        msg.tipo_via_multiplas_enfiadas = leitor.lerInt32();
        break;
      case 12:
        msg.equipamento_recomendado = leitor.lerString();
        break;
      case 13:
        msg.enfiadas.push(decodificarEscaladaLeitor(leitor.criarSubleitor()));
        break;
      case 14:
        msg.descricao = leitor.lerString();
        break;
      case 15:
        msg.conquistadores.push(leitor.lerString());
        break;
      case 16:
        msg.data_abertura = leitor.lerString();
        break;
      case 17:
        msg.data_manutencao = leitor.lerString();
        break;
      case 18:
        msg.url_video_beta = leitor.lerString();
        break;
      case 19:
        msg.chave_pix_manutencao = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarViaMultiplasEnfiadas(bytes: Uint8Array): ViaMultiplasEnfiadas {
  return decodificarViaMultiplasEnfiadasLeitor(new LeitorWire(bytes));
}

export function codificarViaMultiplasEnfiadasEscritor(
  msg: ViaMultiplasEnfiadas,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.dificuldade_media !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.dificuldade_media);
  }
  if (msg.dificuldade_maxima !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.dificuldade_maxima);
  }
  if (msg.dificuldade_artificial !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.dificuldade_artificial);
  }
  if (msg.dificuldade_artificial_em_livre !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.dificuldade_artificial_em_livre);
  }
  if (msg.exposicao !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.exposicao);
  }
  if (msg.duracao !== 0) {
    escritor.escreverTag(7, 0);
    escritor.escreverInt32(msg.duracao);
  }
  if (msg.numero_enfiadas !== 0) {
    escritor.escreverTag(8, 0);
    escritor.escreverInt32(msg.numero_enfiadas);
  }
  if (msg.comprimento_total !== 0) {
    escritor.escreverTag(9, 0);
    escritor.escreverInt32(msg.comprimento_total);
  }
  if (msg.comprimento_maior_enfiada !== 0) {
    escritor.escreverTag(10, 0);
    escritor.escreverInt32(msg.comprimento_maior_enfiada);
  }
  if (msg.tipo_via_multiplas_enfiadas !== 0) {
    escritor.escreverTag(11, 0);
    escritor.escreverInt32(msg.tipo_via_multiplas_enfiadas);
  }
  if (msg.equipamento_recomendado.length > 0) {
    escritor.escreverTag(12, 2);
    escritor.escreverString(msg.equipamento_recomendado);
  }
  for (const item of msg.enfiadas) {
    escritor.escreverSubmensagem(13, (sub) => codificarEscaladaEscritor(item, sub));
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(14, 2);
    escritor.escreverString(msg.descricao);
  }
  for (const item of msg.conquistadores) {
    escritor.escreverTag(15, 2);
    escritor.escreverString(item);
  }
  if (msg.data_abertura.length > 0) {
    escritor.escreverTag(16, 2);
    escritor.escreverString(msg.data_abertura);
  }
  if (msg.data_manutencao.length > 0) {
    escritor.escreverTag(17, 2);
    escritor.escreverString(msg.data_manutencao);
  }
  if (msg.url_video_beta.length > 0) {
    escritor.escreverTag(18, 2);
    escritor.escreverString(msg.url_video_beta);
  }
  if (msg.chave_pix_manutencao.length > 0) {
    escritor.escreverTag(19, 2);
    escritor.escreverString(msg.chave_pix_manutencao);
  }
  if (msg.quantidade_costuras_intermediarias !== 0) {
    escritor.escreverTag(22, 0);
    escritor.escreverInt32(msg.quantidade_costuras_intermediarias);
  }
  if (msg.quantidade_equipamentos_parada !== 0) {
    escritor.escreverTag(23, 0);
    escritor.escreverInt32(msg.quantidade_equipamentos_parada);
  }
  if (msg.destaque) {
    escritor.escreverTag(25, 0);
    escritor.escreverBool(msg.destaque);
  }
}

export function codificarViaMultiplasEnfiadas(msg: ViaMultiplasEnfiadas): Uint8Array {
  const escritor = new EscritorWire();
  codificarViaMultiplasEnfiadasEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Highline {
  nome: string;
  destaque: boolean;
  distancia: number;
  altura: number;
  exposicao: number;
  conquistadores: string[];
  data_abertura: string;
  data_manutencao: string;
  descricao_acesso: string;
  descricao_ancoragem: string;
  descricao: string;
  url_video_beta: string;
  chave_pix_manutencao: string;
}

export function decodificarHighlineLeitor(leitor: LeitorWire): Highline {
  const msg: Highline = {
    nome: "",
    destaque: false,
    distancia: 0,
    altura: 0,
    exposicao: 0,
    conquistadores: [],
    data_abertura: "",
    data_manutencao: "",
    descricao_acesso: "",
    descricao_ancoragem: "",
    descricao: "",
    url_video_beta: "",
    chave_pix_manutencao: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 15:
        msg.destaque = leitor.lerBool();
        break;
      case 2:
        msg.distancia = leitor.lerInt32();
        break;
      case 3:
        msg.altura = leitor.lerInt32();
        break;
      case 4:
        msg.exposicao = leitor.lerInt32();
        break;
      case 5:
        msg.conquistadores.push(leitor.lerString());
        break;
      case 6:
        msg.data_abertura = leitor.lerString();
        break;
      case 7:
        msg.data_manutencao = leitor.lerString();
        break;
      case 8:
        msg.descricao_acesso = leitor.lerString();
        break;
      case 9:
        msg.descricao_ancoragem = leitor.lerString();
        break;
      case 10:
        msg.descricao = leitor.lerString();
        break;
      case 11:
        msg.url_video_beta = leitor.lerString();
        break;
      case 12:
        msg.chave_pix_manutencao = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarHighline(bytes: Uint8Array): Highline {
  return decodificarHighlineLeitor(new LeitorWire(bytes));
}

export function codificarHighlineEscritor(
  msg: Highline,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.distancia !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.distancia);
  }
  if (msg.altura !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.altura);
  }
  if (msg.exposicao !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.exposicao);
  }
  for (const item of msg.conquistadores) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(item);
  }
  if (msg.data_abertura.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.data_abertura);
  }
  if (msg.data_manutencao.length > 0) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(msg.data_manutencao);
  }
  if (msg.descricao_acesso.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.descricao_acesso);
  }
  if (msg.descricao_ancoragem.length > 0) {
    escritor.escreverTag(9, 2);
    escritor.escreverString(msg.descricao_ancoragem);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(10, 2);
    escritor.escreverString(msg.descricao);
  }
  if (msg.url_video_beta.length > 0) {
    escritor.escreverTag(11, 2);
    escritor.escreverString(msg.url_video_beta);
  }
  if (msg.chave_pix_manutencao.length > 0) {
    escritor.escreverTag(12, 2);
    escritor.escreverString(msg.chave_pix_manutencao);
  }
  if (msg.destaque) {
    escritor.escreverTag(15, 0);
    escritor.escreverBool(msg.destaque);
  }
}

export function codificarHighline(msg: Highline): Uint8Array {
  const escritor = new EscritorWire();
  codificarHighlineEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Patrocinador {
  uid: string;
  nome: string;
  mensagem: string;
  url_logo: string;
  url_link: string;
}

export function decodificarPatrocinadorLeitor(leitor: LeitorWire): Patrocinador {
  const msg: Patrocinador = {
    uid: "",
    nome: "",
    mensagem: "",
    url_logo: "",
    url_link: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 5:
        msg.uid = leitor.lerString();
        break;
      case 1:
        msg.nome = leitor.lerString();
        break;
      case 2:
        msg.mensagem = leitor.lerString();
        break;
      case 3:
        msg.url_logo = leitor.lerString();
        break;
      case 4:
        msg.url_link = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPatrocinador(bytes: Uint8Array): Patrocinador {
  return decodificarPatrocinadorLeitor(new LeitorWire(bytes));
}

export function codificarPatrocinadorEscritor(
  msg: Patrocinador,
  escritor: EscritorWire,
): void {
  if (msg.nome.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.mensagem.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.mensagem);
  }
  if (msg.url_logo.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.url_logo);
  }
  if (msg.url_link.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.url_link);
  }
  if (msg.uid.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.uid);
  }
}

export function codificarPatrocinador(msg: Patrocinador): Uint8Array {
  const escritor = new EscritorWire();
  codificarPatrocinadorEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Coordenada {
  latitude: number;
  longitude: number;
}

export function decodificarCoordenadaLeitor(leitor: LeitorWire): Coordenada {
  const msg: Coordenada = {
    latitude: 0,
    longitude: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.latitude = leitor.lerSint32();
        break;
      case 2:
        msg.longitude = leitor.lerSint32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCoordenada(bytes: Uint8Array): Coordenada {
  return decodificarCoordenadaLeitor(new LeitorWire(bytes));
}

export function codificarCoordenadaEscritor(
  msg: Coordenada,
  escritor: EscritorWire,
): void {
  if (msg.latitude !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverSint32(msg.latitude);
  }
  if (msg.longitude !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverSint32(msg.longitude);
  }
}

export function codificarCoordenada(msg: Coordenada): Uint8Array {
  const escritor = new EscritorWire();
  codificarCoordenadaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface TipoParede {

}

export function decodificarTipoParedeLeitor(leitor: LeitorWire): TipoParede {
  const msg: TipoParede = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarTipoParede(bytes: Uint8Array): TipoParede {
  return decodificarTipoParedeLeitor(new LeitorWire(bytes));
}

export function codificarTipoParedeEscritor(
  msg: TipoParede,
  escritor: EscritorWire,
): void {
}

export function codificarTipoParede(msg: TipoParede): Uint8Array {
  const escritor = new EscritorWire();
  codificarTipoParedeEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface GrauVia {

}

export function decodificarGrauViaLeitor(leitor: LeitorWire): GrauVia {
  const msg: GrauVia = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarGrauVia(bytes: Uint8Array): GrauVia {
  return decodificarGrauViaLeitor(new LeitorWire(bytes));
}

export function codificarGrauViaEscritor(
  msg: GrauVia,
  escritor: EscritorWire,
): void {
}

export function codificarGrauVia(msg: GrauVia): Uint8Array {
  const escritor = new EscritorWire();
  codificarGrauViaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface GrauBoulder {

}

export function decodificarGrauBoulderLeitor(leitor: LeitorWire): GrauBoulder {
  const msg: GrauBoulder = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarGrauBoulder(bytes: Uint8Array): GrauBoulder {
  return decodificarGrauBoulderLeitor(new LeitorWire(bytes));
}

export function codificarGrauBoulderEscritor(
  msg: GrauBoulder,
  escritor: EscritorWire,
): void {
}

export function codificarGrauBoulder(msg: GrauBoulder): Uint8Array {
  const escritor = new EscritorWire();
  codificarGrauBoulderEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface GrauArtificial {

}

export function decodificarGrauArtificialLeitor(leitor: LeitorWire): GrauArtificial {
  const msg: GrauArtificial = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarGrauArtificial(bytes: Uint8Array): GrauArtificial {
  return decodificarGrauArtificialLeitor(new LeitorWire(bytes));
}

export function codificarGrauArtificialEscritor(
  msg: GrauArtificial,
  escritor: EscritorWire,
): void {
}

export function codificarGrauArtificial(msg: GrauArtificial): Uint8Array {
  const escritor = new EscritorWire();
  codificarGrauArtificialEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface GrauDuracao {

}

export function decodificarGrauDuracaoLeitor(leitor: LeitorWire): GrauDuracao {
  const msg: GrauDuracao = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarGrauDuracao(bytes: Uint8Array): GrauDuracao {
  return decodificarGrauDuracaoLeitor(new LeitorWire(bytes));
}

export function codificarGrauDuracaoEscritor(
  msg: GrauDuracao,
  escritor: EscritorWire,
): void {
}

export function codificarGrauDuracao(msg: GrauDuracao): Uint8Array {
  const escritor = new EscritorWire();
  codificarGrauDuracaoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface GrauExposicao {

}

export function decodificarGrauExposicaoLeitor(leitor: LeitorWire): GrauExposicao {
  const msg: GrauExposicao = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarGrauExposicao(bytes: Uint8Array): GrauExposicao {
  return decodificarGrauExposicaoLeitor(new LeitorWire(bytes));
}

export function codificarGrauExposicaoEscritor(
  msg: GrauExposicao,
  escritor: EscritorWire,
): void {
}

export function codificarGrauExposicao(msg: GrauExposicao): Uint8Array {
  const escritor = new EscritorWire();
  codificarGrauExposicaoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface OrigemTraducao {

}

export function decodificarOrigemTraducaoLeitor(leitor: LeitorWire): OrigemTraducao {
  const msg: OrigemTraducao = {};
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {

      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarOrigemTraducao(bytes: Uint8Array): OrigemTraducao {
  return decodificarOrigemTraducaoLeitor(new LeitorWire(bytes));
}

export function codificarOrigemTraducaoEscritor(
  msg: OrigemTraducao,
  escritor: EscritorWire,
): void {
}

export function codificarOrigemTraducao(msg: OrigemTraducao): Uint8Array {
  const escritor = new EscritorWire();
  codificarOrigemTraducaoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface CampoTraduzido {
  texto: string;
  origem: OrigemTraducao_Enum;
  desatualizada: boolean;
}

export function decodificarCampoTraduzidoLeitor(leitor: LeitorWire): CampoTraduzido {
  const msg: CampoTraduzido = {
    texto: "",
    origem: 0,
    desatualizada: false,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.texto = leitor.lerString();
        break;
      case 2:
        msg.origem = leitor.lerInt32();
        break;
      case 3:
        msg.desatualizada = leitor.lerBool();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCampoTraduzido(bytes: Uint8Array): CampoTraduzido {
  return decodificarCampoTraduzidoLeitor(new LeitorWire(bytes));
}

export function codificarCampoTraduzidoEscritor(
  msg: CampoTraduzido,
  escritor: EscritorWire,
): void {
  if (msg.texto.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.texto);
  }
  if (msg.origem !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.origem);
  }
  if (msg.desatualizada) {
    escritor.escreverTag(3, 0);
    escritor.escreverBool(msg.desatualizada);
  }
}

export function codificarCampoTraduzido(msg: CampoTraduzido): Uint8Array {
  const escritor = new EscritorWire();
  codificarCampoTraduzidoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface TraducaoEntidade {
  campos: Record<string, CampoTraduzido>;
}

export function decodificarTraducaoEntidadeLeitor(leitor: LeitorWire): TraducaoEntidade {
  const msg: TraducaoEntidade = {
    campos: {},
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1: {
        const sub = leitor.criarSubleitor();
        let chave = "";
        let valor: CampoTraduzido = decodificarCampoTraduzidoLeitor(new LeitorWire(new Uint8Array(0)));
        while (sub.possuiMaisBytes()) {
          const [subCampo, subWire] = sub.lerTag();
          if (subCampo === 1) {
            chave = sub.lerString();
          } else if (subCampo === 2) {
            valor = decodificarCampoTraduzidoLeitor(sub.criarSubleitor());
          } else {
            sub.pularCampo(subWire);
          }
        }
        Object.defineProperty(msg.campos, chave, {
          value: valor,
          enumerable: true,
          writable: true,
          configurable: true,
        });
        break;
      }
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarTraducaoEntidade(bytes: Uint8Array): TraducaoEntidade {
  return decodificarTraducaoEntidadeLeitor(new LeitorWire(bytes));
}

export function codificarTraducaoEntidadeEscritor(
  msg: TraducaoEntidade,
  escritor: EscritorWire,
): void {
  for (const chave of Object.keys(msg.campos).sort()) {
    const valor = msg.campos[chave];
    escritor.escreverSubmensagem(1, (sub) => {
      sub.escreverTag(1, 2);
      sub.escreverString(chave);
      sub.escreverSubmensagem(2, (subVal) => codificarCampoTraduzidoEscritor(valor, subVal));
    });
  }
}

export function codificarTraducaoEntidade(msg: TraducaoEntidade): Uint8Array {
  const escritor = new EscritorWire();
  codificarTraducaoEntidadeEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PacoteTraducaoCroqui {
  croqui_uid: string;
  idioma: string;
  idioma_original: string;
  entidades: Record<string, TraducaoEntidade>;
}

export function decodificarPacoteTraducaoCroquiLeitor(leitor: LeitorWire): PacoteTraducaoCroqui {
  const msg: PacoteTraducaoCroqui = {
    croqui_uid: "",
    idioma: "",
    idioma_original: "",
    entidades: {},
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.croqui_uid = leitor.lerString();
        break;
      case 2:
        msg.idioma = leitor.lerString();
        break;
      case 3:
        msg.idioma_original = leitor.lerString();
        break;
      case 4: {
        const sub = leitor.criarSubleitor();
        let chave = "";
        let valor: TraducaoEntidade = decodificarTraducaoEntidadeLeitor(new LeitorWire(new Uint8Array(0)));
        while (sub.possuiMaisBytes()) {
          const [subCampo, subWire] = sub.lerTag();
          if (subCampo === 1) {
            chave = sub.lerString();
          } else if (subCampo === 2) {
            valor = decodificarTraducaoEntidadeLeitor(sub.criarSubleitor());
          } else {
            sub.pularCampo(subWire);
          }
        }
        Object.defineProperty(msg.entidades, chave, {
          value: valor,
          enumerable: true,
          writable: true,
          configurable: true,
        });
        break;
      }
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPacoteTraducaoCroqui(bytes: Uint8Array): PacoteTraducaoCroqui {
  return decodificarPacoteTraducaoCroquiLeitor(new LeitorWire(bytes));
}

export function codificarPacoteTraducaoCroquiEscritor(
  msg: PacoteTraducaoCroqui,
  escritor: EscritorWire,
): void {
  if (msg.croqui_uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.croqui_uid);
  }
  if (msg.idioma.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.idioma);
  }
  if (msg.idioma_original.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.idioma_original);
  }
  for (const chave of Object.keys(msg.entidades).sort()) {
    const valor = msg.entidades[chave];
    escritor.escreverSubmensagem(4, (sub) => {
      sub.escreverTag(1, 2);
      sub.escreverString(chave);
      sub.escreverSubmensagem(2, (subVal) => codificarTraducaoEntidadeEscritor(valor, subVal));
    });
  }
}

export function codificarPacoteTraducaoCroqui(msg: PacoteTraducaoCroqui): Uint8Array {
  const escritor = new EscritorWire();
  codificarPacoteTraducaoCroquiEscritor(msg, escritor);
  return escritor.finalizar();
}
