# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from typing import Literal, NotRequired, TypedDict

URL_SERVIDOR_PADRAO: str = "https://dinamico.arestaclimb.com"
ROTA_OBTER_LICENCA_DINAMICO: str = "/LICENCA.txt"
ROTA_OBTER_INDICE_DINAMICO: str = "/v1/indice.binarypb"
ROTA_OBTER_PREVISAO_PICO: str = "/v1/picos/{pico_id}/previsao.binarypb"
ROTA_OBTER_COMUNIDADE_PICO: str = "/v1/picos/{pico_id}/comunidade.binarypb"
ROTA_OBTER_COMUNIDADE_PICO_YAML: str = "/v1/picos/{pico_id}/comunidade.yaml"


class CoordenadaPicoSnapshotR2(TypedDict):
    """Schema OpenAPI `CoordenadaPicoSnapshotR2`."""

    pico_id: str
    latitude: float
    longitude: float
    altitude_m: float | None


class SeriePrevisaoHistoricoR2(TypedDict):
    """Schema OpenAPI `SeriePrevisaoHistoricoR2`."""

    fonte_id: str
    nome_fonte: str
    coletado_em: str
    rodada_modelo_utc: str
    inicio_utc: str
    passo_horas: int
    horizonte_horas: int
    resolucao_nativa_horas: int
    temp_c: NotRequired[list[float | None]]
    ponto_orvalho_c: NotRequired[list[float | None]]
    umidade_pct: NotRequired[list[float | None]]
    chuva_mm: NotRequired[list[float | None]]
    prob_chuva_pct: NotRequired[list[float | None]]
    vento_kmh: NotRequired[list[float | None]]
    rajada_kmh: NotRequired[list[float | None]]
    vento_dir_graus: NotRequired[list[float | None]]
    radiacao_solar_wm2: NotRequired[list[float | None]]
    codigo_wmo: NotRequired[list[int | None]]
    indice_uv: NotRequired[list[float | None]]
    indice_uv_ceu_limpo: NotRequired[list[float | None]]
    neblina_pct: NotRequired[list[float | None]]
    temp_p10_c: NotRequired[list[float | None]]
    temp_p50_c: NotRequired[list[float | None]]
    temp_p90_c: NotRequired[list[float | None]]
    chuva_p10_mm: NotRequired[list[float | None]]
    chuva_p25_mm: NotRequired[list[float | None]]
    chuva_p50_mm: NotRequired[list[float | None]]
    chuva_p75_mm: NotRequired[list[float | None]]
    chuva_p90_mm: NotRequired[list[float | None]]
    chuva_imerg_mm: NotRequired[list[float | None]]
    chuva_imerg_p50_mm: NotRequired[list[float | None]]
    chuva_imerg_p90_mm: NotRequired[list[float | None]]
    vento_p90_kmh: NotRequired[list[float | None]]
    cobertura_nuvens_pct: NotRequired[list[float | None]]
    nuvens_baixas_pct: NotRequired[list[float | None]]
    radiacao_solar_direta_wm2: NotRequired[list[float | None]]
    pressao_nivel_mar_hpa: NotRequired[list[float | None]]


class RodadaPrevisaoPicoR2(TypedDict):
    """Schema OpenAPI `RodadaPrevisaoPicoR2`."""

    coletado_em: str
    fonte_id: str
    previsoes_por_pico: dict[str, SeriePrevisaoHistoricoR2]


class ArquivoDiarioPrevisoesR2(TypedDict):
    """Schema OpenAPI `ArquivoDiarioPrevisoesR2`."""

    versao_schema: int
    data_utc: str
    gerado_em: str
    weathernext_completo: NotRequired[bool]
    picos_coordenadas: list[CoordenadaPicoSnapshotR2]
    rodadas: list[RodadaPrevisaoPicoR2]


class ObservacaoCemadenPicoR2(TypedDict):
    """Schema OpenAPI `ObservacaoCemadenPicoR2`."""

    status: Literal["medido", "sem_medicao", "sem_pluviometro"]
    mm_10m: NotRequired[float | None]
    acc_1h: NotRequired[float | None]
    acc_24h: NotRequired[float | None]
    idade_min: NotRequired[float | None]
    estacao_id: NotRequired[int | None]
    estacao_nome: NotRequired[str | None]
    distancia_km: NotRequired[float | None]
    leitura_em: NotRequired[str | None]


class ObservacaoRadarPicoR2(TypedDict):
    """Schema OpenAPI `ObservacaoRadarPicoR2`."""

    coberto: bool
    baixa_altitude: bool
    taxa_mm_h: NotRequired[float | None]
    deslocamento_rumo_graus: NotRequired[float | None]
    deslocamento_kmh: NotRequired[float | None]


class TickTempoRealObservacaoR2(TypedDict):
    """Schema OpenAPI `TickTempoRealObservacaoR2`."""

    coletado_em: str
    cemaden_por_pico: dict[str, ObservacaoCemadenPicoR2]
    radar_por_pico: dict[str, ObservacaoRadarPicoR2]


