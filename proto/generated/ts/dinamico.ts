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

export const TipoArtefatoDinamico_Enum = {
  INDEFINIDO: 0,
  PREVISAO: 1,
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

export interface ResumoDiaPrevisao {
  data_local: string;
  modelos_com_chuva: number;
  total_modelos: number;
  chuva_min_mm: number;
  chuva_mediana_mm: number;
  chuva_max_mm: number;
  temp_min_c: number;
  temp_max_c: number;
}

export function decodificarResumoDiaPrevisaoLeitor(leitor: LeitorWire): ResumoDiaPrevisao {
  const msg: ResumoDiaPrevisao = {
    data_local: "",
    modelos_com_chuva: 0,
    total_modelos: 0,
    chuva_min_mm: 0,
    chuva_mediana_mm: 0,
    chuva_max_mm: 0,
    temp_min_c: 0,
    temp_max_c: 0,
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.data_local = leitor.lerString();
        break;
      case 2:
        msg.modelos_com_chuva = leitor.lerInt32();
        break;
      case 3:
        msg.total_modelos = leitor.lerInt32();
        break;
      case 4:
        msg.chuva_min_mm = leitor.lerFloat();
        break;
      case 5:
        msg.chuva_mediana_mm = leitor.lerFloat();
        break;
      case 6:
        msg.chuva_max_mm = leitor.lerFloat();
        break;
      case 7:
        msg.temp_min_c = leitor.lerFloat();
        break;
      case 8:
        msg.temp_max_c = leitor.lerFloat();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarResumoDiaPrevisao(bytes: Uint8Array): ResumoDiaPrevisao {
  return decodificarResumoDiaPrevisaoLeitor(new LeitorWire(bytes));
}

export function codificarResumoDiaPrevisaoEscritor(
  msg: ResumoDiaPrevisao,
  escritor: EscritorWire,
): void {
  if (msg.data_local.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.data_local);
  }
  if (msg.modelos_com_chuva !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.modelos_com_chuva);
  }
  if (msg.total_modelos !== 0) {
    escritor.escreverTag(3, 0);
    escritor.escreverInt32(msg.total_modelos);
  }
  if (!Object.is(msg.chuva_min_mm, 0)) {
    escritor.escreverTag(4, 5);
    escritor.escreverFloat(msg.chuva_min_mm);
  }
  if (!Object.is(msg.chuva_mediana_mm, 0)) {
    escritor.escreverTag(5, 5);
    escritor.escreverFloat(msg.chuva_mediana_mm);
  }
  if (!Object.is(msg.chuva_max_mm, 0)) {
    escritor.escreverTag(6, 5);
    escritor.escreverFloat(msg.chuva_max_mm);
  }
  if (!Object.is(msg.temp_min_c, 0)) {
    escritor.escreverTag(7, 5);
    escritor.escreverFloat(msg.temp_min_c);
  }
  if (!Object.is(msg.temp_max_c, 0)) {
    escritor.escreverTag(8, 5);
    escritor.escreverFloat(msg.temp_max_c);
  }
}

export function codificarResumoDiaPrevisao(msg: ResumoDiaPrevisao): Uint8Array {
  const escritor = new EscritorWire();
  codificarResumoDiaPrevisaoEscritor(msg, escritor);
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

export interface ResumoDinamicoPico {
  pico_id: string;
  atualizado_em: string;
  alerta_inmet_maximo: NivelAlertaInmet_Enum;
  dias_previsao: ResumoDiaPrevisao[];
  arquivos: ArtefatoDinamicoPico[];
}

export function decodificarResumoDinamicoPicoLeitor(leitor: LeitorWire): ResumoDinamicoPico {
  const msg: ResumoDinamicoPico = {
    pico_id: "",
    atualizado_em: "",
    alerta_inmet_maximo: 0,
    dias_previsao: [],
    arquivos: [],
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
      case 5:
        msg.dias_previsao.push(decodificarResumoDiaPrevisaoLeitor(leitor.criarSubleitor()));
        break;
      case 6:
        msg.arquivos.push(decodificarArtefatoDinamicoPicoLeitor(leitor.criarSubleitor()));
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
  for (const item of msg.dias_previsao) {
    escritor.escreverSubmensagem(5, (sub) => codificarResumoDiaPrevisaoEscritor(item, sub));
  }
  for (const item of msg.arquivos) {
    escritor.escreverSubmensagem(6, (sub) => codificarArtefatoDinamicoPicoEscritor(item, sub));
  }
}

export function codificarResumoDinamicoPico(msg: ResumoDinamicoPico): Uint8Array {
  const escritor = new EscritorWire();
  codificarResumoDinamicoPicoEscritor(msg, escritor);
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
}

export function codificarIndiceDinamico(msg: IndiceDinamico): Uint8Array {
  const escritor = new EscritorWire();
  codificarIndiceDinamicoEscritor(msg, escritor);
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

export interface SeriePrevisaoFonte {
  fonte_id: string;
  nome_fonte: string;
  coletado_em: string;
  rodada_modelo_utc: string;
  inicio_utc: string;
  passo_horas: number;
  horizonte_horas: number;
  resolucao_nativa_horas: number;
  temp_c: number[];
  ponto_orvalho_c: number[];
  umidade_pct: number[];
  chuva_mm: number[];
  prob_chuva_pct: number[];
  vento_kmh: number[];
  rajada_kmh: number[];
  vento_dir_graus: number[];
  radiacao_solar_wm2: number[];
  codigo_wmo: number[];
  indice_uv: number[];
  indice_uv_ceu_limpo: number[];
  neblina_pct: number[];
}

export function decodificarSeriePrevisaoFonteLeitor(leitor: LeitorWire): SeriePrevisaoFonte {
  const msg: SeriePrevisaoFonte = {
    fonte_id: "",
    nome_fonte: "",
    coletado_em: "",
    rodada_modelo_utc: "",
    inicio_utc: "",
    passo_horas: 0,
    horizonte_horas: 0,
    resolucao_nativa_horas: 0,
    temp_c: [],
    ponto_orvalho_c: [],
    umidade_pct: [],
    chuva_mm: [],
    prob_chuva_pct: [],
    vento_kmh: [],
    rajada_kmh: [],
    vento_dir_graus: [],
    radiacao_solar_wm2: [],
    codigo_wmo: [],
    indice_uv: [],
    indice_uv_ceu_limpo: [],
    neblina_pct: [],
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.fonte_id = leitor.lerString();
        break;
      case 2:
        msg.nome_fonte = leitor.lerString();
        break;
      case 3:
        msg.coletado_em = leitor.lerString();
        break;
      case 4:
        msg.rodada_modelo_utc = leitor.lerString();
        break;
      case 5:
        msg.inicio_utc = leitor.lerString();
        break;
      case 6:
        msg.passo_horas = leitor.lerInt32();
        break;
      case 7:
        msg.horizonte_horas = leitor.lerInt32();
        break;
      case 8:
        msg.resolucao_nativa_horas = leitor.lerInt32();
        break;
      case 9:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.temp_c.push(sub.lerFloat());
        } else {
          msg.temp_c.push(leitor.lerFloat());
        }
        break;
      case 10:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.ponto_orvalho_c.push(sub.lerFloat());
        } else {
          msg.ponto_orvalho_c.push(leitor.lerFloat());
        }
        break;
      case 11:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.umidade_pct.push(sub.lerFloat());
        } else {
          msg.umidade_pct.push(leitor.lerFloat());
        }
        break;
      case 12:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.chuva_mm.push(sub.lerFloat());
        } else {
          msg.chuva_mm.push(leitor.lerFloat());
        }
        break;
      case 13:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.prob_chuva_pct.push(sub.lerFloat());
        } else {
          msg.prob_chuva_pct.push(leitor.lerFloat());
        }
        break;
      case 14:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.vento_kmh.push(sub.lerFloat());
        } else {
          msg.vento_kmh.push(leitor.lerFloat());
        }
        break;
      case 15:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.rajada_kmh.push(sub.lerFloat());
        } else {
          msg.rajada_kmh.push(leitor.lerFloat());
        }
        break;
      case 16:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.vento_dir_graus.push(sub.lerFloat());
        } else {
          msg.vento_dir_graus.push(leitor.lerFloat());
        }
        break;
      case 17:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.radiacao_solar_wm2.push(sub.lerFloat());
        } else {
          msg.radiacao_solar_wm2.push(leitor.lerFloat());
        }
        break;
      case 18:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.codigo_wmo.push(sub.lerSint32());
        } else {
          msg.codigo_wmo.push(leitor.lerSint32());
        }
        break;
      case 19:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.indice_uv.push(sub.lerFloat());
        } else {
          msg.indice_uv.push(leitor.lerFloat());
        }
        break;
      case 20:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.indice_uv_ceu_limpo.push(sub.lerFloat());
        } else {
          msg.indice_uv_ceu_limpo.push(leitor.lerFloat());
        }
        break;
      case 21:
        if (wireType === 2) {
          const sub = leitor.criarSubleitor();
          while (sub.possuiMaisBytes()) msg.neblina_pct.push(sub.lerFloat());
        } else {
          msg.neblina_pct.push(leitor.lerFloat());
        }
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarSeriePrevisaoFonte(bytes: Uint8Array): SeriePrevisaoFonte {
  return decodificarSeriePrevisaoFonteLeitor(new LeitorWire(bytes));
}

