// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://painel.arestaclimb.com";
export const ROTA_OBTER_ROBOTS_TXT_PAINEL = "/robots.txt";
export const ROTA_OBTER_SAUDE_PAINEL_API = "/health";
export const ROTA_OBTER_SESSAO_PAINEL = "/api/v1/painel/sessao";
export const ROTA_LISTAR_CONTAS_PAINEL = "/api/v1/painel/admin/contas";
export const ROTA_SALVAR_CONTA_PAINEL = "/api/v1/painel/admin/contas";
export const ROTA_REVOGAR_CONTA_PAINEL = "/api/v1/painel/admin/contas/{conta_id}";
export const ROTA_OBTER_SAUDE_BACKENDS = "/api/v1/painel/saude/backends";
export const ROTA_OBTER_ERROS_SENTRY = "/api/v1/painel/erros/sentry";
export const ROTA_OBTER_ANALYTICS_PANORAMA = "/api/v1/painel/analytics/panorama";
export const ROTA_OBTER_ANALYTICS_CROQUI = "/api/v1/painel/analytics/croquis/{croqui_id}";
export const ROTA_LISTAR_FEEDBACKS_CROQUI = "/api/v1/painel/croquis/{croqui_id}/feedbacks";
export const ROTA_OBTER_SAUDE_CLIMA_PAINEL = "/api/v1/painel/clima/saude";
export const ROTA_LISTAR_EPOCHS_CLIMA = "/api/v1/painel/clima/epochs";
export const ROTA_OBTER_CONTEUDO_EPOCH_CLIMA = "/api/v1/painel/clima/epochs/conteudo";
export const ROTA_LISTAR_DADOS_ABERTOS = "/api/v1/painel/dados-abertos/listar";
export const ROTA_OBTER_OBJETO_DADOS_ABERTOS = "/api/v1/painel/dados-abertos/objeto";
export const ROTA_INGERIR_METRICAS_VM_GCP = "/api/v1/painel/ingestao/vm-gcp";
export const ROTA_INGERIR_SAUDE_CLIMA = "/api/v1/painel/ingestao/saude-clima";

export interface ErroApiPainel {
  erro: string;
  codigo: string;
  detalhes?: string | null;
}

export interface RespostaHealthPainelApi {
  ok: boolean;
  servico: string;
  ts: string;
}

export interface ParametrosConsultaPeriodoPainel {
  inicio?: string;
  fim?: string;
}

export interface ParametrosConsultaErrosSentry {
  periodo?: string;
  projeto?: string;
  servico?: string;
  ambiente?: "producao" | "teste" | "dev" | null;
}

export interface ParametrosConsultaAnalyticsPainel {
  inicio?: string;
  fim?: string;
  normalizar_historico?: boolean;
}

export interface ParametrosConteudoEpochClima {
  camada: "atual" | "hot" | "cold";
  chave?: string;
  data?: string;
  pacote?: "previsoes" | "observacoes" | "calibracao" | null;
  arquivo?: string;
  ponto_id?: string;
  fonte_id?: string;
  celula_id?: string;
  escopo_primario?: "publico" | "calibracao" | null;
}

export interface ParametrosListarDadosAbertos {
  bucket: "serving" | "dinamico";
  prefixo?: string;
  cursor?: string;
}

export interface ParametrosObjetoDadosAbertos {
  bucket: "serving" | "dinamico";
  chave: string;
}

export interface RespostaSessaoPainel {
  autenticado: boolean;
  autorizado: boolean;
  papel: "admin" | "dev" | "autor_croqui" | null;
  croquis_permitidos: string[];
  email: string | null;
}

export interface ContaPainel {
  id: string;
  email_normalizado: string;
  user_id: string | null;
  papel: "admin" | "dev" | "autor_croqui";
  ativo: boolean;
  protegido: boolean;
  croquis_permitidos: string[];
  criado_em: string;
  atualizado_em: string;
}

export interface RegistroAuditoriaPainel {
  id: string;
  ocorrido_em: string;
  ator_user_id: string | null;
  alvo_conta_id: string | null;
  alvo_email: string;
  acao: "CONTA_CRIADA" | "PAPEL_ALTERADO" | "VINCULOS_CROQUIS_ATUALIZADOS" | "ACESSO_REVOGADO" | "USER_ID_VINCULADO_PRIMEIRO_LOGIN";
  detalhes: Record<string, unknown>;
}

export interface RespostaListarContasPainel {
  contas: ContaPainel[];
  auditoria_recente: RegistroAuditoriaPainel[];
}

export interface RequisicaoSalvarContaPainel {
  email: string;
  papel: "admin" | "dev" | "autor_croqui";
  croquis_permitidos: string[];
  ativo?: boolean;
}

export interface RespostaRevogarContaPainel {
  conta_id: string;
  revogada: boolean;
  atualizado_em: string;
}

export interface ResultadoSondaAlvo {
  ok: boolean;
  status: number | null;
  ms: number;
  erro?: string | null;
}

export interface LinhaLogUptimeBackends {
  ts: string;
  alvos: Record<string, ResultadoSondaAlvo>;
  db_bytes?: number | null;
}

