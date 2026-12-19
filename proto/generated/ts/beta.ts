// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



import { EscritorWire } from "./escritor_wire.ts";
import { LeitorWire } from "./leitor_wire.ts";

export const FonteMidia_Enum = {
  INDEFINIDO: 0,
  YOUTUBE: 1,
  INSTAGRAM: 2,
  BLOG: 3,
  TIKTOK: 4,
  FACEBOOK: 5,
  TWITTER: 6,
  REDDIT: 7,
  OUTRO_UGC: 8,
} as const;
export type FonteMidia_Enum = number;

export interface FonteMidia {

}

export function decodificarFonteMidiaLeitor(leitor: LeitorWire): FonteMidia {
  const msg: FonteMidia = {};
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

export function decodificarFonteMidia(bytes: Uint8Array): FonteMidia {
  return decodificarFonteMidiaLeitor(new LeitorWire(bytes));
}

export function codificarFonteMidiaEscritor(
  msg: FonteMidia,
  escritor: EscritorWire,
): void {
}

export function codificarFonteMidia(msg: FonteMidia): Uint8Array {
  const escritor = new EscritorWire();
  codificarFonteMidiaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ResultadoLLMBeta {
  llm_confidence_score: number;
  llm_reasoning: string;
}

export function decodificarResultadoLLMBetaLeitor(leitor: LeitorWire): ResultadoLLMBeta {
  const msg: ResultadoLLMBeta = {
    llm_confidence_score: 0,
    llm_reasoning: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.llm_confidence_score = leitor.lerInt32();
        break;
      case 2:
        msg.llm_reasoning = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarResultadoLLMBeta(bytes: Uint8Array): ResultadoLLMBeta {
  return decodificarResultadoLLMBetaLeitor(new LeitorWire(bytes));
}

export function codificarResultadoLLMBetaEscritor(
  msg: ResultadoLLMBeta,
  escritor: EscritorWire,
): void {
  if (msg.llm_confidence_score !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.llm_confidence_score);
  }
  if (msg.llm_reasoning.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.llm_reasoning);
  }
}

export function codificarResultadoLLMBeta(msg: ResultadoLLMBeta): Uint8Array {
  const escritor = new EscritorWire();
  codificarResultadoLLMBetaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface MidiaBeta {
  url: string;
  titulo: string;
  fonte: FonteMidia_Enum;
}

export function decodificarMidiaBetaLeitor(leitor: LeitorWire): MidiaBeta {
  const msg: MidiaBeta = {
    url: "",
    titulo: "",
    fonte: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.url = leitor.lerString();
        break;
      case 2:
        msg.titulo = leitor.lerString();
        break;
      case 3:
        msg.fonte = leitor.lerInt32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMidiaBeta(bytes: Uint8Array): MidiaBeta {
  return decodificarMidiaBetaLeitor(new LeitorWire(bytes));
}

export function codificarMidiaBetaEscritor(
  msg: MidiaBeta,
  escritor: EscritorWire,
): void {
  if (msg.url.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.url);
  }
  if (msg.titulo.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.titulo);
  }
  if (msg.fonte !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.fonte);
  }
}

export function codificarMidiaBeta(msg: MidiaBeta): Uint8Array {
  const escritor = new EscritorWire();
  codificarMidiaBetaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface CandidatoMidiaBeta {
  midia?: MidiaBeta;
  resultado_llm?: ResultadoLLMBeta;
  match_multiplas_fontes: boolean;
  match_nome_no_snippet: boolean;
  snippets: string[];
}

export function decodificarCandidatoMidiaBetaLeitor(leitor: LeitorWire): CandidatoMidiaBeta {
  const msg: CandidatoMidiaBeta = {
    match_multiplas_fontes: false,
    match_nome_no_snippet: false,
    snippets: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.midia = decodificarMidiaBetaLeitor(leitor.criarSubleitor());
        break;
      case 2:
        msg.resultado_llm = decodificarResultadoLLMBetaLeitor(leitor.criarSubleitor());
        break;
      case 3:
        msg.match_multiplas_fontes = leitor.lerBool();
        break;
      case 4:
        msg.match_nome_no_snippet = leitor.lerBool();
        break;
      case 5:
        msg.snippets.push(leitor.lerString());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCandidatoMidiaBeta(bytes: Uint8Array): CandidatoMidiaBeta {
  return decodificarCandidatoMidiaBetaLeitor(new LeitorWire(bytes));
}

export function codificarCandidatoMidiaBetaEscritor(
  msg: CandidatoMidiaBeta,
  escritor: EscritorWire,
): void {
  if (msg.midia !== undefined) {
    const valor = msg.midia;
    escritor.escreverSubmensagem(1, (sub) => codificarMidiaBetaEscritor(valor, sub));
  }
  if (msg.resultado_llm !== undefined) {
    const valor = msg.resultado_llm;
    escritor.escreverSubmensagem(2, (sub) => codificarResultadoLLMBetaEscritor(valor, sub));
  }
  if (msg.match_multiplas_fontes) {
    escritor.escreverTag(3, 0);
    escritor.escreverBool(msg.match_multiplas_fontes);
  }
  if (msg.match_nome_no_snippet) {
    escritor.escreverTag(4, 0);
    escritor.escreverBool(msg.match_nome_no_snippet);
  }
  for (const item of msg.snippets) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(item);
  }
}

export function codificarCandidatoMidiaBeta(msg: CandidatoMidiaBeta): Uint8Array {
  const escritor = new EscritorWire();
  codificarCandidatoMidiaBetaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface CuradoriaBetasEscalada {
  escalada_uid: string;
  betas_nao_scorados: CandidatoMidiaBeta[];
  betas_nao_revisados: CandidatoMidiaBeta[];
  betas_rejeitados: MidiaBeta[];
}

export function decodificarCuradoriaBetasEscaladaLeitor(leitor: LeitorWire): CuradoriaBetasEscalada {
  const msg: CuradoriaBetasEscalada = {
    escalada_uid: "",
    betas_nao_scorados: [],
    betas_nao_revisados: [],
    betas_rejeitados: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.escalada_uid = leitor.lerString();
        break;
      case 2:
        msg.betas_nao_scorados.push(decodificarCandidatoMidiaBetaLeitor(leitor.criarSubleitor()));
        break;
      case 3:
        msg.betas_nao_revisados.push(decodificarCandidatoMidiaBetaLeitor(leitor.criarSubleitor()));
        break;
      case 4:
        msg.betas_rejeitados.push(decodificarMidiaBetaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCuradoriaBetasEscalada(bytes: Uint8Array): CuradoriaBetasEscalada {
  return decodificarCuradoriaBetasEscaladaLeitor(new LeitorWire(bytes));
}

export function codificarCuradoriaBetasEscaladaEscritor(
  msg: CuradoriaBetasEscalada,
  escritor: EscritorWire,
): void {
  if (msg.escalada_uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.escalada_uid);
  }
  for (const item of msg.betas_nao_scorados) {
    escritor.escreverSubmensagem(2, (sub) => codificarCandidatoMidiaBetaEscritor(item, sub));
  }
  for (const item of msg.betas_nao_revisados) {
    escritor.escreverSubmensagem(3, (sub) => codificarCandidatoMidiaBetaEscritor(item, sub));
  }
  for (const item of msg.betas_rejeitados) {
    escritor.escreverSubmensagem(4, (sub) => codificarMidiaBetaEscritor(item, sub));
  }
}

export function codificarCuradoriaBetasEscalada(msg: CuradoriaBetasEscalada): Uint8Array {
  const escritor = new EscritorWire();
  codificarCuradoriaBetasEscaladaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ColecaoCuradoriaBetas {
  escaladas: CuradoriaBetasEscalada[];
}

export function decodificarColecaoCuradoriaBetasLeitor(leitor: LeitorWire): ColecaoCuradoriaBetas {
  const msg: ColecaoCuradoriaBetas = {
    escaladas: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.escaladas.push(decodificarCuradoriaBetasEscaladaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarColecaoCuradoriaBetas(bytes: Uint8Array): ColecaoCuradoriaBetas {
  return decodificarColecaoCuradoriaBetasLeitor(new LeitorWire(bytes));
}

export function codificarColecaoCuradoriaBetasEscritor(
  msg: ColecaoCuradoriaBetas,
  escritor: EscritorWire,
): void {
  for (const item of msg.escaladas) {
    escritor.escreverSubmensagem(1, (sub) => codificarCuradoriaBetasEscaladaEscritor(item, sub));
  }
}

export function codificarColecaoCuradoriaBetas(msg: ColecaoCuradoriaBetas): Uint8Array {
  const escritor = new EscritorWire();
  codificarColecaoCuradoriaBetasEscritor(msg, escritor);
  return escritor.finalizar();
}
