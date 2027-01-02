// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoClimaDinamico = 'https://dinamico.arestaclimb.com';
const String rotaObterLicencaDinamico = '/LICENCA.txt';
const String rotaObterIndiceDinamico = '/v1/indice.binarypb';
const String rotaObterIndiceDinamicoSemWn3 = '/v1/sem_wn3/indice.binarypb';
const String rotaObterIndiceConsensoJson = '/v2/consenso/indice.json';
const String rotaObterIndiceConsensoSemWn3Json = '/v2/consenso/sem_wn3/indice.json';
const String rotaObterShardConsensoBinarypb = '/v2/consenso/shards/{shard_id}.binarypb';
const String rotaObterShardConsensoSemWn3Binarypb = '/v2/consenso/sem_wn3/shards/{shard_id}.binarypb';
const String rotaObterShardConsensoJson = '/v2/consenso/shards/{shard_id}.json';
const String rotaObterShardConsensoSemWn3Json = '/v2/consenso/sem_wn3/shards/{shard_id}.json';
const String rotaObterEstadoConsensoMeta = '/v2/meta/estado_consenso.binarypb';
const String rotaObterEstadoConsensoSemWn3Meta = '/v2/meta/estado_consenso_sem_wn3.binarypb';
const String rotaObterComunidadePico = '/v1/picos/{pico_id}/comunidade.binarypb';
const String rotaObterComunidadePicoYaml = '/v1/picos/{pico_id}/comunidade.yaml';

class CoordenadaPicoSnapshotR2 {
  final String picoId;
  final double latitude;
  final double longitude;
  final double? altitudeM;

  const CoordenadaPicoSnapshotR2({
    required this.picoId,
    required this.latitude,
    required this.longitude,
    this.altitudeM,
  });

  factory CoordenadaPicoSnapshotR2.fromJson(Map<String, dynamic> json) {
    return CoordenadaPicoSnapshotR2(
      picoId: json['pico_id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      altitudeM: (json['altitude_m'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'pico_id': picoId,
      'latitude': latitude,
      'longitude': longitude,
      'altitude_m': altitudeM,
    };
  }
}

class SeriePrevisaoHistoricoR2 {
  final String fonteId;
  final String nomeFonte;
  final String coletadoEm;
  final String rodadaModeloUtc;
  final String inicioUtc;
  final int passoHoras;
  final int horizonteHoras;
  final int resolucaoNativaHoras;
  final List<double?>? tempC;
  final List<double?>? pontoOrvalhoC;
  final List<double?>? umidadePct;
  final List<double?>? chuvaMm;
  final List<double?>? probChuvaPct;
  final List<double?>? ventoKmh;
  final List<double?>? rajadaKmh;
  final List<double?>? ventoDirGraus;
  final List<double?>? radiacaoSolarWm2;
  final List<int?>? codigoWmo;
  final List<double?>? indiceUv;
  final List<double?>? indiceUvCeuLimpo;
  final List<double?>? neblinaPct;
  final List<double?>? tempP10C;
  final List<double?>? tempP50C;
  final List<double?>? tempP90C;
  final List<double?>? chuvaP10Mm;
  final List<double?>? chuvaP25Mm;
  final List<double?>? chuvaP50Mm;
  final List<double?>? chuvaP75Mm;
  final List<double?>? chuvaP90Mm;
  final List<double?>? chuvaImergMm;
  final List<double?>? chuvaImergP50Mm;
  final List<double?>? chuvaImergP90Mm;
  final List<double?>? ventoP90Kmh;
  final List<double?>? coberturaNuvensPct;
  final List<double?>? nuvensBaixasPct;
  final List<double?>? radiacaoSolarDiretaWm2;
  final List<double?>? pressaoNivelMarHpa;

  const SeriePrevisaoHistoricoR2({
    required this.fonteId,
    required this.nomeFonte,
    required this.coletadoEm,
    required this.rodadaModeloUtc,
    required this.inicioUtc,
    required this.passoHoras,
    required this.horizonteHoras,
    required this.resolucaoNativaHoras,
    this.tempC,
    this.pontoOrvalhoC,
    this.umidadePct,
    this.chuvaMm,
    this.probChuvaPct,
    this.ventoKmh,
    this.rajadaKmh,
    this.ventoDirGraus,
    this.radiacaoSolarWm2,
    this.codigoWmo,
    this.indiceUv,
    this.indiceUvCeuLimpo,
    this.neblinaPct,
    this.tempP10C,
    this.tempP50C,
    this.tempP90C,
    this.chuvaP10Mm,
    this.chuvaP25Mm,
    this.chuvaP50Mm,
    this.chuvaP75Mm,
    this.chuvaP90Mm,
    this.chuvaImergMm,
    this.chuvaImergP50Mm,
    this.chuvaImergP90Mm,
    this.ventoP90Kmh,
    this.coberturaNuvensPct,
    this.nuvensBaixasPct,
    this.radiacaoSolarDiretaWm2,
    this.pressaoNivelMarHpa,
  });

