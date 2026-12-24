// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoClimaDinamico = 'https://dinamico.arestaclimb.com';
const String rotaObterLicencaDinamico = '/LICENCA.txt';
const String rotaObterIndiceDinamico = '/v1/indice.binarypb';
const String rotaObterPrevisaoPico = '/v1/picos/{pico_id}/previsao.binarypb';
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
