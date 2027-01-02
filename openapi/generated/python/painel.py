# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from typing import Any, Literal, NotRequired, TypedDict

URL_SERVIDOR_PADRAO: str = "https://painel.arestaclimb.com"
ROTA_OBTER_ROBOTS_TXT_PAINEL: str = "/robots.txt"
ROTA_OBTER_SAUDE_PAINEL_API: str = "/health"
ROTA_OBTER_SESSAO_PAINEL: str = "/api/v1/painel/sessao"
ROTA_LISTAR_CONTAS_PAINEL: str = "/api/v1/painel/admin/contas"
ROTA_SALVAR_CONTA_PAINEL: str = "/api/v1/painel/admin/contas"
ROTA_REVOGAR_CONTA_PAINEL: str = "/api/v1/painel/admin/contas/{conta_id}"
ROTA_OBTER_SAUDE_BACKENDS: str = "/api/v1/painel/saude/backends"
ROTA_OBTER_ERROS_SENTRY: str = "/api/v1/painel/erros/sentry"
ROTA_OBTER_ANALYTICS_PANORAMA: str = "/api/v1/painel/analytics/panorama"
ROTA_OBTER_ANALYTICS_CROQUI: str = "/api/v1/painel/analytics/croquis/{croqui_id}"
ROTA_LISTAR_FEEDBACKS_CROQUI: str = "/api/v1/painel/croquis/{croqui_id}/feedbacks"
ROTA_OBTER_SAUDE_CLIMA_PAINEL: str = "/api/v1/painel/clima/saude"
ROTA_LISTAR_EPOCHS_CLIMA: str = "/api/v1/painel/clima/epochs"
ROTA_OBTER_CONTEUDO_EPOCH_CLIMA: str = "/api/v1/painel/clima/epochs/conteudo"
ROTA_LISTAR_DADOS_ABERTOS: str = "/api/v1/painel/dados-abertos/listar"
ROTA_OBTER_OBJETO_DADOS_ABERTOS: str = "/api/v1/painel/dados-abertos/objeto"
ROTA_INGERIR_METRICAS_VM_GCP: str = "/api/v1/painel/ingestao/vm-gcp"
ROTA_INGERIR_SAUDE_CLIMA: str = "/api/v1/painel/ingestao/saude-clima"


class ErroApiPainel(TypedDict):
    """Schema OpenAPI `ErroApiPainel`."""

    erro: str
    codigo: str
    detalhes: NotRequired[str | None]


class RespostaHealthPainelApi(TypedDict):
    """Schema OpenAPI `RespostaHealthPainelApi`."""

    ok: bool
    servico: str
    ts: str


class ParametrosConsultaPeriodoPainel(TypedDict):
    """Schema OpenAPI `ParametrosConsultaPeriodoPainel`."""

    inicio: NotRequired[str]
    fim: NotRequired[str]


class ParametrosConsultaErrosSentry(TypedDict):
    """Schema OpenAPI `ParametrosConsultaErrosSentry`."""

    periodo: NotRequired[str]
    projeto: NotRequired[str]
    servico: NotRequired[str]
    ambiente: NotRequired[Literal["producao", "teste", "dev"] | None]


class ParametrosConsultaAnalyticsPainel(TypedDict):
    """Schema OpenAPI `ParametrosConsultaAnalyticsPainel`."""

    inicio: NotRequired[str]
    fim: NotRequired[str]
    normalizar_historico: NotRequired[bool]


class ParametrosConteudoEpochClima(TypedDict):
    """Schema OpenAPI `ParametrosConteudoEpochClima`."""

    camada: Literal["atual", "hot", "cold"]
    chave: NotRequired[str]
    data: NotRequired[str]
    pacote: NotRequired[Literal["previsoes", "observacoes", "calibracao"] | None]
    arquivo: NotRequired[str]
    ponto_id: NotRequired[str]
    fonte_id: NotRequired[str]
    celula_id: NotRequired[str]
    escopo_primario: NotRequired[Literal["publico", "calibracao"] | None]


