// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoClima = 'https://yzkhiaoqtxvvcyyuwmqg.supabase.co';
const String rotaConsultarSnapshotsAltimetriaPicos = '/rest/v1/snapshots_altimetria_picos';
const String rotaConsultarSnapshotsMalhaViariaPicos = '/rest/v1/snapshots_malha_viaria_picos';
const String rotaConsultarHistoricoChuvaPicos = '/rest/v1/historico_chuva_picos';
const String rotaRegistrarHistoricoChuvaPicos = '/rest/v1/rpc/registrar_historico_chuva_picos';
const String rotaRotacionarSnapshotAltimetriaPicos = '/rest/v1/rpc/rotacionar_snapshot_altimetria_picos';
const String rotaRotacionarSnapshotMalhaViariaPicos = '/rest/v1/rpc/rotacionar_snapshot_malha_viaria_picos';
const String rotaAtualizarDadosDinamicos = '/functions/v1/atualizar-dados-dinamicos';

class EstadoFonteJson {
  final String status;
  final String verificadoEm;
  final String detalhe;

  const EstadoFonteJson({
    required this.status,
    required this.verificadoEm,
    required this.detalhe,
  });

  factory EstadoFonteJson.fromJson(Map<String, dynamic> json) {
    return EstadoFonteJson(
      status: json['status'] as String,
      verificadoEm: json['verificado_em'] as String,
      detalhe: json['detalhe'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      'verificado_em': verificadoEm,
      'detalhe': detalhe,
    };
  }
}

class CotaAltimetricaDem {
  final double? altitudePontoM;
  final double altitudeBaseM;
  final double altitudePicoM;
  final int? dimensaoGrade;
  final double? raioGradeGraus;
  final List<double>? gradeDemM;

  const CotaAltimetricaDem({
    this.altitudePontoM,
    required this.altitudeBaseM,
    required this.altitudePicoM,
    this.dimensaoGrade,
    this.raioGradeGraus,
    this.gradeDemM,
  });

  factory CotaAltimetricaDem.fromJson(Map<String, dynamic> json) {
    return CotaAltimetricaDem(
      altitudePontoM: (json['altitude_ponto_m'] as num?)?.toDouble(),
      altitudeBaseM: (json['altitude_base_m'] as num).toDouble(),
      altitudePicoM: (json['altitude_pico_m'] as num).toDouble(),
      dimensaoGrade: json['dimensao_grade'] as int?,
      raioGradeGraus: (json['raio_grade_graus'] as num?)?.toDouble(),
      gradeDemM: json['grade_dem_m'] != null ? (json['grade_dem_m'] as List<dynamic>).map((e) => (e as num).toDouble()).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (altitudePontoM != null) 'altitude_ponto_m': altitudePontoM,
      'altitude_base_m': altitudeBaseM,
      'altitude_pico_m': altitudePicoM,
      if (dimensaoGrade != null) 'dimensao_grade': dimensaoGrade,
      if (raioGradeGraus != null) 'raio_grade_graus': raioGradeGraus,
      if (gradeDemM != null) 'grade_dem_m': gradeDemM,
    };
  }
}

class RastroPassadoJson {
  final int horasAtras;
  final List<List<double>> contorno;

  const RastroPassadoJson({
    required this.horasAtras,
    required this.contorno,
  });

  factory RastroPassadoJson.fromJson(Map<String, dynamic> json) {
    return RastroPassadoJson(
      horasAtras: json['horas_atras'] as int,
      contorno: (json['contorno'] as List<dynamic>).map((e) => (e as List<dynamic>).map((e1) => (e1 as num).toDouble()).toList()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'horas_atras': horasAtras,
      'contorno': contorno,
    };
  }
}

class BolhaChuvaJson {
  final String id;
  final double lat;
  final double lon;
  final double intensidadeMmH;
  final double deslocamentoRumoGraus;
  final double deslocamentoKmh;
  final String fonteDeslocamento;
  final List<List<double>> contornoExterno;
  final List<List<List<double>>>? nucleosIntensos;
  final List<RastroPassadoJson>? rastrosPassados;

  const BolhaChuvaJson({
    required this.id,
    required this.lat,
    required this.lon,
    required this.intensidadeMmH,
    required this.deslocamentoRumoGraus,
    required this.deslocamentoKmh,
    required this.fonteDeslocamento,
    required this.contornoExterno,
    this.nucleosIntensos,
    this.rastrosPassados,
  });

