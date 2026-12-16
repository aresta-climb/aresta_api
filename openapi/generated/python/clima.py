# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from typing import Literal, NotRequired, TypedDict

URL_SERVIDOR_PADRAO: str = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co"
ROTA_CONSULTAR_ESTADO_CLIMA_PICOS: str = "/rest/v1/estado_clima_picos"
ROTA_CONSULTAR_SNAPSHOTS_ALTIMETRIA_PICOS: str = "/rest/v1/snapshots_altimetria_picos"
ROTA_CONSULTAR_SNAPSHOTS_MALHA_VIARIA_PICOS: str = "/rest/v1/snapshots_malha_viaria_picos"
ROTA_CONSULTAR_HISTORICO_CHUVA_PICOS: str = "/rest/v1/historico_chuva_picos"
ROTA_REGISTRAR_HISTORICO_CHUVA_PICOS: str = "/rest/v1/rpc/registrar_historico_chuva_picos"
ROTA_ROTACIONAR_ESTADO_CLIMA_PICOS: str = "/rest/v1/rpc/rotacionar_estado_clima_picos"
ROTA_ROTACIONAR_SNAPSHOT_ALTIMETRIA_PICOS: str = "/rest/v1/rpc/rotacionar_snapshot_altimetria_picos"
ROTA_ROTACIONAR_SNAPSHOT_MALHA_VIARIA_PICOS: str = "/rest/v1/rpc/rotacionar_snapshot_malha_viaria_picos"
ROTA_SINCRONIZAR_CLIMA_PICOS: str = "/functions/v1/sincronizar-clima-picos"


class EstadoFonteJson(TypedDict):
    """Schema OpenAPI `EstadoFonteJson`."""

    status: Literal["ok", "parcial", "falha"]
    verificado_em: str
    detalhe: str


class CotaAltimetricaDem(TypedDict):
    """Schema OpenAPI `CotaAltimetricaDem`."""

    altitude_ponto_m: NotRequired[float]
    altitude_base_m: float
    altitude_pico_m: float
    dimensao_grade: NotRequired[int]
    raio_grade_graus: NotRequired[float]
    grade_dem_m: NotRequired[list[float]]


class EventoChuvaJson(TypedDict):
    """Schema OpenAPI `EventoChuvaJson`."""

    data: str
    mm: float
    bolha_id: NotRequired[str]


class RastroPassadoJson(TypedDict):
    """Schema OpenAPI `RastroPassadoJson`."""

    horas_atras: int
    contorno: list[list[float]]


class BolhaChuvaJson(TypedDict):
    """Schema OpenAPI `BolhaChuvaJson`."""

    id: str
    lat: float
    lon: float
    intensidade_mm_h: float
    vento_rumo_graus: float
    vento_kmh: float
    deslocamento_rumo_graus: float
    deslocamento_kmh: float
    fonte_deslocamento: Literal["radar", "indisponivel"]
    contorno_externo: list[list[float]]
    nucleos_intensos: NotRequired[list[list[list[float]]]]
    rastros_passados: NotRequired[list[RastroPassadoJson]]


class BolhaIncendioJson(TypedDict):
    """Schema OpenAPI `BolhaIncendioJson`."""

    id: str
    lat: float
    lon: float
    potencia_frp_mw: float
    total_focos: int
    vento_rumo_graus: float
    vento_kmh: float
    fonte_satelite: str
    contorno_externo: list[list[float]]
    nucleos_intensos: NotRequired[list[list[list[float]]]]


class RodoviaMalhaViariaJson(TypedDict):
    """Schema OpenAPI `RodoviaMalhaViariaJson`."""

    classe: Literal["principal", "secundaria"]
    nivel: int
    codigo: str
    poligono: list[list[float]]


class LinhaHistoricoChuvaPico(TypedDict):
    """Schema OpenAPI `LinhaHistoricoChuvaPico`."""

    pico_id: str
    data: str
    status: Literal["medido", "sem_medicao", "sem_pluviometro"]
    mm: NotRequired[float]
    estacao_id: NotRequired[int]
    estacao_nome: NotRequired[str]
    distancia_km: NotRequired[float]
    leitura_em: NotRequired[str]
    registrado_em: str


