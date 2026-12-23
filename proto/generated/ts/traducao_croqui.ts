// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



import { EscritorWire } from "./escritor_wire.ts";
import { LeitorWire } from "./leitor_wire.ts";

export const OrigemTraducaoPacote_Enum = {
  INDEFINIDO: 0,
  TOTALMENTE_HUMANA: 1,
  MISTA_IA_E_HUMANA: 2,
  TOTALMENTE_IA: 3,
} as const;
export type OrigemTraducaoPacote_Enum = number;

export interface OrigemTraducaoPacote {

}

export function decodificarOrigemTraducaoPacoteLeitor(leitor: LeitorWire): OrigemTraducaoPacote {
  const msg: OrigemTraducaoPacote = {};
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

export function decodificarOrigemTraducaoPacote(bytes: Uint8Array): OrigemTraducaoPacote {
  return decodificarOrigemTraducaoPacoteLeitor(new LeitorWire(bytes));
}

export function codificarOrigemTraducaoPacoteEscritor(
  msg: OrigemTraducaoPacote,
  escritor: EscritorWire,
): void {
}

export function codificarOrigemTraducaoPacote(msg: OrigemTraducaoPacote): Uint8Array {
  const escritor = new EscritorWire();
  codificarOrigemTraducaoPacoteEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PrecomputadosTraducaoCroqui {
  origem_geral: OrigemTraducaoPacote_Enum;
  contem_traducao_desatualizada: boolean;
  total_campos_traduzidos: number;
  total_campos_desatualizados: number;
}

export function decodificarPrecomputadosTraducaoCroquiLeitor(leitor: LeitorWire): PrecomputadosTraducaoCroqui {
  const msg: PrecomputadosTraducaoCroqui = {
    origem_geral: 0,
    contem_traducao_desatualizada: false,
    total_campos_traduzidos: 0,
    total_campos_desatualizados: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.origem_geral = leitor.lerInt32();
        break;
      case 2:
        msg.contem_traducao_desatualizada = leitor.lerBool();
        break;
      case 3:
        msg.total_campos_traduzidos = leitor.lerInt32();
        break;
      case 4:
        msg.total_campos_desatualizados = leitor.lerInt32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPrecomputadosTraducaoCroqui(bytes: Uint8Array): PrecomputadosTraducaoCroqui {
  return decodificarPrecomputadosTraducaoCroquiLeitor(new LeitorWire(bytes));
}

export function codificarPrecomputadosTraducaoCroquiEscritor(
  msg: PrecomputadosTraducaoCroqui,
  escritor: EscritorWire,
): void {
  if (msg.origem_geral !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.origem_geral);
  }
  if (msg.contem_traducao_desatualizada) {
    escritor.escreverTag(2, 0);
    escritor.escreverBool(msg.contem_traducao_desatualizada);
  }
  if (msg.total_campos_traduzidos !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.total_campos_traduzidos);
  }
  if (msg.total_campos_desatualizados !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.total_campos_desatualizados);
  }
}

export function codificarPrecomputadosTraducaoCroqui(msg: PrecomputadosTraducaoCroqui): Uint8Array {
  const escritor = new EscritorWire();
  codificarPrecomputadosTraducaoCroquiEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface TraducaoEntidade {
  campos: Record<string, string>;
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
        let valor: string = "";
        while (sub.possuiMaisBytes()) {
          const [subCampo, subWire] = sub.lerTag();
          if (subCampo === 1) {
            chave = sub.lerString();
          } else if (subCampo === 2) {
            valor = sub.lerString();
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
      sub.escreverTag(2, 2);
      sub.escreverString(valor);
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
  precomputados?: PrecomputadosTraducaoCroqui;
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
      case 4:
        msg.precomputados = decodificarPrecomputadosTraducaoCroquiLeitor(leitor.criarSubleitor());
        break;
      case 5: {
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
  if (msg.precomputados !== undefined) {
    const valor = msg.precomputados;
    escritor.escreverSubmensagem(4, (sub) => codificarPrecomputadosTraducaoCroquiEscritor(valor, sub));
  }
  for (const chave of Object.keys(msg.entidades).sort()) {
    const valor = msg.entidades[chave];
    escritor.escreverSubmensagem(5, (sub) => {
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
