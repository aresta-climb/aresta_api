// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoCemadenProxy = 'https://cemaden-proxy.arestaclimb.com';
const String rotaVerificarSaudeCemadenProxy = '/health';
const String rotaColetarLoteUfsCemaden = '/v1/cemaden/lote';
const String rotaObterCadastroCemaden = '/v1/cemaden/cadastro';

class RespostaSaudeCemadenProxy {
  final String status;
  final String servico;

  const RespostaSaudeCemadenProxy({
    required this.status,
    required this.servico,
  });

  factory RespostaSaudeCemadenProxy.fromJson(Map<String, dynamic> json) {
    return RespostaSaudeCemadenProxy(
      status: json['status'] as String,
      servico: json['servico'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      'servico': servico,
    };
  }
}

class RespostaLoteUfsCemaden {
  final Map<String, List<Map<String, dynamic>>> ok;
  final Map<String, String> erros;

  const RespostaLoteUfsCemaden({
    required this.ok,
    required this.erros,
  });

  factory RespostaLoteUfsCemaden.fromJson(Map<String, dynamic> json) {
    return RespostaLoteUfsCemaden(
      ok: (json['ok'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, (v as List<dynamic>).map((e1) => Map<String, dynamic>.from(e1 as Map)).toList())),
      erros: (json['erros'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, v as String)),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ok': ok,
      'erros': erros,
    };
  }
}

class ErroCemadenProxy {
  final String erro;

  const ErroCemadenProxy({
    required this.erro,
  });

  factory ErroCemadenProxy.fromJson(Map<String, dynamic> json) {
    return ErroCemadenProxy(
      erro: json['erro'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'erro': erro,
    };
  }
}
