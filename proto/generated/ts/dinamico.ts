// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



import { EscritorWire } from "./escritor_wire.ts";
import { LeitorWire } from "./leitor_wire.ts";

export const FonteDeslocamentoChuva_Enum = {
  INDEFINIDO: 0,
  RADAR: 1,
  INDISPONIVEL: 2,
} as const;
export type FonteDeslocamentoChuva_Enum = number;

export const StatusMedicaoChuvaDinamico_Enum = {
  INDEFINIDO: 0,
  MEDIDO: 1,
  SEM_MEDICAO: 2,
  SEM_PLUVIOMETRO: 3,
} as const;
export type StatusMedicaoChuvaDinamico_Enum = number;

export const StatusSaudeFonteDinamica_Enum = {
  INDEFINIDO: 0,
  OK: 1,
  PARCIAL: 2,
  DEGRADADA: 3,
  INDISPONIVEL: 4,
} as const;
export type StatusSaudeFonteDinamica_Enum = number;

export const NivelAlertaInmet_Enum = {
  INDEFINIDO: 0,
  NENHUM: 1,
  PERIGO_POTENCIAL: 2,
  PERIGO: 3,
  GRANDE_PERIGO: 4,
} as const;
export type NivelAlertaInmet_Enum = number;

export const SeloProvenienciaChuvaPassada_Enum = {
  INDEFINIDO: 0,
  HIBRIDO_CEMADEN: 1,
  SATELITE_COMPLETO: 2,
  SATELITE_MERGE_PARDIG: 3,
  SATELITE_MERGE_RECENTE: 4,
  INDISPONIVEL: 5,
} as const;
export type SeloProvenienciaChuvaPassada_Enum = number;

export const TipoArtefatoDinamico_Enum = {
  INDEFINIDO: 0,
  COMUNIDADE: 2,
} as const;
export type TipoArtefatoDinamico_Enum = number;

export const TipoAscensaoComunidade_Enum = {
  INDEFINIDO: 0,
  A_VISTA: 1,
  FLASH: 2,
  TRABALHADO: 3,
  TENTATIVA: 4,
} as const;
export type TipoAscensaoComunidade_Enum = number;

export const CategoriaAlertaComunidade_Enum = {
  INDEFINIDO: 0,
  FAUNA: 1,
  ROCHA_AGARRA_INSTAVEL: 2,
  PROTECAO_PRECARIA: 3,
  EXPOSICAO_E4_MAIS: 4,
} as const;
export type CategoriaAlertaComunidade_Enum = number;

export interface FonteDeslocamentoChuva {

}

