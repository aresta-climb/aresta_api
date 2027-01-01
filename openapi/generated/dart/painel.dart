// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoPainel = 'https://painel.arestaclimb.com';
const String rotaObterRobotsTxtPainel = '/robots.txt';
const String rotaObterSaudePainelApi = '/health';
const String rotaObterSessaoPainel = '/api/v1/painel/sessao';
const String rotaListarContasPainel = '/api/v1/painel/admin/contas';
const String rotaSalvarContaPainel = '/api/v1/painel/admin/contas';
const String rotaRevogarContaPainel = '/api/v1/painel/admin/contas/{conta_id}';
const String rotaObterSaudeBackends = '/api/v1/painel/saude/backends';
const String rotaObterErrosSentry = '/api/v1/painel/erros/sentry';
const String rotaObterAnalyticsPanorama = '/api/v1/painel/analytics/panorama';
const String rotaObterAnalyticsCroqui = '/api/v1/painel/analytics/croquis/{croqui_id}';
const String rotaListarFeedbacksCroqui = '/api/v1/painel/croquis/{croqui_id}/feedbacks';
const String rotaObterSaudeClimaPainel = '/api/v1/painel/clima/saude';
const String rotaListarEpochsClima = '/api/v1/painel/clima/epochs';
const String rotaObterConteudoEpochClima = '/api/v1/painel/clima/epochs/conteudo';
const String rotaListarDadosAbertos = '/api/v1/painel/dados-abertos/listar';
const String rotaObterObjetoDadosAbertos = '/api/v1/painel/dados-abertos/objeto';
const String rotaIngerirMetricasVmGcp = '/api/v1/painel/ingestao/vm-gcp';
const String rotaIngerirSaudeClima = '/api/v1/painel/ingestao/saude-clima';

class ErroApiPainel {
  final String erro;
  final String codigo;
  final String? detalhes;

  const ErroApiPainel({
    required this.erro,
    required this.codigo,
    this.detalhes,
  });

  factory ErroApiPainel.fromJson(Map<String, dynamic> json) {
    return ErroApiPainel(
      erro: json['erro'] as String,
      codigo: json['codigo'] as String,
      detalhes: json['detalhes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'erro': erro,
      'codigo': codigo,
      if (detalhes != null) 'detalhes': detalhes,
    };
  }
}

class RespostaHealthPainelApi {
  final bool ok;
  final String servico;
  final String ts;

  const RespostaHealthPainelApi({
    required this.ok,
    required this.servico,
    required this.ts,
  });

  factory RespostaHealthPainelApi.fromJson(Map<String, dynamic> json) {
    return RespostaHealthPainelApi(
      ok: json['ok'] as bool,
      servico: json['servico'] as String,
      ts: json['ts'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ok': ok,
      'servico': servico,
      'ts': ts,
    };
  }
}

class ParametrosConsultaPeriodoPainel {
  final String? inicio;
  final String? fim;

  const ParametrosConsultaPeriodoPainel({
    this.inicio,
    this.fim,
  });

  factory ParametrosConsultaPeriodoPainel.fromJson(Map<String, dynamic> json) {
    return ParametrosConsultaPeriodoPainel(
      inicio: json['inicio'] as String?,
      fim: json['fim'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (inicio != null) 'inicio': inicio,
      if (fim != null) 'fim': fim,
    };
  }
}

class ParametrosConsultaErrosSentry {
  final String? periodo;
  final String? projeto;
  final String? servico;
  final String? ambiente;

  const ParametrosConsultaErrosSentry({
    this.periodo,
    this.projeto,
    this.servico,
    this.ambiente,
  });

  factory ParametrosConsultaErrosSentry.fromJson(Map<String, dynamic> json) {
    return ParametrosConsultaErrosSentry(
      periodo: json['periodo'] as String?,
      projeto: json['projeto'] as String?,
      servico: json['servico'] as String?,
      ambiente: json['ambiente'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (periodo != null) 'periodo': periodo,
      if (projeto != null) 'projeto': projeto,
      if (servico != null) 'servico': servico,
      if (ambiente != null) 'ambiente': ambiente,
    };
  }
}

class ParametrosConsultaAnalyticsPainel {
  final String? inicio;
  final String? fim;
  final bool? normalizarHistorico;

  const ParametrosConsultaAnalyticsPainel({
    this.inicio,
    this.fim,
    this.normalizarHistorico,
  });

  factory ParametrosConsultaAnalyticsPainel.fromJson(Map<String, dynamic> json) {
    return ParametrosConsultaAnalyticsPainel(
      inicio: json['inicio'] as String?,
      fim: json['fim'] as String?,
      normalizarHistorico: json['normalizar_historico'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (inicio != null) 'inicio': inicio,
      if (fim != null) 'fim': fim,
      if (normalizarHistorico != null) 'normalizar_historico': normalizarHistorico,
    };
  }
}

class ParametrosConteudoEpochClima {
  final String camada;
  final String? chave;
  final String? data;
  final String? pacote;
  final String? arquivo;
  final String? pontoId;
  final String? fonteId;
  final String? celulaId;
  final String? escopoPrimario;

  const ParametrosConteudoEpochClima({
    required this.camada,
    this.chave,
    this.data,
    this.pacote,
    this.arquivo,
    this.pontoId,
    this.fonteId,
    this.celulaId,
    this.escopoPrimario,
  });

  factory ParametrosConteudoEpochClima.fromJson(Map<String, dynamic> json) {
    return ParametrosConteudoEpochClima(
      camada: json['camada'] as String,
      chave: json['chave'] as String?,
      data: json['data'] as String?,
      pacote: json['pacote'] as String?,
      arquivo: json['arquivo'] as String?,
      pontoId: json['ponto_id'] as String?,
      fonteId: json['fonte_id'] as String?,
      celulaId: json['celula_id'] as String?,
      escopoPrimario: json['escopo_primario'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'camada': camada,
      if (chave != null) 'chave': chave,
      if (data != null) 'data': data,
      if (pacote != null) 'pacote': pacote,
      if (arquivo != null) 'arquivo': arquivo,
      if (pontoId != null) 'ponto_id': pontoId,
      if (fonteId != null) 'fonte_id': fonteId,
      if (celulaId != null) 'celula_id': celulaId,
      if (escopoPrimario != null) 'escopo_primario': escopoPrimario,
    };
  }
}

class ParametrosListarDadosAbertos {
  final String bucket;
  final String? prefixo;
  final String? cursor;

  const ParametrosListarDadosAbertos({
    required this.bucket,
    this.prefixo,
    this.cursor,
  });

  factory ParametrosListarDadosAbertos.fromJson(Map<String, dynamic> json) {
    return ParametrosListarDadosAbertos(
      bucket: json['bucket'] as String,
      prefixo: json['prefixo'] as String?,
      cursor: json['cursor'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'bucket': bucket,
      if (prefixo != null) 'prefixo': prefixo,
      if (cursor != null) 'cursor': cursor,
    };
  }
}

class ParametrosObjetoDadosAbertos {
  final String bucket;
  final String chave;

  const ParametrosObjetoDadosAbertos({
    required this.bucket,
    required this.chave,
  });

  factory ParametrosObjetoDadosAbertos.fromJson(Map<String, dynamic> json) {
    return ParametrosObjetoDadosAbertos(
      bucket: json['bucket'] as String,
      chave: json['chave'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'bucket': bucket,
      'chave': chave,
    };
  }
}

class RespostaSessaoPainel {
  final bool autenticado;
  final bool autorizado;
  final String? papel;
  final List<String> croquisPermitidos;
  final String? email;

  const RespostaSessaoPainel({
    required this.autenticado,
    required this.autorizado,
    this.papel,
    required this.croquisPermitidos,
    this.email,
  });