  factory BolhaChuvaJson.fromJson(Map<String, dynamic> json) {
    return BolhaChuvaJson(
      id: json['id'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      intensidadeMmH: (json['intensidade_mm_h'] as num).toDouble(),
      deslocamentoRumoGraus: (json['deslocamento_rumo_graus'] as num).toDouble(),
      deslocamentoKmh: (json['deslocamento_kmh'] as num).toDouble(),
      fonteDeslocamento: json['fonte_deslocamento'] as String,
      contornoExterno: (json['contorno_externo'] as List<dynamic>).map((e) => (e as List<dynamic>).map((e1) => (e1 as num).toDouble()).toList()).toList(),
      nucleosIntensos: json['nucleos_intensos'] != null ? (json['nucleos_intensos'] as List<dynamic>).map((e) => (e as List<dynamic>).map((e1) => (e1 as List<dynamic>).map((e2) => (e2 as num).toDouble()).toList()).toList()).toList() : null,
      rastrosPassados: json['rastros_passados'] != null ? (json['rastros_passados'] as List<dynamic>).map((e) => RastroPassadoJson.fromJson(e as Map<String, dynamic>)).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'lat': lat,
      'lon': lon,
      'intensidade_mm_h': intensidadeMmH,
      'deslocamento_rumo_graus': deslocamentoRumoGraus,
      'deslocamento_kmh': deslocamentoKmh,
      'fonte_deslocamento': fonteDeslocamento,
      'contorno_externo': contornoExterno,
      if (nucleosIntensos != null) 'nucleos_intensos': nucleosIntensos,
      if (rastrosPassados != null) 'rastros_passados': rastrosPassados!.map((e) => e.toJson()).toList(),
    };
  }
}

class BolhaIncendioJson {
  final String id;
  final double lat;
  final double lon;
  final double potenciaFrpMw;
  final int totalFocos;
  final String fonteSatelite;
  final List<List<double>> contornoExterno;
  final List<List<List<double>>>? nucleosIntensos;

  const BolhaIncendioJson({
    required this.id,
    required this.lat,
    required this.lon,
    required this.potenciaFrpMw,
    required this.totalFocos,
    required this.fonteSatelite,
    required this.contornoExterno,
    this.nucleosIntensos,
  });

  factory BolhaIncendioJson.fromJson(Map<String, dynamic> json) {
    return BolhaIncendioJson(
      id: json['id'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      potenciaFrpMw: (json['potencia_frp_mw'] as num).toDouble(),
      totalFocos: json['total_focos'] as int,
      fonteSatelite: json['fonte_satelite'] as String,
      contornoExterno: (json['contorno_externo'] as List<dynamic>).map((e) => (e as List<dynamic>).map((e1) => (e1 as num).toDouble()).toList()).toList(),
      nucleosIntensos: json['nucleos_intensos'] != null ? (json['nucleos_intensos'] as List<dynamic>).map((e) => (e as List<dynamic>).map((e1) => (e1 as List<dynamic>).map((e2) => (e2 as num).toDouble()).toList()).toList()).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'lat': lat,
      'lon': lon,
      'potencia_frp_mw': potenciaFrpMw,
      'total_focos': totalFocos,
      'fonte_satelite': fonteSatelite,
      'contorno_externo': contornoExterno,
      if (nucleosIntensos != null) 'nucleos_intensos': nucleosIntensos,
    };
  }
}

class RodoviaMalhaViariaJson {
  final String classe;
  final int nivel;
  final String codigo;
  final List<List<double>> poligono;

  const RodoviaMalhaViariaJson({
    required this.classe,
    required this.nivel,
    required this.codigo,
    required this.poligono,
  });

  factory RodoviaMalhaViariaJson.fromJson(Map<String, dynamic> json) {
    return RodoviaMalhaViariaJson(
      classe: json['classe'] as String,
      nivel: json['nivel'] as int,
      codigo: json['codigo'] as String,
      poligono: (json['poligono'] as List<dynamic>).map((e) => (e as List<dynamic>).map((e1) => (e1 as num).toDouble()).toList()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'classe': classe,
      'nivel': nivel,
      'codigo': codigo,
      'poligono': poligono,
    };
  }
}

class LinhaHistoricoChuvaPico {
  final String picoId;
  final String data;
  final String status;
  final double? mm;
  final int? estacaoId;
  final String? estacaoNome;
  final double? distanciaKm;
  final String? leituraEm;
  final String registradoEm;