export interface ContainerDegradadoPainel {
  nome: string;
  estado: string;
  detalhe?: string | null;
}

export interface LinhaLogVmGcp {
  ts: string;
  ram_pct: number;
  disco_pct: number;
  load_1m: number;
  load_5m: number;
  load_15m: number;
  containers_saudaveis: number;
  containers_degradados: ContainerDegradadoPainel[];
}

export interface RequisicaoIngestaoVmGcp {
  ts?: string;
  ram_pct: number;
  disco_pct: number;
  load_1m: number;
  load_5m: number;
  load_15m: number;
  containers_saudaveis: number;
  containers_degradados: ContainerDegradadoPainel[];
}

export interface FalhaHttpBancoSupabase {
  id: number;
  status_code: number | null;
  timed_out: boolean;
  error_msg: string | null;
  content: string | null;
  created: string;
}

export interface FalhaCronBancoSupabase {
  runid: number;
  jobid: number;
  jobname: string | null;
  status: string;
  return_message: string | null;
  start_time: string;
}

export interface EstadoBancoSupabase {
  tamanho_banco_bytes: number;
  maior_id_http_response: number | null;
  maior_runid_cron: number | null;
  falhas_http: FalhaHttpBancoSupabase[];
  falhas_cron: FalhaCronBancoSupabase[];
  coletado_em: string;
}

export interface ResumoDisponibilidadeAlvo {
  alvo: string;
  uptime_pct: number | null;
  latencia_media_ms: number | null;
  latencia_p95_ms: number | null;
  total_sondas: number;
  sondas_ok: number;
  ultimo_ok: boolean | null;
  ultimo_status: number | null;
  ultimo_ts: string | null;
}

export interface RespostaSaudeBackends {
  inicio: string;
  fim: string;
  resumo_alvos: ResumoDisponibilidadeAlvo[];
  logs_uptime: LinhaLogUptimeBackends[];
  logs_vm_gcp: LinhaLogVmGcp[];
  banco_supabase: EstadoBancoSupabase | null;
}

export interface RespostaIngestaoOperacional {
  aceito: boolean;
  chave_r2: string;
  registrado_em: string;
}

export interface PontoSerieErrosSentry {
  ts: string;
  projeto: string;
  quantidade: number;
}

export interface IssueAbertaSentry {
  id: string;
  short_id: string;
  titulo: string;
  projeto: string;
  servico: string | null;
  ambiente: string | null;
  nivel: string;
  eventos: number;
  usuarios_afetados: number;
  primeira_vez: string;
  ultima_vez: string;
  permalink: string;
  github_issue_url: string | null;
}

export interface RespostaErrosSentry {
  periodo: string;
  projeto: string | null;
  servico: string | null;
  ambiente: string | null;
  total_eventos: number;
  serie: PontoSerieErrosSentry[];
  issues_abertas: IssueAbertaSentry[];
  projetos_disponiveis: string[];
  servicos_disponiveis: string[];
  gerado_em: string;
}

export interface ScorecardMetricaPainel {
  valor_atual: number | null;
  valor_anterior: number | null;
  variacao_pct: number | null;
}

export interface PontoSerieTemporalNumero {
  data: string;
  valor: number;
}

export interface ItemRankingPainel {
  chave: string;
  rotulo: string;
  valor: number;
  percentual: number | null;
}

export interface ItemPicoMaisAcessadoPainel {
  id_croqui: string;
  rotulo: string;
  sessoes: number;
  aberturas: number;
  percentual_sessoes: number | null;
}

export interface SerieVersaoDiaPainel {
  data: string;
  usuarios_por_versao: Record<string, number>;
}

export interface MetricaLatenciaTierPainel {
  tier_dispositivo: string;
  media_ms: number;
  amostras: number;
}

export interface ResumoUmamiWebPainel {
  pageviews: number;
  visitantes: number;
  visitas: number;
  rejeicoes: number;
  tempo_total_segundos: number;
  paginas_principais: ItemRankingPainel[];
  paises_principais: ItemRankingPainel[];
}

export interface RespostaAnalyticsPanorama {
  inicio: string;
  fim: string;
  historico_normalizado: boolean;
  latencia_pendente_cadastro_ga4: boolean;
  fonte_ga4_indisponivel: string | null;
  umami_web: ResumoUmamiWebPainel | null;
  umami_erro: string | null;
  umami_aresta_cc: ResumoUmamiWebPainel | null;
  umami_aresta_cc_erro: string | null;
  escaladores_ativos: ScorecardMetricaPainel;
  tempo_sessao_segundos: ScorecardMetricaPainel;
  eventos_por_sessao: ScorecardMetricaPainel;
  croquis_abertos: ScorecardMetricaPainel;
  setores_visualizados: ScorecardMetricaPainel;
  escaladas_consultadas: ScorecardMetricaPainel;
  sessoes_por_dia: PontoSerieTemporalNumero[];
  picos_mais_acessados: ItemPicoMaisAcessadoPainel[];
  novos_escaladores_por_dia: PontoSerieTemporalNumero[];
  distribuicao_plataforma: ItemRankingPainel[];
  distribuicao_versao_por_dia: SerieVersaoDiaPainel[];
  uso_por_aba: ItemRankingPainel[];
  aberturas_online_vs_offline: ItemRankingPainel[];
  origens_home: ItemRankingPainel[];
  latencia_por_tier: MetricaLatenciaTierPainel[];
}

