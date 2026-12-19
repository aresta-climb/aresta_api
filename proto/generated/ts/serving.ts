// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



import { EscritorWire } from "./escritor_wire.ts";
import { LeitorWire } from "./leitor_wire.ts";

export interface ArquivosServing_ArquivoServido {
  caminho_relativo: string;
  checksum_sha256: string;
}

export function decodificarArquivosServing_ArquivoServidoLeitor(leitor: LeitorWire): ArquivosServing_ArquivoServido {
  const msg: ArquivosServing_ArquivoServido = {
    caminho_relativo: "",
    checksum_sha256: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.caminho_relativo = leitor.lerString();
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

export function decodificarArquivosServing_ArquivoServido(bytes: Uint8Array): ArquivosServing_ArquivoServido {
  return decodificarArquivosServing_ArquivoServidoLeitor(new LeitorWire(bytes));
}

export function codificarArquivosServing_ArquivoServidoEscritor(
  msg: ArquivosServing_ArquivoServido,
  escritor: EscritorWire,
): void {
  if (msg.caminho_relativo.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.caminho_relativo);
  }
  if (msg.checksum_sha256.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.checksum_sha256);
  }
}

export function codificarArquivosServing_ArquivoServido(msg: ArquivosServing_ArquivoServido): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivosServing_ArquivoServidoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArquivosServing {
  arquivos: ArquivosServing_ArquivoServido[];
}

export function decodificarArquivosServingLeitor(leitor: LeitorWire): ArquivosServing {
  const msg: ArquivosServing = {
    arquivos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.arquivos.push(decodificarArquivosServing_ArquivoServidoLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArquivosServing(bytes: Uint8Array): ArquivosServing {
  return decodificarArquivosServingLeitor(new LeitorWire(bytes));
}

export function codificarArquivosServingEscritor(
  msg: ArquivosServing,
  escritor: EscritorWire,
): void {
  for (const item of msg.arquivos) {
    escritor.escreverSubmensagem(1, (sub) => codificarArquivosServing_ArquivoServidoEscritor(item, sub));
  }
}

export function codificarArquivosServing(msg: ArquivosServing): Uint8Array {
  const escritor = new EscritorWire();
  codificarArquivosServingEscritor(msg, escritor);
  return escritor.finalizar();
}