  const LinhaHistoricoChuvaPico({
    required this.picoId,
    required this.data,
    required this.status,
    this.mm,
    this.estacaoId,
    this.estacaoNome,
    this.distanciaKm,
    this.leituraEm,
    required this.registradoEm,
  });

  factory LinhaHistoricoChuvaPico.fromJson(Map<String, dynamic> json) {
    return LinhaHistoricoChuvaPico(
      picoId: json['pico_id'] as String,
      data: json['data'] as String,
      status: json['status'] as String,
      mm: (json['mm'] as num?)?.toDouble(),
      estacaoId: json['estacao_id'] as int?,
      estacaoNome: json['estacao_nome'] as String?,
      distanciaKm: (json['distancia_km'] as num?)?.toDouble(),
      leituraEm: json['leitura_em'] as String?,
      registradoEm: json['registrado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pico_id': picoId,
      'data': data,
      'status': status,
      if (mm != null) 'mm': mm,
      if (estacaoId != null) 'estacao_id': estacaoId,
      if (estacaoNome != null) 'estacao_nome': estacaoNome,
      if (distanciaKm != null) 'distancia_km': distanciaKm,
      if (leituraEm != null) 'leitura_em': leituraEm,
      'registrado_em': registradoEm,
    };
  }
}

class ParametrosRegistrarHistoricoChuva {
  final List<LinhaHistoricoChuvaPico> pRegistros;

  const ParametrosRegistrarHistoricoChuva({
    required this.pRegistros,
  });

  factory ParametrosRegistrarHistoricoChuva.fromJson(Map<String, dynamic> json) {
    return ParametrosRegistrarHistoricoChuva(
      pRegistros: (json['p_registros'] as List<dynamic>).map((e) => LinhaHistoricoChuvaPico.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'p_registros': pRegistros.map((e) => e.toJson()).toList(),
    };
  }
}

class Chuva24hPicoJson {
  final String status;
  final double? mm;
  final String? estacaoNome;
  final double? distanciaKm;
  final String? leituraEm;

  const Chuva24hPicoJson({
    required this.status,
    this.mm,
    this.estacaoNome,
    this.distanciaKm,
    this.leituraEm,
  });

  factory Chuva24hPicoJson.fromJson(Map<String, dynamic> json) {
    return Chuva24hPicoJson(
      status: json['status'] as String,
      mm: (json['mm'] as num?)?.toDouble(),
      estacaoNome: json['estacao_nome'] as String?,
      distanciaKm: (json['distancia_km'] as num?)?.toDouble(),
      leituraEm: json['leitura_em'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      if (mm != null) 'mm': mm,
      if (estacaoNome != null) 'estacao_nome': estacaoNome,
      if (distanciaKm != null) 'distancia_km': distanciaKm,
      if (leituraEm != null) 'leitura_em': leituraEm,
    };
  }
}

class LinhaSnapshotAltimetriaPicos {
  final String? slot;
  final String? geradoEm;
  final Map<String, CotaAltimetricaDem>? altimetriaPorPico;
  final String? atualizadoEm;

  const LinhaSnapshotAltimetriaPicos({
    this.slot,
    this.geradoEm,
    this.altimetriaPorPico,
    this.atualizadoEm,
  });

  factory LinhaSnapshotAltimetriaPicos.fromJson(Map<String, dynamic> json) {
    return LinhaSnapshotAltimetriaPicos(
      slot: json['slot'] as String?,
      geradoEm: json['gerado_em'] as String?,
      altimetriaPorPico: json['altimetria_por_pico'] != null ? (json['altimetria_por_pico'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, CotaAltimetricaDem.fromJson(v as Map<String, dynamic>))) : null,
      atualizadoEm: json['atualizado_em'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (slot != null) 'slot': slot,
      if (geradoEm != null) 'gerado_em': geradoEm,
      if (altimetriaPorPico != null) 'altimetria_por_pico': altimetriaPorPico!.map((k, v) => MapEntry(k, v.toJson())),
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    };
  }
}

class LinhaSnapshotMalhaViariaPicos {
  final String? slot;
  final String? geradoEm;
  final String? versaoHash;
  final List<RodoviaMalhaViariaJson>? rodovias;
  final String? atualizadoEm;