class QuadroPardigObservacaoR2(TypedDict):
    """Schema OpenAPI `QuadroPardigObservacaoR2`."""

    quadro_utc: str
    coletado_em: str
    precipitacao_mm_por_pico: dict[str, float | None]


class AlertaInmetHistoricoR2(TypedDict):
    """Schema OpenAPI `AlertaInmetHistoricoR2`."""

    id_aviso: str
    nivel: Literal["PERIGO_POTENCIAL", "PERIGO", "GRANDE_PERIGO"]
    evento: str
    inicio_utc: str
    fim_utc: str
    descricao: NotRequired[str | None]
    riscos: NotRequired[list[str]]
    picos_afetados: list[str]
    coletado_em: str


class ArquivoDiarioObservacoesR2(TypedDict):
    """Schema OpenAPI `ArquivoDiarioObservacoesR2`."""

    versao_schema: int
    data_utc: str
    gerado_em: str
    pardig_completo: bool
    picos_coordenadas: list[CoordenadaPicoSnapshotR2]
    ticks_tempo_real: list[TickTempoRealObservacaoR2]
    quadros_pardig: list[QuadroPardigObservacaoR2]
    alertas_inmet: list[AlertaInmetHistoricoR2]


class SerieCelulaPrevisaoR2(TypedDict):
    """Schema OpenAPI `SerieCelulaPrevisaoR2`."""

    fonte_id: Literal["open_meteo_ecmwf_ifs", "open_meteo_ecmwf_aifs", "open_meteo_gfs", "open_meteo_icon", "open_meteo_ukmo", "open_meteo_gem", "met_norway", "weathernext_3"]
    nome_fonte: str
    coletado_em: str
    rodada_modelo_utc: str
    inicio_utc: str
    passo_horas: int
    horizonte_horas: int
    resolucao_nativa_horas: int
    latitude_celula: float
    longitude_celula: float
    altitude_modelo_m: float | None
    temp_c: NotRequired[list[float | None]]
    ponto_orvalho_c: NotRequired[list[float | None]]
    umidade_pct: NotRequired[list[float | None]]
    chuva_mm: NotRequired[list[float | None]]
    prob_chuva_pct: NotRequired[list[float | None]]
    vento_kmh: NotRequired[list[float | None]]
    rajada_kmh: NotRequired[list[float | None]]
    vento_dir_graus: NotRequired[list[float | None]]
    radiacao_solar_wm2: NotRequired[list[float | None]]
    codigo_wmo: NotRequired[list[int | None]]
    indice_uv: NotRequired[list[float | None]]
    indice_uv_ceu_limpo: NotRequired[list[float | None]]
    neblina_pct: NotRequired[list[float | None]]
    temp_p10_c: NotRequired[list[float | None]]
    temp_p50_c: NotRequired[list[float | None]]
    temp_p90_c: NotRequired[list[float | None]]
    chuva_p10_mm: NotRequired[list[float | None]]
    chuva_p25_mm: NotRequired[list[float | None]]
    chuva_p50_mm: NotRequired[list[float | None]]
    chuva_p75_mm: NotRequired[list[float | None]]
    chuva_p90_mm: NotRequired[list[float | None]]
    chuva_imerg_mm: NotRequired[list[float | None]]
    chuva_imerg_p50_mm: NotRequired[list[float | None]]
    chuva_imerg_p90_mm: NotRequired[list[float | None]]
    vento_p90_kmh: NotRequired[list[float | None]]
    cobertura_nuvens_pct: NotRequired[list[float | None]]
    nuvens_baixas_pct: NotRequired[list[float | None]]
    radiacao_solar_direta_wm2: NotRequired[list[float | None]]
    pressao_nivel_mar_hpa: NotRequired[list[float | None]]


class MicroArquivoPrevisaoR2(TypedDict):
    """Schema OpenAPI `MicroArquivoPrevisaoR2`."""

    versao_schema: int
    data_utc: str
    coletado_em: str
    fonte_id: Literal["open_meteo_ecmwf_ifs", "open_meteo_ecmwf_aifs", "open_meteo_gfs", "open_meteo_icon", "open_meteo_ukmo", "open_meteo_gem", "met_norway", "weathernext_3"]
    grade_graus: float
    escopo: Literal["publico", "calibracao"]
    migrado_de_v1: NotRequired[bool]
    previsoes_por_celula: dict[str, SerieCelulaPrevisaoR2]


class SnapshotCemadenNacionalR2(TypedDict):
    """Schema OpenAPI `SnapshotCemadenNacionalR2`."""

    idestacao: list[int]
    mm_10m: list[float | None]
    acc_1h: list[float | None]
    acc_3h: list[float | None]
    acc_6h: list[float | None]
    acc_12h: list[float | None]
    acc_24h: list[float | None]
    acc_48h: list[float | None]
    acc_72h: list[float | None]
    acc_96h: list[float | None]
    idade_min: list[float | None]
    leitura_em: list[str | None]
    ufs_falhas: list[str]


