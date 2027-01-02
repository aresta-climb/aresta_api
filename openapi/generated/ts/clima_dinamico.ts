// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://dinamico.arestaclimb.com";
export const ROTA_OBTER_LICENCA_DINAMICO = "/LICENCA.txt";
export const ROTA_OBTER_INDICE_DINAMICO = "/v1/indice.binarypb";
export const ROTA_OBTER_INDICE_DINAMICO_SEM_WN3 = "/v1/sem_wn3/indice.binarypb";
export const ROTA_OBTER_INDICE_CONSENSO_JSON = "/v2/consenso/indice.json";
export const ROTA_OBTER_INDICE_CONSENSO_SEM_WN3_JSON = "/v2/consenso/sem_wn3/indice.json";
export const ROTA_OBTER_SHARD_CONSENSO_BINARYPB = "/v2/consenso/shards/{shard_id}.binarypb";
export const ROTA_OBTER_SHARD_CONSENSO_SEM_WN3_BINARYPB = "/v2/consenso/sem_wn3/shards/{shard_id}.binarypb";
export const ROTA_OBTER_SHARD_CONSENSO_JSON = "/v2/consenso/shards/{shard_id}.json";
export const ROTA_OBTER_SHARD_CONSENSO_SEM_WN3_JSON = "/v2/consenso/sem_wn3/shards/{shard_id}.json";
export const ROTA_OBTER_ESTADO_CONSENSO_META = "/v2/meta/estado_consenso.binarypb";
export const ROTA_OBTER_ESTADO_CONSENSO_SEM_WN3_META = "/v2/meta/estado_consenso_sem_wn3.binarypb";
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