class ParametrosListarDadosAbertos(TypedDict):
    """Schema OpenAPI `ParametrosListarDadosAbertos`."""

    bucket: Literal["serving", "dinamico"]
    prefixo: NotRequired[str]
    cursor: NotRequired[str]


class ParametrosObjetoDadosAbertos(TypedDict):
    """Schema OpenAPI `ParametrosObjetoDadosAbertos`."""

    bucket: Literal["serving", "dinamico"]
    chave: str


class RespostaSessaoPainel(TypedDict):
    """Schema OpenAPI `RespostaSessaoPainel`."""

    autenticado: bool
    autorizado: bool
    papel: Literal["admin", "dev", "autor_croqui"] | None
    croquis_permitidos: list[str]
    email: str | None


class ContaPainel(TypedDict):
    """Schema OpenAPI `ContaPainel`."""

    id: str
    email_normalizado: str
    user_id: str | None
    papel: Literal["admin", "dev", "autor_croqui"]
    ativo: bool
    protegido: bool
    croquis_permitidos: list[str]
    criado_em: str
    atualizado_em: str


class RegistroAuditoriaPainel(TypedDict):
    """Schema OpenAPI `RegistroAuditoriaPainel`."""

    id: str
    ocorrido_em: str
    ator_user_id: str | None
    alvo_conta_id: str | None
    alvo_email: str
    acao: Literal["CONTA_CRIADA", "PAPEL_ALTERADO", "VINCULOS_CROQUIS_ATUALIZADOS", "ACESSO_REVOGADO", "USER_ID_VINCULADO_PRIMEIRO_LOGIN"]
    detalhes: dict[str, Any]


class RespostaListarContasPainel(TypedDict):
    """Schema OpenAPI `RespostaListarContasPainel`."""

    contas: list[ContaPainel]
    auditoria_recente: list[RegistroAuditoriaPainel]


class RequisicaoSalvarContaPainel(TypedDict):
    """Schema OpenAPI `RequisicaoSalvarContaPainel`."""

    email: str
    papel: Literal["admin", "dev", "autor_croqui"]
    croquis_permitidos: list[str]
    ativo: NotRequired[bool]


class RespostaRevogarContaPainel(TypedDict):
    """Schema OpenAPI `RespostaRevogarContaPainel`."""

    conta_id: str
    revogada: bool
    atualizado_em: str


class ResultadoSondaAlvo(TypedDict):
    """Schema OpenAPI `ResultadoSondaAlvo`."""

    ok: bool
    status: int | None
    ms: int
    erro: NotRequired[str | None]


class LinhaLogUptimeBackends(TypedDict):
    """Schema OpenAPI `LinhaLogUptimeBackends`."""

    ts: str
    alvos: dict[str, ResultadoSondaAlvo]
    db_bytes: NotRequired[int | None]


class ContainerDegradadoPainel(TypedDict):
    """Schema OpenAPI `ContainerDegradadoPainel`."""

    nome: str
    estado: str
    detalhe: NotRequired[str | None]


class LinhaLogVmGcp(TypedDict):
    """Schema OpenAPI `LinhaLogVmGcp`."""

    ts: str
    ram_pct: float
    disco_pct: float
    load_1m: float
    load_5m: float
    load_15m: float
    containers_saudaveis: int
    containers_degradados: list[ContainerDegradadoPainel]


class RequisicaoIngestaoVmGcp(TypedDict):
    """Schema OpenAPI `RequisicaoIngestaoVmGcp`."""

    ts: NotRequired[str]
    ram_pct: float
    disco_pct: float
    load_1m: float
    load_5m: float
    load_15m: float
    containers_saudaveis: int
    containers_degradados: list[ContainerDegradadoPainel]


class FalhaHttpBancoSupabase(TypedDict):
    """Schema OpenAPI `FalhaHttpBancoSupabase`."""

    id: int
    status_code: int | None
    timed_out: bool
    error_msg: str | None
    content: str | None
    created: str


