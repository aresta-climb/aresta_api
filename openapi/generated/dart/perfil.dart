// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoPerfil = 'https://yzkhiaoqtxvvcyyuwmqg.supabase.co';
const String rotaAutorizarOauthAuth = '/auth/v1/authorize';
const String rotaSolicitarOtpAuth = '/auth/v1/otp';
const String rotaVerificarOtpAuth = '/auth/v1/verify';
const String rotaTrocarTokenAuth = '/auth/v1/token';
const String rotaEncerrarSessaoAuth = '/auth/v1/logout';
const String rotaObterUsuarioAuth = '/auth/v1/user';
const String rotaAtualizarUsuarioAuth = '/auth/v1/user';
const String rotaCriarUsuarioAdminAuth = '/auth/v1/admin/users';
const String rotaObterUsuarioAdminAuth = '/auth/v1/admin/users/{user_id}';
const String rotaObterSchemaOpenapiPostgrest = '/rest/v1/';
const String rotaConsultarPerfis = '/rest/v1/perfis';
const String rotaUpsertPerfil = '/rest/v1/perfis';
const String rotaAgendarExclusaoMinhaConta = '/rest/v1/rpc/agendar_exclusao_minha_conta';
const String rotaCancelarExclusaoMinhaConta = '/rest/v1/rpc/cancelar_exclusao_minha_conta';
const String rotaPurgarContaAgendada = '/rest/v1/rpc/purgar_conta_agendada';
const String rotaProcessarExclusoesAgendadas = '/functions/v1/processar-exclusoes-agendadas';

class RequisicaoOtpEmailAuth {
  final String email;
  final bool createUser;

  const RequisicaoOtpEmailAuth({
    required this.email,
    required this.createUser,
  });

  factory RequisicaoOtpEmailAuth.fromJson(Map<String, dynamic> json) {
    return RequisicaoOtpEmailAuth(
      email: json['email'] as String,
      createUser: json['create_user'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'email': email,
      'create_user': createUser,
    };
  }
}

class RequisicaoVerificarOtpEmailAuth {
  final String type;
  final String email;
  final String token;

  const RequisicaoVerificarOtpEmailAuth({
    required this.type,
    required this.email,
    required this.token,
  });

  factory RequisicaoVerificarOtpEmailAuth.fromJson(Map<String, dynamic> json) {
    return RequisicaoVerificarOtpEmailAuth(
      type: json['type'] as String,
      email: json['email'] as String,
      token: json['token'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'type': type,
      'email': email,
      'token': token,
    };
  }
}

class RequisicaoIdTokenOidcAuth {
  final String provider;
  final String idToken;
  final String? nonce;

  const RequisicaoIdTokenOidcAuth({
    required this.provider,
    required this.idToken,
    this.nonce,
  });

  factory RequisicaoIdTokenOidcAuth.fromJson(Map<String, dynamic> json) {
    return RequisicaoIdTokenOidcAuth(
      provider: json['provider'] as String,
      idToken: json['id_token'] as String,
      nonce: json['nonce'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'provider': provider,
      'id_token': idToken,
      if (nonce != null) 'nonce': nonce,
    };
  }
}

class RequisicaoRefreshTokenAuth {
  final String refreshToken;

  const RequisicaoRefreshTokenAuth({
    required this.refreshToken,
  });

  factory RequisicaoRefreshTokenAuth.fromJson(Map<String, dynamic> json) {
    return RequisicaoRefreshTokenAuth(
      refreshToken: json['refresh_token'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'refresh_token': refreshToken,
    };
  }
}

class MetadadosUsuarioAuth {
  final String? autorIdPublico;
  final String? autorNomePublico;
  final String? clubeAssociacao;
  final String? fullName;
  final String? name;
  final String? avatarUrl;
  final String? fotoUrl;
  final String? picture;

  const MetadadosUsuarioAuth({
    this.autorIdPublico,
    this.autorNomePublico,
    this.clubeAssociacao,
    this.fullName,
    this.name,
    this.avatarUrl,
    this.fotoUrl,
    this.picture,
  });

