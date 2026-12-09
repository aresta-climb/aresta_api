// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoCaderneta = 'https://yzkhiaoqtxvvcyyuwmqg.supabase.co';
const String rotaListarCadenas = '/rest/v1/cadenas';
const String rotaUpsertCadenas = '/rest/v1/cadenas';
const String rotaExcluirCadena = '/rest/v1/cadenas';

class ErroPostgrestCaderneta {
  final String? code;
  final String message;
  final String? details;
  final String? hint;

  const ErroPostgrestCaderneta({
    this.code,
    required this.message,
    this.details,
    this.hint,
  });

  factory ErroPostgrestCaderneta.fromJson(Map<String, dynamic> json) {
    return ErroPostgrestCaderneta(
      code: json['code'] as String?,
      message: json['message'] as String,
      details: json['details'] as String?,
      hint: json['hint'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (code != null) 'code': code,
      'message': message,
      if (details != null) 'details': details,
      if (hint != null) 'hint': hint,
    };
  }
}

class LinhaCadenaPostgrest {
  final String id;
  final String? userId;
  final String escaladaUid;
  final String dataAscensao;
  final int tipoAscensao;
  final int tipoEscalada;
  final int tentativas;
  final int? grauSugerido;
  final String notasPrivadas;
  final String criadoEm;

  const LinhaCadenaPostgrest({
    required this.id,
    this.userId,
    required this.escaladaUid,
    required this.dataAscensao,
    required this.tipoAscensao,
    required this.tipoEscalada,
    required this.tentativas,
    this.grauSugerido,
    required this.notasPrivadas,
    required this.criadoEm,
  });

  factory LinhaCadenaPostgrest.fromJson(Map<String, dynamic> json) {
    return LinhaCadenaPostgrest(
      id: json['id'] as String,
      userId: json['user_id'] as String?,
      escaladaUid: json['escalada_uid'] as String,
      dataAscensao: json['data_ascensao'] as String,
      tipoAscensao: json['tipo_ascensao'] as int,
      tipoEscalada: json['tipo_escalada'] as int,
      tentativas: json['tentativas'] as int,
      grauSugerido: json['grau_sugerido'] as int?,
      notasPrivadas: json['notas_privadas'] as String,
      criadoEm: json['criado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'user_id': userId,
      'escalada_uid': escaladaUid,
      'data_ascensao': dataAscensao,
      'tipo_ascensao': tipoAscensao,
      'tipo_escalada': tipoEscalada,
      'tentativas': tentativas,
      'grau_sugerido': grauSugerido,
      'notas_privadas': notasPrivadas,
      'criado_em': criadoEm,
    };
  }
}