class FalhaCronBancoSupabase(TypedDict):
    """Schema OpenAPI `FalhaCronBancoSupabase`."""

    runid: int
    jobid: int
    jobname: str | None
    status: str
    return_message: str | None
    start_time: str


class EstadoBancoSupabase(TypedDict):
    """Schema OpenAPI `EstadoBancoSupabase`."""

    tamanho_banco_bytes: int
    maior_id_http_response: int | None
    maior_runid_cron: int | None
    falhas_http: list[FalhaHttpBancoSupabase]
    falhas_cron: list[FalhaCronBancoSupabase]
    coletado_em: str


class ResumoDisponibilidadeAlvo(TypedDict):
    """Schema OpenAPI `ResumoDisponibilidadeAlvo`."""

    alvo: str
    uptime_pct: float | None
    latencia_media_ms: float | None
    latencia_p95_ms: float | None
    total_sondas: int
    sondas_ok: int
    ultimo_ok: bool | None
    ultimo_status: int | None
    ultimo_ts: str | None


class RespostaSaudeBackends(TypedDict):
    """Schema OpenAPI `RespostaSaudeBackends`."""

    inicio: str
    fim: str
    resumo_alvos: list[ResumoDisponibilidadeAlvo]
    logs_uptime: list[LinhaLogUptimeBackends]
    logs_vm_gcp: list[LinhaLogVmGcp]
    banco_supabase: EstadoBancoSupabase | None


class RespostaIngestaoOperacional(TypedDict):
    """Schema OpenAPI `RespostaIngestaoOperacional`."""

    aceito: bool
    chave_r2: str
    registrado_em: str


class PontoSerieErrosSentry(TypedDict):
    """Schema OpenAPI `PontoSerieErrosSentry`."""

    ts: str
    projeto: str
    quantidade: int


class IssueAbertaSentry(TypedDict):
    """Schema OpenAPI `IssueAbertaSentry`."""

    id: str
    short_id: str
    titulo: str
    projeto: str
    servico: str | None
    ambiente: str | None
    nivel: str
    eventos: int
    usuarios_afetados: int
    primeira_vez: str
    ultima_vez: str
    permalink: str
    github_issue_url: str | None


class RespostaErrosSentry(TypedDict):
    """Schema OpenAPI `RespostaErrosSentry`."""

    periodo: str
    projeto: str | None
    servico: str | None
    ambiente: str | None
    total_eventos: int
    serie: list[PontoSerieErrosSentry]
    issues_abertas: list[IssueAbertaSentry]
    projetos_disponiveis: list[str]
    servicos_disponiveis: list[str]
    gerado_em: str


class ScorecardMetricaPainel(TypedDict):
    """Schema OpenAPI `ScorecardMetricaPainel`."""

    valor_atual: float | None
    valor_anterior: float | None
    variacao_pct: float | None


class PontoSerieTemporalNumero(TypedDict):
    """Schema OpenAPI `PontoSerieTemporalNumero`."""

    data: str
    valor: float


class ItemRankingPainel(TypedDict):
    """Schema OpenAPI `ItemRankingPainel`."""

    chave: str
    rotulo: str
    valor: float
    percentual: float | None


class ItemPicoMaisAcessadoPainel(TypedDict):
    """Schema OpenAPI `ItemPicoMaisAcessadoPainel`."""

    id_croqui: str
    rotulo: str
    sessoes: int
    aberturas: int
    percentual_sessoes: float | None


class SerieVersaoDiaPainel(TypedDict):
    """Schema OpenAPI `SerieVersaoDiaPainel`."""

    data: str
    usuarios_por_versao: dict[str, int]


class MetricaLatenciaTierPainel(TypedDict):
    """Schema OpenAPI `MetricaLatenciaTierPainel`."""

    tier_dispositivo: str
    media_ms: float
    amostras: int


