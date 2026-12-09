// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoCatalogo = 'https://catalogo.arestaclimb.com';
const String rotaVerificarSaudeCatalogo = '/health';
const String rotaSincronizarCatalogo = '/sync';

class CatalogoCroqui {
  final String croquiUid;
  final String idSlug;
  final String nome;
  final String? cidade;
  final String? estado;
  final int? latitudeE7;
  final int? longitudeE7;
  final String? urlGoogleMaps;

  const CatalogoCroqui({
    required this.croquiUid,
    required this.idSlug,
    required this.nome,
    this.cidade,
    this.estado,
    this.latitudeE7,
    this.longitudeE7,
    this.urlGoogleMaps,
  });

  factory CatalogoCroqui.fromJson(Map<String, dynamic> json) {
    return CatalogoCroqui(
      croquiUid: json['croqui_uid'] as String,
      idSlug: json['id_slug'] as String,
      nome: json['nome'] as String,
      cidade: json['cidade'] as String?,
      estado: json['estado'] as String?,
      latitudeE7: json['latitude_e7'] as int?,
      longitudeE7: json['longitude_e7'] as int?,
      urlGoogleMaps: json['url_google_maps'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'croqui_uid': croquiUid,
      'id_slug': idSlug,
      'nome': nome,
      'cidade': cidade,
      'estado': estado,
      if (latitudeE7 != null) 'latitude_e7': latitudeE7,
      if (longitudeE7 != null) 'longitude_e7': longitudeE7,
      if (urlGoogleMaps != null) 'url_google_maps': urlGoogleMaps,
    };
  }
}

class CatalogoEntidade {
  final String uid;
  final String tipo;
  final String croquiUid;
  final String nome;
  final String? escaladaGrau;
  final String? escaladaTipo;
  final String? setorUid;
  final String? grupoUid;

  const CatalogoEntidade({
    required this.uid,
    required this.tipo,
    required this.croquiUid,
    required this.nome,
    this.escaladaGrau,
    this.escaladaTipo,
    this.setorUid,
    this.grupoUid,
  });

  factory CatalogoEntidade.fromJson(Map<String, dynamic> json) {
    return CatalogoEntidade(
      uid: json['uid'] as String,
      tipo: json['tipo'] as String,
      croquiUid: json['croqui_uid'] as String,
      nome: json['nome'] as String,
      escaladaGrau: json['escalada_grau'] as String?,
      escaladaTipo: json['escalada_tipo'] as String?,
      setorUid: json['setor_uid'] as String?,
      grupoUid: json['grupo_uid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'uid': uid,
      'tipo': tipo,
      'croqui_uid': croquiUid,
      'nome': nome,
      'escalada_grau': escaladaGrau,
      'escalada_tipo': escaladaTipo,
      'setor_uid': setorUid,
      'grupo_uid': grupoUid,
    };
  }
}

class CatalogoNoEstrada {
  final int noOsmId;
  final int latitudeE7;
  final int longitudeE7;

  const CatalogoNoEstrada({
    required this.noOsmId,
    required this.latitudeE7,
    required this.longitudeE7,
  });

  factory CatalogoNoEstrada.fromJson(Map<String, dynamic> json) {
    return CatalogoNoEstrada(
      noOsmId: json['no_osm_id'] as int,
      latitudeE7: json['latitude_e7'] as int,
      longitudeE7: json['longitude_e7'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'no_osm_id': noOsmId,
      'latitude_e7': latitudeE7,
      'longitude_e7': longitudeE7,
    };
  }
}

class CatalogoDistanciaEstrada {
  final String croquiUid;
  final int noOsmId;
  final int distanciaMetros;
  final int? naBorda;
  final int? duracaoMinutos;

  const CatalogoDistanciaEstrada({
    required this.croquiUid,
    required this.noOsmId,
    required this.distanciaMetros,
    this.naBorda,
    this.duracaoMinutos,
  });

  factory CatalogoDistanciaEstrada.fromJson(Map<String, dynamic> json) {
    return CatalogoDistanciaEstrada(
      croquiUid: json['croqui_uid'] as String,
      noOsmId: json['no_osm_id'] as int,
      distanciaMetros: json['distancia_metros'] as int,
      naBorda: json['na_borda'] as int?,
      duracaoMinutos: json['duracao_minutos'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'croqui_uid': croquiUid,
      'no_osm_id': noOsmId,
      'distancia_metros': distanciaMetros,
      if (naBorda != null) 'na_borda': naBorda,
      if (duracaoMinutos != null) 'duracao_minutos': duracaoMinutos,
    };
  }
}

class UpsertsSyncCatalogo {
  final List<CatalogoCroqui> croquis;
  final List<CatalogoEntidade> entidades;
  final List<CatalogoNoEstrada>? nosEstrada;
  final List<CatalogoDistanciaEstrada>? distanciasEstrada;