class FocoIncendioCompactoR2(TypedDict):
    """Schema OpenAPI `FocoIncendioCompactoR2`."""

    lat: float
    lon: float
    frp_mw: float
    confianca: str | None


class ResumoBolhasIncendioR2(TypedDict):
    """Schema OpenAPI `ResumoBolhasIncendioR2`."""

    total_focos: int
    fonte_satelite: NotRequired[str | None]
    coletado_em: NotRequired[str]
    focos: list[FocoIncendioCompactoR2]


class MicroArquivoTempoRealR2(TypedDict):
    """Schema OpenAPI `MicroArquivoTempoRealR2`."""

    versao_schema: int
    data_utc: str
    coletado_em: str
    migrado_de_v1: NotRequired[bool]
    cemaden_nacional: SnapshotCemadenNacionalR2
    radar_por_pico: dict[str, ObservacaoRadarPicoR2]
    bolhas_incendio_resumo: ResumoBolhasIncendioR2 | None


class MicroArquivoRadarCalibracaoR2(TypedDict):
    """Schema OpenAPI `MicroArquivoRadarCalibracaoR2`."""

    versao_schema: int
    data_utc: str
    coletado_em: str
    radar_por_ponto: dict[str, ObservacaoRadarPicoR2]


class EstacaoCadastroCemadenR2(TypedDict):
    """Schema OpenAPI `EstacaoCadastroCemadenR2`."""

    idestacao: int
    codestacao: str | None
    nomeestacao: str
    uf: str
    cidade: str | None
    latitude: float
    longitude: float
    idtipoestacao: int | None
    tipoestacao: str | None
    status: int


class SnapshotCadastroCemadenR2(TypedDict):
    """Schema OpenAPI `SnapshotCadastroCemadenR2`."""

    versao_schema: int
    data_utc: str
    coletado_em: str
    total_estacoes: int
    estacoes: list[EstacaoCadastroCemadenR2]


class MicroArquivoPardigR2(TypedDict):
    """Schema OpenAPI `MicroArquivoPardigR2`."""

    versao_schema: int
    data_utc: str
    quadro_utc: str
    coletado_em: str
    escopo: Literal["publico", "calibracao"]
    migrado_de_v1: NotRequired[bool]
    precipitacao_mm_por_ponto: dict[str, float | None]


class MicroArquivoAvisosInmetR2(TypedDict):
    """Schema OpenAPI `MicroArquivoAvisosInmetR2`."""

    versao_schema: int
    data_utc: str
    coletado_em: str
    hash_avisos: str
    migrado_de_v1: NotRequired[bool]
    alertas: list[AlertaInmetHistoricoR2]


class PontoCatalogoDiaR2(TypedDict):
    """Schema OpenAPI `PontoCatalogoDiaR2`."""

    id: str
    tipo: Literal["pico_publico", "estacao_cemaden", "estacao_inmet", "residencia_camera"]
    rotulo: NotRequired[str]
    uf: NotRequired[str]
    latitude: float
    longitude: float
    altitude_m: float | None
    estacao_cemaden_id: NotRequired[int | None]
    estacao_inmet_codigo: NotRequired[str | None]
    celulas_por_fonte: dict[str, str]
    escopo_por_fonte: NotRequired[dict[str, Literal["publico", "calibracao"]]]


class CatalogoPontosDiaR2(TypedDict):
    """Schema OpenAPI `CatalogoPontosDiaR2`."""

    versao_schema: int
    data_utc: str
    gerado_em: str
    escopo: Literal["publico", "calibracao"]
    migrado_de_v1: NotRequired[bool]
    pontos: list[PontoCatalogoDiaR2]


class EntradaTarArquivoFrio(TypedDict):
    """Schema OpenAPI `EntradaTarArquivoFrio`."""

    caminho: str
    offset_dados: int
    tamanho_bytes: int


class PacoteTarArquivoFrio(TypedDict):
    """Schema OpenAPI `PacoteTarArquivoFrio`."""

    drive_file_id: str
    nome_arquivo: str
    tamanho_bytes: int
    sha256: str
    entradas: list[EntradaTarArquivoFrio]


class IndiceTarArquivoFrio(TypedDict):
    """Schema OpenAPI `IndiceTarArquivoFrio`."""

    versao_schema: int
    data_utc: str
    gerado_em: str
    pacotes: dict[str, PacoteTarArquivoFrio]


class EstadoSincronizacaoInmetAnoR2(TypedDict):
    """Schema OpenAPI `EstadoSincronizacaoInmetAnoR2`."""

    ano: int
    last_modified: str | None
    content_length: int | None
    etag: str | None
    sha256: str | None
    drive_file_id: str | None
    nome_arquivo: str | None
    sincronizado_em: str | None


class EstadoArquivamentoFrioR2(TypedDict):
    """Schema OpenAPI `EstadoArquivamentoFrioR2`."""

    versao_schema: int
    atualizado_em: str
    ultima_data_arquivada_drive_utc: str | None
    datas_arquivadas_drive: NotRequired[list[str]]
    inmet_por_ano: dict[str, EstadoSincronizacaoInmetAnoR2]