class ResumoUmamiWebPainel(TypedDict):
    """Schema OpenAPI `ResumoUmamiWebPainel`."""

    pageviews: int
    visitantes: int
    visitas: int
    rejeicoes: int
    tempo_total_segundos: int
    paginas_principais: list[ItemRankingPainel]
    paises_principais: list[ItemRankingPainel]


class RespostaAnalyticsPanorama(TypedDict):
    """Schema OpenAPI `RespostaAnalyticsPanorama`."""

    inicio: str
    fim: str
    historico_normalizado: bool
    latencia_pendente_cadastro_ga4: bool
    fonte_ga4_indisponivel: str | None
    umami_web: ResumoUmamiWebPainel | None
    umami_erro: str | None
    umami_aresta_cc: ResumoUmamiWebPainel | None
    umami_aresta_cc_erro: str | None
    escaladores_ativos: ScorecardMetricaPainel
    tempo_sessao_segundos: ScorecardMetricaPainel
    eventos_por_sessao: ScorecardMetricaPainel
    croquis_abertos: ScorecardMetricaPainel
    setores_visualizados: ScorecardMetricaPainel
    escaladas_consultadas: ScorecardMetricaPainel
    sessoes_por_dia: list[PontoSerieTemporalNumero]
    picos_mais_acessados: list[ItemPicoMaisAcessadoPainel]
    novos_escaladores_por_dia: list[PontoSerieTemporalNumero]
    distribuicao_plataforma: list[ItemRankingPainel]
    distribuicao_versao_por_dia: list[SerieVersaoDiaPainel]
    uso_por_aba: list[ItemRankingPainel]
    aberturas_online_vs_offline: list[ItemRankingPainel]
    origens_home: list[ItemRankingPainel]
    latencia_por_tier: list[MetricaLatenciaTierPainel]


class RespostaAnalyticsCroqui(TypedDict):
    """Schema OpenAPI `RespostaAnalyticsCroqui`."""

    croqui_id: str
    nome_croqui: str | None
    inicio: str
    fim: str
    historico_normalizado: bool
    fonte_ga4_indisponivel: str | None
    escaladores_no_pico: ScorecardMetricaPainel
    tempo_engajamento_medio_segundos: ScorecardMetricaPainel
    acoes_por_visita: ScorecardMetricaPainel
    acessos_ao_croqui: ScorecardMetricaPainel
    setores_explorados: ScorecardMetricaPainel
    escaladas_consultadas: ScorecardMetricaPainel
    top_setores: list[ItemRankingPainel]
    top_escaladas: list[ItemRankingPainel]
    sessoes_por_dia: list[PontoSerieTemporalNumero]
    downloads_offline_por_dia: list[PontoSerieTemporalNumero]
    online_vs_offline: list[ItemRankingPainel]
    origens_descoberta: list[ItemRankingPainel]


class FeedbackAbertoCroqui(TypedDict):
    """Schema OpenAPI `FeedbackAbertoCroqui`."""

    numero: int
    titulo: str
    criado_em: str
    labels: list[str]
    html_url: str
    comentarios: int


class RespostaFeedbacksCroqui(TypedDict):
    """Schema OpenAPI `RespostaFeedbacksCroqui`."""

    croqui_id: str
    total_abertos: int
    itens: list[FeedbackAbertoCroqui]
    consultado_em: str


class EstadoFonteClimaLog(TypedDict):
    """Schema OpenAPI `EstadoFonteClimaLog`."""

    status: Literal["ok", "parcial", "falha", "indisponivel"]
    coletou: bool
    rodada_utc: NotRequired[str | None]
    detalhe: NotRequired[str | None]
    bytes_mes: NotRequired[int | None]


class LinhaLogSaudeClima(TypedDict):
    """Schema OpenAPI `LinhaLogSaudeClima`."""

    ts: str
    duracao_ms: int
    cpu_ms: NotRequired[int | None]
    fontes: dict[str, EstadoFonteClimaLog]
    ufs_falhas_cemaden: NotRequired[list[str]]


