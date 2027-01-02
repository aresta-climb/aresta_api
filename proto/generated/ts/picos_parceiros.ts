// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



import { EscritorWire } from "./escritor_wire.ts";
import { LeitorWire } from "./leitor_wire.ts";

export interface PicoParceiro {
  uid: string;
  nome: string;
  cidade: string;
  estado: string;
  pais_iso2: string;
  latitude: number;
  longitude: number;
  altitude_m: number;
  origem: string;
}

export function decodificarPicoParceiroLeitor(leitor: LeitorWire): PicoParceiro {
  const msg: PicoParceiro = {
    uid: "",
    nome: "",
    cidade: "",
    estado: "",
    pais_iso2: "",
    latitude: 0,
    longitude: 0,
    altitude_m: 0,
    origem: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.uid = leitor.lerString();
        break;
      case 2:
        msg.nome = leitor.lerString();
        break;
      case 3:
        msg.cidade = leitor.lerString();
        break;
      case 4:
        msg.estado = leitor.lerString();
        break;
      case 5:
        msg.pais_iso2 = leitor.lerString();
        break;
      case 6:
        msg.latitude = leitor.lerDouble();
        break;
      case 7:
        msg.longitude = leitor.lerDouble();
        break;
      case 8:
        msg.altitude_m = leitor.lerFloat();
        break;
      case 9:
        msg.origem = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPicoParceiro(bytes: Uint8Array): PicoParceiro {
  return decodificarPicoParceiroLeitor(new LeitorWire(bytes));
}

export function codificarPicoParceiroEscritor(
  msg: PicoParceiro,
  escritor: EscritorWire,
): void {
  if (msg.uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.uid);
  }
  if (msg.nome.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.nome);
  }
  if (msg.cidade.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.cidade);
  }
  if (msg.estado.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.estado);
  }
  if (msg.pais_iso2.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.pais_iso2);
  }
  if (!Object.is(msg.latitude, 0)) {
    escritor.escreverTag(6, 1);
    escritor.escreverDouble(msg.latitude);
  }
  if (!Object.is(msg.longitude, 0)) {
    escritor.escreverTag(7, 1);
    escritor.escreverDouble(msg.longitude);
  }
  if (!Object.is(msg.altitude_m, 0)) {
    escritor.escreverTag(8, 5);
    escritor.escreverFloat(msg.altitude_m);
  }
  if (msg.origem.length > 0) {
    escritor.escreverTag(9, 2);
    escritor.escreverString(msg.origem);
  }
}

export function codificarPicoParceiro(msg: PicoParceiro): Uint8Array {
  const escritor = new EscritorWire();
  codificarPicoParceiroEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface CatalogoPicosParceiros {
  gerado_em: string;
  picos: PicoParceiro[];
}

export function decodificarCatalogoPicosParceirosLeitor(leitor: LeitorWire): CatalogoPicosParceiros {
  const msg: CatalogoPicosParceiros = {
    gerado_em: "",
    picos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.gerado_em = leitor.lerString();
        break;
      case 2:
        msg.picos.push(decodificarPicoParceiroLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCatalogoPicosParceiros(bytes: Uint8Array): CatalogoPicosParceiros {
  return decodificarCatalogoPicosParceirosLeitor(new LeitorWire(bytes));
}

export function codificarCatalogoPicosParceirosEscritor(
  msg: CatalogoPicosParceiros,
  escritor: EscritorWire,
): void {
  if (msg.gerado_em.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.gerado_em);
  }
  for (const item of msg.picos) {
    escritor.escreverSubmensagem(2, (sub) => codificarPicoParceiroEscritor(item, sub));
  }
}

export function codificarCatalogoPicosParceiros(msg: CatalogoPicosParceiros): Uint8Array {
  const escritor = new EscritorWire();
  codificarCatalogoPicosParceirosEscritor(msg, escritor);
  return escritor.finalizar();
}
