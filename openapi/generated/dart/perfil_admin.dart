// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoPerfilAdmin = 'https://yzkhiaoqtxvvcyyuwmqg.supabase.co';
const String rotaObterUsuarioAdminAuth = '/auth/v1/admin/users/{user_id}';
const String rotaObterSchemaOpenapiPostgrest = '/rest/v1/';
const String rotaPurgarContaAgendada = '/rest/v1/rpc/purgar_conta_agendada';
const String rotaProcessarExclusoesAgendadas = '/functions/v1/processar-exclusoes-agendadas';
const String rotaVerificarSaudeEnviarEmailAuth = '/functions/v1/enviar-email-auth';
const String rotaEnviarEmailAuthHook = '/functions/v1/enviar-email-auth';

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

class MetadadosUsuarioHookAuth {
  final String? idiomaPreferido;

  const MetadadosUsuarioHookAuth({
    this.idiomaPreferido,
  });

  factory MetadadosUsuarioHookAuth.fromJson(Map<String, dynamic> json) {
    return MetadadosUsuarioHookAuth(
      idiomaPreferido: json['idioma_preferido'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (idiomaPreferido != null) 'idioma_preferido': idiomaPreferido,
    };
  }
}

class UsuarioHookEnviarEmailAuth {
  final String id;
  final String? email;
  final String? newEmail;
  final MetadadosUsuarioHookAuth? userMetadata;

  const UsuarioHookEnviarEmailAuth({
    required this.id,
    this.email,
    this.newEmail,
    this.userMetadata,
  });

  factory UsuarioHookEnviarEmailAuth.fromJson(Map<String, dynamic> json) {
    return UsuarioHookEnviarEmailAuth(
      id: json['id'] as String,
      email: json['email'] as String?,
      newEmail: json['new_email'] as String?,
      userMetadata: json['user_metadata'] != null ? MetadadosUsuarioHookAuth.fromJson(json['user_metadata'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      if (email != null) 'email': email,
      if (newEmail != null) 'new_email': newEmail,
      if (userMetadata != null) 'user_metadata': userMetadata!.toJson(),
    };
  }
}

class DadosEmailHookEnviarEmailAuth {
  final String emailActionType;
  final String? token;
  final String? tokenHash;
  final String? tokenNew;
  final String? tokenHashNew;
  final String? redirectTo;
  final String? siteUrl;
  final String? oldEmail;

  const DadosEmailHookEnviarEmailAuth({
    required this.emailActionType,
    this.token,
    this.tokenHash,
    this.tokenNew,
    this.tokenHashNew,
    this.redirectTo,
    this.siteUrl,
    this.oldEmail,
  });

  factory DadosEmailHookEnviarEmailAuth.fromJson(Map<String, dynamic> json) {
    return DadosEmailHookEnviarEmailAuth(
      emailActionType: json['email_action_type'] as String,
      token: json['token'] as String?,
      tokenHash: json['token_hash'] as String?,
      tokenNew: json['token_new'] as String?,
      tokenHashNew: json['token_hash_new'] as String?,
      redirectTo: json['redirect_to'] as String?,
      siteUrl: json['site_url'] as String?,
      oldEmail: json['old_email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'email_action_type': emailActionType,
      if (token != null) 'token': token,
      if (tokenHash != null) 'token_hash': tokenHash,
      if (tokenNew != null) 'token_new': tokenNew,
      if (tokenHashNew != null) 'token_hash_new': tokenHashNew,
      if (redirectTo != null) 'redirect_to': redirectTo,
      if (siteUrl != null) 'site_url': siteUrl,
      if (oldEmail != null) 'old_email': oldEmail,
    };
  }
}

class EventoHookEnviarEmailAuth {
  final UsuarioHookEnviarEmailAuth user;
  final DadosEmailHookEnviarEmailAuth emailData;

  const EventoHookEnviarEmailAuth({
    required this.user,
    required this.emailData,
  });

  factory EventoHookEnviarEmailAuth.fromJson(Map<String, dynamic> json) {
    return EventoHookEnviarEmailAuth(
      user: UsuarioHookEnviarEmailAuth.fromJson(json['user'] as Map<String, dynamic>),
      emailData: DadosEmailHookEnviarEmailAuth.fromJson(json['email_data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'user': user.toJson(),
      'email_data': emailData.toJson(),
    };
  }
}

class RespostaHookEnviarEmailAuth {
  final bool? enviado;

  const RespostaHookEnviarEmailAuth({
    this.enviado,
  });

  factory RespostaHookEnviarEmailAuth.fromJson(Map<String, dynamic> json) {
    return RespostaHookEnviarEmailAuth(
      enviado: json['enviado'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (enviado != null) 'enviado': enviado,
    };
  }
}

class RespostaSaudeEnviarEmailAuth {
  final String modo;
  final String verificadoEm;
  final bool resendConfigurado;
  final bool hookSecretConfigurado;

  const RespostaSaudeEnviarEmailAuth({
    required this.modo,
    required this.verificadoEm,
    required this.resendConfigurado,
    required this.hookSecretConfigurado,
  });

  factory RespostaSaudeEnviarEmailAuth.fromJson(Map<String, dynamic> json) {
    return RespostaSaudeEnviarEmailAuth(
      modo: json['modo'] as String,
      verificadoEm: json['verificado_em'] as String,
      resendConfigurado: json['resend_configurado'] as bool,
      hookSecretConfigurado: json['hook_secret_configurado'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'modo': modo,
      'verificado_em': verificadoEm,
      'resend_configurado': resendConfigurado,
      'hook_secret_configurado': hookSecretConfigurado,
    };
  }
}

class ErroEnviarEmailAuth {
  final String erro;
  final String? codigo;

  const ErroEnviarEmailAuth({
    required this.erro,
    this.codigo,
  });

  factory ErroEnviarEmailAuth.fromJson(Map<String, dynamic> json) {
    return ErroEnviarEmailAuth(
      erro: json['erro'] as String,
      codigo: json['codigo'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'erro': erro,
      if (codigo != null) 'codigo': codigo,
    };
  }
}
