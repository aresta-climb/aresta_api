// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoInteracoesComunidade = 'https://yzkhiaoqtxvvcyyuwmqg.supabase.co';
const String rotaListarFilaInteracoes = '/rest/v1/fila_interacoes';
const String rotaInserirFilaInteracao = '/rest/v1/fila_interacoes';
const String rotaAtualizarFilaInteracao = '/rest/v1/fila_interacoes';
const String rotaExcluirFilaInteracao = '/rest/v1/fila_interacoes';

class LinhaFilaInteracaoPostgrest {
  final String? id;
  final String autorIdPublico;
  final String? autorNomePublico;
  final String? autorAvatarUrl;
  final String escaladaUid;
  final String tipo;
  final String? categoriaAlerta;
  final String? alertaAlvoUid;
  final bool? alertaAtivo;
  final int? grauSugerido;
  final int? deltaGrau;
  final int? tipoAscensao;
  final String? textoComentario;
  final String? status;
  final String? criadoEm;

  const LinhaFilaInteracaoPostgrest({
    this.id,
    required this.autorIdPublico,
    this.autorNomePublico,
    this.autorAvatarUrl,
    required this.escaladaUid,
    required this.tipo,
    this.categoriaAlerta,
    this.alertaAlvoUid,
    this.alertaAtivo,
    this.grauSugerido,
    this.deltaGrau,
    this.tipoAscensao,
    this.textoComentario,
    this.status,
    this.criadoEm,
  });

  factory LinhaFilaInteracaoPostgrest.fromJson(Map<String, dynamic> json) {
    return LinhaFilaInteracaoPostgrest(
      id: json['id'] as String?,
      autorIdPublico: json['autor_id_publico'] as String,
      autorNomePublico: json['autor_nome_publico'] as String?,
      autorAvatarUrl: json['autor_avatar_url'] as String?,
      escaladaUid: json['escalada_uid'] as String,
      tipo: json['tipo'] as String,
      categoriaAlerta: json['categoria_alerta'] as String?,
      alertaAlvoUid: json['alerta_alvo_uid'] as String?,
      alertaAtivo: json['alerta_ativo'] as bool?,
      grauSugerido: json['grau_sugerido'] as int?,
      deltaGrau: json['delta_grau'] as int?,
      tipoAscensao: json['tipo_ascensao'] as int?,
      textoComentario: json['texto_comentario'] as String?,
      status: json['status'] as String?,
      criadoEm: json['criado_em'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      'autor_id_publico': autorIdPublico,
      if (autorNomePublico != null) 'autor_nome_publico': autorNomePublico,
      if (autorAvatarUrl != null) 'autor_avatar_url': autorAvatarUrl,
      'escalada_uid': escaladaUid,
      'tipo': tipo,
      if (categoriaAlerta != null) 'categoria_alerta': categoriaAlerta,
      if (alertaAlvoUid != null) 'alerta_alvo_uid': alertaAlvoUid,
      if (alertaAtivo != null) 'alerta_ativo': alertaAtivo,
      if (grauSugerido != null) 'grau_sugerido': grauSugerido,
      if (deltaGrau != null) 'delta_grau': deltaGrau,
      if (tipoAscensao != null) 'tipo_ascensao': tipoAscensao,
      if (textoComentario != null) 'texto_comentario': textoComentario,
      if (status != null) 'status': status,
      if (criadoEm != null) 'criado_em': criadoEm,
    };
  }
}

class AtualizacaoComentarioFilaPostgrest {
  final String textoComentario;

  const AtualizacaoComentarioFilaPostgrest({
    required this.textoComentario,
  });

  factory AtualizacaoComentarioFilaPostgrest.fromJson(Map<String, dynamic> json) {
    return AtualizacaoComentarioFilaPostgrest(
      textoComentario: json['texto_comentario'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'texto_comentario': textoComentario,
    };
  }
}

class AtualizacaoAlertaFilaPostgrest {
  final String categoriaAlerta;
  final String? textoComentario;

  const AtualizacaoAlertaFilaPostgrest({
    required this.categoriaAlerta,
    this.textoComentario,
  });

  factory AtualizacaoAlertaFilaPostgrest.fromJson(Map<String, dynamic> json) {
    return AtualizacaoAlertaFilaPostgrest(
      categoriaAlerta: json['categoria_alerta'] as String,
      textoComentario: json['texto_comentario'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'categoria_alerta': categoriaAlerta,
      'texto_comentario': textoComentario,
    };
  }
}