  factory RespostaSessaoPainel.fromJson(Map<String, dynamic> json) {
    return RespostaSessaoPainel(
      autenticado: json['autenticado'] as bool,
      autorizado: json['autorizado'] as bool,
      papel: json['papel'] as String?,
      croquisPermitidos: (json['croquis_permitidos'] as List<dynamic>).map((e) => e as String).toList(),
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'autenticado': autenticado,
      'autorizado': autorizado,
      'papel': papel,
      'croquis_permitidos': croquisPermitidos,
      'email': email,
    };
  }
}

class ContaPainel {
  final String id;
  final String emailNormalizado;
  final String? userId;
  final String papel;
  final bool ativo;
  final bool protegido;
  final List<String> croquisPermitidos;
  final String criadoEm;
  final String atualizadoEm;

  const ContaPainel({
    required this.id,
    required this.emailNormalizado,
    this.userId,
    required this.papel,
    required this.ativo,
    required this.protegido,
    required this.croquisPermitidos,
    required this.criadoEm,
    required this.atualizadoEm,
  });

  factory ContaPainel.fromJson(Map<String, dynamic> json) {
    return ContaPainel(
      id: json['id'] as String,
      emailNormalizado: json['email_normalizado'] as String,
      userId: json['user_id'] as String?,
      papel: json['papel'] as String,
      ativo: json['ativo'] as bool,
      protegido: json['protegido'] as bool,
      croquisPermitidos: (json['croquis_permitidos'] as List<dynamic>).map((e) => e as String).toList(),
      criadoEm: json['criado_em'] as String,
      atualizadoEm: json['atualizado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'email_normalizado': emailNormalizado,
      'user_id': userId,
      'papel': papel,
      'ativo': ativo,
      'protegido': protegido,
      'croquis_permitidos': croquisPermitidos,
      'criado_em': criadoEm,
      'atualizado_em': atualizadoEm,
    };
  }
}

class RegistroAuditoriaPainel {
  final String id;
  final String ocorridoEm;
  final String? atorUserId;
  final String? alvoContaId;
  final String alvoEmail;
  final String acao;
  final Map<String, dynamic> detalhes;

  const RegistroAuditoriaPainel({
    required this.id,
    required this.ocorridoEm,
    this.atorUserId,
    this.alvoContaId,
    required this.alvoEmail,
    required this.acao,
    required this.detalhes,
  });

  factory RegistroAuditoriaPainel.fromJson(Map<String, dynamic> json) {
    return RegistroAuditoriaPainel(
      id: json['id'] as String,
      ocorridoEm: json['ocorrido_em'] as String,
      atorUserId: json['ator_user_id'] as String?,
      alvoContaId: json['alvo_conta_id'] as String?,
      alvoEmail: json['alvo_email'] as String,
      acao: json['acao'] as String,
      detalhes: Map<String, dynamic>.from(json['detalhes'] as Map),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'ocorrido_em': ocorridoEm,
      'ator_user_id': atorUserId,
      'alvo_conta_id': alvoContaId,
      'alvo_email': alvoEmail,
      'acao': acao,
      'detalhes': detalhes,
    };
  }
}

class RespostaListarContasPainel {
  final List<ContaPainel> contas;
  final List<RegistroAuditoriaPainel> auditoriaRecente;

  const RespostaListarContasPainel({
    required this.contas,
    required this.auditoriaRecente,
  });

  factory RespostaListarContasPainel.fromJson(Map<String, dynamic> json) {
    return RespostaListarContasPainel(
      contas: (json['contas'] as List<dynamic>).map((e) => ContaPainel.fromJson(e as Map<String, dynamic>)).toList(),
      auditoriaRecente: (json['auditoria_recente'] as List<dynamic>).map((e) => RegistroAuditoriaPainel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'contas': contas.map((e) => e.toJson()).toList(),
      'auditoria_recente': auditoriaRecente.map((e) => e.toJson()).toList(),
    };
  }
}

class RequisicaoSalvarContaPainel {
  final String email;
  final String papel;
  final List<String> croquisPermitidos;
  final bool? ativo;

  const RequisicaoSalvarContaPainel({
    required this.email,
    required this.papel,
    required this.croquisPermitidos,
    this.ativo,
  });

  factory RequisicaoSalvarContaPainel.fromJson(Map<String, dynamic> json) {
    return RequisicaoSalvarContaPainel(
      email: json['email'] as String,
      papel: json['papel'] as String,
      croquisPermitidos: (json['croquis_permitidos'] as List<dynamic>).map((e) => e as String).toList(),
      ativo: json['ativo'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'email': email,
      'papel': papel,
      'croquis_permitidos': croquisPermitidos,
      if (ativo != null) 'ativo': ativo,
    };
  }
}

class RespostaRevogarContaPainel {
  final String contaId;
  final bool revogada;
  final String atualizadoEm;

  const RespostaRevogarContaPainel({
    required this.contaId,
    required this.revogada,
    required this.atualizadoEm,
  });

  factory RespostaRevogarContaPainel.fromJson(Map<String, dynamic> json) {
    return RespostaRevogarContaPainel(
      contaId: json['conta_id'] as String,
      revogada: json['revogada'] as bool,
      atualizadoEm: json['atualizado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'conta_id': contaId,
      'revogada': revogada,
      'atualizado_em': atualizadoEm,
    };
  }
}

class ResultadoSondaAlvo {
  final bool ok;
  final int? status;
  final int ms;
  final String? erro;

  const ResultadoSondaAlvo({
    required this.ok,
    this.status,
    required this.ms,
    this.erro,
  });

  factory ResultadoSondaAlvo.fromJson(Map<String, dynamic> json) {
    return ResultadoSondaAlvo(
      ok: json['ok'] as bool,
      status: json['status'] as int?,
      ms: json['ms'] as int,
      erro: json['erro'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ok': ok,
      'status': status,
      'ms': ms,
      if (erro != null) 'erro': erro,
    };
  }
}

class LinhaLogUptimeBackends {
  final String ts;
  final Map<String, ResultadoSondaAlvo> alvos;
  final int? dbBytes;

  const LinhaLogUptimeBackends({
    required this.ts,
    required this.alvos,
    this.dbBytes,
  });

  factory LinhaLogUptimeBackends.fromJson(Map<String, dynamic> json) {
    return LinhaLogUptimeBackends(
      ts: json['ts'] as String,
      alvos: (json['alvos'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, ResultadoSondaAlvo.fromJson(v as Map<String, dynamic>))),
      dbBytes: json['db_bytes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ts': ts,
      'alvos': alvos.map((k, v) => MapEntry(k, v.toJson())),
      if (dbBytes != null) 'db_bytes': dbBytes,
    };
  }
}

class ContainerDegradadoPainel {
  final String nome;
  final String estado;
  final String? detalhe;

  const ContainerDegradadoPainel({
    required this.nome,
    required this.estado,
    this.detalhe,
  });

  factory ContainerDegradadoPainel.fromJson(Map<String, dynamic> json) {
    return ContainerDegradadoPainel(
      nome: json['nome'] as String,
      estado: json['estado'] as String,
      detalhe: json['detalhe'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'nome': nome,
      'estado': estado,
      if (detalhe != null) 'detalhe': detalhe,
    };
  }
}

class LinhaLogVmGcp {
  final String ts;
  final double ramPct;
  final double discoPct;
  final double load1m;
  final double load5m;
  final double load15m;
  final int containersSaudaveis;
  final List<ContainerDegradadoPainel> containersDegradados;

  const LinhaLogVmGcp({
    required this.ts,
    required this.ramPct,
    required this.discoPct,
    required this.load1m,
    required this.load5m,
    required this.load15m,
    required this.containersSaudaveis,
    required this.containersDegradados,
  });

