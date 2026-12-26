// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoInteracoesComunidade = 'https://yzkhiaoqtxvvcyyuwmqg.supabase.co';
const String rotaListarInteracoesComunidade = '/rest/v1/interacoes_comunidade';
const String rotaInserirInteracaoComunidade = '/rest/v1/interacoes_comunidade';
const String rotaAtualizarInteracaoComunidade = '/rest/v1/interacoes_comunidade';
const String rotaExcluirInteracaoComunidade = '/rest/v1/interacoes_comunidade';

class LinhaInteracaoComunidadePostgrest {
  final String? id;
  final String autorIdPublico;
  final String? autorNomePublico;
  final String? autorAvatarUrl;
  final String picoId;
  final String escaladaUid;
  final String tipo;
  final String? categoriaAlerta;
  final String? alertaAlvoUid;
  final bool? alertaAtivo;
  final int? grauSugerido;
  final int? deltaGrau;
  final int? tipoAscensao;
  final String? textoComentario;
  final String? criadoEm;

  const LinhaInteracaoComunidadePostgrest({
    this.id,
    required this.autorIdPublico,
    this.autorNomePublico,
    this.autorAvatarUrl,
    required this.picoId,
    required this.escaladaUid,
    required this.tipo,
    this.categoriaAlerta,
    this.alertaAlvoUid,
    this.alertaAtivo,
    this.grauSugerido,
    this.deltaGrau,
    this.tipoAscensao,
    this.textoComentario,
    this.criadoEm,
  });

  factory LinhaInteracaoComunidadePostgrest.fromJson(Map<String, dynamic> json) {
    return LinhaInteracaoComunidadePostgrest(
      id: json['id'] as String?,
      autorIdPublico: json['autor_id_publico'] as String,
      autorNomePublico: json['autor_nome_publico'] as String?,
      autorAvatarUrl: json['autor_avatar_url'] as String?,
      picoId: json['pico_id'] as String,
      escaladaUid: json['escalada_uid'] as String,
      tipo: json['tipo'] as String,
      categoriaAlerta: json['categoria_alerta'] as String?,
      alertaAlvoUid: json['alerta_alvo_uid'] as String?,
      alertaAtivo: json['alerta_ativo'] as bool?,
      grauSugerido: json['grau_sugerido'] as int?,
      deltaGrau: json['delta_grau'] as int?,
      tipoAscensao: json['tipo_ascensao'] as int?,
      textoComentario: json['texto_comentario'] as String?,
      criadoEm: json['criado_em'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      'autor_id_publico': autorIdPublico,
      if (autorNomePublico != null) 'autor_nome_publico': autorNomePublico,
      if (autorAvatarUrl != null) 'autor_avatar_url': autorAvatarUrl,
      'pico_id': picoId,
      'escalada_uid': escaladaUid,
      'tipo': tipo,
      if (categoriaAlerta != null) 'categoria_alerta': categoriaAlerta,
      if (alertaAlvoUid != null) 'alerta_alvo_uid': alertaAlvoUid,
      if (alertaAtivo != null) 'alerta_ativo': alertaAtivo,
      if (grauSugerido != null) 'grau_sugerido': grauSugerido,
      if (deltaGrau != null) 'delta_grau': deltaGrau,
      if (tipoAscensao != null) 'tipo_ascensao': tipoAscensao,
      if (textoComentario != null) 'texto_comentario': textoComentario,
      if (criadoEm != null) 'criado_em': criadoEm,
    };
  }
}

class AtualizacaoComentarioComunidadePostgrest {
  final String textoComentario;

  const AtualizacaoComentarioComunidadePostgrest({
    required this.textoComentario,
  });

  factory AtualizacaoComentarioComunidadePostgrest.fromJson(Map<String, dynamic> json) {
    return AtualizacaoComentarioComunidadePostgrest(
      textoComentario: json['texto_comentario'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'texto_comentario': textoComentario,
    };
  }
}

class AtualizacaoAlertaComunidadePostgrest {
  final String categoriaAlerta;
  final String? textoComentario;

  const AtualizacaoAlertaComunidadePostgrest({
    required this.categoriaAlerta,
    this.textoComentario,
  });

  factory AtualizacaoAlertaComunidadePostgrest.fromJson(Map<String, dynamic> json) {
    return AtualizacaoAlertaComunidadePostgrest(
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
