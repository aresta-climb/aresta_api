// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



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