  const LinhaSnapshotMalhaViariaPicos({
    this.slot,
    this.geradoEm,
    this.versaoHash,
    this.rodovias,
    this.atualizadoEm,
  });

  factory LinhaSnapshotMalhaViariaPicos.fromJson(Map<String, dynamic> json) {
    return LinhaSnapshotMalhaViariaPicos(
      slot: json['slot'] as String?,
      geradoEm: json['gerado_em'] as String?,
      versaoHash: json['versao_hash'] as String?,
      rodovias: json['rodovias'] != null ? (json['rodovias'] as List<dynamic>).map((e) => RodoviaMalhaViariaJson.fromJson(e as Map<String, dynamic>)).toList() : null,
      atualizadoEm: json['atualizado_em'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (slot != null) 'slot': slot,
      if (geradoEm != null) 'gerado_em': geradoEm,
      if (versaoHash != null) 'versao_hash': versaoHash,
      if (rodovias != null) 'rodovias': rodovias!.map((e) => e.toJson()).toList(),
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    };
  }
}

class ParametrosRotacionarAltimetria {
  final String pGeradoEm;
  final Map<String, CotaAltimetricaDem> pAltimetriaPorPico;

  const ParametrosRotacionarAltimetria({
    required this.pGeradoEm,
    required this.pAltimetriaPorPico,
  });