export interface RespostaAnalyticsCroqui {
  croqui_id: string;
  nome_croqui: string | null;
  inicio: string;
  fim: string;
  historico_normalizado: boolean;
  fonte_ga4_indisponivel: string | null;
  escaladores_no_pico: ScorecardMetricaPainel;
  tempo_engajamento_medio_segundos: ScorecardMetricaPainel;
  acoes_por_visita: ScorecardMetricaPainel;
  acessos_ao_croqui: ScorecardMetricaPainel;
  setores_explorados: ScorecardMetricaPainel;
  escaladas_consultadas: ScorecardMetricaPainel;
  top_setores: ItemRankingPainel[];
  top_escaladas: ItemRankingPainel[];
  sessoes_por_dia: PontoSerieTemporalNumero[];
  downloads_offline_por_dia: PontoSerieTemporalNumero[];
  online_vs_offline: ItemRankingPainel[];
  origens_descoberta: ItemRankingPainel[];
}

export interface FeedbackAbertoCroqui {
  numero: number;
  titulo: string;
  criado_em: string;
  labels: string[];
  html_url: string;
  comentarios: number;
}

export interface RespostaFeedbacksCroqui {
  croqui_id: string;
  total_abertos: number;
  itens: FeedbackAbertoCroqui[];
  consultado_em: string;
}

export interface EstadoFonteClimaLog {
  status: "ok" | "parcial" | "falha" | "indisponivel";
  coletou: boolean;
  rodada_utc?: string | null;
  detalhe?: string | null;
  bytes_mes?: number | null;
}

export interface LinhaLogSaudeClima {
  ts: string;
  duracao_ms: number;
  cpu_ms?: number | null;
  fontes: Record<string, EstadoFonteClimaLog>;
  ufs_falhas_cemaden?: string[];
}

export interface RequisicaoIngestaoSaudeClima {
  ts?: string;
  duracao_ms: number;
  cpu_ms?: number | null;
  fontes: Record<string, EstadoFonteClimaLog>;
  ufs_falhas_cemaden?: string[];
}

export interface ResumoSaudeFonteClima {
  fonte_id: string;
  nome_exibicao: string;
  status_atual: "ok" | "parcial" | "falha" | "indisponivel";
  uptime_pct: number | null;
  total_ticks: number;
  ticks_coleta: number;
  ultima_rodada_utc: string | null;
  detalhe_atual: string | null;
  bytes_mes?: number | null;
}

export interface RespostaSaudeClimaPainel {
  inicio: string;
  fim: string;
  fontes: ResumoSaudeFonteClima[];
  logs_saude_clima: LinhaLogSaudeClima[];
  cota_mensal_bigquery_bytes: number | null;
  limite_mensal_bigquery_bytes: number | null;
  ufs_falhas_cemaden: string[];
  ultima_execucao_orquestrador: string | null;
}

export interface ResumoPontoClimaPainel {
  id: string;
  rotulo: string;
  escopo: "publico" | "calibracao";
  tipo: "pico_publico" | "estacao_cemaden" | "estacao_inmet" | "residencia_camera";
  uf: string | null;
  latitude: number;
  longitude: number;
  altitude_m: number | null;
  estacao_cemaden_id: number | null;
  estacao_inmet_codigo: string | null;
  celulas_por_fonte: Record<string, string>;
  escopo_por_fonte?: Record<string, "publico" | "calibracao">;
}

export interface ItemArquivoEpochClima {
  camada: "atual" | "hot" | "cold";
  escopo: "publico" | "calibracao";
  categoria: "previsao" | "tempo_real" | "radar_calibracao" | "cemaden_cadastro" | "avisos_inmet" | "pardig" | "catalogo" | "indice_atual";
  fonte_id: string | null;
  coletado_em: string | null;
  chave_ou_caminho: string;
  pacote_cold: "previsoes" | "observacoes" | "calibracao" | null;
  tamanho_bytes: number | null;
}

export interface DiaEpochsClima {
  data_utc: string;
  camada: "atual" | "hot" | "cold";
  arquivos: ItemArquivoEpochClima[];
}

export interface RespostaListarEpochsClima {
  pontos: ResumoPontoClimaPainel[];
  dias: DiaEpochsClima[];
  gerado_em: string;
}

export interface RespostaEpochAtualClima {
  ponto_id: string | null;
  coletado_em: string;
  origem: "supabase" | "r2_dinamico";
  dados: Record<string, unknown>;
}

export interface ObjetoDadosAbertos {
  chave: string;
  nome: string;
  eh_pasta: boolean;
  tamanho_bytes: number | null;
  atualizado_em: string | null;
  etag: string | null;
}

export interface RespostaListarDadosAbertos {
  bucket: "serving" | "dinamico";
  prefixo: string;
  proximo_cursor: string | null;
  itens: ObjetoDadosAbertos[];
}