export interface SerieCelulaPrevisaoR2 {
  fonte_id: "open_meteo_ecmwf_ifs" | "open_meteo_ecmwf_aifs" | "open_meteo_gfs" | "open_meteo_icon" | "open_meteo_ukmo" | "open_meteo_gem" | "met_norway" | "weathernext_3";
  nome_fonte: string;
  coletado_em: string;
  rodada_modelo_utc: string;
  inicio_utc: string;
  passo_horas: number;
  horizonte_horas: number;
  resolucao_nativa_horas: number;
  latitude_celula: number;
  longitude_celula: number;
  altitude_modelo_m: number | null;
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

export interface MicroArquivoPrevisaoR2 {
  versao_schema: number;
  data_utc: string;
  coletado_em: string;
  fonte_id: "open_meteo_ecmwf_ifs" | "open_meteo_ecmwf_aifs" | "open_meteo_gfs" | "open_meteo_icon" | "open_meteo_ukmo" | "open_meteo_gem" | "met_norway" | "weathernext_3";
  grade_graus: number;
  escopo: "publico" | "calibracao";
  migrado_de_v1?: boolean;
  previsoes_por_celula: Record<string, SerieCelulaPrevisaoR2>;
}

export interface SnapshotCemadenNacionalR2 {
  idestacao: number[];
  mm_10m: (number | null)[];
  acc_1h: (number | null)[];
  acc_3h: (number | null)[];
  acc_6h: (number | null)[];
  acc_12h: (number | null)[];
  acc_24h: (number | null)[];
  acc_48h: (number | null)[];
  acc_72h: (number | null)[];
  acc_96h: (number | null)[];
  idade_min: (number | null)[];
  leitura_em: (string | null)[];
  ufs_falhas: string[];
}

export interface FocoIncendioCompactoR2 {
  lat: number;
  lon: number;
  frp_mw: number;
  confianca: string | null;
}

export interface ResumoBolhasIncendioR2 {
  total_focos: number;
  fonte_satelite?: string | null;
  coletado_em?: string;
  focos: FocoIncendioCompactoR2[];
}

export interface MicroArquivoTempoRealR2 {
  versao_schema: number;
  data_utc: string;
  coletado_em: string;
  migrado_de_v1?: boolean;
  cemaden_nacional: SnapshotCemadenNacionalR2;
  radar_por_pico: Record<string, ObservacaoRadarPicoR2>;
  bolhas_incendio_resumo: ResumoBolhasIncendioR2 | null;
}

export interface MicroArquivoRadarCalibracaoR2 {
  versao_schema: number;
  data_utc: string;
  coletado_em: string;
  radar_por_ponto: Record<string, ObservacaoRadarPicoR2>;
}

export interface EstacaoCadastroCemadenR2 {
  idestacao: number;
  codestacao: string | null;
  nomeestacao: string;
  uf: string;
  cidade: string | null;
  latitude: number;
  longitude: number;
  idtipoestacao: number | null;
  tipoestacao: string | null;
  status: number;
}

export interface SnapshotCadastroCemadenR2 {
  versao_schema: number;
  data_utc: string;
  coletado_em: string;
  total_estacoes: number;
  estacoes: EstacaoCadastroCemadenR2[];
}

export interface MicroArquivoPardigR2 {
  versao_schema: number;
  data_utc: string;
  quadro_utc: string;
  coletado_em: string;
  escopo: "publico" | "calibracao";
  migrado_de_v1?: boolean;
  precipitacao_mm_por_ponto: Record<string, number | null>;
}

export interface MicroArquivoAvisosInmetR2 {
  versao_schema: number;
  data_utc: string;
  coletado_em: string;
  hash_avisos: string;
  migrado_de_v1?: boolean;
  alertas: AlertaInmetHistoricoR2[];
}

export interface PontoCatalogoDiaR2 {
  id: string;
  tipo: "pico_publico" | "estacao_cemaden" | "estacao_inmet" | "residencia_camera";
  rotulo?: string;
  uf?: string;
  latitude: number;
  longitude: number;
  altitude_m: number | null;
  estacao_cemaden_id?: number | null;
  estacao_inmet_codigo?: string | null;
  celulas_por_fonte: Record<string, string>;
  escopo_por_fonte?: Record<string, "publico" | "calibracao">;
}

export interface CatalogoPontosDiaR2 {
  versao_schema: number;
  data_utc: string;
  gerado_em: string;
  escopo: "publico" | "calibracao";
  migrado_de_v1?: boolean;
  pontos: PontoCatalogoDiaR2[];
}

export interface EntradaTarArquivoFrio {
  caminho: string;
  offset_dados: number;
  tamanho_bytes: number;
}

export interface PacoteTarArquivoFrio {
  drive_file_id: string;
  nome_arquivo: string;
  tamanho_bytes: number;
  sha256: string;
  entradas: EntradaTarArquivoFrio[];
}

export interface IndiceTarArquivoFrio {
  versao_schema: number;
  data_utc: string;
  gerado_em: string;
  pacotes: Record<string, PacoteTarArquivoFrio>;
}

export interface EstadoSincronizacaoInmetAnoR2 {
  ano: number;
  last_modified: string | null;
  content_length: number | null;
  etag: string | null;
  sha256: string | null;
  drive_file_id: string | null;
  nome_arquivo: string | null;
  sincronizado_em: string | null;
}

export interface EstadoArquivamentoFrioR2 {
  versao_schema: number;
  atualizado_em: string;
  ultima_data_arquivada_drive_utc: string | null;
  datas_arquivadas_drive?: string[];
  inmet_por_ano: Record<string, EstadoSincronizacaoInmetAnoR2>;
}

export interface MetadadoShardConsensoJson {
  url: string;
}

export interface ResumoDiaConsensoMapaJson {
  p_chuva_2mm: number | null;
  chuva_mm: number | null;
  p_raio_25km: number | null;
  t_min_c: number | null;
  t_max_c: number | null;
}

export interface ResumoConsensoPicoMapaJson {
  shard_id: number;
  chuva_passada_24h_mm: number | null;
  chuva_passada_72h_mm: number | null;
  dias: ResumoDiaConsensoMapaJson[];
}

export interface IndiceConsensoClimaJson {
  versao_schema: number;
  gerado_em: string;
  data_inicial_local: string;
  inclui_weathernext_3: boolean;
  degradado: boolean;
  licenca_url: string;
  shards: Record<string, MetadadoShardConsensoJson>;
  picos: Record<string, ResumoConsensoPicoMapaJson>;
}

export interface BlocoChuvaObservada6hJson {
  inicio_utc_s: number;
  mm: number | null;
  prob_0p2mm: number | null;
  prob_2mm: number | null;
  prob_10mm: number | null;
  proveniencia: "hibrido_cemaden" | "satelite_completo" | "satelite_merge_pardig" | "satelite_merge_recente" | "indisponivel";
}

export interface BlocoChuvaConsenso6hJson {
  inicio_utc_s: number;
  mm_esperado: number | null;
  mm_p90: number | null;
  prob_0p2mm: number | null;
  prob_2mm: number | null;
  prob_10mm: number | null;
}

export interface DiaChuvaConsenso24hJson {
  data_local: string;
  mm_esperado: number | null;
  mm_p90: number | null;
  prob_0p2mm: number | null;
  prob_2mm: number | null;
  prob_10mm: number | null;
}

export interface SerieAtmosferaSecagemJson {
  timestamp_utc_s: number[];
  temp_c: (number | null)[];
  ponto_orvalho_c: (number | null)[];
  umidade_pct: (number | null)[];
  vpd_kpa: (number | null)[];
  vento_kmh: (number | null)[];
  direcao_vento_graus: (number | null)[];
  radiacao_solar_wm2: (number | null)[];
  transmissividade_solar: (number | null)[];
  evaporacao_potencial_mm_h: (number | null)[];
}

export interface BlocoRaiosConsenso6hJson {
  inicio_utc_s: number;
  prob_raio_25km_n2: number | null;
  prob_raio_15km_n2: number | null;
  prob_tempestade_25km_n10: number | null;
}

export interface ResumoRaiosDiurnoJson {
  data_local: string;
  prob_raio_25km_n2: number | null;
  prob_raio_15km_n2: number | null;
  prob_tempestade_25km_n10: number | null;
}

export interface ConsensoClimaPicoJson {
  gerado_em: string;
  degradado: boolean;
  chuva_passada_24h_mm: number | null;
  chuva_passada_48h_mm: number | null;
  chuva_passada_72h_mm: number | null;
  chuva_passada_120h_mm: number | null;
  chuva_passada_6h: BlocoChuvaObservada6hJson[];
  atmosfera_passada_3h: SerieAtmosferaSecagemJson;
  chuva_futura_6h: BlocoChuvaConsenso6hJson[];
  chuva_futura_24h: DiaChuvaConsenso24hJson[];
  atmosfera_futura: SerieAtmosferaSecagemJson;
  raios_futuros_6h: BlocoRaiosConsenso6hJson[];
  raios_diurnos: ResumoRaiosDiurnoJson[];
}

export interface ShardConsensoClimaJson {
  versao_schema: number;
  shard_id: number;
  gerado_em: string;
  inclui_weathernext_3: boolean;
  versao_modelos: string;
  picos: Record<string, ConsensoClimaPicoJson>;
}