  factory ParametrosRotacionarAltimetria.fromJson(Map<String, dynamic> json) {
    return ParametrosRotacionarAltimetria(
      pGeradoEm: json['p_gerado_em'] as String,
      pAltimetriaPorPico: (json['p_altimetria_por_pico'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, CotaAltimetricaDem.fromJson(v as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'p_gerado_em': pGeradoEm,
      'p_altimetria_por_pico': pAltimetriaPorPico.map((k, v) => MapEntry(k, v.toJson())),
    };
  }
}

class ParametrosRotacionarMalhaViaria {
  final String pGeradoEm;
  final String pVersaoHash;
  final List<RodoviaMalhaViariaJson> pRodovias;

  const ParametrosRotacionarMalhaViaria({
    required this.pGeradoEm,
    required this.pVersaoHash,
    required this.pRodovias,
  });

  factory ParametrosRotacionarMalhaViaria.fromJson(Map<String, dynamic> json) {
    return ParametrosRotacionarMalhaViaria(
      pGeradoEm: json['p_gerado_em'] as String,
      pVersaoHash: json['p_versao_hash'] as String,
      pRodovias: (json['p_rodovias'] as List<dynamic>).map((e) => RodoviaMalhaViariaJson.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'p_gerado_em': pGeradoEm,
      'p_versao_hash': pVersaoHash,
      'p_rodovias': pRodovias.map((e) => e.toJson()).toList(),
    };
  }
}

class RespostaAtualizarDadosDinamicos {
  final bool sucesso;
  final String? geradoEm;
  final int? totalPicos;
  final int? novosPicosAltimetria;
  final bool? altimetriaRotacionada;
  final bool? malhaViariaRotacionada;
  final int? bolhasAtivas;
  final int? bolhasIncendioAtivas;
  final int? picosComChuvaRecente;
  final int? picosSemPluviometro;
  final int? diasHistoricoRegistrados;
  final int? comunidadePicosProcessados;
  final int? comunidadePicosPublicados;
  final int? comunidadePicosRemovidos;
  final int? comunidadePicosSemMudanca;
  final int? comunidadeFalhas;
  final bool? licencaDinamicoPublicada;
  final List<String>? fontesDegradadas;
  final Map<String, EstadoFonteJson>? saudeFontes;
  final String? erro;
  final String? detalhe;

  const RespostaAtualizarDadosDinamicos({
    required this.sucesso,
    this.geradoEm,
    this.totalPicos,
    this.novosPicosAltimetria,
    this.altimetriaRotacionada,
    this.malhaViariaRotacionada,
    this.bolhasAtivas,
    this.bolhasIncendioAtivas,
    this.picosComChuvaRecente,
    this.picosSemPluviometro,
    this.diasHistoricoRegistrados,
    this.comunidadePicosProcessados,
    this.comunidadePicosPublicados,
    this.comunidadePicosRemovidos,
    this.comunidadePicosSemMudanca,
    this.comunidadeFalhas,
    this.licencaDinamicoPublicada,
    this.fontesDegradadas,
    this.saudeFontes,
    this.erro,
    this.detalhe,
  });

  factory RespostaAtualizarDadosDinamicos.fromJson(Map<String, dynamic> json) {
    return RespostaAtualizarDadosDinamicos(
      sucesso: json['sucesso'] as bool,
      geradoEm: json['gerado_em'] as String?,
      totalPicos: json['total_picos'] as int?,
      novosPicosAltimetria: json['novos_picos_altimetria'] as int?,
      altimetriaRotacionada: json['altimetria_rotacionada'] as bool?,
      malhaViariaRotacionada: json['malha_viaria_rotacionada'] as bool?,
      bolhasAtivas: json['bolhas_ativas'] as int?,
      bolhasIncendioAtivas: json['bolhas_incendio_ativas'] as int?,
      picosComChuvaRecente: json['picos_com_chuva_recente'] as int?,
      picosSemPluviometro: json['picos_sem_pluviometro'] as int?,
      diasHistoricoRegistrados: json['dias_historico_registrados'] as int?,
      comunidadePicosProcessados: json['comunidade_picos_processados'] as int?,
      comunidadePicosPublicados: json['comunidade_picos_publicados'] as int?,
      comunidadePicosRemovidos: json['comunidade_picos_removidos'] as int?,
      comunidadePicosSemMudanca: json['comunidade_picos_sem_mudanca'] as int?,
      comunidadeFalhas: json['comunidade_falhas'] as int?,
      licencaDinamicoPublicada: json['licenca_dinamico_publicada'] as bool?,
      fontesDegradadas: json['fontes_degradadas'] != null ? (json['fontes_degradadas'] as List<dynamic>).map((e) => e as String).toList() : null,
      saudeFontes: json['saude_fontes'] != null ? (json['saude_fontes'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, EstadoFonteJson.fromJson(v as Map<String, dynamic>))) : null,
      erro: json['erro'] as String?,
      detalhe: json['detalhe'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'sucesso': sucesso,
      if (geradoEm != null) 'gerado_em': geradoEm,
      if (totalPicos != null) 'total_picos': totalPicos,
      if (novosPicosAltimetria != null) 'novos_picos_altimetria': novosPicosAltimetria,
      if (altimetriaRotacionada != null) 'altimetria_rotacionada': altimetriaRotacionada,
      if (malhaViariaRotacionada != null) 'malha_viaria_rotacionada': malhaViariaRotacionada,
      if (bolhasAtivas != null) 'bolhas_ativas': bolhasAtivas,
      if (bolhasIncendioAtivas != null) 'bolhas_incendio_ativas': bolhasIncendioAtivas,
      if (picosComChuvaRecente != null) 'picos_com_chuva_recente': picosComChuvaRecente,
      if (picosSemPluviometro != null) 'picos_sem_pluviometro': picosSemPluviometro,
      if (diasHistoricoRegistrados != null) 'dias_historico_registrados': diasHistoricoRegistrados,
      if (comunidadePicosProcessados != null) 'comunidade_picos_processados': comunidadePicosProcessados,
      if (comunidadePicosPublicados != null) 'comunidade_picos_publicados': comunidadePicosPublicados,
      if (comunidadePicosRemovidos != null) 'comunidade_picos_removidos': comunidadePicosRemovidos,
      if (comunidadePicosSemMudanca != null) 'comunidade_picos_sem_mudanca': comunidadePicosSemMudanca,
      if (comunidadeFalhas != null) 'comunidade_falhas': comunidadeFalhas,
      if (licencaDinamicoPublicada != null) 'licenca_dinamico_publicada': licencaDinamicoPublicada,
      if (fontesDegradadas != null) 'fontes_degradadas': fontesDegradadas,
      if (saudeFontes != null) 'saude_fontes': saudeFontes!.map((k, v) => MapEntry(k, v.toJson())),
      if (erro != null) 'erro': erro,
      if (detalhe != null) 'detalhe': detalhe,
    };
  }
}