  factory LinhaLogVmGcp.fromJson(Map<String, dynamic> json) {
    return LinhaLogVmGcp(
      ts: json['ts'] as String,
      ramPct: (json['ram_pct'] as num).toDouble(),
      discoPct: (json['disco_pct'] as num).toDouble(),
      load1m: (json['load_1m'] as num).toDouble(),
      load5m: (json['load_5m'] as num).toDouble(),
      load15m: (json['load_15m'] as num).toDouble(),
      containersSaudaveis: json['containers_saudaveis'] as int,
      containersDegradados: (json['containers_degradados'] as List<dynamic>).map((e) => ContainerDegradadoPainel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ts': ts,
      'ram_pct': ramPct,
      'disco_pct': discoPct,
      'load_1m': load1m,
      'load_5m': load5m,
      'load_15m': load15m,
      'containers_saudaveis': containersSaudaveis,
      'containers_degradados': containersDegradados.map((e) => e.toJson()).toList(),
    };
  }
}

class RequisicaoIngestaoVmGcp {
  final String? ts;
  final double ramPct;
  final double discoPct;
  final double load1m;
  final double load5m;
  final double load15m;
  final int containersSaudaveis;
  final List<ContainerDegradadoPainel> containersDegradados;

  const RequisicaoIngestaoVmGcp({
    this.ts,
    required this.ramPct,
    required this.discoPct,
    required this.load1m,
    required this.load5m,
    required this.load15m,
    required this.containersSaudaveis,
    required this.containersDegradados,
  });

  factory RequisicaoIngestaoVmGcp.fromJson(Map<String, dynamic> json) {
    return RequisicaoIngestaoVmGcp(
      ts: json['ts'] as String?,
      ramPct: (json['ram_pct'] as num).toDouble(),
      discoPct: (json['disco_pct'] as num).toDouble(),
      load1m: (json['load_1m'] as num).toDouble(),
      load5m: (json['load_5m'] as num).toDouble(),
      load15m: (json['load_15m'] as num).toDouble(),
      containersSaudaveis: json['containers_saudaveis'] as int,
      containersDegradados: (json['containers_degradados'] as List<dynamic>).map((e) => ContainerDegradadoPainel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (ts != null) 'ts': ts,
      'ram_pct': ramPct,
      'disco_pct': discoPct,
      'load_1m': load1m,
      'load_5m': load5m,
      'load_15m': load15m,
      'containers_saudaveis': containersSaudaveis,
      'containers_degradados': containersDegradados.map((e) => e.toJson()).toList(),
    };
  }
}

class FalhaHttpBancoSupabase {
  final int id;
  final int? statusCode;
  final bool timedOut;
  final String? errorMsg;
  final String? content;
  final String created;

  const FalhaHttpBancoSupabase({
    required this.id,
    this.statusCode,
    required this.timedOut,
    this.errorMsg,
    this.content,
    required this.created,
  });

  factory FalhaHttpBancoSupabase.fromJson(Map<String, dynamic> json) {
    return FalhaHttpBancoSupabase(
      id: json['id'] as int,
      statusCode: json['status_code'] as int?,
      timedOut: json['timed_out'] as bool,
      errorMsg: json['error_msg'] as String?,
      content: json['content'] as String?,
      created: json['created'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'status_code': statusCode,
      'timed_out': timedOut,
      'error_msg': errorMsg,
      'content': content,
      'created': created,
    };
  }
}

class FalhaCronBancoSupabase {
  final int runid;
  final int jobid;
  final String? jobname;
  final String status;
  final String? returnMessage;
  final String startTime;

  const FalhaCronBancoSupabase({
    required this.runid,
    required this.jobid,
    this.jobname,
    required this.status,
    this.returnMessage,
    required this.startTime,
  });

  factory FalhaCronBancoSupabase.fromJson(Map<String, dynamic> json) {
    return FalhaCronBancoSupabase(
      runid: json['runid'] as int,
      jobid: json['jobid'] as int,
      jobname: json['jobname'] as String?,
      status: json['status'] as String,
      returnMessage: json['return_message'] as String?,
      startTime: json['start_time'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'runid': runid,
      'jobid': jobid,
      'jobname': jobname,
      'status': status,
      'return_message': returnMessage,
      'start_time': startTime,
    };
  }
}

class EstadoBancoSupabase {
  final int tamanhoBancoBytes;
  final int? maiorIdHttpResponse;
  final int? maiorRunidCron;
  final List<FalhaHttpBancoSupabase> falhasHttp;
  final List<FalhaCronBancoSupabase> falhasCron;
  final String coletadoEm;

  const EstadoBancoSupabase({
    required this.tamanhoBancoBytes,
    this.maiorIdHttpResponse,
    this.maiorRunidCron,
    required this.falhasHttp,
    required this.falhasCron,
    required this.coletadoEm,
  });

  factory EstadoBancoSupabase.fromJson(Map<String, dynamic> json) {
    return EstadoBancoSupabase(
      tamanhoBancoBytes: json['tamanho_banco_bytes'] as int,
      maiorIdHttpResponse: json['maior_id_http_response'] as int?,
      maiorRunidCron: json['maior_runid_cron'] as int?,
      falhasHttp: (json['falhas_http'] as List<dynamic>).map((e) => FalhaHttpBancoSupabase.fromJson(e as Map<String, dynamic>)).toList(),
      falhasCron: (json['falhas_cron'] as List<dynamic>).map((e) => FalhaCronBancoSupabase.fromJson(e as Map<String, dynamic>)).toList(),
      coletadoEm: json['coletado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'tamanho_banco_bytes': tamanhoBancoBytes,
      'maior_id_http_response': maiorIdHttpResponse,
      'maior_runid_cron': maiorRunidCron,
      'falhas_http': falhasHttp.map((e) => e.toJson()).toList(),
      'falhas_cron': falhasCron.map((e) => e.toJson()).toList(),
      'coletado_em': coletadoEm,
    };
  }
}

class ResumoDisponibilidadeAlvo {
  final String alvo;
  final double? uptimePct;
  final double? latenciaMediaMs;
  final double? latenciaP95Ms;
  final int totalSondas;
  final int sondasOk;
  final bool? ultimoOk;
  final int? ultimoStatus;
  final String? ultimoTs;

  const ResumoDisponibilidadeAlvo({
    required this.alvo,
    this.uptimePct,
    this.latenciaMediaMs,
    this.latenciaP95Ms,
    required this.totalSondas,
    required this.sondasOk,
    this.ultimoOk,
    this.ultimoStatus,
    this.ultimoTs,
  });

  factory ResumoDisponibilidadeAlvo.fromJson(Map<String, dynamic> json) {
    return ResumoDisponibilidadeAlvo(
      alvo: json['alvo'] as String,
      uptimePct: (json['uptime_pct'] as num?)?.toDouble(),
      latenciaMediaMs: (json['latencia_media_ms'] as num?)?.toDouble(),
      latenciaP95Ms: (json['latencia_p95_ms'] as num?)?.toDouble(),
      totalSondas: json['total_sondas'] as int,
      sondasOk: json['sondas_ok'] as int,
      ultimoOk: json['ultimo_ok'] as bool?,
      ultimoStatus: json['ultimo_status'] as int?,
      ultimoTs: json['ultimo_ts'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'alvo': alvo,
      'uptime_pct': uptimePct,
      'latencia_media_ms': latenciaMediaMs,
      'latencia_p95_ms': latenciaP95Ms,
      'total_sondas': totalSondas,
      'sondas_ok': sondasOk,
      'ultimo_ok': ultimoOk,
      'ultimo_status': ultimoStatus,
      'ultimo_ts': ultimoTs,
    };
  }
}

class RespostaSaudeBackends {
  final String inicio;
  final String fim;
  final List<ResumoDisponibilidadeAlvo> resumoAlvos;
  final List<LinhaLogUptimeBackends> logsUptime;
  final List<LinhaLogVmGcp> logsVmGcp;
  final EstadoBancoSupabase? bancoSupabase;

  const RespostaSaudeBackends({
    required this.inicio,
    required this.fim,
    required this.resumoAlvos,
    required this.logsUptime,
    required this.logsVmGcp,
    this.bancoSupabase,
  });