  const UpsertsSyncCatalogo({
    required this.croquis,
    required this.entidades,
    this.nosEstrada,
    this.distanciasEstrada,
  });

  factory UpsertsSyncCatalogo.fromJson(Map<String, dynamic> json) {
    return UpsertsSyncCatalogo(
      croquis: (json['croquis'] as List<dynamic>).map((e) => CatalogoCroqui.fromJson(e as Map<String, dynamic>)).toList(),
      entidades: (json['entidades'] as List<dynamic>).map((e) => CatalogoEntidade.fromJson(e as Map<String, dynamic>)).toList(),
      nosEstrada: json['nos_estrada'] != null ? (json['nos_estrada'] as List<dynamic>).map((e) => CatalogoNoEstrada.fromJson(e as Map<String, dynamic>)).toList() : null,
      distanciasEstrada: json['distancias_estrada'] != null ? (json['distancias_estrada'] as List<dynamic>).map((e) => CatalogoDistanciaEstrada.fromJson(e as Map<String, dynamic>)).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'croquis': croquis.map((e) => e.toJson()).toList(),
      'entidades': entidades.map((e) => e.toJson()).toList(),
      if (nosEstrada != null) 'nos_estrada': nosEstrada!.map((e) => e.toJson()).toList(),
      if (distanciasEstrada != null) 'distancias_estrada': distanciasEstrada!.map((e) => e.toJson()).toList(),
    };
  }
}

class DeletesSyncCatalogo {
  final List<String> croquis;
  final List<String> entidades;
  final List<int>? nosEstrada;
  final List<String>? distanciasEstrada;

  const DeletesSyncCatalogo({
    required this.croquis,
    required this.entidades,
    this.nosEstrada,
    this.distanciasEstrada,
  });

  factory DeletesSyncCatalogo.fromJson(Map<String, dynamic> json) {
    return DeletesSyncCatalogo(
      croquis: (json['croquis'] as List<dynamic>).map((e) => e as String).toList(),
      entidades: (json['entidades'] as List<dynamic>).map((e) => e as String).toList(),
      nosEstrada: json['nos_estrada'] != null ? (json['nos_estrada'] as List<dynamic>).map((e) => e as int).toList() : null,
      distanciasEstrada: json['distancias_estrada'] != null ? (json['distancias_estrada'] as List<dynamic>).map((e) => e as String).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'croquis': croquis,
      'entidades': entidades,
      if (nosEstrada != null) 'nos_estrada': nosEstrada,
      if (distanciasEstrada != null) 'distancias_estrada': distanciasEstrada,
    };
  }
}

class RespostaSyncCatalogo {
  final String acao;
  final String? versaoAtual;
  final int? totalDeltas;
  final String? versaoLocal;
  final String? versaoDestino;
  final UpsertsSyncCatalogo? upserts;
  final DeletesSyncCatalogo? deletes;
  final String? motivo;

  const RespostaSyncCatalogo({
    required this.acao,
    this.versaoAtual,
    this.totalDeltas,
    this.versaoLocal,
    this.versaoDestino,
    this.upserts,
    this.deletes,
    this.motivo,
  });

  factory RespostaSyncCatalogo.fromJson(Map<String, dynamic> json) {
    return RespostaSyncCatalogo(
      acao: json['acao'] as String,
      versaoAtual: json['versao_atual'] as String?,
      totalDeltas: json['total_deltas'] as int?,
      versaoLocal: json['versao_local'] as String?,
      versaoDestino: json['versao_destino'] as String?,
      upserts: json['upserts'] != null ? UpsertsSyncCatalogo.fromJson(json['upserts'] as Map<String, dynamic>) : null,
      deletes: json['deletes'] != null ? DeletesSyncCatalogo.fromJson(json['deletes'] as Map<String, dynamic>) : null,
      motivo: json['motivo'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'acao': acao,
      if (versaoAtual != null) 'versao_atual': versaoAtual,
      if (totalDeltas != null) 'total_deltas': totalDeltas,
      if (versaoLocal != null) 'versao_local': versaoLocal,
      if (versaoDestino != null) 'versao_destino': versaoDestino,
      if (upserts != null) 'upserts': upserts!.toJson(),
      if (deletes != null) 'deletes': deletes!.toJson(),
      if (motivo != null) 'motivo': motivo,
    };
  }
}

class ErroCatalogo {
  final String erro;

  const ErroCatalogo({
    required this.erro,
  });

  factory ErroCatalogo.fromJson(Map<String, dynamic> json) {
    return ErroCatalogo(
      erro: json['erro'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'erro': erro,
    };
  }
}