  factory MetadadosUsuarioAuth.fromJson(Map<String, dynamic> json) {
    return MetadadosUsuarioAuth(
      autorIdPublico: json['autor_id_publico'] as String?,
      autorNomePublico: json['autor_nome_publico'] as String?,
      clubeAssociacao: json['clube_associacao'] as String?,
      fullName: json['full_name'] as String?,
      name: json['name'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      fotoUrl: json['foto_url'] as String?,
      picture: json['picture'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (autorIdPublico != null) 'autor_id_publico': autorIdPublico,
      if (autorNomePublico != null) 'autor_nome_publico': autorNomePublico,
      if (clubeAssociacao != null) 'clube_associacao': clubeAssociacao,
      if (fullName != null) 'full_name': fullName,
      if (name != null) 'name': name,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (fotoUrl != null) 'foto_url': fotoUrl,
      if (picture != null) 'picture': picture,
    };
  }
}

class RequisicaoAtualizarUsuarioAuth {
  final MetadadosUsuarioAuth data;

  const RequisicaoAtualizarUsuarioAuth({
    required this.data,
  });

  factory RequisicaoAtualizarUsuarioAuth.fromJson(Map<String, dynamic> json) {
    return RequisicaoAtualizarUsuarioAuth(
      data: MetadadosUsuarioAuth.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'data': data.toJson(),
    };
  }
}

class UsuarioSessaoAuth {
  final String id;
  final String? email;
  final MetadadosUsuarioAuth? userMetadata;

  const UsuarioSessaoAuth({
    required this.id,
    this.email,
    this.userMetadata,
  });

  factory UsuarioSessaoAuth.fromJson(Map<String, dynamic> json) {
    return UsuarioSessaoAuth(
      id: json['id'] as String,
      email: json['email'] as String?,
      userMetadata: json['user_metadata'] != null ? MetadadosUsuarioAuth.fromJson(json['user_metadata'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      if (email != null) 'email': email,
      if (userMetadata != null) 'user_metadata': userMetadata!.toJson(),
    };
  }
}

class RespostaSessaoAuth {
  final String? accessToken;
  final String? refreshToken;
  final UsuarioSessaoAuth? user;

  const RespostaSessaoAuth({
    this.accessToken,
    this.refreshToken,
    this.user,
  });

  factory RespostaSessaoAuth.fromJson(Map<String, dynamic> json) {
    return RespostaSessaoAuth(
      accessToken: json['access_token'] as String?,
      refreshToken: json['refresh_token'] as String?,
      user: json['user'] != null ? UsuarioSessaoAuth.fromJson(json['user'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (accessToken != null) 'access_token': accessToken,
      if (refreshToken != null) 'refresh_token': refreshToken,
      if (user != null) 'user': user!.toJson(),
    };
  }
}

class LinhaPerfilPublico {
  final String? userId;
  final String autorIdPublico;
  final String autorNomePublico;
  final String? avatarUrl;
  final String? clubeAssociacao;
  final String? exclusaoAgendadaEm;
  final String? idiomaPreferido;

  const LinhaPerfilPublico({
    this.userId,
    required this.autorIdPublico,
    required this.autorNomePublico,
    this.avatarUrl,
    this.clubeAssociacao,
    this.exclusaoAgendadaEm,
    this.idiomaPreferido,
  });

  factory LinhaPerfilPublico.fromJson(Map<String, dynamic> json) {
    return LinhaPerfilPublico(
      userId: json['user_id'] as String?,
      autorIdPublico: json['autor_id_publico'] as String,
      autorNomePublico: json['autor_nome_publico'] as String,
      avatarUrl: json['avatar_url'] as String?,
      clubeAssociacao: json['clube_associacao'] as String?,
      exclusaoAgendadaEm: json['exclusao_agendada_em'] as String?,
      idiomaPreferido: json['idioma_preferido'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (userId != null) 'user_id': userId,
      'autor_id_publico': autorIdPublico,
      'autor_nome_publico': autorNomePublico,
      'avatar_url': avatarUrl,
      'clube_associacao': clubeAssociacao,
      if (exclusaoAgendadaEm != null) 'exclusao_agendada_em': exclusaoAgendadaEm,
      if (idiomaPreferido != null) 'idioma_preferido': idiomaPreferido,
    };
  }
}

class RespostaAgendamentoExclusaoConta {
  final String exclusaoAgendadaEm;

  const RespostaAgendamentoExclusaoConta({
    required this.exclusaoAgendadaEm,
  });

  factory RespostaAgendamentoExclusaoConta.fromJson(Map<String, dynamic> json) {
    return RespostaAgendamentoExclusaoConta(
      exclusaoAgendadaEm: json['exclusao_agendada_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'exclusao_agendada_em': exclusaoAgendadaEm,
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