  factory SeriePrevisaoHistoricoR2.fromJson(Map<String, dynamic> json) {
    return SeriePrevisaoHistoricoR2(
      fonteId: json['fonte_id'] as String,
      nomeFonte: json['nome_fonte'] as String,
      coletadoEm: json['coletado_em'] as String,
      rodadaModeloUtc: json['rodada_modelo_utc'] as String,
      inicioUtc: json['inicio_utc'] as String,
      passoHoras: json['passo_horas'] as int,
      horizonteHoras: json['horizonte_horas'] as int,
      resolucaoNativaHoras: json['resolucao_nativa_horas'] as int,
      tempC: json['temp_c'] != null ? (json['temp_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      pontoOrvalhoC: json['ponto_orvalho_c'] != null ? (json['ponto_orvalho_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      umidadePct: json['umidade_pct'] != null ? (json['umidade_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaMm: json['chuva_mm'] != null ? (json['chuva_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      probChuvaPct: json['prob_chuva_pct'] != null ? (json['prob_chuva_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      ventoKmh: json['vento_kmh'] != null ? (json['vento_kmh'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      rajadaKmh: json['rajada_kmh'] != null ? (json['rajada_kmh'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      ventoDirGraus: json['vento_dir_graus'] != null ? (json['vento_dir_graus'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      radiacaoSolarWm2: json['radiacao_solar_wm2'] != null ? (json['radiacao_solar_wm2'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      codigoWmo: json['codigo_wmo'] != null ? (json['codigo_wmo'] as List<dynamic>).map((e) => e as int?).toList() : null,
      indiceUv: json['indice_uv'] != null ? (json['indice_uv'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      indiceUvCeuLimpo: json['indice_uv_ceu_limpo'] != null ? (json['indice_uv_ceu_limpo'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      neblinaPct: json['neblina_pct'] != null ? (json['neblina_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      tempP10C: json['temp_p10_c'] != null ? (json['temp_p10_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      tempP50C: json['temp_p50_c'] != null ? (json['temp_p50_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      tempP90C: json['temp_p90_c'] != null ? (json['temp_p90_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP10Mm: json['chuva_p10_mm'] != null ? (json['chuva_p10_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP25Mm: json['chuva_p25_mm'] != null ? (json['chuva_p25_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP50Mm: json['chuva_p50_mm'] != null ? (json['chuva_p50_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP75Mm: json['chuva_p75_mm'] != null ? (json['chuva_p75_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP90Mm: json['chuva_p90_mm'] != null ? (json['chuva_p90_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaImergMm: json['chuva_imerg_mm'] != null ? (json['chuva_imerg_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaImergP50Mm: json['chuva_imerg_p50_mm'] != null ? (json['chuva_imerg_p50_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaImergP90Mm: json['chuva_imerg_p90_mm'] != null ? (json['chuva_imerg_p90_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      ventoP90Kmh: json['vento_p90_kmh'] != null ? (json['vento_p90_kmh'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      coberturaNuvensPct: json['cobertura_nuvens_pct'] != null ? (json['cobertura_nuvens_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      nuvensBaixasPct: json['nuvens_baixas_pct'] != null ? (json['nuvens_baixas_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      radiacaoSolarDiretaWm2: json['radiacao_solar_direta_wm2'] != null ? (json['radiacao_solar_direta_wm2'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      pressaoNivelMarHpa: json['pressao_nivel_mar_hpa'] != null ? (json['pressao_nivel_mar_hpa'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'fonte_id': fonteId,
      'nome_fonte': nomeFonte,
      'coletado_em': coletadoEm,
      'rodada_modelo_utc': rodadaModeloUtc,
      'inicio_utc': inicioUtc,
      'passo_horas': passoHoras,
      'horizonte_horas': horizonteHoras,
      'resolucao_nativa_horas': resolucaoNativaHoras,
      if (tempC != null) 'temp_c': tempC,
      if (pontoOrvalhoC != null) 'ponto_orvalho_c': pontoOrvalhoC,
      if (umidadePct != null) 'umidade_pct': umidadePct,
      if (chuvaMm != null) 'chuva_mm': chuvaMm,
      if (probChuvaPct != null) 'prob_chuva_pct': probChuvaPct,
      if (ventoKmh != null) 'vento_kmh': ventoKmh,
      if (rajadaKmh != null) 'rajada_kmh': rajadaKmh,
      if (ventoDirGraus != null) 'vento_dir_graus': ventoDirGraus,
      if (radiacaoSolarWm2 != null) 'radiacao_solar_wm2': radiacaoSolarWm2,
      if (codigoWmo != null) 'codigo_wmo': codigoWmo,
      if (indiceUv != null) 'indice_uv': indiceUv,
      if (indiceUvCeuLimpo != null) 'indice_uv_ceu_limpo': indiceUvCeuLimpo,
      if (neblinaPct != null) 'neblina_pct': neblinaPct,
      if (tempP10C != null) 'temp_p10_c': tempP10C,
      if (tempP50C != null) 'temp_p50_c': tempP50C,
      if (tempP90C != null) 'temp_p90_c': tempP90C,
      if (chuvaP10Mm != null) 'chuva_p10_mm': chuvaP10Mm,
      if (chuvaP25Mm != null) 'chuva_p25_mm': chuvaP25Mm,
      if (chuvaP50Mm != null) 'chuva_p50_mm': chuvaP50Mm,
      if (chuvaP75Mm != null) 'chuva_p75_mm': chuvaP75Mm,
      if (chuvaP90Mm != null) 'chuva_p90_mm': chuvaP90Mm,
      if (chuvaImergMm != null) 'chuva_imerg_mm': chuvaImergMm,
      if (chuvaImergP50Mm != null) 'chuva_imerg_p50_mm': chuvaImergP50Mm,
      if (chuvaImergP90Mm != null) 'chuva_imerg_p90_mm': chuvaImergP90Mm,
      if (ventoP90Kmh != null) 'vento_p90_kmh': ventoP90Kmh,
      if (coberturaNuvensPct != null) 'cobertura_nuvens_pct': coberturaNuvensPct,
      if (nuvensBaixasPct != null) 'nuvens_baixas_pct': nuvensBaixasPct,
      if (radiacaoSolarDiretaWm2 != null) 'radiacao_solar_direta_wm2': radiacaoSolarDiretaWm2,
      if (pressaoNivelMarHpa != null) 'pressao_nivel_mar_hpa': pressaoNivelMarHpa,
    };
  }
}

class RodadaPrevisaoPicoR2 {
  final String coletadoEm;
  final String fonteId;
  final Map<String, SeriePrevisaoHistoricoR2> previsoesPorPico;

  const RodadaPrevisaoPicoR2({
    required this.coletadoEm,
    required this.fonteId,
    required this.previsoesPorPico,
  });

  factory RodadaPrevisaoPicoR2.fromJson(Map<String, dynamic> json) {
    return RodadaPrevisaoPicoR2(
      coletadoEm: json['coletado_em'] as String,
      fonteId: json['fonte_id'] as String,
      previsoesPorPico: (json['previsoes_por_pico'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, SeriePrevisaoHistoricoR2.fromJson(v as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'coletado_em': coletadoEm,
      'fonte_id': fonteId,
      'previsoes_por_pico': previsoesPorPico.map((k, v) => MapEntry(k, v.toJson())),
    };
  }
}

class ArquivoDiarioPrevisoesR2 {
  final int versaoSchema;
  final String dataUtc;
  final String geradoEm;
  final bool? weathernextCompleto;
  final List<CoordenadaPicoSnapshotR2> picosCoordenadas;
  final List<RodadaPrevisaoPicoR2> rodadas;

  const ArquivoDiarioPrevisoesR2({
    required this.versaoSchema,
    required this.dataUtc,
    required this.geradoEm,
    this.weathernextCompleto,
    required this.picosCoordenadas,
    required this.rodadas,
  });

  factory ArquivoDiarioPrevisoesR2.fromJson(Map<String, dynamic> json) {
    return ArquivoDiarioPrevisoesR2(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      geradoEm: json['gerado_em'] as String,
      weathernextCompleto: json['weathernext_completo'] as bool?,
      picosCoordenadas: (json['picos_coordenadas'] as List<dynamic>).map((e) => CoordenadaPicoSnapshotR2.fromJson(e as Map<String, dynamic>)).toList(),
      rodadas: (json['rodadas'] as List<dynamic>).map((e) => RodadaPrevisaoPicoR2.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'gerado_em': geradoEm,
      if (weathernextCompleto != null) 'weathernext_completo': weathernextCompleto,
      'picos_coordenadas': picosCoordenadas.map((e) => e.toJson()).toList(),
      'rodadas': rodadas.map((e) => e.toJson()).toList(),
    };
  }
}

class ObservacaoCemadenPicoR2 {
  final String status;
  final double? mm10m;
  final double? acc1h;
  final double? acc24h;
  final double? idadeMin;
  final int? estacaoId;
  final String? estacaoNome;
  final double? distanciaKm;
  final String? leituraEm;

  const ObservacaoCemadenPicoR2({
    required this.status,
    this.mm10m,
    this.acc1h,
    this.acc24h,
    this.idadeMin,
    this.estacaoId,
    this.estacaoNome,
    this.distanciaKm,
    this.leituraEm,
  });

  factory ObservacaoCemadenPicoR2.fromJson(Map<String, dynamic> json) {
    return ObservacaoCemadenPicoR2(
      status: json['status'] as String,
      mm10m: (json['mm_10m'] as num?)?.toDouble(),
      acc1h: (json['acc_1h'] as num?)?.toDouble(),
      acc24h: (json['acc_24h'] as num?)?.toDouble(),
      idadeMin: (json['idade_min'] as num?)?.toDouble(),
      estacaoId: json['estacao_id'] as int?,
      estacaoNome: json['estacao_nome'] as String?,
      distanciaKm: (json['distancia_km'] as num?)?.toDouble(),
      leituraEm: json['leitura_em'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      if (mm10m != null) 'mm_10m': mm10m,
      if (acc1h != null) 'acc_1h': acc1h,
      if (acc24h != null) 'acc_24h': acc24h,
      if (idadeMin != null) 'idade_min': idadeMin,
      if (estacaoId != null) 'estacao_id': estacaoId,
      if (estacaoNome != null) 'estacao_nome': estacaoNome,
      if (distanciaKm != null) 'distancia_km': distanciaKm,
      if (leituraEm != null) 'leitura_em': leituraEm,
    };
  }
}

class ObservacaoRadarPicoR2 {
  final bool coberto;
  final bool baixaAltitude;
  final double? taxaMmH;
  final double? deslocamentoRumoGraus;
  final double? deslocamentoKmh;

  const ObservacaoRadarPicoR2({
    required this.coberto,
    required this.baixaAltitude,
    this.taxaMmH,
    this.deslocamentoRumoGraus,
    this.deslocamentoKmh,
  });

  factory ObservacaoRadarPicoR2.fromJson(Map<String, dynamic> json) {
    return ObservacaoRadarPicoR2(
      coberto: json['coberto'] as bool,
      baixaAltitude: json['baixa_altitude'] as bool,
      taxaMmH: (json['taxa_mm_h'] as num?)?.toDouble(),
      deslocamentoRumoGraus: (json['deslocamento_rumo_graus'] as num?)?.toDouble(),
      deslocamentoKmh: (json['deslocamento_kmh'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'coberto': coberto,
      'baixa_altitude': baixaAltitude,
      if (taxaMmH != null) 'taxa_mm_h': taxaMmH,
      if (deslocamentoRumoGraus != null) 'deslocamento_rumo_graus': deslocamentoRumoGraus,
      if (deslocamentoKmh != null) 'deslocamento_kmh': deslocamentoKmh,
    };
  }
}

class TickTempoRealObservacaoR2 {
  final String coletadoEm;
  final Map<String, ObservacaoCemadenPicoR2> cemadenPorPico;
  final Map<String, ObservacaoRadarPicoR2> radarPorPico;

  const TickTempoRealObservacaoR2({
    required this.coletadoEm,
    required this.cemadenPorPico,
    required this.radarPorPico,
  });

  factory TickTempoRealObservacaoR2.fromJson(Map<String, dynamic> json) {
    return TickTempoRealObservacaoR2(
      coletadoEm: json['coletado_em'] as String,
      cemadenPorPico: (json['cemaden_por_pico'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, ObservacaoCemadenPicoR2.fromJson(v as Map<String, dynamic>))),
      radarPorPico: (json['radar_por_pico'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, ObservacaoRadarPicoR2.fromJson(v as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'coletado_em': coletadoEm,
      'cemaden_por_pico': cemadenPorPico.map((k, v) => MapEntry(k, v.toJson())),
      'radar_por_pico': radarPorPico.map((k, v) => MapEntry(k, v.toJson())),
    };
  }
}

class QuadroPardigObservacaoR2 {
  final String quadroUtc;
  final String coletadoEm;
  final Map<String, double?> precipitacaoMmPorPico;

  const QuadroPardigObservacaoR2({
    required this.quadroUtc,
    required this.coletadoEm,
    required this.precipitacaoMmPorPico,
  });

  factory QuadroPardigObservacaoR2.fromJson(Map<String, dynamic> json) {
    return QuadroPardigObservacaoR2(
      quadroUtc: json['quadro_utc'] as String,
      coletadoEm: json['coletado_em'] as String,
      precipitacaoMmPorPico: (json['precipitacao_mm_por_pico'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, (v as num?)?.toDouble())),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'quadro_utc': quadroUtc,
      'coletado_em': coletadoEm,
      'precipitacao_mm_por_pico': precipitacaoMmPorPico,
    };
  }
}

class AlertaInmetHistoricoR2 {
  final String idAviso;
  final String nivel;
  final String evento;
  final String inicioUtc;
  final String fimUtc;
  final String? descricao;
  final List<String>? riscos;
  final List<String> picosAfetados;
  final String coletadoEm;

  const AlertaInmetHistoricoR2({
    required this.idAviso,
    required this.nivel,
    required this.evento,
    required this.inicioUtc,
    required this.fimUtc,
    this.descricao,
    this.riscos,
    required this.picosAfetados,
    required this.coletadoEm,
  });

  factory AlertaInmetHistoricoR2.fromJson(Map<String, dynamic> json) {
    return AlertaInmetHistoricoR2(
      idAviso: json['id_aviso'] as String,
      nivel: json['nivel'] as String,
      evento: json['evento'] as String,
      inicioUtc: json['inicio_utc'] as String,
      fimUtc: json['fim_utc'] as String,
      descricao: json['descricao'] as String?,
      riscos: json['riscos'] != null ? (json['riscos'] as List<dynamic>).map((e) => e as String).toList() : null,
      picosAfetados: (json['picos_afetados'] as List<dynamic>).map((e) => e as String).toList(),
      coletadoEm: json['coletado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id_aviso': idAviso,
      'nivel': nivel,
      'evento': evento,
      'inicio_utc': inicioUtc,
      'fim_utc': fimUtc,
      if (descricao != null) 'descricao': descricao,
      if (riscos != null) 'riscos': riscos,
      'picos_afetados': picosAfetados,
      'coletado_em': coletadoEm,
    };
  }
}

class ArquivoDiarioObservacoesR2 {
  final int versaoSchema;
  final String dataUtc;
  final String geradoEm;
  final bool pardigCompleto;
  final List<CoordenadaPicoSnapshotR2> picosCoordenadas;
  final List<TickTempoRealObservacaoR2> ticksTempoReal;
  final List<QuadroPardigObservacaoR2> quadrosPardig;
  final List<AlertaInmetHistoricoR2> alertasInmet;

  const ArquivoDiarioObservacoesR2({
    required this.versaoSchema,
    required this.dataUtc,
    required this.geradoEm,
    required this.pardigCompleto,
    required this.picosCoordenadas,
    required this.ticksTempoReal,
    required this.quadrosPardig,
    required this.alertasInmet,
  });

  factory ArquivoDiarioObservacoesR2.fromJson(Map<String, dynamic> json) {
    return ArquivoDiarioObservacoesR2(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      geradoEm: json['gerado_em'] as String,
      pardigCompleto: json['pardig_completo'] as bool,
      picosCoordenadas: (json['picos_coordenadas'] as List<dynamic>).map((e) => CoordenadaPicoSnapshotR2.fromJson(e as Map<String, dynamic>)).toList(),
      ticksTempoReal: (json['ticks_tempo_real'] as List<dynamic>).map((e) => TickTempoRealObservacaoR2.fromJson(e as Map<String, dynamic>)).toList(),
      quadrosPardig: (json['quadros_pardig'] as List<dynamic>).map((e) => QuadroPardigObservacaoR2.fromJson(e as Map<String, dynamic>)).toList(),
      alertasInmet: (json['alertas_inmet'] as List<dynamic>).map((e) => AlertaInmetHistoricoR2.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'gerado_em': geradoEm,
      'pardig_completo': pardigCompleto,
      'picos_coordenadas': picosCoordenadas.map((e) => e.toJson()).toList(),
      'ticks_tempo_real': ticksTempoReal.map((e) => e.toJson()).toList(),
      'quadros_pardig': quadrosPardig.map((e) => e.toJson()).toList(),
      'alertas_inmet': alertasInmet.map((e) => e.toJson()).toList(),
    };
  }
}

class SerieCelulaPrevisaoR2 {
  final String fonteId;
  final String nomeFonte;
  final String coletadoEm;
  final String rodadaModeloUtc;
  final String inicioUtc;
  final int passoHoras;
  final int horizonteHoras;
  final int resolucaoNativaHoras;
  final double latitudeCelula;
  final double longitudeCelula;
  final double? altitudeModeloM;
  final List<double?>? tempC;
  final List<double?>? pontoOrvalhoC;
  final List<double?>? umidadePct;
  final List<double?>? chuvaMm;
  final List<double?>? probChuvaPct;
  final List<double?>? ventoKmh;
  final List<double?>? rajadaKmh;
  final List<double?>? ventoDirGraus;
  final List<double?>? radiacaoSolarWm2;
  final List<int?>? codigoWmo;
  final List<double?>? indiceUv;
  final List<double?>? indiceUvCeuLimpo;
  final List<double?>? neblinaPct;
  final List<double?>? tempP10C;
  final List<double?>? tempP50C;
  final List<double?>? tempP90C;
  final List<double?>? chuvaP10Mm;
  final List<double?>? chuvaP25Mm;
  final List<double?>? chuvaP50Mm;
  final List<double?>? chuvaP75Mm;
  final List<double?>? chuvaP90Mm;
  final List<double?>? chuvaImergMm;
  final List<double?>? chuvaImergP50Mm;
  final List<double?>? chuvaImergP90Mm;
  final List<double?>? ventoP90Kmh;
  final List<double?>? coberturaNuvensPct;
  final List<double?>? nuvensBaixasPct;
  final List<double?>? radiacaoSolarDiretaWm2;
  final List<double?>? pressaoNivelMarHpa;

  const SerieCelulaPrevisaoR2({
    required this.fonteId,
    required this.nomeFonte,
    required this.coletadoEm,
    required this.rodadaModeloUtc,
    required this.inicioUtc,
    required this.passoHoras,
    required this.horizonteHoras,
    required this.resolucaoNativaHoras,
    required this.latitudeCelula,
    required this.longitudeCelula,
    this.altitudeModeloM,
    this.tempC,
    this.pontoOrvalhoC,
    this.umidadePct,
    this.chuvaMm,
    this.probChuvaPct,
    this.ventoKmh,
    this.rajadaKmh,
    this.ventoDirGraus,
    this.radiacaoSolarWm2,
    this.codigoWmo,
    this.indiceUv,
    this.indiceUvCeuLimpo,
    this.neblinaPct,
    this.tempP10C,
    this.tempP50C,
    this.tempP90C,
    this.chuvaP10Mm,
    this.chuvaP25Mm,
    this.chuvaP50Mm,
    this.chuvaP75Mm,
    this.chuvaP90Mm,
    this.chuvaImergMm,
    this.chuvaImergP50Mm,
    this.chuvaImergP90Mm,
    this.ventoP90Kmh,
    this.coberturaNuvensPct,
    this.nuvensBaixasPct,
    this.radiacaoSolarDiretaWm2,
    this.pressaoNivelMarHpa,
  });

  factory SerieCelulaPrevisaoR2.fromJson(Map<String, dynamic> json) {
    return SerieCelulaPrevisaoR2(
      fonteId: json['fonte_id'] as String,
      nomeFonte: json['nome_fonte'] as String,
      coletadoEm: json['coletado_em'] as String,
      rodadaModeloUtc: json['rodada_modelo_utc'] as String,
      inicioUtc: json['inicio_utc'] as String,
      passoHoras: json['passo_horas'] as int,
      horizonteHoras: json['horizonte_horas'] as int,
      resolucaoNativaHoras: json['resolucao_nativa_horas'] as int,
      latitudeCelula: (json['latitude_celula'] as num).toDouble(),
      longitudeCelula: (json['longitude_celula'] as num).toDouble(),
      altitudeModeloM: (json['altitude_modelo_m'] as num?)?.toDouble(),
      tempC: json['temp_c'] != null ? (json['temp_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      pontoOrvalhoC: json['ponto_orvalho_c'] != null ? (json['ponto_orvalho_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      umidadePct: json['umidade_pct'] != null ? (json['umidade_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaMm: json['chuva_mm'] != null ? (json['chuva_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      probChuvaPct: json['prob_chuva_pct'] != null ? (json['prob_chuva_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      ventoKmh: json['vento_kmh'] != null ? (json['vento_kmh'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      rajadaKmh: json['rajada_kmh'] != null ? (json['rajada_kmh'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      ventoDirGraus: json['vento_dir_graus'] != null ? (json['vento_dir_graus'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      radiacaoSolarWm2: json['radiacao_solar_wm2'] != null ? (json['radiacao_solar_wm2'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      codigoWmo: json['codigo_wmo'] != null ? (json['codigo_wmo'] as List<dynamic>).map((e) => e as int?).toList() : null,
      indiceUv: json['indice_uv'] != null ? (json['indice_uv'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      indiceUvCeuLimpo: json['indice_uv_ceu_limpo'] != null ? (json['indice_uv_ceu_limpo'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      neblinaPct: json['neblina_pct'] != null ? (json['neblina_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      tempP10C: json['temp_p10_c'] != null ? (json['temp_p10_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      tempP50C: json['temp_p50_c'] != null ? (json['temp_p50_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      tempP90C: json['temp_p90_c'] != null ? (json['temp_p90_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP10Mm: json['chuva_p10_mm'] != null ? (json['chuva_p10_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP25Mm: json['chuva_p25_mm'] != null ? (json['chuva_p25_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP50Mm: json['chuva_p50_mm'] != null ? (json['chuva_p50_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP75Mm: json['chuva_p75_mm'] != null ? (json['chuva_p75_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaP90Mm: json['chuva_p90_mm'] != null ? (json['chuva_p90_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaImergMm: json['chuva_imerg_mm'] != null ? (json['chuva_imerg_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaImergP50Mm: json['chuva_imerg_p50_mm'] != null ? (json['chuva_imerg_p50_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      chuvaImergP90Mm: json['chuva_imerg_p90_mm'] != null ? (json['chuva_imerg_p90_mm'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      ventoP90Kmh: json['vento_p90_kmh'] != null ? (json['vento_p90_kmh'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      coberturaNuvensPct: json['cobertura_nuvens_pct'] != null ? (json['cobertura_nuvens_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      nuvensBaixasPct: json['nuvens_baixas_pct'] != null ? (json['nuvens_baixas_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      radiacaoSolarDiretaWm2: json['radiacao_solar_direta_wm2'] != null ? (json['radiacao_solar_direta_wm2'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
      pressaoNivelMarHpa: json['pressao_nivel_mar_hpa'] != null ? (json['pressao_nivel_mar_hpa'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'fonte_id': fonteId,
      'nome_fonte': nomeFonte,
      'coletado_em': coletadoEm,
      'rodada_modelo_utc': rodadaModeloUtc,
      'inicio_utc': inicioUtc,
      'passo_horas': passoHoras,
      'horizonte_horas': horizonteHoras,
      'resolucao_nativa_horas': resolucaoNativaHoras,
      'latitude_celula': latitudeCelula,
      'longitude_celula': longitudeCelula,
      'altitude_modelo_m': altitudeModeloM,
      if (tempC != null) 'temp_c': tempC,
      if (pontoOrvalhoC != null) 'ponto_orvalho_c': pontoOrvalhoC,
      if (umidadePct != null) 'umidade_pct': umidadePct,
      if (chuvaMm != null) 'chuva_mm': chuvaMm,
      if (probChuvaPct != null) 'prob_chuva_pct': probChuvaPct,
      if (ventoKmh != null) 'vento_kmh': ventoKmh,
      if (rajadaKmh != null) 'rajada_kmh': rajadaKmh,
      if (ventoDirGraus != null) 'vento_dir_graus': ventoDirGraus,
      if (radiacaoSolarWm2 != null) 'radiacao_solar_wm2': radiacaoSolarWm2,
      if (codigoWmo != null) 'codigo_wmo': codigoWmo,
      if (indiceUv != null) 'indice_uv': indiceUv,
      if (indiceUvCeuLimpo != null) 'indice_uv_ceu_limpo': indiceUvCeuLimpo,
      if (neblinaPct != null) 'neblina_pct': neblinaPct,
      if (tempP10C != null) 'temp_p10_c': tempP10C,
      if (tempP50C != null) 'temp_p50_c': tempP50C,
      if (tempP90C != null) 'temp_p90_c': tempP90C,
      if (chuvaP10Mm != null) 'chuva_p10_mm': chuvaP10Mm,
      if (chuvaP25Mm != null) 'chuva_p25_mm': chuvaP25Mm,
      if (chuvaP50Mm != null) 'chuva_p50_mm': chuvaP50Mm,
      if (chuvaP75Mm != null) 'chuva_p75_mm': chuvaP75Mm,
      if (chuvaP90Mm != null) 'chuva_p90_mm': chuvaP90Mm,
      if (chuvaImergMm != null) 'chuva_imerg_mm': chuvaImergMm,
      if (chuvaImergP50Mm != null) 'chuva_imerg_p50_mm': chuvaImergP50Mm,
      if (chuvaImergP90Mm != null) 'chuva_imerg_p90_mm': chuvaImergP90Mm,
      if (ventoP90Kmh != null) 'vento_p90_kmh': ventoP90Kmh,
      if (coberturaNuvensPct != null) 'cobertura_nuvens_pct': coberturaNuvensPct,
      if (nuvensBaixasPct != null) 'nuvens_baixas_pct': nuvensBaixasPct,
      if (radiacaoSolarDiretaWm2 != null) 'radiacao_solar_direta_wm2': radiacaoSolarDiretaWm2,
      if (pressaoNivelMarHpa != null) 'pressao_nivel_mar_hpa': pressaoNivelMarHpa,
    };
  }
}

class MicroArquivoPrevisaoR2 {
  final int versaoSchema;
  final String dataUtc;
  final String coletadoEm;
  final String fonteId;
  final double gradeGraus;
  final String escopo;
  final bool? migradoDeV1;
  final Map<String, SerieCelulaPrevisaoR2> previsoesPorCelula;

  const MicroArquivoPrevisaoR2({
    required this.versaoSchema,
    required this.dataUtc,
    required this.coletadoEm,
    required this.fonteId,
    required this.gradeGraus,
    required this.escopo,
    this.migradoDeV1,
    required this.previsoesPorCelula,
  });

  factory MicroArquivoPrevisaoR2.fromJson(Map<String, dynamic> json) {
    return MicroArquivoPrevisaoR2(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      coletadoEm: json['coletado_em'] as String,
      fonteId: json['fonte_id'] as String,
      gradeGraus: (json['grade_graus'] as num).toDouble(),
      escopo: json['escopo'] as String,
      migradoDeV1: json['migrado_de_v1'] as bool?,
      previsoesPorCelula: (json['previsoes_por_celula'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, SerieCelulaPrevisaoR2.fromJson(v as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'coletado_em': coletadoEm,
      'fonte_id': fonteId,
      'grade_graus': gradeGraus,
      'escopo': escopo,
      if (migradoDeV1 != null) 'migrado_de_v1': migradoDeV1,
      'previsoes_por_celula': previsoesPorCelula.map((k, v) => MapEntry(k, v.toJson())),
    };
  }
}

class SnapshotCemadenNacionalR2 {
  final List<int> idestacao;
  final List<double?> mm10m;
  final List<double?> acc1h;
  final List<double?> acc3h;
  final List<double?> acc6h;
  final List<double?> acc12h;
  final List<double?> acc24h;
  final List<double?> acc48h;
  final List<double?> acc72h;
  final List<double?> acc96h;
  final List<double?> idadeMin;
  final List<String?> leituraEm;
  final List<String> ufsFalhas;

  const SnapshotCemadenNacionalR2({
    required this.idestacao,
    required this.mm10m,
    required this.acc1h,
    required this.acc3h,
    required this.acc6h,
    required this.acc12h,
    required this.acc24h,
    required this.acc48h,
    required this.acc72h,
    required this.acc96h,
    required this.idadeMin,
    required this.leituraEm,
    required this.ufsFalhas,
  });

  factory SnapshotCemadenNacionalR2.fromJson(Map<String, dynamic> json) {
    return SnapshotCemadenNacionalR2(
      idestacao: (json['idestacao'] as List<dynamic>).map((e) => e as int).toList(),
      mm10m: (json['mm_10m'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      acc1h: (json['acc_1h'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      acc3h: (json['acc_3h'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      acc6h: (json['acc_6h'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      acc12h: (json['acc_12h'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      acc24h: (json['acc_24h'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      acc48h: (json['acc_48h'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      acc72h: (json['acc_72h'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      acc96h: (json['acc_96h'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      idadeMin: (json['idade_min'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      leituraEm: (json['leitura_em'] as List<dynamic>).map((e) => e as String?).toList(),
      ufsFalhas: (json['ufs_falhas'] as List<dynamic>).map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'idestacao': idestacao,
      'mm_10m': mm10m,
      'acc_1h': acc1h,
      'acc_3h': acc3h,
      'acc_6h': acc6h,
      'acc_12h': acc12h,
      'acc_24h': acc24h,
      'acc_48h': acc48h,
      'acc_72h': acc72h,
      'acc_96h': acc96h,
      'idade_min': idadeMin,
      'leitura_em': leituraEm,
      'ufs_falhas': ufsFalhas,
    };
  }
}

class FocoIncendioCompactoR2 {
  final double lat;
  final double lon;
  final double frpMw;
  final String? confianca;

  const FocoIncendioCompactoR2({
    required this.lat,
    required this.lon,
    required this.frpMw,
    this.confianca,
  });

  factory FocoIncendioCompactoR2.fromJson(Map<String, dynamic> json) {
    return FocoIncendioCompactoR2(
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      frpMw: (json['frp_mw'] as num).toDouble(),
      confianca: json['confianca'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'lat': lat,
      'lon': lon,
      'frp_mw': frpMw,
      'confianca': confianca,
    };
  }
}

class ResumoBolhasIncendioR2 {
  final int totalFocos;
  final String? fonteSatelite;
  final String? coletadoEm;
  final List<FocoIncendioCompactoR2> focos;

  const ResumoBolhasIncendioR2({
    required this.totalFocos,
    this.fonteSatelite,
    this.coletadoEm,
    required this.focos,
  });

  factory ResumoBolhasIncendioR2.fromJson(Map<String, dynamic> json) {
    return ResumoBolhasIncendioR2(
      totalFocos: json['total_focos'] as int,
      fonteSatelite: json['fonte_satelite'] as String?,
      coletadoEm: json['coletado_em'] as String?,
      focos: (json['focos'] as List<dynamic>).map((e) => FocoIncendioCompactoR2.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'total_focos': totalFocos,
      if (fonteSatelite != null) 'fonte_satelite': fonteSatelite,
      if (coletadoEm != null) 'coletado_em': coletadoEm,
      'focos': focos.map((e) => e.toJson()).toList(),
    };
  }
}

class MicroArquivoTempoRealR2 {
  final int versaoSchema;
  final String dataUtc;
  final String coletadoEm;
  final bool? migradoDeV1;
  final SnapshotCemadenNacionalR2 cemadenNacional;
  final Map<String, ObservacaoRadarPicoR2> radarPorPico;
  final ResumoBolhasIncendioR2? bolhasIncendioResumo;

  const MicroArquivoTempoRealR2({
    required this.versaoSchema,
    required this.dataUtc,
    required this.coletadoEm,
    this.migradoDeV1,
    required this.cemadenNacional,
    required this.radarPorPico,
    this.bolhasIncendioResumo,
  });

  factory MicroArquivoTempoRealR2.fromJson(Map<String, dynamic> json) {
    return MicroArquivoTempoRealR2(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      coletadoEm: json['coletado_em'] as String,
      migradoDeV1: json['migrado_de_v1'] as bool?,
      cemadenNacional: SnapshotCemadenNacionalR2.fromJson(json['cemaden_nacional'] as Map<String, dynamic>),
      radarPorPico: (json['radar_por_pico'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, ObservacaoRadarPicoR2.fromJson(v as Map<String, dynamic>))),
      bolhasIncendioResumo: json['bolhas_incendio_resumo'] != null ? ResumoBolhasIncendioR2.fromJson(json['bolhas_incendio_resumo'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'coletado_em': coletadoEm,
      if (migradoDeV1 != null) 'migrado_de_v1': migradoDeV1,
      'cemaden_nacional': cemadenNacional.toJson(),
      'radar_por_pico': radarPorPico.map((k, v) => MapEntry(k, v.toJson())),
      'bolhas_incendio_resumo': bolhasIncendioResumo?.toJson(),
    };
  }
}

class MicroArquivoRadarCalibracaoR2 {
  final int versaoSchema;
  final String dataUtc;
  final String coletadoEm;
  final Map<String, ObservacaoRadarPicoR2> radarPorPonto;

  const MicroArquivoRadarCalibracaoR2({
    required this.versaoSchema,
    required this.dataUtc,
    required this.coletadoEm,
    required this.radarPorPonto,
  });

  factory MicroArquivoRadarCalibracaoR2.fromJson(Map<String, dynamic> json) {
    return MicroArquivoRadarCalibracaoR2(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      coletadoEm: json['coletado_em'] as String,
      radarPorPonto: (json['radar_por_ponto'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, ObservacaoRadarPicoR2.fromJson(v as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'coletado_em': coletadoEm,
      'radar_por_ponto': radarPorPonto.map((k, v) => MapEntry(k, v.toJson())),
    };
  }
}

class EstacaoCadastroCemadenR2 {
  final int idestacao;
  final String? codestacao;
  final String nomeestacao;
  final String uf;
  final String? cidade;
  final double latitude;
  final double longitude;
  final int? idtipoestacao;
  final String? tipoestacao;
  final int status;

  const EstacaoCadastroCemadenR2({
    required this.idestacao,
    this.codestacao,
    required this.nomeestacao,
    required this.uf,
    this.cidade,
    required this.latitude,
    required this.longitude,
    this.idtipoestacao,
    this.tipoestacao,
    required this.status,
  });

  factory EstacaoCadastroCemadenR2.fromJson(Map<String, dynamic> json) {
    return EstacaoCadastroCemadenR2(
      idestacao: json['idestacao'] as int,
      codestacao: json['codestacao'] as String?,
      nomeestacao: json['nomeestacao'] as String,
      uf: json['uf'] as String,
      cidade: json['cidade'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      idtipoestacao: json['idtipoestacao'] as int?,
      tipoestacao: json['tipoestacao'] as String?,
      status: json['status'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'idestacao': idestacao,
      'codestacao': codestacao,
      'nomeestacao': nomeestacao,
      'uf': uf,
      'cidade': cidade,
      'latitude': latitude,
      'longitude': longitude,
      'idtipoestacao': idtipoestacao,
      'tipoestacao': tipoestacao,
      'status': status,
    };
  }
}

class SnapshotCadastroCemadenR2 {
  final int versaoSchema;
  final String dataUtc;
  final String coletadoEm;
  final int totalEstacoes;
  final List<EstacaoCadastroCemadenR2> estacoes;

  const SnapshotCadastroCemadenR2({
    required this.versaoSchema,
    required this.dataUtc,
    required this.coletadoEm,
    required this.totalEstacoes,
    required this.estacoes,
  });

  factory SnapshotCadastroCemadenR2.fromJson(Map<String, dynamic> json) {
    return SnapshotCadastroCemadenR2(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      coletadoEm: json['coletado_em'] as String,
      totalEstacoes: json['total_estacoes'] as int,
      estacoes: (json['estacoes'] as List<dynamic>).map((e) => EstacaoCadastroCemadenR2.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'coletado_em': coletadoEm,
      'total_estacoes': totalEstacoes,
      'estacoes': estacoes.map((e) => e.toJson()).toList(),
    };
  }
}

class MicroArquivoPardigR2 {
  final int versaoSchema;
  final String dataUtc;
  final String quadroUtc;
  final String coletadoEm;
  final String escopo;
  final bool? migradoDeV1;
  final Map<String, double?> precipitacaoMmPorPonto;

  const MicroArquivoPardigR2({
    required this.versaoSchema,
    required this.dataUtc,
    required this.quadroUtc,
    required this.coletadoEm,
    required this.escopo,
    this.migradoDeV1,
    required this.precipitacaoMmPorPonto,
  });

  factory MicroArquivoPardigR2.fromJson(Map<String, dynamic> json) {
    return MicroArquivoPardigR2(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      quadroUtc: json['quadro_utc'] as String,
      coletadoEm: json['coletado_em'] as String,
      escopo: json['escopo'] as String,
      migradoDeV1: json['migrado_de_v1'] as bool?,
      precipitacaoMmPorPonto: (json['precipitacao_mm_por_ponto'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, (v as num?)?.toDouble())),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'quadro_utc': quadroUtc,
      'coletado_em': coletadoEm,
      'escopo': escopo,
      if (migradoDeV1 != null) 'migrado_de_v1': migradoDeV1,
      'precipitacao_mm_por_ponto': precipitacaoMmPorPonto,
    };
  }
}

class MicroArquivoAvisosInmetR2 {
  final int versaoSchema;
  final String dataUtc;
  final String coletadoEm;
  final String hashAvisos;
  final bool? migradoDeV1;
  final List<AlertaInmetHistoricoR2> alertas;

  const MicroArquivoAvisosInmetR2({
    required this.versaoSchema,
    required this.dataUtc,
    required this.coletadoEm,
    required this.hashAvisos,
    this.migradoDeV1,
    required this.alertas,
  });

  factory MicroArquivoAvisosInmetR2.fromJson(Map<String, dynamic> json) {
    return MicroArquivoAvisosInmetR2(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      coletadoEm: json['coletado_em'] as String,
      hashAvisos: json['hash_avisos'] as String,
      migradoDeV1: json['migrado_de_v1'] as bool?,
      alertas: (json['alertas'] as List<dynamic>).map((e) => AlertaInmetHistoricoR2.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'coletado_em': coletadoEm,
      'hash_avisos': hashAvisos,
      if (migradoDeV1 != null) 'migrado_de_v1': migradoDeV1,
      'alertas': alertas.map((e) => e.toJson()).toList(),
    };
  }
}

class PontoCatalogoDiaR2 {
  final String id;
  final String tipo;
  final String? rotulo;
  final String? uf;
  final double latitude;
  final double longitude;
  final double? altitudeM;
  final int? estacaoCemadenId;
  final String? estacaoInmetCodigo;
  final Map<String, String> celulasPorFonte;
  final Map<String, String>? escopoPorFonte;

  const PontoCatalogoDiaR2({
    required this.id,
    required this.tipo,
    this.rotulo,
    this.uf,
    required this.latitude,
    required this.longitude,
    this.altitudeM,
    this.estacaoCemadenId,
    this.estacaoInmetCodigo,
    required this.celulasPorFonte,
    this.escopoPorFonte,
  });

  factory PontoCatalogoDiaR2.fromJson(Map<String, dynamic> json) {
    return PontoCatalogoDiaR2(
      id: json['id'] as String,
      tipo: json['tipo'] as String,
      rotulo: json['rotulo'] as String?,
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
      'tipo': tipo,
      if (rotulo != null) 'rotulo': rotulo,
      if (uf != null) 'uf': uf,
      'latitude': latitude,
      'longitude': longitude,
      'altitude_m': altitudeM,
      if (estacaoCemadenId != null) 'estacao_cemaden_id': estacaoCemadenId,
      if (estacaoInmetCodigo != null) 'estacao_inmet_codigo': estacaoInmetCodigo,
      'celulas_por_fonte': celulasPorFonte,
      if (escopoPorFonte != null) 'escopo_por_fonte': escopoPorFonte,
    };
  }
}

class CatalogoPontosDiaR2 {
  final int versaoSchema;
  final String dataUtc;
  final String geradoEm;
  final String escopo;
  final bool? migradoDeV1;
  final List<PontoCatalogoDiaR2> pontos;

  const CatalogoPontosDiaR2({
    required this.versaoSchema,
    required this.dataUtc,
    required this.geradoEm,
    required this.escopo,
    this.migradoDeV1,
    required this.pontos,
  });

  factory CatalogoPontosDiaR2.fromJson(Map<String, dynamic> json) {
    return CatalogoPontosDiaR2(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      geradoEm: json['gerado_em'] as String,
      escopo: json['escopo'] as String,
      migradoDeV1: json['migrado_de_v1'] as bool?,
      pontos: (json['pontos'] as List<dynamic>).map((e) => PontoCatalogoDiaR2.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'gerado_em': geradoEm,
      'escopo': escopo,
      if (migradoDeV1 != null) 'migrado_de_v1': migradoDeV1,
      'pontos': pontos.map((e) => e.toJson()).toList(),
    };
  }
}

class EntradaTarArquivoFrio {
  final String caminho;
  final int offsetDados;
  final int tamanhoBytes;

  const EntradaTarArquivoFrio({
    required this.caminho,
    required this.offsetDados,
    required this.tamanhoBytes,
  });

  factory EntradaTarArquivoFrio.fromJson(Map<String, dynamic> json) {
    return EntradaTarArquivoFrio(
      caminho: json['caminho'] as String,
      offsetDados: json['offset_dados'] as int,
      tamanhoBytes: json['tamanho_bytes'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'caminho': caminho,
      'offset_dados': offsetDados,
      'tamanho_bytes': tamanhoBytes,
    };
  }
}

class PacoteTarArquivoFrio {
  final String driveFileId;
  final String nomeArquivo;
  final int tamanhoBytes;
  final String sha256;
  final List<EntradaTarArquivoFrio> entradas;

  const PacoteTarArquivoFrio({
    required this.driveFileId,
    required this.nomeArquivo,
    required this.tamanhoBytes,
    required this.sha256,
    required this.entradas,
  });

  factory PacoteTarArquivoFrio.fromJson(Map<String, dynamic> json) {
    return PacoteTarArquivoFrio(
      driveFileId: json['drive_file_id'] as String,
      nomeArquivo: json['nome_arquivo'] as String,
      tamanhoBytes: json['tamanho_bytes'] as int,
      sha256: json['sha256'] as String,
      entradas: (json['entradas'] as List<dynamic>).map((e) => EntradaTarArquivoFrio.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'drive_file_id': driveFileId,
      'nome_arquivo': nomeArquivo,
      'tamanho_bytes': tamanhoBytes,
      'sha256': sha256,
      'entradas': entradas.map((e) => e.toJson()).toList(),
    };
  }
}

class IndiceTarArquivoFrio {
  final int versaoSchema;
  final String dataUtc;
  final String geradoEm;
  final Map<String, PacoteTarArquivoFrio> pacotes;

  const IndiceTarArquivoFrio({
    required this.versaoSchema,
    required this.dataUtc,
    required this.geradoEm,
    required this.pacotes,
  });

  factory IndiceTarArquivoFrio.fromJson(Map<String, dynamic> json) {
    return IndiceTarArquivoFrio(
      versaoSchema: json['versao_schema'] as int,
      dataUtc: json['data_utc'] as String,
      geradoEm: json['gerado_em'] as String,
      pacotes: (json['pacotes'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, PacoteTarArquivoFrio.fromJson(v as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'data_utc': dataUtc,
      'gerado_em': geradoEm,
      'pacotes': pacotes.map((k, v) => MapEntry(k, v.toJson())),
    };
  }
}

class EstadoSincronizacaoInmetAnoR2 {
  final int ano;
  final String? lastModified;
  final int? contentLength;
  final String? etag;
  final String? sha256;
  final String? driveFileId;
  final String? nomeArquivo;
  final String? sincronizadoEm;

  const EstadoSincronizacaoInmetAnoR2({
    required this.ano,
    this.lastModified,
    this.contentLength,
    this.etag,
    this.sha256,
    this.driveFileId,
    this.nomeArquivo,
    this.sincronizadoEm,
  });

  factory EstadoSincronizacaoInmetAnoR2.fromJson(Map<String, dynamic> json) {
    return EstadoSincronizacaoInmetAnoR2(
      ano: json['ano'] as int,
      lastModified: json['last_modified'] as String?,
      contentLength: json['content_length'] as int?,
      etag: json['etag'] as String?,
      sha256: json['sha256'] as String?,
      driveFileId: json['drive_file_id'] as String?,
      nomeArquivo: json['nome_arquivo'] as String?,
      sincronizadoEm: json['sincronizado_em'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'ano': ano,
      'last_modified': lastModified,
      'content_length': contentLength,
      'etag': etag,
      'sha256': sha256,
      'drive_file_id': driveFileId,
      'nome_arquivo': nomeArquivo,
      'sincronizado_em': sincronizadoEm,
    };
  }
}

class EstadoArquivamentoFrioR2 {
  final int versaoSchema;
  final String atualizadoEm;
  final String? ultimaDataArquivadaDriveUtc;
  final List<String>? datasArquivadasDrive;
  final Map<String, EstadoSincronizacaoInmetAnoR2> inmetPorAno;

  const EstadoArquivamentoFrioR2({
    required this.versaoSchema,
    required this.atualizadoEm,
    this.ultimaDataArquivadaDriveUtc,
    this.datasArquivadasDrive,
    required this.inmetPorAno,
  });

  factory EstadoArquivamentoFrioR2.fromJson(Map<String, dynamic> json) {
    return EstadoArquivamentoFrioR2(
      versaoSchema: json['versao_schema'] as int,
      atualizadoEm: json['atualizado_em'] as String,
      ultimaDataArquivadaDriveUtc: json['ultima_data_arquivada_drive_utc'] as String?,
      datasArquivadasDrive: json['datas_arquivadas_drive'] != null ? (json['datas_arquivadas_drive'] as List<dynamic>).map((e) => e as String).toList() : null,
      inmetPorAno: (json['inmet_por_ano'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, EstadoSincronizacaoInmetAnoR2.fromJson(v as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'atualizado_em': atualizadoEm,
      'ultima_data_arquivada_drive_utc': ultimaDataArquivadaDriveUtc,
      if (datasArquivadasDrive != null) 'datas_arquivadas_drive': datasArquivadasDrive,
      'inmet_por_ano': inmetPorAno.map((k, v) => MapEntry(k, v.toJson())),
    };
  }
}

class MetadadoShardConsensoJson {
  final String url;

  const MetadadoShardConsensoJson({
    required this.url,
  });

  factory MetadadoShardConsensoJson.fromJson(Map<String, dynamic> json) {
    return MetadadoShardConsensoJson(
      url: json['url'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'url': url,
    };
  }
}

class ResumoDiaConsensoMapaJson {
  final double? pChuva2mm;
  final double? chuvaMm;
  final double? pRaio25km;
  final double? tMinC;
  final double? tMaxC;

  const ResumoDiaConsensoMapaJson({
    this.pChuva2mm,
    this.chuvaMm,
    this.pRaio25km,
    this.tMinC,
    this.tMaxC,
  });

  factory ResumoDiaConsensoMapaJson.fromJson(Map<String, dynamic> json) {
    return ResumoDiaConsensoMapaJson(
      pChuva2mm: (json['p_chuva_2mm'] as num?)?.toDouble(),
      chuvaMm: (json['chuva_mm'] as num?)?.toDouble(),
      pRaio25km: (json['p_raio_25km'] as num?)?.toDouble(),
      tMinC: (json['t_min_c'] as num?)?.toDouble(),
      tMaxC: (json['t_max_c'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'p_chuva_2mm': pChuva2mm,
      'chuva_mm': chuvaMm,
      'p_raio_25km': pRaio25km,
      't_min_c': tMinC,
      't_max_c': tMaxC,
    };
  }
}

class ResumoConsensoPicoMapaJson {
  final int shardId;
  final double? chuvaPassada24hMm;
  final double? chuvaPassada72hMm;
  final List<ResumoDiaConsensoMapaJson> dias;

  const ResumoConsensoPicoMapaJson({
    required this.shardId,
    this.chuvaPassada24hMm,
    this.chuvaPassada72hMm,
    required this.dias,
  });

  factory ResumoConsensoPicoMapaJson.fromJson(Map<String, dynamic> json) {
    return ResumoConsensoPicoMapaJson(
      shardId: json['shard_id'] as int,
      chuvaPassada24hMm: (json['chuva_passada_24h_mm'] as num?)?.toDouble(),
      chuvaPassada72hMm: (json['chuva_passada_72h_mm'] as num?)?.toDouble(),
      dias: (json['dias'] as List<dynamic>).map((e) => ResumoDiaConsensoMapaJson.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'shard_id': shardId,
      'chuva_passada_24h_mm': chuvaPassada24hMm,
      'chuva_passada_72h_mm': chuvaPassada72hMm,
      'dias': dias.map((e) => e.toJson()).toList(),
    };
  }
}

class IndiceConsensoClimaJson {
  final int versaoSchema;
  final String geradoEm;
  final String dataInicialLocal;
  final bool incluiWeathernext3;
  final bool degradado;
  final String licencaUrl;
  final Map<String, MetadadoShardConsensoJson> shards;
  final Map<String, ResumoConsensoPicoMapaJson> picos;

  const IndiceConsensoClimaJson({
    required this.versaoSchema,
    required this.geradoEm,
    required this.dataInicialLocal,
    required this.incluiWeathernext3,
    required this.degradado,
    required this.licencaUrl,
    required this.shards,
    required this.picos,
  });

  factory IndiceConsensoClimaJson.fromJson(Map<String, dynamic> json) {
    return IndiceConsensoClimaJson(
      versaoSchema: json['versao_schema'] as int,
      geradoEm: json['gerado_em'] as String,
      dataInicialLocal: json['data_inicial_local'] as String,
      incluiWeathernext3: json['inclui_weathernext_3'] as bool,
      degradado: json['degradado'] as bool,
      licencaUrl: json['licenca_url'] as String,
      shards: (json['shards'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, MetadadoShardConsensoJson.fromJson(v as Map<String, dynamic>))),
      picos: (json['picos'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, ResumoConsensoPicoMapaJson.fromJson(v as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'gerado_em': geradoEm,
      'data_inicial_local': dataInicialLocal,
      'inclui_weathernext_3': incluiWeathernext3,
      'degradado': degradado,
      'licenca_url': licencaUrl,
      'shards': shards.map((k, v) => MapEntry(k, v.toJson())),
      'picos': picos.map((k, v) => MapEntry(k, v.toJson())),
    };
  }
}

class BlocoChuvaObservada6hJson {
  final int inicioUtcS;
  final double? mm;
  final double? prob0p2mm;
  final double? prob2mm;
  final double? prob10mm;
  final String proveniencia;

  const BlocoChuvaObservada6hJson({
    required this.inicioUtcS,
    this.mm,
    this.prob0p2mm,
    this.prob2mm,
    this.prob10mm,
    required this.proveniencia,
  });

  factory BlocoChuvaObservada6hJson.fromJson(Map<String, dynamic> json) {
    return BlocoChuvaObservada6hJson(
      inicioUtcS: json['inicio_utc_s'] as int,
      mm: (json['mm'] as num?)?.toDouble(),
      prob0p2mm: (json['prob_0p2mm'] as num?)?.toDouble(),
      prob2mm: (json['prob_2mm'] as num?)?.toDouble(),
      prob10mm: (json['prob_10mm'] as num?)?.toDouble(),
      proveniencia: json['proveniencia'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'inicio_utc_s': inicioUtcS,
      'mm': mm,
      'prob_0p2mm': prob0p2mm,
      'prob_2mm': prob2mm,
      'prob_10mm': prob10mm,
      'proveniencia': proveniencia,
    };
  }
}

class BlocoChuvaConsenso6hJson {
  final int inicioUtcS;
  final double? mmEsperado;
  final double? mmP90;
  final double? prob0p2mm;
  final double? prob2mm;
  final double? prob10mm;

  const BlocoChuvaConsenso6hJson({
    required this.inicioUtcS,
    this.mmEsperado,
    this.mmP90,
    this.prob0p2mm,
    this.prob2mm,
    this.prob10mm,
  });

  factory BlocoChuvaConsenso6hJson.fromJson(Map<String, dynamic> json) {
    return BlocoChuvaConsenso6hJson(
      inicioUtcS: json['inicio_utc_s'] as int,
      mmEsperado: (json['mm_esperado'] as num?)?.toDouble(),
      mmP90: (json['mm_p90'] as num?)?.toDouble(),
      prob0p2mm: (json['prob_0p2mm'] as num?)?.toDouble(),
      prob2mm: (json['prob_2mm'] as num?)?.toDouble(),
      prob10mm: (json['prob_10mm'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'inicio_utc_s': inicioUtcS,
      'mm_esperado': mmEsperado,
      'mm_p90': mmP90,
      'prob_0p2mm': prob0p2mm,
      'prob_2mm': prob2mm,
      'prob_10mm': prob10mm,
    };
  }
}

class DiaChuvaConsenso24hJson {
  final String dataLocal;
  final double? mmEsperado;
  final double? mmP90;
  final double? prob0p2mm;
  final double? prob2mm;
  final double? prob10mm;

  const DiaChuvaConsenso24hJson({
    required this.dataLocal,
    this.mmEsperado,
    this.mmP90,
    this.prob0p2mm,
    this.prob2mm,
    this.prob10mm,
  });

  factory DiaChuvaConsenso24hJson.fromJson(Map<String, dynamic> json) {
    return DiaChuvaConsenso24hJson(
      dataLocal: json['data_local'] as String,
      mmEsperado: (json['mm_esperado'] as num?)?.toDouble(),
      mmP90: (json['mm_p90'] as num?)?.toDouble(),
      prob0p2mm: (json['prob_0p2mm'] as num?)?.toDouble(),
      prob2mm: (json['prob_2mm'] as num?)?.toDouble(),
      prob10mm: (json['prob_10mm'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'data_local': dataLocal,
      'mm_esperado': mmEsperado,
      'mm_p90': mmP90,
      'prob_0p2mm': prob0p2mm,
      'prob_2mm': prob2mm,
      'prob_10mm': prob10mm,
    };
  }
}

class SerieAtmosferaSecagemJson {
  final List<int> timestampUtcS;
  final List<double?> tempC;
  final List<double?> pontoOrvalhoC;
  final List<double?> umidadePct;
  final List<double?> vpdKpa;
  final List<double?> ventoKmh;
  final List<double?> direcaoVentoGraus;
  final List<double?> radiacaoSolarWm2;
  final List<double?> transmissividadeSolar;
  final List<double?> evaporacaoPotencialMmH;

  const SerieAtmosferaSecagemJson({
    required this.timestampUtcS,
    required this.tempC,
    required this.pontoOrvalhoC,
    required this.umidadePct,
    required this.vpdKpa,
    required this.ventoKmh,
    required this.direcaoVentoGraus,
    required this.radiacaoSolarWm2,
    required this.transmissividadeSolar,
    required this.evaporacaoPotencialMmH,
  });

  factory SerieAtmosferaSecagemJson.fromJson(Map<String, dynamic> json) {
    return SerieAtmosferaSecagemJson(
      timestampUtcS: (json['timestamp_utc_s'] as List<dynamic>).map((e) => e as int).toList(),
      tempC: (json['temp_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      pontoOrvalhoC: (json['ponto_orvalho_c'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      umidadePct: (json['umidade_pct'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      vpdKpa: (json['vpd_kpa'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ventoKmh: (json['vento_kmh'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      direcaoVentoGraus: (json['direcao_vento_graus'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      radiacaoSolarWm2: (json['radiacao_solar_wm2'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      transmissividadeSolar: (json['transmissividade_solar'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      evaporacaoPotencialMmH: (json['evaporacao_potencial_mm_h'] as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'timestamp_utc_s': timestampUtcS,
      'temp_c': tempC,
      'ponto_orvalho_c': pontoOrvalhoC,
      'umidade_pct': umidadePct,
      'vpd_kpa': vpdKpa,
      'vento_kmh': ventoKmh,
      'direcao_vento_graus': direcaoVentoGraus,
      'radiacao_solar_wm2': radiacaoSolarWm2,
      'transmissividade_solar': transmissividadeSolar,
      'evaporacao_potencial_mm_h': evaporacaoPotencialMmH,
    };
  }
}

class BlocoRaiosConsenso6hJson {
  final int inicioUtcS;
  final double? probRaio25kmN2;
  final double? probRaio15kmN2;
  final double? probTempestade25kmN10;

  const BlocoRaiosConsenso6hJson({
    required this.inicioUtcS,
    this.probRaio25kmN2,
    this.probRaio15kmN2,
    this.probTempestade25kmN10,
  });

  factory BlocoRaiosConsenso6hJson.fromJson(Map<String, dynamic> json) {
    return BlocoRaiosConsenso6hJson(
      inicioUtcS: json['inicio_utc_s'] as int,
      probRaio25kmN2: (json['prob_raio_25km_n2'] as num?)?.toDouble(),
      probRaio15kmN2: (json['prob_raio_15km_n2'] as num?)?.toDouble(),
      probTempestade25kmN10: (json['prob_tempestade_25km_n10'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'inicio_utc_s': inicioUtcS,
      'prob_raio_25km_n2': probRaio25kmN2,
      'prob_raio_15km_n2': probRaio15kmN2,
      'prob_tempestade_25km_n10': probTempestade25kmN10,
    };
  }
}

class ResumoRaiosDiurnoJson {
  final String dataLocal;
  final double? probRaio25kmN2;
  final double? probRaio15kmN2;
  final double? probTempestade25kmN10;

  const ResumoRaiosDiurnoJson({
    required this.dataLocal,
    this.probRaio25kmN2,
    this.probRaio15kmN2,
    this.probTempestade25kmN10,
  });

  factory ResumoRaiosDiurnoJson.fromJson(Map<String, dynamic> json) {
    return ResumoRaiosDiurnoJson(
      dataLocal: json['data_local'] as String,
      probRaio25kmN2: (json['prob_raio_25km_n2'] as num?)?.toDouble(),
      probRaio15kmN2: (json['prob_raio_15km_n2'] as num?)?.toDouble(),
      probTempestade25kmN10: (json['prob_tempestade_25km_n10'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'data_local': dataLocal,
      'prob_raio_25km_n2': probRaio25kmN2,
      'prob_raio_15km_n2': probRaio15kmN2,
      'prob_tempestade_25km_n10': probTempestade25kmN10,
    };
  }
}

class ConsensoClimaPicoJson {
  final String geradoEm;
  final bool degradado;
  final double? chuvaPassada24hMm;
  final double? chuvaPassada48hMm;
  final double? chuvaPassada72hMm;
  final double? chuvaPassada120hMm;
  final List<BlocoChuvaObservada6hJson> chuvaPassada6h;
  final SerieAtmosferaSecagemJson atmosferaPassada3h;
  final List<BlocoChuvaConsenso6hJson> chuvaFutura6h;
  final List<DiaChuvaConsenso24hJson> chuvaFutura24h;
  final SerieAtmosferaSecagemJson atmosferaFutura;
  final List<BlocoRaiosConsenso6hJson> raiosFuturos6h;
  final List<ResumoRaiosDiurnoJson> raiosDiurnos;

  const ConsensoClimaPicoJson({
    required this.geradoEm,
    required this.degradado,
    this.chuvaPassada24hMm,
    this.chuvaPassada48hMm,
    this.chuvaPassada72hMm,
    this.chuvaPassada120hMm,
    required this.chuvaPassada6h,
    required this.atmosferaPassada3h,
    required this.chuvaFutura6h,
    required this.chuvaFutura24h,
    required this.atmosferaFutura,
    required this.raiosFuturos6h,
    required this.raiosDiurnos,
  });

  factory ConsensoClimaPicoJson.fromJson(Map<String, dynamic> json) {
    return ConsensoClimaPicoJson(
      geradoEm: json['gerado_em'] as String,
      degradado: json['degradado'] as bool,
      chuvaPassada24hMm: (json['chuva_passada_24h_mm'] as num?)?.toDouble(),
      chuvaPassada48hMm: (json['chuva_passada_48h_mm'] as num?)?.toDouble(),
      chuvaPassada72hMm: (json['chuva_passada_72h_mm'] as num?)?.toDouble(),
      chuvaPassada120hMm: (json['chuva_passada_120h_mm'] as num?)?.toDouble(),
      chuvaPassada6h: (json['chuva_passada_6h'] as List<dynamic>).map((e) => BlocoChuvaObservada6hJson.fromJson(e as Map<String, dynamic>)).toList(),
      atmosferaPassada3h: SerieAtmosferaSecagemJson.fromJson(json['atmosfera_passada_3h'] as Map<String, dynamic>),
      chuvaFutura6h: (json['chuva_futura_6h'] as List<dynamic>).map((e) => BlocoChuvaConsenso6hJson.fromJson(e as Map<String, dynamic>)).toList(),
      chuvaFutura24h: (json['chuva_futura_24h'] as List<dynamic>).map((e) => DiaChuvaConsenso24hJson.fromJson(e as Map<String, dynamic>)).toList(),
      atmosferaFutura: SerieAtmosferaSecagemJson.fromJson(json['atmosfera_futura'] as Map<String, dynamic>),
      raiosFuturos6h: (json['raios_futuros_6h'] as List<dynamic>).map((e) => BlocoRaiosConsenso6hJson.fromJson(e as Map<String, dynamic>)).toList(),
      raiosDiurnos: (json['raios_diurnos'] as List<dynamic>).map((e) => ResumoRaiosDiurnoJson.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'gerado_em': geradoEm,
      'degradado': degradado,
      'chuva_passada_24h_mm': chuvaPassada24hMm,
      'chuva_passada_48h_mm': chuvaPassada48hMm,
      'chuva_passada_72h_mm': chuvaPassada72hMm,
      'chuva_passada_120h_mm': chuvaPassada120hMm,
      'chuva_passada_6h': chuvaPassada6h.map((e) => e.toJson()).toList(),
      'atmosfera_passada_3h': atmosferaPassada3h.toJson(),
      'chuva_futura_6h': chuvaFutura6h.map((e) => e.toJson()).toList(),
      'chuva_futura_24h': chuvaFutura24h.map((e) => e.toJson()).toList(),
      'atmosfera_futura': atmosferaFutura.toJson(),
      'raios_futuros_6h': raiosFuturos6h.map((e) => e.toJson()).toList(),
      'raios_diurnos': raiosDiurnos.map((e) => e.toJson()).toList(),
    };
  }
}

class ShardConsensoClimaJson {
  final int versaoSchema;
  final int shardId;
  final String geradoEm;
  final bool incluiWeathernext3;
  final String versaoModelos;
  final Map<String, ConsensoClimaPicoJson> picos;

  const ShardConsensoClimaJson({
    required this.versaoSchema,
    required this.shardId,
    required this.geradoEm,
    required this.incluiWeathernext3,
    required this.versaoModelos,
    required this.picos,
  });

  factory ShardConsensoClimaJson.fromJson(Map<String, dynamic> json) {
    return ShardConsensoClimaJson(
      versaoSchema: json['versao_schema'] as int,
      shardId: json['shard_id'] as int,
      geradoEm: json['gerado_em'] as String,
      incluiWeathernext3: json['inclui_weathernext_3'] as bool,
      versaoModelos: json['versao_modelos'] as String,
      picos: (json['picos'] as Map<dynamic, dynamic>).map((k, v) => MapEntry(k as String, ConsensoClimaPicoJson.fromJson(v as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'versao_schema': versaoSchema,
      'shard_id': shardId,
      'gerado_em': geradoEm,
      'inclui_weathernext_3': incluiWeathernext3,
      'versao_modelos': versaoModelos,
      'picos': picos.map((k, v) => MapEntry(k, v.toJson())),
    };
  }
}