class ParametrosRegistrarHistoricoChuva(TypedDict):
    """Schema OpenAPI `ParametrosRegistrarHistoricoChuva`."""

    p_registros: list[LinhaHistoricoChuvaPico]


class Chuva24hPicoJson(TypedDict):
    """Schema OpenAPI `Chuva24hPicoJson`."""

    status: Literal["medido", "sem_medicao", "sem_pluviometro"]
    mm: NotRequired[float]
    estacao_nome: NotRequired[str]
    distancia_km: NotRequired[float]
    leitura_em: NotRequired[str]


class LinhaEstadoClimaPicos(TypedDict):
    """Schema OpenAPI `LinhaEstadoClimaPicos`."""

    slot: NotRequired[Literal["atual", "copia_seguranca"]]
    gerado_em: str
    bolhas_chuva: NotRequired[list[BolhaChuvaJson]]
    bolhas_incendio: NotRequired[list[BolhaIncendioJson]]
    chuva_por_pico: NotRequired[dict[str, list[EventoChuvaJson]]]
    chuva_24h_por_pico: NotRequired[dict[str, Chuva24hPicoJson]]
    picos_sob_radar: NotRequired[list[str]]
    saude_fontes: NotRequired[dict[str, EstadoFonteJson]]
    atualizado_em: NotRequired[str]


class LinhaSnapshotAltimetriaPicos(TypedDict):
    """Schema OpenAPI `LinhaSnapshotAltimetriaPicos`."""

    slot: NotRequired[Literal["atual", "copia_seguranca"]]
    gerado_em: NotRequired[str]
    altimetria_por_pico: NotRequired[dict[str, CotaAltimetricaDem]]
    atualizado_em: NotRequired[str]


class LinhaSnapshotMalhaViariaPicos(TypedDict):
    """Schema OpenAPI `LinhaSnapshotMalhaViariaPicos`."""

    slot: NotRequired[Literal["atual", "copia_seguranca"]]
    gerado_em: NotRequired[str]
    versao_hash: NotRequired[str]
    rodovias: NotRequired[list[RodoviaMalhaViariaJson]]
    atualizado_em: NotRequired[str]


class ParametrosRotacionarEstadoClima(TypedDict):
    """Schema OpenAPI `ParametrosRotacionarEstadoClima`."""

    p_gerado_em: str
    p_bolhas_chuva: list[BolhaChuvaJson]
    p_chuva_por_pico: dict[str, list[EventoChuvaJson]]
    p_chuva_24h_por_pico: dict[str, Chuva24hPicoJson]
    p_picos_sob_radar: list[str]
    p_bolhas_incendio: list[BolhaIncendioJson]
    p_saude_fontes: dict[str, EstadoFonteJson]


class ParametrosRotacionarAltimetria(TypedDict):
    """Schema OpenAPI `ParametrosRotacionarAltimetria`."""

    p_gerado_em: str
    p_altimetria_por_pico: dict[str, CotaAltimetricaDem]


class ParametrosRotacionarMalhaViaria(TypedDict):
    """Schema OpenAPI `ParametrosRotacionarMalhaViaria`."""

    p_gerado_em: str
    p_versao_hash: str
    p_rodovias: list[RodoviaMalhaViariaJson]


class RespostaSincronizarClimaPicos(TypedDict):
    """Schema OpenAPI `RespostaSincronizarClimaPicos`."""

    sucesso: bool
    gerado_em: NotRequired[str]
    total_picos: NotRequired[int]
    novos_picos_altimetria: NotRequired[int]
    altimetria_rotacionada: NotRequired[bool]
    malha_viaria_rotacionada: NotRequired[bool]
    bolhas_ativas: NotRequired[int]
    bolhas_incendio_ativas: NotRequired[int]
    picos_com_chuva_recente: NotRequired[int]
    picos_sem_pluviometro: NotRequired[int]
    dias_historico_registrados: NotRequired[int]
    fontes_degradadas: NotRequired[list[str]]
    saude_fontes: NotRequired[dict[str, EstadoFonteJson]]
    erro: NotRequired[str]
    detalhe: NotRequired[str]