export function decodificarFonteDeslocamentoChuvaLeitor(leitor: LeitorWire): FonteDeslocamentoChuva {
  const msg: FonteDeslocamentoChuva = {};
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

export function decodificarFonteDeslocamentoChuva(bytes: Uint8Array): FonteDeslocamentoChuva {
  return decodificarFonteDeslocamentoChuvaLeitor(new LeitorWire(bytes));
}

export function codificarFonteDeslocamentoChuvaEscritor(
  msg: FonteDeslocamentoChuva,
  escritor: EscritorWire,
): void {
}

export function codificarFonteDeslocamentoChuva(msg: FonteDeslocamentoChuva): Uint8Array {
  const escritor = new EscritorWire();
  codificarFonteDeslocamentoChuvaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface StatusMedicaoChuvaDinamico {

}

export function decodificarStatusMedicaoChuvaDinamicoLeitor(leitor: LeitorWire): StatusMedicaoChuvaDinamico {
  const msg: StatusMedicaoChuvaDinamico = {};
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

export function decodificarStatusMedicaoChuvaDinamico(bytes: Uint8Array): StatusMedicaoChuvaDinamico {
  return decodificarStatusMedicaoChuvaDinamicoLeitor(new LeitorWire(bytes));
}

export function codificarStatusMedicaoChuvaDinamicoEscritor(
  msg: StatusMedicaoChuvaDinamico,
  escritor: EscritorWire,
): void {
}

export function codificarStatusMedicaoChuvaDinamico(msg: StatusMedicaoChuvaDinamico): Uint8Array {
  const escritor = new EscritorWire();
  codificarStatusMedicaoChuvaDinamicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface StatusSaudeFonteDinamica {

}

export function decodificarStatusSaudeFonteDinamicaLeitor(leitor: LeitorWire): StatusSaudeFonteDinamica {
  const msg: StatusSaudeFonteDinamica = {};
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

export function decodificarStatusSaudeFonteDinamica(bytes: Uint8Array): StatusSaudeFonteDinamica {
  return decodificarStatusSaudeFonteDinamicaLeitor(new LeitorWire(bytes));
}

export function codificarStatusSaudeFonteDinamicaEscritor(
  msg: StatusSaudeFonteDinamica,
  escritor: EscritorWire,
): void {
}

export function codificarStatusSaudeFonteDinamica(msg: StatusSaudeFonteDinamica): Uint8Array {
  const escritor = new EscritorWire();
  codificarStatusSaudeFonteDinamicaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface NivelAlertaInmet {

}

export function decodificarNivelAlertaInmetLeitor(leitor: LeitorWire): NivelAlertaInmet {
  const msg: NivelAlertaInmet = {};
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

export function decodificarNivelAlertaInmet(bytes: Uint8Array): NivelAlertaInmet {
  return decodificarNivelAlertaInmetLeitor(new LeitorWire(bytes));
}

export function codificarNivelAlertaInmetEscritor(
  msg: NivelAlertaInmet,
  escritor: EscritorWire,
): void {
}

export function codificarNivelAlertaInmet(msg: NivelAlertaInmet): Uint8Array {
  const escritor = new EscritorWire();
  codificarNivelAlertaInmetEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface AnelGeoDinamico {
  lon_lat_graus: number[];
}

export function decodificarAnelGeoDinamicoLeitor(leitor: LeitorWire): AnelGeoDinamico {
  const msg: AnelGeoDinamico = {
    lon_lat_graus: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.lon_lat_graus.push(sub.lerFloat());
        } else {
          msg.lon_lat_graus.push(leitor.lerFloat());
        }
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarAnelGeoDinamico(bytes: Uint8Array): AnelGeoDinamico {
  return decodificarAnelGeoDinamicoLeitor(new LeitorWire(bytes));
}

export function codificarAnelGeoDinamicoEscritor(
  msg: AnelGeoDinamico,
  escritor: EscritorWire,
): void {
  if (msg.lon_lat_graus.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.lon_lat_graus) sub.escreverFloat(item);
    escritor.escreverTag(1, 2);
    escritor.escreverBytes(sub.finalizar());
  }
}

export function codificarAnelGeoDinamico(msg: AnelGeoDinamico): Uint8Array {
  const escritor = new EscritorWire();
  codificarAnelGeoDinamicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface RastroPassadoDinamico {
  horas_atras: number;
  contorno_lon_lat_graus: number[];
}

export function decodificarRastroPassadoDinamicoLeitor(leitor: LeitorWire): RastroPassadoDinamico {
  const msg: RastroPassadoDinamico = {
    horas_atras: 0,
    contorno_lon_lat_graus: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.horas_atras = leitor.lerInt32();
        break;
      case 2:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.contorno_lon_lat_graus.push(sub.lerFloat());
        } else {
          msg.contorno_lon_lat_graus.push(leitor.lerFloat());
        }
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarRastroPassadoDinamico(bytes: Uint8Array): RastroPassadoDinamico {
  return decodificarRastroPassadoDinamicoLeitor(new LeitorWire(bytes));
}

export function codificarRastroPassadoDinamicoEscritor(
  msg: RastroPassadoDinamico,
  escritor: EscritorWire,
): void {
  if (msg.horas_atras !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.horas_atras);
  }
  if (msg.contorno_lon_lat_graus.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.contorno_lon_lat_graus) sub.escreverFloat(item);
    escritor.escreverTag(2, 2);
    escritor.escreverBytes(sub.finalizar());
  }
}

export function codificarRastroPassadoDinamico(msg: RastroPassadoDinamico): Uint8Array {
  const escritor = new EscritorWire();
  codificarRastroPassadoDinamicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BolhaChuvaDinamica {
  id: string;
  lat: number;
  lon: number;
  intensidade_mm_h: number;
  deslocamento_rumo_graus: number;
  deslocamento_kmh: number;
  fonte_deslocamento: FonteDeslocamentoChuva_Enum;
  contorno_externo_lon_lat_graus: number[];
  nucleos_intensos: AnelGeoDinamico[];
  rastros_passados: RastroPassadoDinamico[];
}

export function decodificarBolhaChuvaDinamicaLeitor(leitor: LeitorWire): BolhaChuvaDinamica {
  const msg: BolhaChuvaDinamica = {
    id: "",
    lat: 0,
    lon: 0,
    intensidade_mm_h: 0,
    deslocamento_rumo_graus: 0,
    deslocamento_kmh: 0,
    fonte_deslocamento: 0,
    contorno_externo_lon_lat_graus: [],
    nucleos_intensos: [],
    rastros_passados: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.id = leitor.lerString();
        break;
      case 2:
        msg.lat = leitor.lerFloat();
        break;
      case 3:
        msg.lon = leitor.lerFloat();
        break;
      case 4:
        msg.intensidade_mm_h = leitor.lerFloat();
        break;
      case 5:
        msg.deslocamento_rumo_graus = leitor.lerFloat();
        break;
      case 6:
        msg.deslocamento_kmh = leitor.lerFloat();
        break;
      case 7:
        msg.fonte_deslocamento = leitor.lerInt32();
        break;
      case 8:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.contorno_externo_lon_lat_graus.push(sub.lerFloat());
        } else {
          msg.contorno_externo_lon_lat_graus.push(leitor.lerFloat());
        }
        break;
      case 9:
        msg.nucleos_intensos.push(decodificarAnelGeoDinamicoLeitor(leitor.criarSubleitor()));
        break;
      case 10:
        msg.rastros_passados.push(decodificarRastroPassadoDinamicoLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBolhaChuvaDinamica(bytes: Uint8Array): BolhaChuvaDinamica {
  return decodificarBolhaChuvaDinamicaLeitor(new LeitorWire(bytes));
}

export function codificarBolhaChuvaDinamicaEscritor(
  msg: BolhaChuvaDinamica,
  escritor: EscritorWire,
): void {
  if (msg.id.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.id);
  }
  if (!Object.is(msg.lat, 0)) {
    escritor.escreverTag(2, 5);
    escritor.escreverFloat(msg.lat);
  }
  if (!Object.is(msg.lon, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.lon);
  }
  if (!Object.is(msg.intensidade_mm_h, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.intensidade_mm_h);
  }
  if (!Object.is(msg.deslocamento_rumo_graus, 0)) {
    escritor.escreverTag(5, 5);
    escritor.escreverFloat(msg.deslocamento_rumo_graus);
  }
  if (!Object.is(msg.deslocamento_kmh, 0)) {
    escritor.escreverTag(6, 5);
    escritor.escreverFloat(msg.deslocamento_kmh);
  }
  if (msg.fonte_deslocamento !== 0) {
    escritor.escreverTag(7, 0);
    escritor.escreverInt32(msg.fonte_deslocamento);
  }
  if (msg.contorno_externo_lon_lat_graus.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.contorno_externo_lon_lat_graus) sub.escreverFloat(item);
    escritor.escreverTag(8, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  for (const item of msg.nucleos_intensos) {
    escritor.escreverSubmensagem(9, (sub) => codificarAnelGeoDinamicoEscritor(item, sub));
  }
  for (const item of msg.rastros_passados) {
    escritor.escreverSubmensagem(10, (sub) => codificarRastroPassadoDinamicoEscritor(item, sub));
  }
}

export function codificarBolhaChuvaDinamica(msg: BolhaChuvaDinamica): Uint8Array {
  const escritor = new EscritorWire();
  codificarBolhaChuvaDinamicaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BolhaIncendioDinamica {
  id: string;
  lat: number;
  lon: number;
  potencia_frp_mw: number;
  total_focos: number;
  fonte_satelite: string;
  contorno_externo_lon_lat_graus: number[];
  nucleos_intensos: AnelGeoDinamico[];
}

export function decodificarBolhaIncendioDinamicaLeitor(leitor: LeitorWire): BolhaIncendioDinamica {
  const msg: BolhaIncendioDinamica = {
    id: "",
    lat: 0,
    lon: 0,
    potencia_frp_mw: 0,
    total_focos: 0,
    fonte_satelite: "",
    contorno_externo_lon_lat_graus: [],
    nucleos_intensos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.id = leitor.lerString();
        break;
      case 2:
        msg.lat = leitor.lerFloat();
        break;
      case 3:
        msg.lon = leitor.lerFloat();
        break;
      case 4:
        msg.potencia_frp_mw = leitor.lerFloat();
        break;
      case 5:
        msg.total_focos = leitor.lerInt32();
        break;
      case 6:
        msg.fonte_satelite = leitor.lerString();
        break;
      case 7:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.contorno_externo_lon_lat_graus.push(sub.lerFloat());
        } else {
          msg.contorno_externo_lon_lat_graus.push(leitor.lerFloat());
        }
        break;
      case 8:
        msg.nucleos_intensos.push(decodificarAnelGeoDinamicoLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBolhaIncendioDinamica(bytes: Uint8Array): BolhaIncendioDinamica {
  return decodificarBolhaIncendioDinamicaLeitor(new LeitorWire(bytes));
}

export function codificarBolhaIncendioDinamicaEscritor(
  msg: BolhaIncendioDinamica,
  escritor: EscritorWire,
): void {
  if (msg.id.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.id);
  }
  if (!Object.is(msg.lat, 0)) {
    escritor.escreverTag(2, 5);
    escritor.escreverFloat(msg.lat);
  }
  if (!Object.is(msg.lon, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.lon);
  }
  if (!Object.is(msg.potencia_frp_mw, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.potencia_frp_mw);
  }
  if (msg.total_focos !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.total_focos);
  }
  if (msg.fonte_satelite.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.fonte_satelite);
  }
  if (msg.contorno_externo_lon_lat_graus.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.contorno_externo_lon_lat_graus) sub.escreverFloat(item);
    escritor.escreverTag(7, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  for (const item of msg.nucleos_intensos) {
    escritor.escreverSubmensagem(8, (sub) => codificarAnelGeoDinamicoEscritor(item, sub));
  }
}

export function codificarBolhaIncendioDinamica(msg: BolhaIncendioDinamica): Uint8Array {
  const escritor = new EscritorWire();
  codificarBolhaIncendioDinamicaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface Chuva24hPicoDinamico {
  pico_id: string;
  status: StatusMedicaoChuvaDinamico_Enum;
  mm: number;
  estacao_nome: string;
  distancia_km: number;
  leitura_em: string;
}

export function decodificarChuva24hPicoDinamicoLeitor(leitor: LeitorWire): Chuva24hPicoDinamico {
  const msg: Chuva24hPicoDinamico = {
    pico_id: "",
    status: 0,
    mm: 0,
    estacao_nome: "",
    distancia_km: 0,
    leitura_em: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.pico_id = leitor.lerString();
        break;
      case 2:
        msg.status = leitor.lerInt32();
        break;
      case 3:
        msg.mm = leitor.lerFloat();
        break;
      case 4:
        msg.estacao_nome = leitor.lerString();
        break;
      case 5:
        msg.distancia_km = leitor.lerFloat();
        break;
      case 6:
        msg.leitura_em = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarChuva24hPicoDinamico(bytes: Uint8Array): Chuva24hPicoDinamico {
  return decodificarChuva24hPicoDinamicoLeitor(new LeitorWire(bytes));
}

export function codificarChuva24hPicoDinamicoEscritor(
  msg: Chuva24hPicoDinamico,
  escritor: EscritorWire,
): void {
  if (msg.pico_id.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.pico_id);
  }
  if (msg.status !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.status);
  }
  if (!Object.is(msg.mm, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.mm);
  }
  if (msg.estacao_nome.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.estacao_nome);
  }
  if (!Object.is(msg.distancia_km, 0)) {
    escritor.escreverTag(5, 5);
    escritor.escreverFloat(msg.distancia_km);
  }
  if (msg.leitura_em.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.leitura_em);
  }
}

export function codificarChuva24hPicoDinamico(msg: Chuva24hPicoDinamico): Uint8Array {
  const escritor = new EscritorWire();
  codificarChuva24hPicoDinamicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface SaudeFonteDinamica {
  fonte_id: string;
  status: StatusSaudeFonteDinamica_Enum;
  verificado_em: string;
  ultima_coleta_valida_em: string;
  detalhe: string;
}

export function decodificarSaudeFonteDinamicaLeitor(leitor: LeitorWire): SaudeFonteDinamica {
  const msg: SaudeFonteDinamica = {
    fonte_id: "",
    status: 0,
    verificado_em: "",
    ultima_coleta_valida_em: "",
    detalhe: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.fonte_id = leitor.lerString();
        break;
      case 2:
        msg.status = leitor.lerInt32();
        break;
      case 3:
        msg.verificado_em = leitor.lerString();
        break;
      case 4:
        msg.ultima_coleta_valida_em = leitor.lerString();
        break;
      case 5:
        msg.detalhe = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarSaudeFonteDinamica(bytes: Uint8Array): SaudeFonteDinamica {
  return decodificarSaudeFonteDinamicaLeitor(new LeitorWire(bytes));
}

export function codificarSaudeFonteDinamicaEscritor(
  msg: SaudeFonteDinamica,
  escritor: EscritorWire,
): void {
  if (msg.fonte_id.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.fonte_id);
  }
  if (msg.status !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.status);
  }
  if (msg.verificado_em.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.verificado_em);
  }
  if (msg.ultima_coleta_valida_em.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.ultima_coleta_valida_em);
  }
  if (msg.detalhe.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.detalhe);
  }
}

export function codificarSaudeFonteDinamica(msg: SaudeFonteDinamica): Uint8Array {
  const escritor = new EscritorWire();
  codificarSaudeFonteDinamicaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface SeloProvenienciaChuvaPassada {

}

export function decodificarSeloProvenienciaChuvaPassadaLeitor(leitor: LeitorWire): SeloProvenienciaChuvaPassada {
  const msg: SeloProvenienciaChuvaPassada = {};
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

export function decodificarSeloProvenienciaChuvaPassada(bytes: Uint8Array): SeloProvenienciaChuvaPassada {
  return decodificarSeloProvenienciaChuvaPassadaLeitor(new LeitorWire(bytes));
}

export function codificarSeloProvenienciaChuvaPassadaEscritor(
  msg: SeloProvenienciaChuvaPassada,
  escritor: EscritorWire,
): void {
}

export function codificarSeloProvenienciaChuvaPassada(msg: SeloProvenienciaChuvaPassada): Uint8Array {
  const escritor = new EscritorWire();
  codificarSeloProvenienciaChuvaPassadaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface TipoArtefatoDinamico {

}

export function decodificarTipoArtefatoDinamicoLeitor(leitor: LeitorWire): TipoArtefatoDinamico {
  const msg: TipoArtefatoDinamico = {};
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

export function decodificarTipoArtefatoDinamico(bytes: Uint8Array): TipoArtefatoDinamico {
  return decodificarTipoArtefatoDinamicoLeitor(new LeitorWire(bytes));
}

export function codificarTipoArtefatoDinamicoEscritor(
  msg: TipoArtefatoDinamico,
  escritor: EscritorWire,
): void {
}

export function codificarTipoArtefatoDinamico(msg: TipoArtefatoDinamico): Uint8Array {
  const escritor = new EscritorWire();
  codificarTipoArtefatoDinamicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface TipoAscensaoComunidade {

}

export function decodificarTipoAscensaoComunidadeLeitor(leitor: LeitorWire): TipoAscensaoComunidade {
  const msg: TipoAscensaoComunidade = {};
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

export function decodificarTipoAscensaoComunidade(bytes: Uint8Array): TipoAscensaoComunidade {
  return decodificarTipoAscensaoComunidadeLeitor(new LeitorWire(bytes));
}

export function codificarTipoAscensaoComunidadeEscritor(
  msg: TipoAscensaoComunidade,
  escritor: EscritorWire,
): void {
}

export function codificarTipoAscensaoComunidade(msg: TipoAscensaoComunidade): Uint8Array {
  const escritor = new EscritorWire();
  codificarTipoAscensaoComunidadeEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface CategoriaAlertaComunidade {

}

export function decodificarCategoriaAlertaComunidadeLeitor(leitor: LeitorWire): CategoriaAlertaComunidade {
  const msg: CategoriaAlertaComunidade = {};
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

export function decodificarCategoriaAlertaComunidade(bytes: Uint8Array): CategoriaAlertaComunidade {
  return decodificarCategoriaAlertaComunidadeLeitor(new LeitorWire(bytes));
}

export function codificarCategoriaAlertaComunidadeEscritor(
  msg: CategoriaAlertaComunidade,
  escritor: EscritorWire,
): void {
}

export function codificarCategoriaAlertaComunidade(msg: CategoriaAlertaComunidade): Uint8Array {
  const escritor = new EscritorWire();
  codificarCategoriaAlertaComunidadeEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ArtefatoDinamicoPico {
  tipo: TipoArtefatoDinamico_Enum;
  caminho_relativo: string;
  checksum_sha256: string;
}

export function decodificarArtefatoDinamicoPicoLeitor(leitor: LeitorWire): ArtefatoDinamicoPico {
  const msg: ArtefatoDinamicoPico = {
    tipo: 0,
    caminho_relativo: "",
    checksum_sha256: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.tipo = leitor.lerInt32();
        break;
      case 2:
        msg.caminho_relativo = leitor.lerString();
        break;
      case 3:
        msg.checksum_sha256 = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarArtefatoDinamicoPico(bytes: Uint8Array): ArtefatoDinamicoPico {
  return decodificarArtefatoDinamicoPicoLeitor(new LeitorWire(bytes));
}

export function codificarArtefatoDinamicoPicoEscritor(
  msg: ArtefatoDinamicoPico,
  escritor: EscritorWire,
): void {
  if (msg.tipo !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt32(msg.tipo);
  }
  if (msg.caminho_relativo.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.caminho_relativo);
  }
  if (msg.checksum_sha256.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.checksum_sha256);
  }
}

export function codificarArtefatoDinamicoPico(msg: ArtefatoDinamicoPico): Uint8Array {
  const escritor = new EscritorWire();
  codificarArtefatoDinamicoPicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface AlertaOficialInmet {
  id_aviso: string;
  nivel: NivelAlertaInmet_Enum;
  evento: string;
  inicio_utc: string;
  fim_utc: string;
  descricao: string;
  riscos: string[];
}

export function decodificarAlertaOficialInmetLeitor(leitor: LeitorWire): AlertaOficialInmet {
  const msg: AlertaOficialInmet = {
    id_aviso: "",
    nivel: 0,
    evento: "",
    inicio_utc: "",
    fim_utc: "",
    descricao: "",
    riscos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.id_aviso = leitor.lerString();
        break;
      case 2:
        msg.nivel = leitor.lerInt32();
        break;
      case 3:
        msg.evento = leitor.lerString();
        break;
      case 4:
        msg.inicio_utc = leitor.lerString();
        break;
      case 5:
        msg.fim_utc = leitor.lerString();
        break;
      case 6:
        msg.descricao = leitor.lerString();
        break;
      case 7:
        msg.riscos.push(leitor.lerString());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarAlertaOficialInmet(bytes: Uint8Array): AlertaOficialInmet {
  return decodificarAlertaOficialInmetLeitor(new LeitorWire(bytes));
}

export function codificarAlertaOficialInmetEscritor(
  msg: AlertaOficialInmet,
  escritor: EscritorWire,
): void {
  if (msg.id_aviso.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.id_aviso);
  }
  if (msg.nivel !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.nivel);
  }
  if (msg.evento.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.evento);
  }
  if (msg.inicio_utc.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.inicio_utc);
  }
  if (msg.fim_utc.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.fim_utc);
  }
  if (msg.descricao.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.descricao);
  }
  for (const item of msg.riscos) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(item);
  }
}

export function codificarAlertaOficialInmet(msg: AlertaOficialInmet): Uint8Array {
  const escritor = new EscritorWire();
  codificarAlertaOficialInmetEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ResumoDinamicoPico {
  pico_id: string;
  atualizado_em: string;
  alerta_inmet_maximo: NivelAlertaInmet_Enum;
  arquivos: ArtefatoDinamicoPico[];
  alertas_inmet: AlertaOficialInmet[];
}

export function decodificarResumoDinamicoPicoLeitor(leitor: LeitorWire): ResumoDinamicoPico {
  const msg: ResumoDinamicoPico = {
    pico_id: "",
    atualizado_em: "",
    alerta_inmet_maximo: 0,
    arquivos: [],
    alertas_inmet: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.pico_id = leitor.lerString();
        break;
      case 3:
        msg.atualizado_em = leitor.lerString();
        break;
      case 4:
        msg.alerta_inmet_maximo = leitor.lerInt32();
        break;
      case 6:
        msg.arquivos.push(decodificarArtefatoDinamicoPicoLeitor(leitor.criarSubleitor()));
        break;
      case 7:
        msg.alertas_inmet.push(decodificarAlertaOficialInmetLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarResumoDinamicoPico(bytes: Uint8Array): ResumoDinamicoPico {
  return decodificarResumoDinamicoPicoLeitor(new LeitorWire(bytes));
}

export function codificarResumoDinamicoPicoEscritor(
  msg: ResumoDinamicoPico,
  escritor: EscritorWire,
): void {
  if (msg.pico_id.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.pico_id);
  }
  if (msg.atualizado_em.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.atualizado_em);
  }
  if (msg.alerta_inmet_maximo !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.alerta_inmet_maximo);
  }
  for (const item of msg.arquivos) {
    escritor.escreverSubmensagem(6, (sub) => codificarArtefatoDinamicoPicoEscritor(item, sub));
  }
  for (const item of msg.alertas_inmet) {
    escritor.escreverSubmensagem(7, (sub) => codificarAlertaOficialInmetEscritor(item, sub));
  }
}

export function codificarResumoDinamicoPico(msg: ResumoDinamicoPico): Uint8Array {
  const escritor = new EscritorWire();
  codificarResumoDinamicoPicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface MetadadoShardConsenso {
  shard_id: number;
  caminho_relativo_versionado: string;
}

export function decodificarMetadadoShardConsensoLeitor(leitor: LeitorWire): MetadadoShardConsenso {
  const msg: MetadadoShardConsenso = {
    shard_id: 0,
    caminho_relativo_versionado: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.shard_id = leitor.lerUint32();
        break;
      case 2:
        msg.caminho_relativo_versionado = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarMetadadoShardConsenso(bytes: Uint8Array): MetadadoShardConsenso {
  return decodificarMetadadoShardConsensoLeitor(new LeitorWire(bytes));
}

export function codificarMetadadoShardConsensoEscritor(
  msg: MetadadoShardConsenso,
  escritor: EscritorWire,
): void {
  if (msg.shard_id !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverUint32(msg.shard_id);
  }
  if (msg.caminho_relativo_versionado.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.caminho_relativo_versionado);
  }
}

export function codificarMetadadoShardConsenso(msg: MetadadoShardConsenso): Uint8Array {
  const escritor = new EscritorWire();
  codificarMetadadoShardConsensoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BlocoChuvaObservada6h {
  inicio_utc_s: number;
  mm: number;
  prob_0p2mm: number;
  prob_2mm: number;
  prob_10mm: number;
  proveniencia: SeloProvenienciaChuvaPassada_Enum;
}

export function decodificarBlocoChuvaObservada6hLeitor(leitor: LeitorWire): BlocoChuvaObservada6h {
  const msg: BlocoChuvaObservada6h = {
    inicio_utc_s: 0,
    mm: 0,
    prob_0p2mm: 0,
    prob_2mm: 0,
    prob_10mm: 0,
    proveniencia: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.inicio_utc_s = leitor.lerInt64();
        break;
      case 2:
        msg.mm = leitor.lerFloat();
        break;
      case 3:
        msg.prob_0p2mm = leitor.lerFloat();
        break;
      case 4:
        msg.prob_2mm = leitor.lerFloat();
        break;
      case 5:
        msg.prob_10mm = leitor.lerFloat();
        break;
      case 6:
        msg.proveniencia = leitor.lerInt32();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBlocoChuvaObservada6h(bytes: Uint8Array): BlocoChuvaObservada6h {
  return decodificarBlocoChuvaObservada6hLeitor(new LeitorWire(bytes));
}

export function codificarBlocoChuvaObservada6hEscritor(
  msg: BlocoChuvaObservada6h,
  escritor: EscritorWire,
): void {
  if (msg.inicio_utc_s !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt64(msg.inicio_utc_s);
  }
  if (!Object.is(msg.mm, 0)) {
    escritor.escreverTag(2, 5);
    escritor.escreverFloat(msg.mm);
  }
  if (!Object.is(msg.prob_0p2mm, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.prob_0p2mm);
  }
  if (!Object.is(msg.prob_2mm, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.prob_2mm);
  }
  if (!Object.is(msg.prob_10mm, 0)) {
    escritor.escreverTag(5, 5);
    escritor.escreverFloat(msg.prob_10mm);
  }
  if (msg.proveniencia !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.proveniencia);
  }
}

export function codificarBlocoChuvaObservada6h(msg: BlocoChuvaObservada6h): Uint8Array {
  const escritor = new EscritorWire();
  codificarBlocoChuvaObservada6hEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BlocoChuvaConsenso6h {
  inicio_utc_s: number;
  mm_esperado: number;
  mm_p90: number;
  prob_0p2mm: number;
  prob_2mm: number;
  prob_10mm: number;
}

export function decodificarBlocoChuvaConsenso6hLeitor(leitor: LeitorWire): BlocoChuvaConsenso6h {
  const msg: BlocoChuvaConsenso6h = {
    inicio_utc_s: 0,
    mm_esperado: 0,
    mm_p90: 0,
    prob_0p2mm: 0,
    prob_2mm: 0,
    prob_10mm: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.inicio_utc_s = leitor.lerInt64();
        break;
      case 2:
        msg.mm_esperado = leitor.lerFloat();
        break;
      case 3:
        msg.mm_p90 = leitor.lerFloat();
        break;
      case 4:
        msg.prob_0p2mm = leitor.lerFloat();
        break;
      case 5:
        msg.prob_2mm = leitor.lerFloat();
        break;
      case 6:
        msg.prob_10mm = leitor.lerFloat();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBlocoChuvaConsenso6h(bytes: Uint8Array): BlocoChuvaConsenso6h {
  return decodificarBlocoChuvaConsenso6hLeitor(new LeitorWire(bytes));
}

export function codificarBlocoChuvaConsenso6hEscritor(
  msg: BlocoChuvaConsenso6h,
  escritor: EscritorWire,
): void {
  if (msg.inicio_utc_s !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt64(msg.inicio_utc_s);
  }
  if (!Object.is(msg.mm_esperado, 0)) {
    escritor.escreverTag(2, 5);
    escritor.escreverFloat(msg.mm_esperado);
  }
  if (!Object.is(msg.mm_p90, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.mm_p90);
  }
  if (!Object.is(msg.prob_0p2mm, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.prob_0p2mm);
  }
  if (!Object.is(msg.prob_2mm, 0)) {
    escritor.escreverTag(5, 5);
    escritor.escreverFloat(msg.prob_2mm);
  }
  if (!Object.is(msg.prob_10mm, 0)) {
    escritor.escreverTag(6, 5);
    escritor.escreverFloat(msg.prob_10mm);
  }
}

export function codificarBlocoChuvaConsenso6h(msg: BlocoChuvaConsenso6h): Uint8Array {
  const escritor = new EscritorWire();
  codificarBlocoChuvaConsenso6hEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface DiaChuvaConsenso24h {
  data_local: string;
  mm_esperado: number;
  mm_p90: number;
  prob_0p2mm: number;
  prob_2mm: number;
  prob_10mm: number;
}

export function decodificarDiaChuvaConsenso24hLeitor(leitor: LeitorWire): DiaChuvaConsenso24h {
  const msg: DiaChuvaConsenso24h = {
    data_local: "",
    mm_esperado: 0,
    mm_p90: 0,
    prob_0p2mm: 0,
    prob_2mm: 0,
    prob_10mm: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.data_local = leitor.lerString();
        break;
      case 2:
        msg.mm_esperado = leitor.lerFloat();
        break;
      case 3:
        msg.mm_p90 = leitor.lerFloat();
        break;
      case 4:
        msg.prob_0p2mm = leitor.lerFloat();
        break;
      case 5:
        msg.prob_2mm = leitor.lerFloat();
        break;
      case 6:
        msg.prob_10mm = leitor.lerFloat();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarDiaChuvaConsenso24h(bytes: Uint8Array): DiaChuvaConsenso24h {
  return decodificarDiaChuvaConsenso24hLeitor(new LeitorWire(bytes));
}

export function codificarDiaChuvaConsenso24hEscritor(
  msg: DiaChuvaConsenso24h,
  escritor: EscritorWire,
): void {
  if (msg.data_local.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.data_local);
  }
  if (!Object.is(msg.mm_esperado, 0)) {
    escritor.escreverTag(2, 5);
    escritor.escreverFloat(msg.mm_esperado);
  }
  if (!Object.is(msg.mm_p90, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.mm_p90);
  }
  if (!Object.is(msg.prob_0p2mm, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.prob_0p2mm);
  }
  if (!Object.is(msg.prob_2mm, 0)) {
    escritor.escreverTag(5, 5);
    escritor.escreverFloat(msg.prob_2mm);
  }
  if (!Object.is(msg.prob_10mm, 0)) {
    escritor.escreverTag(6, 5);
    escritor.escreverFloat(msg.prob_10mm);
  }
}

export function codificarDiaChuvaConsenso24h(msg: DiaChuvaConsenso24h): Uint8Array {
  const escritor = new EscritorWire();
  codificarDiaChuvaConsenso24hEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface SerieAtmosferaSecagem {
  timestamp_utc_s: number[];
  temp_c: number[];
  ponto_orvalho_c: number[];
  umidade_pct: number[];
  vpd_kpa: number[];
  vento_kmh: number[];
  direcao_vento_graus: number[];
  radiacao_solar_wm2: number[];
  transmissividade_solar: number[];
  evaporacao_potencial_mm_h: number[];
}

export function decodificarSerieAtmosferaSecagemLeitor(leitor: LeitorWire): SerieAtmosferaSecagem {
  const msg: SerieAtmosferaSecagem = {
    timestamp_utc_s: [],
    temp_c: [],
    ponto_orvalho_c: [],
    umidade_pct: [],
    vpd_kpa: [],
    vento_kmh: [],
    direcao_vento_graus: [],
    radiacao_solar_wm2: [],
    transmissividade_solar: [],
    evaporacao_potencial_mm_h: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.timestamp_utc_s.push(sub.lerInt64());
        } else {
          msg.timestamp_utc_s.push(leitor.lerInt64());
        }
        break;
      case 2:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.temp_c.push(sub.lerFloat());
        } else {
          msg.temp_c.push(leitor.lerFloat());
        }
        break;
      case 3:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.ponto_orvalho_c.push(sub.lerFloat());
        } else {
          msg.ponto_orvalho_c.push(leitor.lerFloat());
        }
        break;
      case 4:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.umidade_pct.push(sub.lerFloat());
        } else {
          msg.umidade_pct.push(leitor.lerFloat());
        }
        break;
      case 5:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.vpd_kpa.push(sub.lerFloat());
        } else {
          msg.vpd_kpa.push(leitor.lerFloat());
        }
        break;
      case 6:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.vento_kmh.push(sub.lerFloat());
        } else {
          msg.vento_kmh.push(leitor.lerFloat());
        }
        break;
      case 7:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.direcao_vento_graus.push(sub.lerFloat());
        } else {
          msg.direcao_vento_graus.push(leitor.lerFloat());
        }
        break;
      case 8:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.radiacao_solar_wm2.push(sub.lerFloat());
        } else {
          msg.radiacao_solar_wm2.push(leitor.lerFloat());
        }
        break;
      case 9:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.transmissividade_solar.push(sub.lerFloat());
        } else {
          msg.transmissividade_solar.push(leitor.lerFloat());
        }
        break;
      case 10:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.evaporacao_potencial_mm_h.push(sub.lerFloat());
        } else {
          msg.evaporacao_potencial_mm_h.push(leitor.lerFloat());
        }
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarSerieAtmosferaSecagem(bytes: Uint8Array): SerieAtmosferaSecagem {
  return decodificarSerieAtmosferaSecagemLeitor(new LeitorWire(bytes));
}

export function codificarSerieAtmosferaSecagemEscritor(
  msg: SerieAtmosferaSecagem,
  escritor: EscritorWire,
): void {
  if (msg.timestamp_utc_s.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.timestamp_utc_s) sub.escreverInt64(item);
    escritor.escreverTag(1, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.temp_c.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.temp_c) sub.escreverFloat(item);
    escritor.escreverTag(2, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.ponto_orvalho_c.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.ponto_orvalho_c) sub.escreverFloat(item);
    escritor.escreverTag(3, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.umidade_pct.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.umidade_pct) sub.escreverFloat(item);
    escritor.escreverTag(4, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.vpd_kpa.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.vpd_kpa) sub.escreverFloat(item);
    escritor.escreverTag(5, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.vento_kmh.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.vento_kmh) sub.escreverFloat(item);
    escritor.escreverTag(6, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.direcao_vento_graus.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.direcao_vento_graus) sub.escreverFloat(item);
    escritor.escreverTag(7, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.radiacao_solar_wm2.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.radiacao_solar_wm2) sub.escreverFloat(item);
    escritor.escreverTag(8, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.transmissividade_solar.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.transmissividade_solar) sub.escreverFloat(item);
    escritor.escreverTag(9, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.evaporacao_potencial_mm_h.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.evaporacao_potencial_mm_h) sub.escreverFloat(item);
    escritor.escreverTag(10, 2);
    escritor.escreverBytes(sub.finalizar());
  }
}

export function codificarSerieAtmosferaSecagem(msg: SerieAtmosferaSecagem): Uint8Array {
  const escritor = new EscritorWire();
  codificarSerieAtmosferaSecagemEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface BlocoRaiosConsenso6h {
  inicio_utc_s: number;
  prob_raio_25km_n2: number;
  prob_raio_15km_n2: number;
  prob_tempestade_25km_n10: number;
}

export function decodificarBlocoRaiosConsenso6hLeitor(leitor: LeitorWire): BlocoRaiosConsenso6h {
  const msg: BlocoRaiosConsenso6h = {
    inicio_utc_s: 0,
    prob_raio_25km_n2: 0,
    prob_raio_15km_n2: 0,
    prob_tempestade_25km_n10: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.inicio_utc_s = leitor.lerInt64();
        break;
      case 2:
        msg.prob_raio_25km_n2 = leitor.lerFloat();
        break;
      case 3:
        msg.prob_raio_15km_n2 = leitor.lerFloat();
        break;
      case 4:
        msg.prob_tempestade_25km_n10 = leitor.lerFloat();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarBlocoRaiosConsenso6h(bytes: Uint8Array): BlocoRaiosConsenso6h {
  return decodificarBlocoRaiosConsenso6hLeitor(new LeitorWire(bytes));
}

export function codificarBlocoRaiosConsenso6hEscritor(
  msg: BlocoRaiosConsenso6h,
  escritor: EscritorWire,
): void {
  if (msg.inicio_utc_s !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt64(msg.inicio_utc_s);
  }
  if (!Object.is(msg.prob_raio_25km_n2, 0)) {
    escritor.escreverTag(2, 5);
    escritor.escreverFloat(msg.prob_raio_25km_n2);
  }
  if (!Object.is(msg.prob_raio_15km_n2, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.prob_raio_15km_n2);
  }
  if (!Object.is(msg.prob_tempestade_25km_n10, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.prob_tempestade_25km_n10);
  }
}

export function codificarBlocoRaiosConsenso6h(msg: BlocoRaiosConsenso6h): Uint8Array {
  const escritor = new EscritorWire();
  codificarBlocoRaiosConsenso6hEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ResumoRaiosDiurno {
  data_local: string;
  prob_raio_25km_n2: number;
  prob_raio_15km_n2: number;
  prob_tempestade_25km_n10: number;
}

export function decodificarResumoRaiosDiurnoLeitor(leitor: LeitorWire): ResumoRaiosDiurno {
  const msg: ResumoRaiosDiurno = {
    data_local: "",
    prob_raio_25km_n2: 0,
    prob_raio_15km_n2: 0,
    prob_tempestade_25km_n10: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.data_local = leitor.lerString();
        break;
      case 2:
        msg.prob_raio_25km_n2 = leitor.lerFloat();
        break;
      case 3:
        msg.prob_raio_15km_n2 = leitor.lerFloat();
        break;
      case 4:
        msg.prob_tempestade_25km_n10 = leitor.lerFloat();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarResumoRaiosDiurno(bytes: Uint8Array): ResumoRaiosDiurno {
  return decodificarResumoRaiosDiurnoLeitor(new LeitorWire(bytes));
}

export function codificarResumoRaiosDiurnoEscritor(
  msg: ResumoRaiosDiurno,
  escritor: EscritorWire,
): void {
  if (msg.data_local.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.data_local);
  }
  if (!Object.is(msg.prob_raio_25km_n2, 0)) {
    escritor.escreverTag(2, 5);
    escritor.escreverFloat(msg.prob_raio_25km_n2);
  }
  if (!Object.is(msg.prob_raio_15km_n2, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.prob_raio_15km_n2);
  }
  if (!Object.is(msg.prob_tempestade_25km_n10, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.prob_tempestade_25km_n10);
  }
}

export function codificarResumoRaiosDiurno(msg: ResumoRaiosDiurno): Uint8Array {
  const escritor = new EscritorWire();
  codificarResumoRaiosDiurnoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ConsensoClimaPico {
  croqui_uid: string;
  gerado_em: string;
  degradado: boolean;
  chuva_passada_24h_mm: number;
  chuva_passada_48h_mm: number;
  chuva_passada_72h_mm: number;
  chuva_passada_120h_mm: number;
  chuva_passada_6h: BlocoChuvaObservada6h[];
  atmosfera_passada_3h?: SerieAtmosferaSecagem;
  chuva_futura_6h: BlocoChuvaConsenso6h[];
  chuva_futura_24h: DiaChuvaConsenso24h[];
  atmosfera_futura?: SerieAtmosferaSecagem;
  raios_futuros_6h: BlocoRaiosConsenso6h[];
  raios_diurnos: ResumoRaiosDiurno[];
}

export function decodificarConsensoClimaPicoLeitor(leitor: LeitorWire): ConsensoClimaPico {
  const msg: ConsensoClimaPico = {
    croqui_uid: "",
    gerado_em: "",
    degradado: false,
    chuva_passada_24h_mm: 0,
    chuva_passada_48h_mm: 0,
    chuva_passada_72h_mm: 0,
    chuva_passada_120h_mm: 0,
    chuva_passada_6h: [],
    chuva_futura_6h: [],
    chuva_futura_24h: [],
    raios_futuros_6h: [],
    raios_diurnos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.croqui_uid = leitor.lerString();
        break;
      case 2:
        msg.gerado_em = leitor.lerString();
        break;
      case 3:
        msg.degradado = leitor.lerBool();
        break;
      case 4:
        msg.chuva_passada_24h_mm = leitor.lerFloat();
        break;
      case 5:
        msg.chuva_passada_48h_mm = leitor.lerFloat();
        break;
      case 6:
        msg.chuva_passada_72h_mm = leitor.lerFloat();
        break;
      case 7:
        msg.chuva_passada_120h_mm = leitor.lerFloat();
        break;
      case 8:
        msg.chuva_passada_6h.push(decodificarBlocoChuvaObservada6hLeitor(leitor.criarSubleitor()));
        break;
      case 9:
        msg.atmosfera_passada_3h = decodificarSerieAtmosferaSecagemLeitor(leitor.criarSubleitor());
        break;
      case 10:
        msg.chuva_futura_6h.push(decodificarBlocoChuvaConsenso6hLeitor(leitor.criarSubleitor()));
        break;
      case 11:
        msg.chuva_futura_24h.push(decodificarDiaChuvaConsenso24hLeitor(leitor.criarSubleitor()));
        break;
      case 12:
        msg.atmosfera_futura = decodificarSerieAtmosferaSecagemLeitor(leitor.criarSubleitor());
        break;
      case 13:
        msg.raios_futuros_6h.push(decodificarBlocoRaiosConsenso6hLeitor(leitor.criarSubleitor()));
        break;
      case 14:
        msg.raios_diurnos.push(decodificarResumoRaiosDiurnoLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarConsensoClimaPico(bytes: Uint8Array): ConsensoClimaPico {
  return decodificarConsensoClimaPicoLeitor(new LeitorWire(bytes));
}

export function codificarConsensoClimaPicoEscritor(
  msg: ConsensoClimaPico,
  escritor: EscritorWire,
): void {
  if (msg.croqui_uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.croqui_uid);
  }
  if (msg.gerado_em.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.gerado_em);
  }
  if (msg.degradado) {
    escritor.escreverTag(3, 0);
    escritor.escreverBool(msg.degradado);
  }
  if (!Object.is(msg.chuva_passada_24h_mm, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.chuva_passada_24h_mm);
  }
  if (!Object.is(msg.chuva_passada_48h_mm, 0)) {
    escritor.escreverTag(5, 5);
    escritor.escreverFloat(msg.chuva_passada_48h_mm);
  }
  if (!Object.is(msg.chuva_passada_72h_mm, 0)) {
    escritor.escreverTag(6, 5);
    escritor.escreverFloat(msg.chuva_passada_72h_mm);
  }
  if (!Object.is(msg.chuva_passada_120h_mm, 0)) {
    escritor.escreverTag(7, 5);
    escritor.escreverFloat(msg.chuva_passada_120h_mm);
  }
  for (const item of msg.chuva_passada_6h) {
    escritor.escreverSubmensagem(8, (sub) => codificarBlocoChuvaObservada6hEscritor(item, sub));
  }
  if (msg.atmosfera_passada_3h !== undefined) {
    const valor = msg.atmosfera_passada_3h;
    escritor.escreverSubmensagem(9, (sub) => codificarSerieAtmosferaSecagemEscritor(valor, sub));
  }
  for (const item of msg.chuva_futura_6h) {
    escritor.escreverSubmensagem(10, (sub) => codificarBlocoChuvaConsenso6hEscritor(item, sub));
  }
  for (const item of msg.chuva_futura_24h) {
    escritor.escreverSubmensagem(11, (sub) => codificarDiaChuvaConsenso24hEscritor(item, sub));
  }
  if (msg.atmosfera_futura !== undefined) {
    const valor = msg.atmosfera_futura;
    escritor.escreverSubmensagem(12, (sub) => codificarSerieAtmosferaSecagemEscritor(valor, sub));
  }
  for (const item of msg.raios_futuros_6h) {
    escritor.escreverSubmensagem(13, (sub) => codificarBlocoRaiosConsenso6hEscritor(item, sub));
  }
  for (const item of msg.raios_diurnos) {
    escritor.escreverSubmensagem(14, (sub) => codificarResumoRaiosDiurnoEscritor(item, sub));
  }
}

export function codificarConsensoClimaPico(msg: ConsensoClimaPico): Uint8Array {
  const escritor = new EscritorWire();
  codificarConsensoClimaPicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ShardConsensoClima {
  shard_id: number;
  gerado_em: string;
  inclui_weathernext_3: boolean;
  versao_modelos: string;
  picos: ConsensoClimaPico[];
}

export function decodificarShardConsensoClimaLeitor(leitor: LeitorWire): ShardConsensoClima {
  const msg: ShardConsensoClima = {
    shard_id: 0,
    gerado_em: "",
    inclui_weathernext_3: false,
    versao_modelos: "",
    picos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.shard_id = leitor.lerUint32();
        break;
      case 2:
        msg.gerado_em = leitor.lerString();
        break;
      case 3:
        msg.inclui_weathernext_3 = leitor.lerBool();
        break;
      case 4:
        msg.versao_modelos = leitor.lerString();
        break;
      case 5:
        msg.picos.push(decodificarConsensoClimaPicoLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarShardConsensoClima(bytes: Uint8Array): ShardConsensoClima {
  return decodificarShardConsensoClimaLeitor(new LeitorWire(bytes));
}

export function codificarShardConsensoClimaEscritor(
  msg: ShardConsensoClima,
  escritor: EscritorWire,
): void {
  if (msg.shard_id !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverUint32(msg.shard_id);
  }
  if (msg.gerado_em.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.gerado_em);
  }
  if (msg.inclui_weathernext_3) {
    escritor.escreverTag(3, 0);
    escritor.escreverBool(msg.inclui_weathernext_3);
  }
  if (msg.versao_modelos.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.versao_modelos);
  }
  for (const item of msg.picos) {
    escritor.escreverSubmensagem(5, (sub) => codificarConsensoClimaPicoEscritor(item, sub));
  }
}

export function codificarShardConsensoClima(msg: ShardConsensoClima): Uint8Array {
  const escritor = new EscritorWire();
  codificarShardConsensoClimaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ResumoDiaConsensoMapa {
  prob_chuva_2mm: number;
  chuva_mm: number;
  prob_raio_25km_n2: number;
  temp_min_c: number;
  temp_max_c: number;
}

export function decodificarResumoDiaConsensoMapaLeitor(leitor: LeitorWire): ResumoDiaConsensoMapa {
  const msg: ResumoDiaConsensoMapa = {
    prob_chuva_2mm: 0,
    chuva_mm: 0,
    prob_raio_25km_n2: 0,
    temp_min_c: 0,
    temp_max_c: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.prob_chuva_2mm = leitor.lerFloat();
        break;
      case 2:
        msg.chuva_mm = leitor.lerFloat();
        break;
      case 3:
        msg.prob_raio_25km_n2 = leitor.lerFloat();
        break;
      case 4:
        msg.temp_min_c = leitor.lerFloat();
        break;
      case 5:
        msg.temp_max_c = leitor.lerFloat();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarResumoDiaConsensoMapa(bytes: Uint8Array): ResumoDiaConsensoMapa {
  return decodificarResumoDiaConsensoMapaLeitor(new LeitorWire(bytes));
}

export function codificarResumoDiaConsensoMapaEscritor(
  msg: ResumoDiaConsensoMapa,
  escritor: EscritorWire,
): void {
  if (!Object.is(msg.prob_chuva_2mm, 0)) {
    escritor.escreverTag(1, 5);
    escritor.escreverFloat(msg.prob_chuva_2mm);
  }
  if (!Object.is(msg.chuva_mm, 0)) {
    escritor.escreverTag(2, 5);
    escritor.escreverFloat(msg.chuva_mm);
  }
  if (!Object.is(msg.prob_raio_25km_n2, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.prob_raio_25km_n2);
  }
  if (!Object.is(msg.temp_min_c, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.temp_min_c);
  }
  if (!Object.is(msg.temp_max_c, 0)) {
    escritor.escreverTag(5, 5);
    escritor.escreverFloat(msg.temp_max_c);
  }
}

export function codificarResumoDiaConsensoMapa(msg: ResumoDiaConsensoMapa): Uint8Array {
  const escritor = new EscritorWire();
  codificarResumoDiaConsensoMapaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ResumoConsensoPicoMapa {
  croqui_uid: string;
  shard_id: number;
  chuva_passada_24h_mm: number;
  chuva_passada_72h_mm: number;
  dias: ResumoDiaConsensoMapa[];
}

export function decodificarResumoConsensoPicoMapaLeitor(leitor: LeitorWire): ResumoConsensoPicoMapa {
  const msg: ResumoConsensoPicoMapa = {
    croqui_uid: "",
    shard_id: 0,
    chuva_passada_24h_mm: 0,
    chuva_passada_72h_mm: 0,
    dias: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.croqui_uid = leitor.lerString();
        break;
      case 2:
        msg.shard_id = leitor.lerUint32();
        break;
      case 3:
        msg.chuva_passada_24h_mm = leitor.lerFloat();
        break;
      case 4:
        msg.chuva_passada_72h_mm = leitor.lerFloat();
        break;
      case 5:
        msg.dias.push(decodificarResumoDiaConsensoMapaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarResumoConsensoPicoMapa(bytes: Uint8Array): ResumoConsensoPicoMapa {
  return decodificarResumoConsensoPicoMapaLeitor(new LeitorWire(bytes));
}

export function codificarResumoConsensoPicoMapaEscritor(
  msg: ResumoConsensoPicoMapa,
  escritor: EscritorWire,
): void {
  if (msg.croqui_uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.croqui_uid);
  }
  if (msg.shard_id !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverUint32(msg.shard_id);
  }
  if (!Object.is(msg.chuva_passada_24h_mm, 0)) {
    escritor.escreverTag(3, 5);
    escritor.escreverFloat(msg.chuva_passada_24h_mm);
  }
  if (!Object.is(msg.chuva_passada_72h_mm, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.chuva_passada_72h_mm);
  }
  for (const item of msg.dias) {
    escritor.escreverSubmensagem(5, (sub) => codificarResumoDiaConsensoMapaEscritor(item, sub));
  }
}

export function codificarResumoConsensoPicoMapa(msg: ResumoConsensoPicoMapa): Uint8Array {
  const escritor = new EscritorWire();
  codificarResumoConsensoPicoMapaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface EstadoConsensoClima {
  gerado_em: string;
  data_inicial_local: string;
  inclui_weathernext_3: boolean;
  degradado: boolean;
  total_pilares_ativos: number;
  fontes_ausentes: string[];
  saude_fontes: SaudeFonteDinamica[];
  shards: MetadadoShardConsenso[];
  resumos_picos: ResumoConsensoPicoMapa[];
}

export function decodificarEstadoConsensoClimaLeitor(leitor: LeitorWire): EstadoConsensoClima {
  const msg: EstadoConsensoClima = {
    gerado_em: "",
    data_inicial_local: "",
    inclui_weathernext_3: false,
    degradado: false,
    total_pilares_ativos: 0,
    fontes_ausentes: [],
    saude_fontes: [],
    shards: [],
    resumos_picos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.gerado_em = leitor.lerString();
        break;
      case 2:
        msg.data_inicial_local = leitor.lerString();
        break;
      case 3:
        msg.inclui_weathernext_3 = leitor.lerBool();
        break;
      case 4:
        msg.degradado = leitor.lerBool();
        break;
      case 5:
        msg.total_pilares_ativos = leitor.lerInt32();
        break;
      case 6:
        msg.fontes_ausentes.push(leitor.lerString());
        break;
      case 7:
        msg.saude_fontes.push(decodificarSaudeFonteDinamicaLeitor(leitor.criarSubleitor()));
        break;
      case 8:
        msg.shards.push(decodificarMetadadoShardConsensoLeitor(leitor.criarSubleitor()));
        break;
      case 9:
        msg.resumos_picos.push(decodificarResumoConsensoPicoMapaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarEstadoConsensoClima(bytes: Uint8Array): EstadoConsensoClima {
  return decodificarEstadoConsensoClimaLeitor(new LeitorWire(bytes));
}

export function codificarEstadoConsensoClimaEscritor(
  msg: EstadoConsensoClima,
  escritor: EscritorWire,
): void {
  if (msg.gerado_em.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.gerado_em);
  }
  if (msg.data_inicial_local.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.data_inicial_local);
  }
  if (msg.inclui_weathernext_3) {
    escritor.escreverTag(3, 0);
    escritor.escreverBool(msg.inclui_weathernext_3);
  }
  if (msg.degradado) {
    escritor.escreverTag(4, 0);
    escritor.escreverBool(msg.degradado);
  }
  if (msg.total_pilares_ativos !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.total_pilares_ativos);
  }
  for (const item of msg.fontes_ausentes) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(item);
  }
  for (const item of msg.saude_fontes) {
    escritor.escreverSubmensagem(7, (sub) => codificarSaudeFonteDinamicaEscritor(item, sub));
  }
  for (const item of msg.shards) {
    escritor.escreverSubmensagem(8, (sub) => codificarMetadadoShardConsensoEscritor(item, sub));
  }
  for (const item of msg.resumos_picos) {
    escritor.escreverSubmensagem(9, (sub) => codificarResumoConsensoPicoMapaEscritor(item, sub));
  }
}

export function codificarEstadoConsensoClima(msg: EstadoConsensoClima): Uint8Array {
  const escritor = new EscritorWire();
  codificarEstadoConsensoClimaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface IndiceDinamico {
  gerado_em: string;
  bolhas_chuva: BolhaChuvaDinamica[];
  bolhas_incendio: BolhaIncendioDinamica[];
  chuva_24h_por_pico: Chuva24hPicoDinamico[];
  picos_sob_radar: string[];
  saude_fontes: SaudeFonteDinamica[];
  resumos_picos: ResumoDinamicoPico[];
  consenso_gerado_em: string;
  consenso_data_inicial_local: string;
  consenso_degradado: boolean;
  shards_consenso: MetadadoShardConsenso[];
  consensos_picos: ResumoConsensoPicoMapa[];
}

export function decodificarIndiceDinamicoLeitor(leitor: LeitorWire): IndiceDinamico {
  const msg: IndiceDinamico = {
    gerado_em: "",
    bolhas_chuva: [],
    bolhas_incendio: [],
    chuva_24h_por_pico: [],
    picos_sob_radar: [],
    saude_fontes: [],
    resumos_picos: [],
    consenso_gerado_em: "",
    consenso_data_inicial_local: "",
    consenso_degradado: false,
    shards_consenso: [],
    consensos_picos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.gerado_em = leitor.lerString();
        break;
      case 2:
        msg.bolhas_chuva.push(decodificarBolhaChuvaDinamicaLeitor(leitor.criarSubleitor()));
        break;
      case 3:
        msg.bolhas_incendio.push(decodificarBolhaIncendioDinamicaLeitor(leitor.criarSubleitor()));
        break;
      case 4:
        msg.chuva_24h_por_pico.push(decodificarChuva24hPicoDinamicoLeitor(leitor.criarSubleitor()));
        break;
      case 5:
        msg.picos_sob_radar.push(leitor.lerString());
        break;
      case 6:
        msg.saude_fontes.push(decodificarSaudeFonteDinamicaLeitor(leitor.criarSubleitor()));
        break;
      case 7:
        msg.resumos_picos.push(decodificarResumoDinamicoPicoLeitor(leitor.criarSubleitor()));
        break;
      case 8:
        msg.consenso_gerado_em = leitor.lerString();
        break;
      case 9:
        msg.consenso_data_inicial_local = leitor.lerString();
        break;
      case 10:
        msg.consenso_degradado = leitor.lerBool();
        break;
      case 11:
        msg.shards_consenso.push(decodificarMetadadoShardConsensoLeitor(leitor.criarSubleitor()));
        break;
      case 12:
        msg.consensos_picos.push(decodificarResumoConsensoPicoMapaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarIndiceDinamico(bytes: Uint8Array): IndiceDinamico {
  return decodificarIndiceDinamicoLeitor(new LeitorWire(bytes));
}

export function codificarIndiceDinamicoEscritor(
  msg: IndiceDinamico,
  escritor: EscritorWire,
): void {
  if (msg.gerado_em.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.gerado_em);
  }
  for (const item of msg.bolhas_chuva) {
    escritor.escreverSubmensagem(2, (sub) => codificarBolhaChuvaDinamicaEscritor(item, sub));
  }
  for (const item of msg.bolhas_incendio) {
    escritor.escreverSubmensagem(3, (sub) => codificarBolhaIncendioDinamicaEscritor(item, sub));
  }
  for (const item of msg.chuva_24h_por_pico) {
    escritor.escreverSubmensagem(4, (sub) => codificarChuva24hPicoDinamicoEscritor(item, sub));
  }
  for (const item of msg.picos_sob_radar) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(item);
  }
  for (const item of msg.saude_fontes) {
    escritor.escreverSubmensagem(6, (sub) => codificarSaudeFonteDinamicaEscritor(item, sub));
  }
  for (const item of msg.resumos_picos) {
    escritor.escreverSubmensagem(7, (sub) => codificarResumoDinamicoPicoEscritor(item, sub));
  }
  if (msg.consenso_gerado_em.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.consenso_gerado_em);
  }
  if (msg.consenso_data_inicial_local.length > 0) {
    escritor.escreverTag(9, 2);
    escritor.escreverString(msg.consenso_data_inicial_local);
  }
  if (msg.consenso_degradado) {
    escritor.escreverTag(10, 0);
    escritor.escreverBool(msg.consenso_degradado);
  }
  for (const item of msg.shards_consenso) {
    escritor.escreverSubmensagem(11, (sub) => codificarMetadadoShardConsensoEscritor(item, sub));
  }
  for (const item of msg.consensos_picos) {
    escritor.escreverSubmensagem(12, (sub) => codificarResumoConsensoPicoMapaEscritor(item, sub));
  }
}

export function codificarIndiceDinamico(msg: IndiceDinamico): Uint8Array {
  const escritor = new EscritorWire();
  codificarIndiceDinamicoEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface VotoGrauComunidade {
  autor_id_publico: string;
  delta_grau?: number;
  grau_sugerido?: number;
  tipo_ascensao: TipoAscensaoComunidade_Enum;
  criado_em: string;
}

export function decodificarVotoGrauComunidadeLeitor(leitor: LeitorWire): VotoGrauComunidade {
  const msg: VotoGrauComunidade = {
    autor_id_publico: "",
    tipo_ascensao: 0,
    criado_em: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.autor_id_publico = leitor.lerString();
        break;
      case 2:
        msg.delta_grau = leitor.lerInt32();
        break;
      case 3:
        msg.grau_sugerido = leitor.lerInt32();
        break;
      case 4:
        msg.tipo_ascensao = leitor.lerInt32();
        break;
      case 5:
        msg.criado_em = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarVotoGrauComunidade(bytes: Uint8Array): VotoGrauComunidade {
  return decodificarVotoGrauComunidadeLeitor(new LeitorWire(bytes));
}

export function codificarVotoGrauComunidadeEscritor(
  msg: VotoGrauComunidade,
  escritor: EscritorWire,
): void {
  if (msg.autor_id_publico.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.autor_id_publico);
  }
  if (msg.delta_grau !== undefined) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.delta_grau);
  }
  if (msg.grau_sugerido !== undefined) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.grau_sugerido);
  }
  if (msg.tipo_ascensao !== 0) {
    escritor.escreverTag(4, 0);
    escritor.escreverInt32(msg.tipo_ascensao);
  }
  if (msg.criado_em.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.criado_em);
  }
}

export function codificarVotoGrauComunidade(msg: VotoGrauComunidade): Uint8Array {
  const escritor = new EscritorWire();
  codificarVotoGrauComunidadeEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ComentarioComunidade {
  uid: string;
  autor_id_publico: string;
  autor_nome_publico: string;
  autor_avatar_url: string;
  tipo_ascensao: TipoAscensaoComunidade_Enum;
  texto: string;
  criado_em: string;
}

export function decodificarComentarioComunidadeLeitor(leitor: LeitorWire): ComentarioComunidade {
  const msg: ComentarioComunidade = {
    uid: "",
    autor_id_publico: "",
    autor_nome_publico: "",
    autor_avatar_url: "",
    tipo_ascensao: 0,
    texto: "",
    criado_em: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.uid = leitor.lerString();
        break;
      case 2:
        msg.autor_id_publico = leitor.lerString();
        break;
      case 3:
        msg.autor_nome_publico = leitor.lerString();
        break;
      case 4:
        msg.autor_avatar_url = leitor.lerString();
        break;
      case 5:
        msg.tipo_ascensao = leitor.lerInt32();
        break;
      case 6:
        msg.texto = leitor.lerString();
        break;
      case 7:
        msg.criado_em = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarComentarioComunidade(bytes: Uint8Array): ComentarioComunidade {
  return decodificarComentarioComunidadeLeitor(new LeitorWire(bytes));
}

export function codificarComentarioComunidadeEscritor(
  msg: ComentarioComunidade,
  escritor: EscritorWire,
): void {
  if (msg.uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.uid);
  }
  if (msg.autor_id_publico.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.autor_id_publico);
  }
  if (msg.autor_nome_publico.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.autor_nome_publico);
  }
  if (msg.autor_avatar_url.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.autor_avatar_url);
  }
  if (msg.tipo_ascensao !== 0) {
    escritor.escreverTag(5, 0);
    escritor.escreverInt32(msg.tipo_ascensao);
  }
  if (msg.texto.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.texto);
  }
  if (msg.criado_em.length > 0) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(msg.criado_em);
  }
}

export function codificarComentarioComunidade(msg: ComentarioComunidade): Uint8Array {
  const escritor = new EscritorWire();
  codificarComentarioComunidadeEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface AlertaAtivoComunidade {
  uid: string;
  categoria: CategoriaAlertaComunidade_Enum;
  detalhe: string;
  autor_id_publico: string;
  autor_nome_publico: string;
  criado_em: string;
  confirmadores_uids: string[];
}

export function decodificarAlertaAtivoComunidadeLeitor(leitor: LeitorWire): AlertaAtivoComunidade {
  const msg: AlertaAtivoComunidade = {
    uid: "",
    categoria: 0,
    detalhe: "",
    autor_id_publico: "",
    autor_nome_publico: "",
    criado_em: "",
    confirmadores_uids: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.uid = leitor.lerString();
        break;
      case 2:
        msg.categoria = leitor.lerInt32();
        break;
      case 3:
        msg.detalhe = leitor.lerString();
        break;
      case 4:
        msg.autor_id_publico = leitor.lerString();
        break;
      case 5:
        msg.autor_nome_publico = leitor.lerString();
        break;
      case 6:
        msg.criado_em = leitor.lerString();
        break;
      case 7:
        msg.confirmadores_uids.push(leitor.lerString());
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarAlertaAtivoComunidade(bytes: Uint8Array): AlertaAtivoComunidade {
  return decodificarAlertaAtivoComunidadeLeitor(new LeitorWire(bytes));
}

export function codificarAlertaAtivoComunidadeEscritor(
  msg: AlertaAtivoComunidade,
  escritor: EscritorWire,
): void {
  if (msg.uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.uid);
  }
  if (msg.categoria !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.categoria);
  }
  if (msg.detalhe.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.detalhe);
  }
  if (msg.autor_id_publico.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.autor_id_publico);
  }
  if (msg.autor_nome_publico.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.autor_nome_publico);
  }
  if (msg.criado_em.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.criado_em);
  }
  for (const item of msg.confirmadores_uids) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(item);
  }
}

export function codificarAlertaAtivoComunidade(msg: AlertaAtivoComunidade): Uint8Array {
  const escritor = new EscritorWire();
  codificarAlertaAtivoComunidadeEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ComunidadeEscalada {
  escalada_uid: string;
  votos_grau: VotoGrauComunidade[];
  comentarios: ComentarioComunidade[];
  alertas_ativos: AlertaAtivoComunidade[];
}

export function decodificarComunidadeEscaladaLeitor(leitor: LeitorWire): ComunidadeEscalada {
  const msg: ComunidadeEscalada = {
    escalada_uid: "",
    votos_grau: [],
    comentarios: [],
    alertas_ativos: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.escalada_uid = leitor.lerString();
        break;
      case 2:
        msg.votos_grau.push(decodificarVotoGrauComunidadeLeitor(leitor.criarSubleitor()));
        break;
      case 3:
        msg.comentarios.push(decodificarComentarioComunidadeLeitor(leitor.criarSubleitor()));
        break;
      case 4:
        msg.alertas_ativos.push(decodificarAlertaAtivoComunidadeLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarComunidadeEscalada(bytes: Uint8Array): ComunidadeEscalada {
  return decodificarComunidadeEscaladaLeitor(new LeitorWire(bytes));
}

export function codificarComunidadeEscaladaEscritor(
  msg: ComunidadeEscalada,
  escritor: EscritorWire,
): void {
  if (msg.escalada_uid.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.escalada_uid);
  }
  for (const item of msg.votos_grau) {
    escritor.escreverSubmensagem(2, (sub) => codificarVotoGrauComunidadeEscritor(item, sub));
  }
  for (const item of msg.comentarios) {
    escritor.escreverSubmensagem(3, (sub) => codificarComentarioComunidadeEscritor(item, sub));
  }
  for (const item of msg.alertas_ativos) {
    escritor.escreverSubmensagem(4, (sub) => codificarAlertaAtivoComunidadeEscritor(item, sub));
  }
}

export function codificarComunidadeEscalada(msg: ComunidadeEscalada): Uint8Array {
  const escritor = new EscritorWire();
  codificarComunidadeEscaladaEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface ComunidadePico {
  pico_id: string;
  gerado_em: string;
  escaladas: ComunidadeEscalada[];
}

export function decodificarComunidadePicoLeitor(leitor: LeitorWire): ComunidadePico {
  const msg: ComunidadePico = {
    pico_id: "",
    gerado_em: "",
    escaladas: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.pico_id = leitor.lerString();
        break;
      case 2:
        msg.gerado_em = leitor.lerString();
        break;
      case 3:
        msg.escaladas.push(decodificarComunidadeEscaladaLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarComunidadePico(bytes: Uint8Array): ComunidadePico {
  return decodificarComunidadePicoLeitor(new LeitorWire(bytes));
}

export function codificarComunidadePicoEscritor(
  msg: ComunidadePico,
  escritor: EscritorWire,
): void {
  if (msg.pico_id.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.pico_id);
  }
  if (msg.gerado_em.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.gerado_em);
  }
  for (const item of msg.escaladas) {
    escritor.escreverSubmensagem(3, (sub) => codificarComunidadeEscaladaEscritor(item, sub));
  }
}

export function codificarComunidadePico(msg: ComunidadePico): Uint8Array {
  const escritor = new EscritorWire();
  codificarComunidadePicoEscritor(msg, escritor);
  return escritor.finalizar();
}