class RequisicaoIngestaoSaudeClima(TypedDict):
    """Schema OpenAPI `RequisicaoIngestaoSaudeClima`."""

    ts: NotRequired[str]
    duracao_ms: int
    cpu_ms: NotRequired[int | None]
    fontes: dict[str, EstadoFonteClimaLog]
    ufs_falhas_cemaden: NotRequired[list[str]]


class ResumoSaudeFonteClima(TypedDict):
    """Schema OpenAPI `ResumoSaudeFonteClima`."""

    fonte_id: str
    nome_exibicao: str
    status_atual: Literal["ok", "parcial", "falha", "indisponivel"]
    uptime_pct: float | None
    total_ticks: int
    ticks_coleta: int
    ultima_rodada_utc: str | None
    detalhe_atual: str | None
    bytes_mes: NotRequired[int | None]


class RespostaSaudeClimaPainel(TypedDict):
    """Schema OpenAPI `RespostaSaudeClimaPainel`."""

    inicio: str
    fim: str
    fontes: list[ResumoSaudeFonteClima]
    logs_saude_clima: list[LinhaLogSaudeClima]
    cota_mensal_bigquery_bytes: int | None
    limite_mensal_bigquery_bytes: int | None
    ufs_falhas_cemaden: list[str]
    ultima_execucao_orquestrador: str | None


class ResumoPontoClimaPainel(TypedDict):
    """Schema OpenAPI `ResumoPontoClimaPainel`."""

    id: str
    rotulo: str
    escopo: Literal["publico", "calibracao"]
    tipo: Literal["pico_publico", "estacao_cemaden", "estacao_inmet", "residencia_camera"]
    uf: str | None
    latitude: float
    longitude: float
    altitude_m: float | None
    estacao_cemaden_id: int | None
    estacao_inmet_codigo: str | None
    celulas_por_fonte: dict[str, str]
    escopo_por_fonte: NotRequired[dict[str, Literal["publico", "calibracao"]]]


class ItemArquivoEpochClima(TypedDict):
    """Schema OpenAPI `ItemArquivoEpochClima`."""

    camada: Literal["atual", "hot", "cold"]
    escopo: Literal["publico", "calibracao"]
    categoria: Literal["previsao", "tempo_real", "radar_calibracao", "cemaden_cadastro", "avisos_inmet", "pardig", "catalogo", "indice_atual"]
    fonte_id: str | None
    coletado_em: str | None
    chave_ou_caminho: str
    pacote_cold: Literal["previsoes", "observacoes", "calibracao"] | None
    tamanho_bytes: int | None


class DiaEpochsClima(TypedDict):
    """Schema OpenAPI `DiaEpochsClima`."""

    data_utc: str
    camada: Literal["atual", "hot", "cold"]
    arquivos: list[ItemArquivoEpochClima]


class RespostaListarEpochsClima(TypedDict):
    """Schema OpenAPI `RespostaListarEpochsClima`."""

    pontos: list[ResumoPontoClimaPainel]
    dias: list[DiaEpochsClima]
    gerado_em: str


class RespostaEpochAtualClima(TypedDict):
    """Schema OpenAPI `RespostaEpochAtualClima`."""

    ponto_id: str | None
    coletado_em: str
    origem: Literal["supabase", "r2_dinamico"]
    dados: dict[str, Any]


class ObjetoDadosAbertos(TypedDict):
    """Schema OpenAPI `ObjetoDadosAbertos`."""

    chave: str
    nome: str
    eh_pasta: bool
    tamanho_bytes: int | None
    atualizado_em: str | None
    etag: str | None


class RespostaListarDadosAbertos(TypedDict):
    """Schema OpenAPI `RespostaListarDadosAbertos`."""

    bucket: Literal["serving", "dinamico"]
    prefixo: str
    proximo_cursor: str | None
    itens: list[ObjetoDadosAbertos]