export function codificarSeriePrevisaoFonteEscritor(
  msg: SeriePrevisaoFonte,
  escritor: EscritorWire,
): void {
  if (msg.fonte_id.length > 0) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(msg.fonte_id);
  }
  if (msg.nome_fonte.length > 0) {
    escritor.escreverTag(2, 2);
    escritor.escreverString(msg.nome_fonte);
  }
  if (msg.coletado_em.length > 0) {
    escritor.escreverTag(3, 2);
    escritor.escreverString(msg.coletado_em);
  }
  if (msg.rodada_modelo_utc.length > 0) {
    escritor.escreverTag(4, 2);
    escritor.escreverString(msg.rodada_modelo_utc);
  }
  if (msg.inicio_utc.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.inicio_utc);
  }
  if (msg.passo_horas !== 0) {
    escritor.escreverTag(6, 0);
    escritor.escreverInt32(msg.passo_horas);
  }
  if (msg.horizonte_horas !== 0) {
    escritor.escreverTag(7, 0);
    escritor.escreverInt32(msg.horizonte_horas);
  }
  if (msg.resolucao_nativa_horas !== 0) {
    escritor.escreverTag(8, 0);
    escritor.escreverInt32(msg.resolucao_nativa_horas);
  }
  if (msg.temp_c.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.temp_c) sub.escreverFloat(item);
    escritor.escreverTag(9, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.ponto_orvalho_c.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.ponto_orvalho_c) sub.escreverFloat(item);
    escritor.escreverTag(10, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.umidade_pct.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.umidade_pct) sub.escreverFloat(item);
    escritor.escreverTag(11, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.chuva_mm.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.chuva_mm) sub.escreverFloat(item);
    escritor.escreverTag(12, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.prob_chuva_pct.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.prob_chuva_pct) sub.escreverFloat(item);
    escritor.escreverTag(13, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.vento_kmh.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.vento_kmh) sub.escreverFloat(item);
    escritor.escreverTag(14, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.rajada_kmh.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.rajada_kmh) sub.escreverFloat(item);
    escritor.escreverTag(15, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.vento_dir_graus.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.vento_dir_graus) sub.escreverFloat(item);
    escritor.escreverTag(16, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.radiacao_solar_wm2.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.radiacao_solar_wm2) sub.escreverFloat(item);
    escritor.escreverTag(17, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.codigo_wmo.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.codigo_wmo) sub.escreverSint32(item);
    escritor.escreverTag(18, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.indice_uv.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.indice_uv) sub.escreverFloat(item);
    escritor.escreverTag(19, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.indice_uv_ceu_limpo.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.indice_uv_ceu_limpo) sub.escreverFloat(item);
    escritor.escreverTag(20, 2);
    escritor.escreverBytes(sub.finalizar());
  }
  if (msg.neblina_pct.length > 0) {
    const sub = new EscritorWire();
    for (const item of msg.neblina_pct) sub.escreverFloat(item);
    escritor.escreverTag(21, 2);
    escritor.escreverBytes(sub.finalizar());
  }
}

