// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoPerfilAdmin = 'https://yzkhiaoqtxvvcyyuwmqg.supabase.co';
const String rotaObterUsuarioAdminAuth = '/auth/v1/admin/users/{user_id}';
const String rotaObterSchemaOpenapiPostgrest = '/rest/v1/';
const String rotaPurgarContaAgendada = '/rest/v1/rpc/purgar_conta_agendada';
const String rotaProcessarExclusoesAgendadas = '/functions/v1/processar-exclusoes-agendadas';

class UsuarioAdminAuth {
  final String id;
  final String? email;

  const UsuarioAdminAuth({
    required this.id,
    this.email,
  });

  factory UsuarioAdminAuth.fromJson(Map<String, dynamic> json) {
    return UsuarioAdminAuth(
      id: json['id'] as String,
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      if (email != null) 'email': email,
    };
  }
}

class ParametrosPurgarContaAgendada {
  final String pUserId;

  const ParametrosPurgarContaAgendada({
    required this.pUserId,
  });

  factory ParametrosPurgarContaAgendada.fromJson(Map<String, dynamic> json) {
    return ParametrosPurgarContaAgendada(
      pUserId: json['p_user_id'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'p_user_id': pUserId,
    };
  }
}

class RequisicaoProcessarExclusoesAgendadas {
  final bool? dryRun;

  const RequisicaoProcessarExclusoesAgendadas({
    this.dryRun,
  });

  factory RequisicaoProcessarExclusoesAgendadas.fromJson(Map<String, dynamic> json) {
    return RequisicaoProcessarExclusoesAgendadas(
      dryRun: json['dry_run'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (dryRun != null) 'dry_run': dryRun,
    };
  }
}

class RespostaProcessarExclusoesAgendadas {
  final String modo;
  final String verificadoEm;
  final int totalVencidas;
  final int purgadas;
  final int canceladasAntesPurga;
  final int adiadasErroR2;
  final int emailsEnviados;
  final int emailsComFalha;

  const RespostaProcessarExclusoesAgendadas({
    required this.modo,
    required this.verificadoEm,
    required this.totalVencidas,
    required this.purgadas,
    required this.canceladasAntesPurga,
    required this.adiadasErroR2,
    required this.emailsEnviados,
    required this.emailsComFalha,
  });

  factory RespostaProcessarExclusoesAgendadas.fromJson(Map<String, dynamic> json) {
    return RespostaProcessarExclusoesAgendadas(
      modo: json['modo'] as String,
      verificadoEm: json['verificado_em'] as String,
      totalVencidas: json['total_vencidas'] as int,
      purgadas: json['purgadas'] as int,
      canceladasAntesPurga: json['canceladas_antes_purga'] as int,
      adiadasErroR2: json['adiadas_erro_r2'] as int,
      emailsEnviados: json['emails_enviados'] as int,
      emailsComFalha: json['emails_com_falha'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'modo': modo,
      'verificado_em': verificadoEm,
      'total_vencidas': totalVencidas,
      'purgadas': purgadas,
      'canceladas_antes_purga': canceladasAntesPurga,
      'adiadas_erro_r2': adiadasErroR2,
      'emails_enviados': emailsEnviados,
      'emails_com_falha': emailsComFalha,
    };
  }
}

class ErroProcessarExclusoesAgendadas {
  final String erro;
  final String mensagem;

  const ErroProcessarExclusoesAgendadas({
    required this.erro,
    required this.mensagem,
  });

  factory ErroProcessarExclusoesAgendadas.fromJson(Map<String, dynamic> json) {
    return ErroProcessarExclusoesAgendadas(
      erro: json['erro'] as String,
      mensagem: json['mensagem'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'erro': erro,
      'mensagem': mensagem,
    };
  }
}
