// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co";
export const ROTA_CONSULTAR_ESTADO_CLIMA_PICOS = "/rest/v1/estado_clima_picos";
export const ROTA_CONSULTAR_SNAPSHOTS_ALTIMETRIA_PICOS = "/rest/v1/snapshots_altimetria_picos";
export const ROTA_CONSULTAR_SNAPSHOTS_MALHA_VIARIA_PICOS = "/rest/v1/snapshots_malha_viaria_picos";
export const ROTA_CONSULTAR_HISTORICO_CHUVA_PICOS = "/rest/v1/historico_chuva_picos";
export const ROTA_REGISTRAR_HISTORICO_CHUVA_PICOS = "/rest/v1/rpc/registrar_historico_chuva_picos";
export const ROTA_ROTACIONAR_ESTADO_CLIMA_PICOS = "/rest/v1/rpc/rotacionar_estado_clima_picos";
export const ROTA_ROTACIONAR_SNAPSHOT_ALTIMETRIA_PICOS = "/rest/v1/rpc/rotacionar_snapshot_altimetria_picos";
export const ROTA_ROTACIONAR_SNAPSHOT_MALHA_VIARIA_PICOS = "/rest/v1/rpc/rotacionar_snapshot_malha_viaria_picos";
export const ROTA_SINCRONIZAR_CLIMA_PICOS = "/functions/v1/sincronizar-clima-picos";

export interface EstadoFonteJson {
  status: "ok" | "parcial" | "falha";
  verificado_em: string;
  detalhe: string;
}

export interface CotaAltimetricaDem {
  altitude_ponto_m?: number;
  altitude_base_m: number;
  altitude_pico_m: number;
  dimensao_grade?: number;
  raio_grade_graus?: number;
  grade_dem_m?: number[];
}

export interface EventoChuvaJson {
  data: string;
  mm: number;
  bolha_id?: string;
}

export interface RastroPassadoJson {
  horas_atras: number;
  contorno: number[][];
}

export interface BolhaChuvaJson {
  id: string;
  lat: number;
  lon: number;
  intensidade_mm_h: number;
  vento_rumo_graus: number;
  vento_kmh: number;
  deslocamento_rumo_graus: number;
  deslocamento_kmh: number;
  fonte_deslocamento: "radar" | "indisponivel";
  contorno_externo: number[][];
  nucleos_intensos?: number[][][];
  rastros_passados?: RastroPassadoJson[];
}

export interface BolhaIncendioJson {
  id: string;
  lat: number;
  lon: number;
  potencia_frp_mw: number;
  total_focos: number;
  vento_rumo_graus: number;
  vento_kmh: number;
  fonte_satelite: string;
  contorno_externo: number[][];
  nucleos_intensos?: number[][][];
}

export interface RodoviaMalhaViariaJson {
  classe: "principal" | "secundaria";
  nivel: number;
  codigo: string;
  poligono: number[][];
}

export interface LinhaHistoricoChuvaPico {
  pico_id: string;
  data: string;
  status: "medido" | "sem_medicao" | "sem_pluviometro";
  mm?: number;
  estacao_id?: number;
  estacao_nome?: string;
  distancia_km?: number;
  leitura_em?: string;
  registrado_em: string;
}

export interface ParametrosRegistrarHistoricoChuva {
  p_registros: LinhaHistoricoChuvaPico[];
}

export interface Chuva24hPicoJson {
  status: "medido" | "sem_medicao" | "sem_pluviometro";
  mm?: number;
  estacao_nome?: string;
  distancia_km?: number;
  leitura_em?: string;
}

export interface LinhaEstadoClimaPicos {
  slot?: "atual" | "copia_seguranca";
  gerado_em: string;
  bolhas_chuva?: BolhaChuvaJson[];
  bolhas_incendio?: BolhaIncendioJson[];
  chuva_por_pico?: Record<string, EventoChuvaJson[]>;
  chuva_24h_por_pico?: Record<string, Chuva24hPicoJson>;
  picos_sob_radar?: string[];
  saude_fontes?: Record<string, EstadoFonteJson>;
  atualizado_em?: string;
}

export interface LinhaSnapshotAltimetriaPicos {
  slot?: "atual" | "copia_seguranca";
  gerado_em?: string;
  altimetria_por_pico?: Record<string, CotaAltimetricaDem>;
  atualizado_em?: string;
}

export interface LinhaSnapshotMalhaViariaPicos {
  slot?: "atual" | "copia_seguranca";
  gerado_em?: string;
  versao_hash?: string;
  rodovias?: RodoviaMalhaViariaJson[];
  atualizado_em?: string;
}

export interface ParametrosRotacionarEstadoClima {
  p_gerado_em: string;
  p_bolhas_chuva: BolhaChuvaJson[];
  p_chuva_por_pico: Record<string, EventoChuvaJson[]>;
  p_chuva_24h_por_pico: Record<string, Chuva24hPicoJson>;
  p_picos_sob_radar: string[];
  p_bolhas_incendio: BolhaIncendioJson[];
  p_saude_fontes: Record<string, EstadoFonteJson>;
}

export interface ParametrosRotacionarAltimetria {
  p_gerado_em: string;
  p_altimetria_por_pico: Record<string, CotaAltimetricaDem>;
}

export interface ParametrosRotacionarMalhaViaria {
  p_gerado_em: string;
  p_versao_hash: string;
  p_rodovias: RodoviaMalhaViariaJson[];
}

export interface RespostaSincronizarClimaPicos {
  sucesso: boolean;
  gerado_em?: string;
  total_picos?: number;
  novos_picos_altimetria?: number;
  altimetria_rotacionada?: boolean;
  malha_viaria_rotacionada?: boolean;
  bolhas_ativas?: number;
  bolhas_incendio_ativas?: number;
  picos_com_chuva_recente?: number;
  picos_sem_pluviometro?: number;
  dias_historico_registrados?: number;
  fontes_degradadas?: string[];
  saude_fontes?: Record<string, EstadoFonteJson>;
  erro?: string;
  detalhe?: string;
}