export function codificarSeriePrevisaoFonte(msg: SeriePrevisaoFonte): Uint8Array {
  const escritor = new EscritorWire();
  codificarSeriePrevisaoFonteEscritor(msg, escritor);
  return escritor.finalizar();
}

export interface PrevisaoPicoDetalhada {
  pico_id: string;
  gerado_em: string;
  alertas_inmet: AlertaOficialInmet[];
  series: SeriePrevisaoFonte[];
}

export function decodificarPrevisaoPicoDetalhadaLeitor(leitor: LeitorWire): PrevisaoPicoDetalhada {
  const msg: PrevisaoPicoDetalhada = {
    pico_id: "",
    gerado_em: "",
    alertas_inmet: [],
    series: [],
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
        msg.alertas_inmet.push(decodificarAlertaOficialInmetLeitor(leitor.criarSubleitor()));
        break;
      case 4:
        msg.series.push(decodificarSeriePrevisaoFonteLeitor(leitor.criarSubleitor()));
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarPrevisaoPicoDetalhada(bytes: Uint8Array): PrevisaoPicoDetalhada {
  return decodificarPrevisaoPicoDetalhadaLeitor(new LeitorWire(bytes));
}

export function codificarPrevisaoPicoDetalhadaEscritor(
  msg: PrevisaoPicoDetalhada,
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
  for (const item of msg.alertas_inmet) {
    escritor.escreverSubmensagem(3, (sub) => codificarAlertaOficialInmetEscritor(item, sub));
  }
  for (const item of msg.series) {
    escritor.escreverSubmensagem(4, (sub) => codificarSeriePrevisaoFonteEscritor(item, sub));
  }
}

export function codificarPrevisaoPicoDetalhada(msg: PrevisaoPicoDetalhada): Uint8Array {
  const escritor = new EscritorWire();
  codificarPrevisaoPicoDetalhadaEscritor(msg, escritor);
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