  factory RespostaSaudeBackends.fromJson(Map<String, dynamic> json) {
    return RespostaSaudeBackends(
      inicio: json['inicio'] as String,
      fim: json['fim'] as String,
      resumoAlvos: (json['resumo_alvos'] as List<dynamic>).map((e) => ResumoDisponibilidadeAlvo.fromJson(e as Map<String, dynamic>)).toList(),
      logsUptime: (json['logs_uptime'] as List<dynamic>).map((e) => LinhaLogUptimeBackends.fromJson(e as Map<String, dynamic>)).toList(),
      logsVmGcp: (json['logs_vm_gcp'] as List<dynamic>).map((e) => LinhaLogVmGcp.fromJson(e as Map<String, dynamic>)).toList(),
      bancoSupabase: json['banco_supabase'] != null ? EstadoBancoSupabase.fromJson(json['banco_supabase'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'inicio': inicio,
      'fim': fim,
      'resumo_alvos': resumoAlvos.map((e) => e.toJson()).toList(),
      'logs_uptime': logsUptime.map((e) => e.toJson()).toList(),
      'logs_vm_gcp': logsVmGcp.map((e) => e.toJson()).toList(),
      'banco_supabase': bancoSupabase?.toJson(),
    };
  }
}

class RespostaIngestaoOperacional {
  final bool aceito;
  final String chaveR2;
  final String registradoEm;

  const RespostaIngestaoOperacional({
    required this.aceito,
    required this.chaveR2,
    required this.registradoEm,
  });

  factory RespostaIngestaoOperacional.fromJson(Map<String, dynamic> json) {
    return RespostaIngestaoOperacional(
      aceito: json['aceito'] as bool,
      chaveR2: json['chave_r2'] as String,
      registradoEm: json['registrado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'aceito': aceito,
      'chave_r2': chaveR2,
      'registrado_em': registradoEm,
    };
  }
}

class PontoSerieErrosSentry {
  final String ts;
  final String projeto;
  final int quantidade;

  const PontoSerieErrosSentry({
    required this.ts,
    required this.projeto,
    required this.quantidade,
  });

  factory PontoSerieErrosSentry.fromJson(Map<String, dynamic> json) {
    return PontoSerieErrosSentry(
      ts: json['ts'] as String,
      projeto: json['projeto'] as String,
      quantidade: json['quantidade'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ts': ts,
      'projeto': projeto,
      'quantidade': quantidade,
    };
  }
}

class IssueAbertaSentry {
  final String id;
  final String shortId;
  final String titulo;
  final String projeto;
  final String? servico;
  final String? ambiente;
  final String nivel;
  final int eventos;
  final int usuariosAfetados;
  final String primeiraVez;
  final String ultimaVez;
  final String permalink;
  final String? githubIssueUrl;

  const IssueAbertaSentry({
    required this.id,
    required this.shortId,
    required this.titulo,
    required this.projeto,
    this.servico,
    this.ambiente,
    required this.nivel,
    required this.eventos,
    required this.usuariosAfetados,
    required this.primeiraVez,
    required this.ultimaVez,
    required this.permalink,
    this.githubIssueUrl,
  });

  factory IssueAbertaSentry.fromJson(Map<String, dynamic> json) {
    return IssueAbertaSentry(
      id: json['id'] as String,
      shortId: json['short_id'] as String,
      titulo: json['titulo'] as String,
      projeto: json['projeto'] as String,
      servico: json['servico'] as String?,
      ambiente: json['ambiente'] as String?,
      nivel: json['nivel'] as String,
      eventos: json['eventos'] as int,
      usuariosAfetados: json['usuarios_afetados'] as int,
      primeiraVez: json['primeira_vez'] as String,
      ultimaVez: json['ultima_vez'] as String,
      permalink: json['permalink'] as String,
      githubIssueUrl: json['github_issue_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'short_id': shortId,
      'titulo': titulo,
      'projeto': projeto,
      'servico': servico,
      'ambiente': ambiente,
      'nivel': nivel,
      'eventos': eventos,
      'usuarios_afetados': usuariosAfetados,
      'primeira_vez': primeiraVez,
      'ultima_vez': ultimaVez,
      'permalink': permalink,
      'github_issue_url': githubIssueUrl,
    };
  }
}

class RespostaErrosSentry {
  final String periodo;
  final String? projeto;
  final String? servico;
  final String? ambiente;
  final int totalEventos;
  final List<PontoSerieErrosSentry> serie;
  final List<IssueAbertaSentry> issuesAbertas;
  final List<String> projetosDisponiveis;
  final List<String> servicosDisponiveis;
  final String geradoEm;

  const RespostaErrosSentry({
    required this.periodo,
    this.projeto,
    this.servico,
    this.ambiente,
    required this.totalEventos,
    required this.serie,
    required this.issuesAbertas,
    required this.projetosDisponiveis,
    required this.servicosDisponiveis,
    required this.geradoEm,
  });

  factory RespostaErrosSentry.fromJson(Map<String, dynamic> json) {
    return RespostaErrosSentry(
      periodo: json['periodo'] as String,
      projeto: json['projeto'] as String?,
      servico: json['servico'] as String?,
      ambiente: json['ambiente'] as String?,
      totalEventos: json['total_eventos'] as int,
      serie: (json['serie'] as List<dynamic>).map((e) => PontoSerieErrosSentry.fromJson(e as Map<String, dynamic>)).toList(),
      issuesAbertas: (json['issues_abertas'] as List<dynamic>).map((e) => IssueAbertaSentry.fromJson(e as Map<String, dynamic>)).toList(),
      projetosDisponiveis: (json['projetos_disponiveis'] as List<dynamic>).map((e) => e as String).toList(),
      servicosDisponiveis: (json['servicos_disponiveis'] as List<dynamic>).map((e) => e as String).toList(),
      geradoEm: json['gerado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'periodo': periodo,
      'projeto': projeto,
      'servico': servico,
      'ambiente': ambiente,
      'total_eventos': totalEventos,
      'serie': serie.map((e) => e.toJson()).toList(),
      'issues_abertas': issuesAbertas.map((e) => e.toJson()).toList(),
      'projetos_disponiveis': projetosDisponiveis,
      'servicos_disponiveis': servicosDisponiveis,
      'gerado_em': geradoEm,
    };
  }
}

class ScorecardMetricaPainel {
  final double? valorAtual;
  final double? valorAnterior;
  final double? variacaoPct;

  const ScorecardMetricaPainel({
    this.valorAtual,
    this.valorAnterior,
    this.variacaoPct,
  });

  factory ScorecardMetricaPainel.fromJson(Map<String, dynamic> json) {
    return ScorecardMetricaPainel(
      valorAtual: (json['valor_atual'] as num?)?.toDouble(),
      valorAnterior: (json['valor_anterior'] as num?)?.toDouble(),
      variacaoPct: (json['variacao_pct'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'valor_atual': valorAtual,
      'valor_anterior': valorAnterior,
      'variacao_pct': variacaoPct,
    };
  }
}

class PontoSerieTemporalNumero {
  final String data;
  final double valor;

  const PontoSerieTemporalNumero({
    required this.data,
    required this.valor,
  });

  factory PontoSerieTemporalNumero.fromJson(Map<String, dynamic> json) {
    return PontoSerieTemporalNumero(
      data: json['data'] as String,
      valor: (json['valor'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'data': data,
      'valor': valor,
    };
  }
}

class ItemRankingPainel {
  final String chave;
  final String rotulo;
  final double valor;
  final double? percentual;

  const ItemRankingPainel({
    required this.chave,
    required this.rotulo,
    required this.valor,
    this.percentual,
  });

  factory ItemRankingPainel.fromJson(Map<String, dynamic> json) {
    return ItemRankingPainel(
      chave: json['chave'] as String,
      rotulo: json['rotulo'] as String,
      valor: (json['valor'] as num).toDouble(),
      percentual: (json['percentual'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'chave': chave,
      'rotulo': rotulo,
      'valor': valor,
      'percentual': percentual,
    };
  }
}

class ItemPicoMaisAcessadoPainel {
  final String idCroqui;
  final String rotulo;
  final int sessoes;
  final int aberturas;
  final double? percentualSessoes;

  const ItemPicoMaisAcessadoPainel({
    required this.idCroqui,
    required this.rotulo,
    required this.sessoes,
    required this.aberturas,
    this.percentualSessoes,
  });

  factory ItemPicoMaisAcessadoPainel.fromJson(Map<String, dynamic> json) {
    return ItemPicoMaisAcessadoPainel(
      idCroqui: json['id_croqui'] as String,
      rotulo: json['rotulo'] as String,
      sessoes: json['sessoes'] as int,
      aberturas: json['aberturas'] as int,
      percentualSessoes: (json['percentual_sessoes'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id_croqui': idCroqui,
      'rotulo': rotulo,
      'sessoes': sessoes,
      'aberturas': aberturas,
      'percentual_sessoes': percentualSessoes,
    };
  }
}

class SerieVersaoDiaPainel {
  final String data;
  final Map<String, int> usuariosPorVersao;

  const SerieVersaoDiaPainel({
    required this.data,
    required this.usuariosPorVersao,
  });

  factory SerieVersaoDiaPainel.fromJson(Map<String, dynamic> json) {
    return SerieVersaoDiaPainel(
      data: json['data'] as String,
      usuariosPorVersao: (json['usuarios_por_versao'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, v as int)),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'data': data,
      'usuarios_por_versao': usuariosPorVersao,
    };
  }
}

class MetricaLatenciaTierPainel {
  final String tierDispositivo;
  final double mediaMs;
  final int amostras;

  const MetricaLatenciaTierPainel({
    required this.tierDispositivo,
    required this.mediaMs,
    required this.amostras,
  });

  factory MetricaLatenciaTierPainel.fromJson(Map<String, dynamic> json) {
    return MetricaLatenciaTierPainel(
      tierDispositivo: json['tier_dispositivo'] as String,
      mediaMs: (json['media_ms'] as num).toDouble(),
      amostras: json['amostras'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'tier_dispositivo': tierDispositivo,
      'media_ms': mediaMs,
      'amostras': amostras,
    };
  }
}

class ResumoUmamiWebPainel {
  final int pageviews;
  final int visitantes;
  final int visitas;
  final int rejeicoes;
  final int tempoTotalSegundos;
  final List<ItemRankingPainel> paginasPrincipais;
  final List<ItemRankingPainel> paisesPrincipais;

  const ResumoUmamiWebPainel({
    required this.pageviews,
    required this.visitantes,
    required this.visitas,
    required this.rejeicoes,
    required this.tempoTotalSegundos,
    required this.paginasPrincipais,
    required this.paisesPrincipais,
  });

  factory ResumoUmamiWebPainel.fromJson(Map<String, dynamic> json) {
    return ResumoUmamiWebPainel(
      pageviews: json['pageviews'] as int,
      visitantes: json['visitantes'] as int,
      visitas: json['visitas'] as int,
      rejeicoes: json['rejeicoes'] as int,
      tempoTotalSegundos: json['tempo_total_segundos'] as int,
      paginasPrincipais: (json['paginas_principais'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
      paisesPrincipais: (json['paises_principais'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pageviews': pageviews,
      'visitantes': visitantes,
      'visitas': visitas,
      'rejeicoes': rejeicoes,
      'tempo_total_segundos': tempoTotalSegundos,
      'paginas_principais': paginasPrincipais.map((e) => e.toJson()).toList(),
      'paises_principais': paisesPrincipais.map((e) => e.toJson()).toList(),
    };
  }
}

class RespostaAnalyticsPanorama {
  final String inicio;
  final String fim;
  final bool historicoNormalizado;
  final bool latenciaPendenteCadastroGa4;
  final String? fonteGa4Indisponivel;
  final ResumoUmamiWebPainel? umamiWeb;
  final String? umamiErro;
  final ResumoUmamiWebPainel? umamiArestaCc;
  final String? umamiArestaCcErro;
  final ScorecardMetricaPainel escaladoresAtivos;
  final ScorecardMetricaPainel tempoSessaoSegundos;
  final ScorecardMetricaPainel eventosPorSessao;
  final ScorecardMetricaPainel croquisAbertos;
  final ScorecardMetricaPainel setoresVisualizados;
  final ScorecardMetricaPainel escaladasConsultadas;
  final List<PontoSerieTemporalNumero> sessoesPorDia;
  final List<ItemPicoMaisAcessadoPainel> picosMaisAcessados;
  final List<PontoSerieTemporalNumero> novosEscaladoresPorDia;
  final List<ItemRankingPainel> distribuicaoPlataforma;
  final List<SerieVersaoDiaPainel> distribuicaoVersaoPorDia;
  final List<ItemRankingPainel> usoPorAba;
  final List<ItemRankingPainel> aberturasOnlineVsOffline;
  final List<ItemRankingPainel> origensHome;
  final List<MetricaLatenciaTierPainel> latenciaPorTier;

  const RespostaAnalyticsPanorama({
    required this.inicio,
    required this.fim,
    required this.historicoNormalizado,
    required this.latenciaPendenteCadastroGa4,
    this.fonteGa4Indisponivel,
    this.umamiWeb,
    this.umamiErro,
    this.umamiArestaCc,
    this.umamiArestaCcErro,
    required this.escaladoresAtivos,
    required this.tempoSessaoSegundos,
    required this.eventosPorSessao,
    required this.croquisAbertos,
    required this.setoresVisualizados,
    required this.escaladasConsultadas,
    required this.sessoesPorDia,
    required this.picosMaisAcessados,
    required this.novosEscaladoresPorDia,
    required this.distribuicaoPlataforma,
    required this.distribuicaoVersaoPorDia,
    required this.usoPorAba,
    required this.aberturasOnlineVsOffline,
    required this.origensHome,
    required this.latenciaPorTier,
  });

  factory RespostaAnalyticsPanorama.fromJson(Map<String, dynamic> json) {
    return RespostaAnalyticsPanorama(
      inicio: json['inicio'] as String,
      fim: json['fim'] as String,
      historicoNormalizado: json['historico_normalizado'] as bool,
      latenciaPendenteCadastroGa4: json['latencia_pendente_cadastro_ga4'] as bool,
      fonteGa4Indisponivel: json['fonte_ga4_indisponivel'] as String?,
      umamiWeb: json['umami_web'] != null ? ResumoUmamiWebPainel.fromJson(json['umami_web'] as Map<String, dynamic>) : null,
      umamiErro: json['umami_erro'] as String?,
      umamiArestaCc: json['umami_aresta_cc'] != null ? ResumoUmamiWebPainel.fromJson(json['umami_aresta_cc'] as Map<String, dynamic>) : null,
      umamiArestaCcErro: json['umami_aresta_cc_erro'] as String?,
      escaladoresAtivos: ScorecardMetricaPainel.fromJson(json['escaladores_ativos'] as Map<String, dynamic>),
      tempoSessaoSegundos: ScorecardMetricaPainel.fromJson(json['tempo_sessao_segundos'] as Map<String, dynamic>),
      eventosPorSessao: ScorecardMetricaPainel.fromJson(json['eventos_por_sessao'] as Map<String, dynamic>),
      croquisAbertos: ScorecardMetricaPainel.fromJson(json['croquis_abertos'] as Map<String, dynamic>),
      setoresVisualizados: ScorecardMetricaPainel.fromJson(json['setores_visualizados'] as Map<String, dynamic>),
      escaladasConsultadas: ScorecardMetricaPainel.fromJson(json['escaladas_consultadas'] as Map<String, dynamic>),
      sessoesPorDia: (json['sessoes_por_dia'] as List<dynamic>).map((e) => PontoSerieTemporalNumero.fromJson(e as Map<String, dynamic>)).toList(),
      picosMaisAcessados: (json['picos_mais_acessados'] as List<dynamic>).map((e) => ItemPicoMaisAcessadoPainel.fromJson(e as Map<String, dynamic>)).toList(),
      novosEscaladoresPorDia: (json['novos_escaladores_por_dia'] as List<dynamic>).map((e) => PontoSerieTemporalNumero.fromJson(e as Map<String, dynamic>)).toList(),
      distribuicaoPlataforma: (json['distribuicao_plataforma'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
      distribuicaoVersaoPorDia: (json['distribuicao_versao_por_dia'] as List<dynamic>).map((e) => SerieVersaoDiaPainel.fromJson(e as Map<String, dynamic>)).toList(),
      usoPorAba: (json['uso_por_aba'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
      aberturasOnlineVsOffline: (json['aberturas_online_vs_offline'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
      origensHome: (json['origens_home'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
      latenciaPorTier: (json['latencia_por_tier'] as List<dynamic>).map((e) => MetricaLatenciaTierPainel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'inicio': inicio,
      'fim': fim,
      'historico_normalizado': historicoNormalizado,
      'latencia_pendente_cadastro_ga4': latenciaPendenteCadastroGa4,
      'fonte_ga4_indisponivel': fonteGa4Indisponivel,
      'umami_web': umamiWeb?.toJson(),
      'umami_erro': umamiErro,
      'umami_aresta_cc': umamiArestaCc?.toJson(),
      'umami_aresta_cc_erro': umamiArestaCcErro,
      'escaladores_ativos': escaladoresAtivos.toJson(),
      'tempo_sessao_segundos': tempoSessaoSegundos.toJson(),
      'eventos_por_sessao': eventosPorSessao.toJson(),
      'croquis_abertos': croquisAbertos.toJson(),
      'setores_visualizados': setoresVisualizados.toJson(),
      'escaladas_consultadas': escaladasConsultadas.toJson(),
      'sessoes_por_dia': sessoesPorDia.map((e) => e.toJson()).toList(),
      'picos_mais_acessados': picosMaisAcessados.map((e) => e.toJson()).toList(),
      'novos_escaladores_por_dia': novosEscaladoresPorDia.map((e) => e.toJson()).toList(),
      'distribuicao_plataforma': distribuicaoPlataforma.map((e) => e.toJson()).toList(),
      'distribuicao_versao_por_dia': distribuicaoVersaoPorDia.map((e) => e.toJson()).toList(),
      'uso_por_aba': usoPorAba.map((e) => e.toJson()).toList(),
      'aberturas_online_vs_offline': aberturasOnlineVsOffline.map((e) => e.toJson()).toList(),
      'origens_home': origensHome.map((e) => e.toJson()).toList(),
      'latencia_por_tier': latenciaPorTier.map((e) => e.toJson()).toList(),
    };
  }
}

class RespostaAnalyticsCroqui {
  final String croquiId;
  final String? nomeCroqui;
  final String inicio;
  final String fim;
  final bool historicoNormalizado;
  final String? fonteGa4Indisponivel;
  final ScorecardMetricaPainel escaladoresNoPico;
  final ScorecardMetricaPainel tempoEngajamentoMedioSegundos;
  final ScorecardMetricaPainel acoesPorVisita;
  final ScorecardMetricaPainel acessosAoCroqui;
  final ScorecardMetricaPainel setoresExplorados;
  final ScorecardMetricaPainel escaladasConsultadas;
  final List<ItemRankingPainel> topSetores;
  final List<ItemRankingPainel> topEscaladas;
  final List<PontoSerieTemporalNumero> sessoesPorDia;
  final List<PontoSerieTemporalNumero> downloadsOfflinePorDia;
  final List<ItemRankingPainel> onlineVsOffline;
  final List<ItemRankingPainel> origensDescoberta;

  const RespostaAnalyticsCroqui({
    required this.croquiId,
    this.nomeCroqui,
    required this.inicio,
    required this.fim,
    required this.historicoNormalizado,
    this.fonteGa4Indisponivel,
    required this.escaladoresNoPico,
    required this.tempoEngajamentoMedioSegundos,
    required this.acoesPorVisita,
    required this.acessosAoCroqui,
    required this.setoresExplorados,
    required this.escaladasConsultadas,
    required this.topSetores,
    required this.topEscaladas,
    required this.sessoesPorDia,
    required this.downloadsOfflinePorDia,
    required this.onlineVsOffline,
    required this.origensDescoberta,
  });

  factory RespostaAnalyticsCroqui.fromJson(Map<String, dynamic> json) {
    return RespostaAnalyticsCroqui(
      croquiId: json['croqui_id'] as String,
      nomeCroqui: json['nome_croqui'] as String?,
      inicio: json['inicio'] as String,
      fim: json['fim'] as String,
      historicoNormalizado: json['historico_normalizado'] as bool,
      fonteGa4Indisponivel: json['fonte_ga4_indisponivel'] as String?,
      escaladoresNoPico: ScorecardMetricaPainel.fromJson(json['escaladores_no_pico'] as Map<String, dynamic>),
      tempoEngajamentoMedioSegundos: ScorecardMetricaPainel.fromJson(json['tempo_engajamento_medio_segundos'] as Map<String, dynamic>),
      acoesPorVisita: ScorecardMetricaPainel.fromJson(json['acoes_por_visita'] as Map<String, dynamic>),
      acessosAoCroqui: ScorecardMetricaPainel.fromJson(json['acessos_ao_croqui'] as Map<String, dynamic>),
      setoresExplorados: ScorecardMetricaPainel.fromJson(json['setores_explorados'] as Map<String, dynamic>),
      escaladasConsultadas: ScorecardMetricaPainel.fromJson(json['escaladas_consultadas'] as Map<String, dynamic>),
      topSetores: (json['top_setores'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
      topEscaladas: (json['top_escaladas'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
      sessoesPorDia: (json['sessoes_por_dia'] as List<dynamic>).map((e) => PontoSerieTemporalNumero.fromJson(e as Map<String, dynamic>)).toList(),
      downloadsOfflinePorDia: (json['downloads_offline_por_dia'] as List<dynamic>).map((e) => PontoSerieTemporalNumero.fromJson(e as Map<String, dynamic>)).toList(),
      onlineVsOffline: (json['online_vs_offline'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
      origensDescoberta: (json['origens_descoberta'] as List<dynamic>).map((e) => ItemRankingPainel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'croqui_id': croquiId,
      'nome_croqui': nomeCroqui,
      'inicio': inicio,
      'fim': fim,
      'historico_normalizado': historicoNormalizado,
      'fonte_ga4_indisponivel': fonteGa4Indisponivel,
      'escaladores_no_pico': escaladoresNoPico.toJson(),
      'tempo_engajamento_medio_segundos': tempoEngajamentoMedioSegundos.toJson(),
      'acoes_por_visita': acoesPorVisita.toJson(),
      'acessos_ao_croqui': acessosAoCroqui.toJson(),
      'setores_explorados': setoresExplorados.toJson(),
      'escaladas_consultadas': escaladasConsultadas.toJson(),
      'top_setores': topSetores.map((e) => e.toJson()).toList(),
      'top_escaladas': topEscaladas.map((e) => e.toJson()).toList(),
      'sessoes_por_dia': sessoesPorDia.map((e) => e.toJson()).toList(),
      'downloads_offline_por_dia': downloadsOfflinePorDia.map((e) => e.toJson()).toList(),
      'online_vs_offline': onlineVsOffline.map((e) => e.toJson()).toList(),
      'origens_descoberta': origensDescoberta.map((e) => e.toJson()).toList(),
    };
  }
}

class FeedbackAbertoCroqui {
  final int numero;
  final String titulo;
  final String criadoEm;
  final List<String> labels;
  final String htmlUrl;
  final int comentarios;

  const FeedbackAbertoCroqui({
    required this.numero,
    required this.titulo,
    required this.criadoEm,
    required this.labels,
    required this.htmlUrl,
    required this.comentarios,
  });

  factory FeedbackAbertoCroqui.fromJson(Map<String, dynamic> json) {
    return FeedbackAbertoCroqui(
      numero: json['numero'] as int,
      titulo: json['titulo'] as String,
      criadoEm: json['criado_em'] as String,
      labels: (json['labels'] as List<dynamic>).map((e) => e as String).toList(),
      htmlUrl: json['html_url'] as String,
      comentarios: json['comentarios'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'numero': numero,
      'titulo': titulo,
      'criado_em': criadoEm,
      'labels': labels,
      'html_url': htmlUrl,
      'comentarios': comentarios,
    };
  }
}

class RespostaFeedbacksCroqui {
  final String croquiId;
  final int totalAbertos;
  final List<FeedbackAbertoCroqui> itens;
  final String consultadoEm;

  const RespostaFeedbacksCroqui({
    required this.croquiId,
    required this.totalAbertos,
    required this.itens,
    required this.consultadoEm,
  });

  factory RespostaFeedbacksCroqui.fromJson(Map<String, dynamic> json) {
    return RespostaFeedbacksCroqui(
      croquiId: json['croqui_id'] as String,
      totalAbertos: json['total_abertos'] as int,
      itens: (json['itens'] as List<dynamic>).map((e) => FeedbackAbertoCroqui.fromJson(e as Map<String, dynamic>)).toList(),
      consultadoEm: json['consultado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'croqui_id': croquiId,
      'total_abertos': totalAbertos,
      'itens': itens.map((e) => e.toJson()).toList(),
      'consultado_em': consultadoEm,
    };
  }
}

class EstadoFonteClimaLog {
  final String status;
  final bool coletou;
  final String? rodadaUtc;
  final String? detalhe;
  final int? bytesMes;

  const EstadoFonteClimaLog({
    required this.status,
    required this.coletou,
    this.rodadaUtc,
    this.detalhe,
    this.bytesMes,
  });

  factory EstadoFonteClimaLog.fromJson(Map<String, dynamic> json) {
    return EstadoFonteClimaLog(
      status: json['status'] as String,
      coletou: json['coletou'] as bool,
      rodadaUtc: json['rodada_utc'] as String?,
      detalhe: json['detalhe'] as String?,
      bytesMes: json['bytes_mes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      'coletou': coletou,
      if (rodadaUtc != null) 'rodada_utc': rodadaUtc,
      if (detalhe != null) 'detalhe': detalhe,
      if (bytesMes != null) 'bytes_mes': bytesMes,
    };
  }
}

class LinhaLogSaudeClima {
  final String ts;
  final int duracaoMs;
  final int? cpuMs;
  final Map<String, EstadoFonteClimaLog> fontes;
  final List<String>? ufsFalhasCemaden;

  const LinhaLogSaudeClima({
    required this.ts,
    required this.duracaoMs,
    this.cpuMs,
    required this.fontes,
    this.ufsFalhasCemaden,
  });

  factory LinhaLogSaudeClima.fromJson(Map<String, dynamic> json) {
    return LinhaLogSaudeClima(
      ts: json['ts'] as String,
      duracaoMs: json['duracao_ms'] as int,
      cpuMs: json['cpu_ms'] as int?,
      fontes: (json['fontes'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, EstadoFonteClimaLog.fromJson(v as Map<String, dynamic>))),
      ufsFalhasCemaden: json['ufs_falhas_cemaden'] != null ? (json['ufs_falhas_cemaden'] as List<dynamic>).map((e) => e as String).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ts': ts,
      'duracao_ms': duracaoMs,
      if (cpuMs != null) 'cpu_ms': cpuMs,
      'fontes': fontes.map((k, v) => MapEntry(k, v.toJson())),
      if (ufsFalhasCemaden != null) 'ufs_falhas_cemaden': ufsFalhasCemaden,
    };
  }
}

class RequisicaoIngestaoSaudeClima {
  final String? ts;
  final int duracaoMs;
  final int? cpuMs;
  final Map<String, EstadoFonteClimaLog> fontes;
  final List<String>? ufsFalhasCemaden;

  const RequisicaoIngestaoSaudeClima({
    this.ts,
    required this.duracaoMs,
    this.cpuMs,
    required this.fontes,
    this.ufsFalhasCemaden,
  });

  factory RequisicaoIngestaoSaudeClima.fromJson(Map<String, dynamic> json) {
    return RequisicaoIngestaoSaudeClima(
      ts: json['ts'] as String?,
      duracaoMs: json['duracao_ms'] as int,
      cpuMs: json['cpu_ms'] as int?,
      fontes: (json['fontes'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, EstadoFonteClimaLog.fromJson(v as Map<String, dynamic>))),
      ufsFalhasCemaden: json['ufs_falhas_cemaden'] != null ? (json['ufs_falhas_cemaden'] as List<dynamic>).map((e) => e as String).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (ts != null) 'ts': ts,
      'duracao_ms': duracaoMs,
      if (cpuMs != null) 'cpu_ms': cpuMs,
      'fontes': fontes.map((k, v) => MapEntry(k, v.toJson())),
      if (ufsFalhasCemaden != null) 'ufs_falhas_cemaden': ufsFalhasCemaden,
    };
  }
}

class ResumoSaudeFonteClima {
  final String fonteId;
  final String nomeExibicao;
  final String statusAtual;
  final double? uptimePct;
  final int totalTicks;
  final int ticksColeta;
  final String? ultimaRodadaUtc;
  final String? detalheAtual;
  final int? bytesMes;

  const ResumoSaudeFonteClima({
    required this.fonteId,
    required this.nomeExibicao,
    required this.statusAtual,
    this.uptimePct,
    required this.totalTicks,
    required this.ticksColeta,
    this.ultimaRodadaUtc,
    this.detalheAtual,
    this.bytesMes,
  });

  factory ResumoSaudeFonteClima.fromJson(Map<String, dynamic> json) {
    return ResumoSaudeFonteClima(
      fonteId: json['fonte_id'] as String,
      nomeExibicao: json['nome_exibicao'] as String,
      statusAtual: json['status_atual'] as String,
      uptimePct: (json['uptime_pct'] as num?)?.toDouble(),
      totalTicks: json['total_ticks'] as int,
      ticksColeta: json['ticks_coleta'] as int,
      ultimaRodadaUtc: json['ultima_rodada_utc'] as String?,
      detalheAtual: json['detalhe_atual'] as String?,
      bytesMes: json['bytes_mes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'fonte_id': fonteId,
      'nome_exibicao': nomeExibicao,
      'status_atual': statusAtual,
      'uptime_pct': uptimePct,
      'total_ticks': totalTicks,
      'ticks_coleta': ticksColeta,
      'ultima_rodada_utc': ultimaRodadaUtc,
      'detalhe_atual': detalheAtual,
      if (bytesMes != null) 'bytes_mes': bytesMes,
    };
  }
}

class RespostaSaudeClimaPainel {
  final String inicio;
  final String fim;
  final List<ResumoSaudeFonteClima> fontes;
  final List<LinhaLogSaudeClima> logsSaudeClima;
  final int? cotaMensalBigqueryBytes;
  final int? limiteMensalBigqueryBytes;
  final List<String> ufsFalhasCemaden;
  final String? ultimaExecucaoOrquestrador;

  const RespostaSaudeClimaPainel({
    required this.inicio,
    required this.fim,
    required this.fontes,
    required this.logsSaudeClima,
    this.cotaMensalBigqueryBytes,
    this.limiteMensalBigqueryBytes,
    required this.ufsFalhasCemaden,
    this.ultimaExecucaoOrquestrador,
  });

  factory RespostaSaudeClimaPainel.fromJson(Map<String, dynamic> json) {
    return RespostaSaudeClimaPainel(
      inicio: json['inicio'] as String,
      fim: json['fim'] as String,
      fontes: (json['fontes'] as List<dynamic>).map((e) => ResumoSaudeFonteClima.fromJson(e as Map<String, dynamic>)).toList(),
      logsSaudeClima: (json['logs_saude_clima'] as List<dynamic>).map((e) => LinhaLogSaudeClima.fromJson(e as Map<String, dynamic>)).toList(),
      cotaMensalBigqueryBytes: json['cota_mensal_bigquery_bytes'] as int?,
      limiteMensalBigqueryBytes: json['limite_mensal_bigquery_bytes'] as int?,
      ufsFalhasCemaden: (json['ufs_falhas_cemaden'] as List<dynamic>).map((e) => e as String).toList(),
      ultimaExecucaoOrquestrador: json['ultima_execucao_orquestrador'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'inicio': inicio,
      'fim': fim,
      'fontes': fontes.map((e) => e.toJson()).toList(),
      'logs_saude_clima': logsSaudeClima.map((e) => e.toJson()).toList(),
      'cota_mensal_bigquery_bytes': cotaMensalBigqueryBytes,
      'limite_mensal_bigquery_bytes': limiteMensalBigqueryBytes,
      'ufs_falhas_cemaden': ufsFalhasCemaden,
      'ultima_execucao_orquestrador': ultimaExecucaoOrquestrador,
    };
  }
}

class ResumoPontoClimaPainel {
  final String id;
  final String rotulo;
  final String escopo;
  final String tipo;
  final String? uf;
  final double latitude;
  final double longitude;
  final double? altitudeM;
  final int? estacaoCemadenId;
  final String? estacaoInmetCodigo;
  final Map<String, String> celulasPorFonte;
  final Map<String, String>? escopoPorFonte;

  const ResumoPontoClimaPainel({
    required this.id,
    required this.rotulo,
    required this.escopo,
    required this.tipo,
    this.uf,
    required this.latitude,
    required this.longitude,
    this.altitudeM,
    this.estacaoCemadenId,
    this.estacaoInmetCodigo,
    required this.celulasPorFonte,
    this.escopoPorFonte,
  });

  factory ResumoPontoClimaPainel.fromJson(Map<String, dynamic> json) {
    return ResumoPontoClimaPainel(
      id: json['id'] as String,
      rotulo: json['rotulo'] as String,
      escopo: json['escopo'] as String,
      tipo: json['tipo'] as String,
      uf: json['uf'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      altitudeM: (json['altitude_m'] as num?)?.toDouble(),
      estacaoCemadenId: json['estacao_cemaden_id'] as int?,
      estacaoInmetCodigo: json['estacao_inmet_codigo'] as String?,
      celulasPorFonte: (json['celulas_por_fonte'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, v as String)),
      escopoPorFonte: json['escopo_por_fonte'] != null ? (json['escopo_por_fonte'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, v as String)) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'rotulo': rotulo,
      'escopo': escopo,
      'tipo': tipo,
      'uf': uf,
      'latitude': latitude,
      'longitude': longitude,
      'altitude_m': altitudeM,
      'estacao_cemaden_id': estacaoCemadenId,
      'estacao_inmet_codigo': estacaoInmetCodigo,
      'celulas_por_fonte': celulasPorFonte,
      if (escopoPorFonte != null) 'escopo_por_fonte': escopoPorFonte,
    };
  }
}

class ItemArquivoEpochClima {
  final String camada;
  final String escopo;
  final String categoria;
  final String? fonteId;
  final String? coletadoEm;
  final String chaveOuCaminho;
  final String? pacoteCold;
  final int? tamanhoBytes;

  const ItemArquivoEpochClima({
    required this.camada,
    required this.escopo,
    required this.categoria,
    this.fonteId,
    this.coletadoEm,
    required this.chaveOuCaminho,
    this.pacoteCold,
    this.tamanhoBytes,
  });

  factory ItemArquivoEpochClima.fromJson(Map<String, dynamic> json) {
    return ItemArquivoEpochClima(
      camada: json['camada'] as String,
      escopo: json['escopo'] as String,
      categoria: json['categoria'] as String,
      fonteId: json['fonte_id'] as String?,
      coletadoEm: json['coletado_em'] as String?,
      chaveOuCaminho: json['chave_ou_caminho'] as String,
      pacoteCold: json['pacote_cold'] as String?,
      tamanhoBytes: json['tamanho_bytes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'camada': camada,
      'escopo': escopo,
      'categoria': categoria,
      'fonte_id': fonteId,
      'coletado_em': coletadoEm,
      'chave_ou_caminho': chaveOuCaminho,
      'pacote_cold': pacoteCold,
      'tamanho_bytes': tamanhoBytes,
    };
  }
}

class DiaEpochsClima {
  final String dataUtc;
  final String camada;
  final List<ItemArquivoEpochClima> arquivos;

  const DiaEpochsClima({
    required this.dataUtc,
    required this.camada,
    required this.arquivos,
  });

  factory DiaEpochsClima.fromJson(Map<String, dynamic> json) {
    return DiaEpochsClima(
      dataUtc: json['data_utc'] as String,
      camada: json['camada'] as String,
      arquivos: (json['arquivos'] as List<dynamic>).map((e) => ItemArquivoEpochClima.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'data_utc': dataUtc,
      'camada': camada,
      'arquivos': arquivos.map((e) => e.toJson()).toList(),
    };
  }
}

class RespostaListarEpochsClima {
  final List<ResumoPontoClimaPainel> pontos;
  final List<DiaEpochsClima> dias;
  final String geradoEm;

  const RespostaListarEpochsClima({
    required this.pontos,
    required this.dias,
    required this.geradoEm,
  });

  factory RespostaListarEpochsClima.fromJson(Map<String, dynamic> json) {
    return RespostaListarEpochsClima(
      pontos: (json['pontos'] as List<dynamic>).map((e) => ResumoPontoClimaPainel.fromJson(e as Map<String, dynamic>)).toList(),
      dias: (json['dias'] as List<dynamic>).map((e) => DiaEpochsClima.fromJson(e as Map<String, dynamic>)).toList(),
      geradoEm: json['gerado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pontos': pontos.map((e) => e.toJson()).toList(),
      'dias': dias.map((e) => e.toJson()).toList(),
      'gerado_em': geradoEm,
    };
  }
}

class RespostaEpochAtualClima {
  final String? pontoId;
  final String coletadoEm;
  final String origem;
  final Map<String, dynamic> dados;

  const RespostaEpochAtualClima({
    this.pontoId,
    required this.coletadoEm,
    required this.origem,
    required this.dados,
  });

  factory RespostaEpochAtualClima.fromJson(Map<String, dynamic> json) {
    return RespostaEpochAtualClima(
      pontoId: json['ponto_id'] as String?,
      coletadoEm: json['coletado_em'] as String,
      origem: json['origem'] as String,
      dados: Map<String, dynamic>.from(json['dados'] as Map),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ponto_id': pontoId,
      'coletado_em': coletadoEm,
      'origem': origem,
      'dados': dados,
    };
  }
}

class ObjetoDadosAbertos {
  final String chave;
  final String nome;
  final bool ehPasta;
  final int? tamanhoBytes;
  final String? atualizadoEm;
  final String? etag;

  const ObjetoDadosAbertos({
    required this.chave,
    required this.nome,
    required this.ehPasta,
    this.tamanhoBytes,
    this.atualizadoEm,
    this.etag,
  });

  factory ObjetoDadosAbertos.fromJson(Map<String, dynamic> json) {
    return ObjetoDadosAbertos(
      chave: json['chave'] as String,
      nome: json['nome'] as String,
      ehPasta: json['eh_pasta'] as bool,
      tamanhoBytes: json['tamanho_bytes'] as int?,
      atualizadoEm: json['atualizado_em'] as String?,
      etag: json['etag'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'chave': chave,
      'nome': nome,
      'eh_pasta': ehPasta,
      'tamanho_bytes': tamanhoBytes,
      'atualizado_em': atualizadoEm,
      'etag': etag,
    };
  }
}

class RespostaListarDadosAbertos {
  final String bucket;
  final String prefixo;
  final String? proximoCursor;
  final List<ObjetoDadosAbertos> itens;

  const RespostaListarDadosAbertos({
    required this.bucket,
    required this.prefixo,
    this.proximoCursor,
    required this.itens,
  });

  factory RespostaListarDadosAbertos.fromJson(Map<String, dynamic> json) {
    return RespostaListarDadosAbertos(
      bucket: json['bucket'] as String,
      prefixo: json['prefixo'] as String,
      proximoCursor: json['proximo_cursor'] as String?,
      itens: (json['itens'] as List<dynamic>).map((e) => ObjetoDadosAbertos.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'bucket': bucket,
      'prefixo': prefixo,
      'proximo_cursor': proximoCursor,
      'itens': itens.map((e) => e.toJson()).toList(),
    };
  }
}
