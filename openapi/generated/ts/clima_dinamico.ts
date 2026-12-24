// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://dinamico.arestaclimb.com";
export const ROTA_OBTER_LICENCA_DINAMICO = "/LICENCA.txt";
export const ROTA_OBTER_INDICE_DINAMICO = "/v1/indice.binarypb";
export const ROTA_OBTER_PREVISAO_PICO = "/v1/picos/{pico_id}/previsao.binarypb";
export const ROTA_OBTER_COMUNIDADE_PICO = "/v1/picos/{pico_id}/comunidade.binarypb";
export const ROTA_OBTER_COMUNIDADE_PICO_YAML = "/v1/picos/{pico_id}/comunidade.yaml";

export interface CoordenadaPicoSnapshotR2 {
  pico_id: string;
  latitude: number;
  longitude: number;
  altitude_m: number | null;
}

export interface SeriePrevisaoHistoricoR2 {
  fonte_id: string;
  nome_fonte: string;
  coletado_em: string;
  rodada_modelo_utc: string;
  inicio_utc: string;
  passo_horas: number;
  horizonte_horas: number;
  resolucao_nativa_horas: number;
  temp_c?: (number | null)[];
  ponto_orvalho_c?: (number | null)[];
  umidade_pct?: (number | null)[];
  chuva_mm?: (number | null)[];
  prob_chuva_pct?: (number | null)[];
  vento_kmh?: (number | null)[];
  rajada_kmh?: (number | null)[];
  vento_dir_graus?: (number | null)[];
  radiacao_solar_wm2?: (number | null)[];
  codigo_wmo?: (number | null)[];
  indice_uv?: (number | null)[];
  indice_uv_ceu_limpo?: (number | null)[];
  neblina_pct?: (number | null)[];
  temp_p10_c?: (number | null)[];
  temp_p50_c?: (number | null)[];
  temp_p90_c?: (number | null)[];
  chuva_p10_mm?: (number | null)[];
  chuva_p25_mm?: (number | null)[];
  chuva_p50_mm?: (number | null)[];
  chuva_p75_mm?: (number | null)[];
  chuva_p90_mm?: (number | null)[];
  chuva_imerg_mm?: (number | null)[];
  chuva_imerg_p50_mm?: (number | null)[];
  chuva_imerg_p90_mm?: (number | null)[];
  vento_p90_kmh?: (number | null)[];
  cobertura_nuvens_pct?: (number | null)[];
  nuvens_baixas_pct?: (number | null)[];
  radiacao_solar_direta_wm2?: (number | null)[];
  pressao_nivel_mar_hpa?: (number | null)[];
}

export interface RodadaPrevisaoPicoR2 {
  coletado_em: string;
  fonte_id: string;
  previsoes_por_pico: Record<string, SeriePrevisaoHistoricoR2>;
}

export interface ArquivoDiarioPrevisoesR2 {
  versao_schema: number;
  data_utc: string;
  gerado_em: string;
  weathernext_completo?: boolean;
  picos_coordenadas: CoordenadaPicoSnapshotR2[];
  rodadas: RodadaPrevisaoPicoR2[];
}

export interface ObservacaoCemadenPicoR2 {
  status: "medido" | "sem_medicao" | "sem_pluviometro";
  mm_10m?: number | null;
  acc_1h?: number | null;
  acc_24h?: number | null;
  idade_min?: number | null;
  estacao_id?: number | null;
  estacao_nome?: string | null;
  distancia_km?: number | null;
  leitura_em?: string | null;
}

export interface ObservacaoRadarPicoR2 {
  coberto: boolean;
  baixa_altitude: boolean;
  taxa_mm_h?: number | null;
  deslocamento_rumo_graus?: number | null;
  deslocamento_kmh?: number | null;
}

export interface TickTempoRealObservacaoR2 {
  coletado_em: string;
  cemaden_por_pico: Record<string, ObservacaoCemadenPicoR2>;
  radar_por_pico: Record<string, ObservacaoRadarPicoR2>;
}

export interface QuadroPardigObservacaoR2 {
  quadro_utc: string;
  coletado_em: string;
  precipitacao_mm_por_pico: Record<string, number | null>;
}

export interface AlertaInmetHistoricoR2 {
  id_aviso: string;
  nivel: "PERIGO_POTENCIAL" | "PERIGO" | "GRANDE_PERIGO";
  evento: string;
  inicio_utc: string;
  fim_utc: string;
  descricao?: string | null;
  riscos?: string[];
  picos_afetados: string[];
  coletado_em: string;
}

export interface ArquivoDiarioObservacoesR2 {
  versao_schema: number;
  data_utc: string;
  gerado_em: string;
  pardig_completo: boolean;
  picos_coordenadas: CoordenadaPicoSnapshotR2[];
  ticks_tempo_real: TickTempoRealObservacaoR2[];
  quadros_pardig: QuadroPardigObservacaoR2[];
  alertas_inmet: AlertaInmetHistoricoR2[];
}
