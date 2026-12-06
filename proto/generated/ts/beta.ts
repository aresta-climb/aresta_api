// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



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
