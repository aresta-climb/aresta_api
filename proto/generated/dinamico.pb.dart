// This is a generated file - do not edit.
//
// Generated from dinamico.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'dinamico.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'dinamico.pbenum.dart';

/// Origem da medição de deslocamento de uma célula de chuva (PEA-0015 / PEA-0017).
class FonteDeslocamentoChuva extends $pb.GeneratedMessage {
  factory FonteDeslocamentoChuva() => FonteDeslocamentoChuva._();

  FonteDeslocamentoChuva._();

  factory FonteDeslocamentoChuva.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FonteDeslocamentoChuva()..mergeFromBuffer(data, registry);
  factory FonteDeslocamentoChuva.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FonteDeslocamentoChuva()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FonteDeslocamentoChuva',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: FonteDeslocamentoChuva.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FonteDeslocamentoChuva clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FonteDeslocamentoChuva copyWith(
          void Function(FonteDeslocamentoChuva) updates) =>
      super.copyWith((message) => updates(message as FonteDeslocamentoChuva))
          as FonteDeslocamentoChuva;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FonteDeslocamentoChuva() / FonteDeslocamentoChuva.new instead')
  static FonteDeslocamentoChuva create() => FonteDeslocamentoChuva._();
  static $pb.GeneratedMessage $_createMessage() => FonteDeslocamentoChuva._();
  @$core.override
  FonteDeslocamentoChuva createEmptyInstance() => FonteDeslocamentoChuva._();
  @$core.pragma('dart2js:noInline')
  static FonteDeslocamentoChuva getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FonteDeslocamentoChuva>(
          FonteDeslocamentoChuva.$_createMessage);
  static FonteDeslocamentoChuva? _defaultInstance;
}

/// Situação da medição pluviométrica das últimas 24 h em um pico.
class StatusMedicaoChuvaDinamico extends $pb.GeneratedMessage {
  factory StatusMedicaoChuvaDinamico() => StatusMedicaoChuvaDinamico._();

  StatusMedicaoChuvaDinamico._();

  factory StatusMedicaoChuvaDinamico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusMedicaoChuvaDinamico()..mergeFromBuffer(data, registry);
  factory StatusMedicaoChuvaDinamico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusMedicaoChuvaDinamico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusMedicaoChuvaDinamico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: StatusMedicaoChuvaDinamico.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusMedicaoChuvaDinamico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusMedicaoChuvaDinamico copyWith(
          void Function(StatusMedicaoChuvaDinamico) updates) =>
      super.copyWith(
              (message) => updates(message as StatusMedicaoChuvaDinamico))
          as StatusMedicaoChuvaDinamico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusMedicaoChuvaDinamico() / StatusMedicaoChuvaDinamico.new instead')
  static StatusMedicaoChuvaDinamico create() => StatusMedicaoChuvaDinamico._();
  static $pb.GeneratedMessage $_createMessage() =>
      StatusMedicaoChuvaDinamico._();
  @$core.override
  StatusMedicaoChuvaDinamico createEmptyInstance() =>
      StatusMedicaoChuvaDinamico._();
  @$core.pragma('dart2js:noInline')
  static StatusMedicaoChuvaDinamico getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusMedicaoChuvaDinamico>(
          StatusMedicaoChuvaDinamico.$_createMessage);
  static StatusMedicaoChuvaDinamico? _defaultInstance;
}

/// Situação operacional de uma fonte externa monitorada pelo orquestrador climático.
class StatusSaudeFonteDinamica extends $pb.GeneratedMessage {
  factory StatusSaudeFonteDinamica() => StatusSaudeFonteDinamica._();

  StatusSaudeFonteDinamica._();

  factory StatusSaudeFonteDinamica.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusSaudeFonteDinamica()..mergeFromBuffer(data, registry);
  factory StatusSaudeFonteDinamica.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusSaudeFonteDinamica()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusSaudeFonteDinamica',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: StatusSaudeFonteDinamica.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusSaudeFonteDinamica clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusSaudeFonteDinamica copyWith(
          void Function(StatusSaudeFonteDinamica) updates) =>
      super.copyWith((message) => updates(message as StatusSaudeFonteDinamica))
          as StatusSaudeFonteDinamica;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusSaudeFonteDinamica() / StatusSaudeFonteDinamica.new instead')
  static StatusSaudeFonteDinamica create() => StatusSaudeFonteDinamica._();
  static $pb.GeneratedMessage $_createMessage() => StatusSaudeFonteDinamica._();
  @$core.override
  StatusSaudeFonteDinamica createEmptyInstance() =>
      StatusSaudeFonteDinamica._();
  @$core.pragma('dart2js:noInline')
  static StatusSaudeFonteDinamica getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusSaudeFonteDinamica>(
          StatusSaudeFonteDinamica.$_createMessage);
  static StatusSaudeFonteDinamica? _defaultInstance;
}

/// Severidade máxima dos avisos meteorológicos oficiais emitidos pelo INMET.
class NivelAlertaInmet extends $pb.GeneratedMessage {
  factory NivelAlertaInmet() => NivelAlertaInmet._();

  NivelAlertaInmet._();

  factory NivelAlertaInmet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NivelAlertaInmet()..mergeFromBuffer(data, registry);
  factory NivelAlertaInmet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NivelAlertaInmet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NivelAlertaInmet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: NivelAlertaInmet.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NivelAlertaInmet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NivelAlertaInmet copyWith(void Function(NivelAlertaInmet) updates) =>
      super.copyWith((message) => updates(message as NivelAlertaInmet))
          as NivelAlertaInmet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NivelAlertaInmet() / NivelAlertaInmet.new instead')
  static NivelAlertaInmet create() => NivelAlertaInmet._();
  static $pb.GeneratedMessage $_createMessage() => NivelAlertaInmet._();
  @$core.override
  NivelAlertaInmet createEmptyInstance() => NivelAlertaInmet._();
  @$core.pragma('dart2js:noInline')
  static NivelAlertaInmet getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NivelAlertaInmet>(
          NivelAlertaInmet.$_createMessage);
  static NivelAlertaInmet? _defaultInstance;
}

/// Anel geográfico compacto com pares empacotados `[lon0, lat0, lon1, lat1, ...]` em graus WGS84.
class AnelGeoDinamico extends $pb.GeneratedMessage {
  factory AnelGeoDinamico({
    $core.Iterable<$core.double>? lonLatGraus,
  }) {
    final result = AnelGeoDinamico._();
    if (lonLatGraus != null) result.lonLatGraus.addAll(lonLatGraus);
    return result;
  }

  AnelGeoDinamico._();

  factory AnelGeoDinamico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnelGeoDinamico()..mergeFromBuffer(data, registry);
  factory AnelGeoDinamico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnelGeoDinamico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnelGeoDinamico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: AnelGeoDinamico.$_createMessage)
    ..p<$core.double>(
        1, _omitFieldNames ? '' : 'lonLatGraus', $pb.PbFieldType.KF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnelGeoDinamico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnelGeoDinamico copyWith(void Function(AnelGeoDinamico) updates) =>
      super.copyWith((message) => updates(message as AnelGeoDinamico))
          as AnelGeoDinamico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AnelGeoDinamico() / AnelGeoDinamico.new instead')
  static AnelGeoDinamico create() => AnelGeoDinamico._();
  static $pb.GeneratedMessage $_createMessage() => AnelGeoDinamico._();
  @$core.override
  AnelGeoDinamico createEmptyInstance() => AnelGeoDinamico._();
  @$core.pragma('dart2js:noInline')
  static AnelGeoDinamico getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnelGeoDinamico>(
          AnelGeoDinamico.$_createMessage);
  static AnelGeoDinamico? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.double> get lonLatGraus => $_getList(0);
}

/// Pegada histórica de uma célula de chuva horas atrás.
class RastroPassadoDinamico extends $pb.GeneratedMessage {
  factory RastroPassadoDinamico({
    $core.int? horasAtras,
    $core.Iterable<$core.double>? contornoLonLatGraus,
  }) {
    final result = RastroPassadoDinamico._();
    if (horasAtras != null) result.horasAtras = horasAtras;
    if (contornoLonLatGraus != null)
      result.contornoLonLatGraus.addAll(contornoLonLatGraus);
    return result;
  }

  RastroPassadoDinamico._();

  factory RastroPassadoDinamico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RastroPassadoDinamico()..mergeFromBuffer(data, registry);
  factory RastroPassadoDinamico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RastroPassadoDinamico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RastroPassadoDinamico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: RastroPassadoDinamico.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'horasAtras')
    ..p<$core.double>(
        2, _omitFieldNames ? '' : 'contornoLonLatGraus', $pb.PbFieldType.KF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RastroPassadoDinamico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RastroPassadoDinamico copyWith(
          void Function(RastroPassadoDinamico) updates) =>
      super.copyWith((message) => updates(message as RastroPassadoDinamico))
          as RastroPassadoDinamico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RastroPassadoDinamico() / RastroPassadoDinamico.new instead')
  static RastroPassadoDinamico create() => RastroPassadoDinamico._();
  static $pb.GeneratedMessage $_createMessage() => RastroPassadoDinamico._();
  @$core.override
  RastroPassadoDinamico createEmptyInstance() => RastroPassadoDinamico._();
  @$core.pragma('dart2js:noInline')
  static RastroPassadoDinamico getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RastroPassadoDinamico>(
          RastroPassadoDinamico.$_createMessage);
  static RastroPassadoDinamico? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get horasAtras => $_getIZ(0);
  @$pb.TagNumber(1)
  set horasAtras($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHorasAtras() => $_has(0);
  @$pb.TagNumber(1)
  void clearHorasAtras() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.double> get contornoLonLatGraus => $_getList(1);
}

/// Sistema de chuva ao vivo medido por radar Doppler e pluviômetros.
class BolhaChuvaDinamica extends $pb.GeneratedMessage {
  factory BolhaChuvaDinamica({
    $core.String? id,
    $core.double? lat,
    $core.double? lon,
    $core.double? intensidadeMmH,
    $core.double? deslocamentoRumoGraus,
    $core.double? deslocamentoKmh,
    FonteDeslocamentoChuva_Enum? fonteDeslocamento,
    $core.Iterable<$core.double>? contornoExternoLonLatGraus,
    $core.Iterable<AnelGeoDinamico>? nucleosIntensos,
    $core.Iterable<RastroPassadoDinamico>? rastrosPassados,
  }) {
    final result = BolhaChuvaDinamica._();
    if (id != null) result.id = id;
    if (lat != null) result.lat = lat;
    if (lon != null) result.lon = lon;
    if (intensidadeMmH != null) result.intensidadeMmH = intensidadeMmH;
    if (deslocamentoRumoGraus != null)
      result.deslocamentoRumoGraus = deslocamentoRumoGraus;
    if (deslocamentoKmh != null) result.deslocamentoKmh = deslocamentoKmh;
    if (fonteDeslocamento != null) result.fonteDeslocamento = fonteDeslocamento;
    if (contornoExternoLonLatGraus != null)
      result.contornoExternoLonLatGraus.addAll(contornoExternoLonLatGraus);
    if (nucleosIntensos != null) result.nucleosIntensos.addAll(nucleosIntensos);
    if (rastrosPassados != null) result.rastrosPassados.addAll(rastrosPassados);
    return result;
  }

  BolhaChuvaDinamica._();

  factory BolhaChuvaDinamica.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BolhaChuvaDinamica()..mergeFromBuffer(data, registry);
  factory BolhaChuvaDinamica.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BolhaChuvaDinamica()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BolhaChuvaDinamica',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BolhaChuvaDinamica.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aD(2, _omitFieldNames ? '' : 'lat', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'lon', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'intensidadeMmH',
        fieldType: $pb.PbFieldType.OF)
    ..aD(5, _omitFieldNames ? '' : 'deslocamentoRumoGraus',
        fieldType: $pb.PbFieldType.OF)
    ..aD(6, _omitFieldNames ? '' : 'deslocamentoKmh',
        fieldType: $pb.PbFieldType.OF)
    ..aE<FonteDeslocamentoChuva_Enum>(
        7, _omitFieldNames ? '' : 'fonteDeslocamento',
        enumValues: FonteDeslocamentoChuva_Enum.values)
    ..p<$core.double>(8, _omitFieldNames ? '' : 'contornoExternoLonLatGraus',
        $pb.PbFieldType.KF)
    ..pPM<AnelGeoDinamico>(9, _omitFieldNames ? '' : 'nucleosIntensos',
        subBuilder: AnelGeoDinamico.$_createMessage)
    ..pPM<RastroPassadoDinamico>(10, _omitFieldNames ? '' : 'rastrosPassados',
        subBuilder: RastroPassadoDinamico.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BolhaChuvaDinamica clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BolhaChuvaDinamica copyWith(void Function(BolhaChuvaDinamica) updates) =>
      super.copyWith((message) => updates(message as BolhaChuvaDinamica))
          as BolhaChuvaDinamica;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BolhaChuvaDinamica() / BolhaChuvaDinamica.new instead')
  static BolhaChuvaDinamica create() => BolhaChuvaDinamica._();
  static $pb.GeneratedMessage $_createMessage() => BolhaChuvaDinamica._();
  @$core.override
  BolhaChuvaDinamica createEmptyInstance() => BolhaChuvaDinamica._();
  @$core.pragma('dart2js:noInline')
  static BolhaChuvaDinamica getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BolhaChuvaDinamica>(
          BolhaChuvaDinamica.$_createMessage);
  static BolhaChuvaDinamica? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get lat => $_getN(1);
  @$pb.TagNumber(2)
  set lat($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLat() => $_has(1);
  @$pb.TagNumber(2)
  void clearLat() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get lon => $_getN(2);
  @$pb.TagNumber(3)
  set lon($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLon() => $_has(2);
  @$pb.TagNumber(3)
  void clearLon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get intensidadeMmH => $_getN(3);
  @$pb.TagNumber(4)
  set intensidadeMmH($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIntensidadeMmH() => $_has(3);
  @$pb.TagNumber(4)
  void clearIntensidadeMmH() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get deslocamentoRumoGraus => $_getN(4);
  @$pb.TagNumber(5)
  set deslocamentoRumoGraus($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDeslocamentoRumoGraus() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeslocamentoRumoGraus() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get deslocamentoKmh => $_getN(5);
  @$pb.TagNumber(6)
  set deslocamentoKmh($core.double value) => $_setFloat(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDeslocamentoKmh() => $_has(5);
  @$pb.TagNumber(6)
  void clearDeslocamentoKmh() => $_clearField(6);

  @$pb.TagNumber(7)
  FonteDeslocamentoChuva_Enum get fonteDeslocamento => $_getN(6);
  @$pb.TagNumber(7)
  set fonteDeslocamento(FonteDeslocamentoChuva_Enum value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasFonteDeslocamento() => $_has(6);
  @$pb.TagNumber(7)
  void clearFonteDeslocamento() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<$core.double> get contornoExternoLonLatGraus => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<AnelGeoDinamico> get nucleosIntensos => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<RastroPassadoDinamico> get rastrosPassados => $_getList(9);
}

/// Zona ativa de incêndio florestal detectada por satélite (NASA FIRMS / INPE).
class BolhaIncendioDinamica extends $pb.GeneratedMessage {
  factory BolhaIncendioDinamica({
    $core.String? id,
    $core.double? lat,
    $core.double? lon,
    $core.double? potenciaFrpMw,
    $core.int? totalFocos,
    $core.String? fonteSatelite,
    $core.Iterable<$core.double>? contornoExternoLonLatGraus,
    $core.Iterable<AnelGeoDinamico>? nucleosIntensos,
  }) {
    final result = BolhaIncendioDinamica._();
    if (id != null) result.id = id;
    if (lat != null) result.lat = lat;
    if (lon != null) result.lon = lon;
    if (potenciaFrpMw != null) result.potenciaFrpMw = potenciaFrpMw;
    if (totalFocos != null) result.totalFocos = totalFocos;
    if (fonteSatelite != null) result.fonteSatelite = fonteSatelite;
    if (contornoExternoLonLatGraus != null)
      result.contornoExternoLonLatGraus.addAll(contornoExternoLonLatGraus);
    if (nucleosIntensos != null) result.nucleosIntensos.addAll(nucleosIntensos);
    return result;
  }

  BolhaIncendioDinamica._();

  factory BolhaIncendioDinamica.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BolhaIncendioDinamica()..mergeFromBuffer(data, registry);
  factory BolhaIncendioDinamica.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BolhaIncendioDinamica()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BolhaIncendioDinamica',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BolhaIncendioDinamica.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aD(2, _omitFieldNames ? '' : 'lat', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'lon', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'potenciaFrpMw',
        fieldType: $pb.PbFieldType.OF)
    ..aI(5, _omitFieldNames ? '' : 'totalFocos')
    ..aOS(6, _omitFieldNames ? '' : 'fonteSatelite')
    ..p<$core.double>(7, _omitFieldNames ? '' : 'contornoExternoLonLatGraus',
        $pb.PbFieldType.KF)
    ..pPM<AnelGeoDinamico>(8, _omitFieldNames ? '' : 'nucleosIntensos',
        subBuilder: AnelGeoDinamico.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BolhaIncendioDinamica clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BolhaIncendioDinamica copyWith(
          void Function(BolhaIncendioDinamica) updates) =>
      super.copyWith((message) => updates(message as BolhaIncendioDinamica))
          as BolhaIncendioDinamica;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BolhaIncendioDinamica() / BolhaIncendioDinamica.new instead')
  static BolhaIncendioDinamica create() => BolhaIncendioDinamica._();
  static $pb.GeneratedMessage $_createMessage() => BolhaIncendioDinamica._();
  @$core.override
  BolhaIncendioDinamica createEmptyInstance() => BolhaIncendioDinamica._();
  @$core.pragma('dart2js:noInline')
  static BolhaIncendioDinamica getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BolhaIncendioDinamica>(
          BolhaIncendioDinamica.$_createMessage);
  static BolhaIncendioDinamica? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get lat => $_getN(1);
  @$pb.TagNumber(2)
  set lat($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLat() => $_has(1);
  @$pb.TagNumber(2)
  void clearLat() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get lon => $_getN(2);
  @$pb.TagNumber(3)
  set lon($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLon() => $_has(2);
  @$pb.TagNumber(3)
  void clearLon() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get potenciaFrpMw => $_getN(3);
  @$pb.TagNumber(4)
  set potenciaFrpMw($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPotenciaFrpMw() => $_has(3);
  @$pb.TagNumber(4)
  void clearPotenciaFrpMw() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get totalFocos => $_getIZ(4);
  @$pb.TagNumber(5)
  set totalFocos($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTotalFocos() => $_has(4);
  @$pb.TagNumber(5)
  void clearTotalFocos() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get fonteSatelite => $_getSZ(5);
  @$pb.TagNumber(6)
  set fonteSatelite($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFonteSatelite() => $_has(5);
  @$pb.TagNumber(6)
  void clearFonteSatelite() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.double> get contornoExternoLonLatGraus => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<AnelGeoDinamico> get nucleosIntensos => $_getList(7);
}

/// Acumulado de chuva observado nas últimas 24 h por pluviômetro CEMADEN associado a um pico.
/// `mm` só é significativo quando `status == MEDIDO` (onde `0.0` representa 0,0 mm medidos).
/// `distancia_km` usa NaN IEEE-754 quando não há estação associada.
class Chuva24hPicoDinamico extends $pb.GeneratedMessage {
  factory Chuva24hPicoDinamico({
    $core.String? picoId,
    StatusMedicaoChuvaDinamico_Enum? status,
    $core.double? mm,
    $core.String? estacaoNome,
    $core.double? distanciaKm,
    $core.String? leituraEm,
  }) {
    final result = Chuva24hPicoDinamico._();
    if (picoId != null) result.picoId = picoId;
    if (status != null) result.status = status;
    if (mm != null) result.mm = mm;
    if (estacaoNome != null) result.estacaoNome = estacaoNome;
    if (distanciaKm != null) result.distanciaKm = distanciaKm;
    if (leituraEm != null) result.leituraEm = leituraEm;
    return result;
  }

  Chuva24hPicoDinamico._();

  factory Chuva24hPicoDinamico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Chuva24hPicoDinamico()..mergeFromBuffer(data, registry);
  factory Chuva24hPicoDinamico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Chuva24hPicoDinamico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Chuva24hPicoDinamico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Chuva24hPicoDinamico.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'picoId')
    ..aE<StatusMedicaoChuvaDinamico_Enum>(2, _omitFieldNames ? '' : 'status',
        enumValues: StatusMedicaoChuvaDinamico_Enum.values)
    ..aD(3, _omitFieldNames ? '' : 'mm', fieldType: $pb.PbFieldType.OF)
    ..aOS(4, _omitFieldNames ? '' : 'estacaoNome')
    ..aD(5, _omitFieldNames ? '' : 'distanciaKm', fieldType: $pb.PbFieldType.OF)
    ..aOS(6, _omitFieldNames ? '' : 'leituraEm')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Chuva24hPicoDinamico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Chuva24hPicoDinamico copyWith(void Function(Chuva24hPicoDinamico) updates) =>
      super.copyWith((message) => updates(message as Chuva24hPicoDinamico))
          as Chuva24hPicoDinamico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use Chuva24hPicoDinamico() / Chuva24hPicoDinamico.new instead')
  static Chuva24hPicoDinamico create() => Chuva24hPicoDinamico._();
  static $pb.GeneratedMessage $_createMessage() => Chuva24hPicoDinamico._();
  @$core.override
  Chuva24hPicoDinamico createEmptyInstance() => Chuva24hPicoDinamico._();
  @$core.pragma('dart2js:noInline')
  static Chuva24hPicoDinamico getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Chuva24hPicoDinamico>(
          Chuva24hPicoDinamico.$_createMessage);
  static Chuva24hPicoDinamico? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get picoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set picoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPicoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPicoId() => $_clearField(1);

  @$pb.TagNumber(2)
  StatusMedicaoChuvaDinamico_Enum get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(StatusMedicaoChuvaDinamico_Enum value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get mm => $_getN(2);
  @$pb.TagNumber(3)
  set mm($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMm() => $_has(2);
  @$pb.TagNumber(3)
  void clearMm() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get estacaoNome => $_getSZ(3);
  @$pb.TagNumber(4)
  set estacaoNome($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEstacaoNome() => $_has(3);
  @$pb.TagNumber(4)
  void clearEstacaoNome() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get distanciaKm => $_getN(4);
  @$pb.TagNumber(5)
  set distanciaKm($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDistanciaKm() => $_has(4);
  @$pb.TagNumber(5)
  void clearDistanciaKm() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get leituraEm => $_getSZ(5);
  @$pb.TagNumber(6)
  set leituraEm($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLeituraEm() => $_has(5);
  @$pb.TagNumber(6)
  void clearLeituraEm() => $_clearField(6);
}

/// Diagnóstico de saúde e frescor de uma fonte externa no orquestrador climático.
class SaudeFonteDinamica extends $pb.GeneratedMessage {
  factory SaudeFonteDinamica({
    $core.String? fonteId,
    StatusSaudeFonteDinamica_Enum? status,
    $core.String? verificadoEm,
    $core.String? ultimaColetaValidaEm,
    $core.String? detalhe,
  }) {
    final result = SaudeFonteDinamica._();
    if (fonteId != null) result.fonteId = fonteId;
    if (status != null) result.status = status;
    if (verificadoEm != null) result.verificadoEm = verificadoEm;
    if (ultimaColetaValidaEm != null)
      result.ultimaColetaValidaEm = ultimaColetaValidaEm;
    if (detalhe != null) result.detalhe = detalhe;
    return result;
  }

  SaudeFonteDinamica._();

  factory SaudeFonteDinamica.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaudeFonteDinamica()..mergeFromBuffer(data, registry);
  factory SaudeFonteDinamica.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaudeFonteDinamica()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SaudeFonteDinamica',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: SaudeFonteDinamica.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'fonteId')
    ..aE<StatusSaudeFonteDinamica_Enum>(2, _omitFieldNames ? '' : 'status',
        enumValues: StatusSaudeFonteDinamica_Enum.values)
    ..aOS(3, _omitFieldNames ? '' : 'verificadoEm')
    ..aOS(4, _omitFieldNames ? '' : 'ultimaColetaValidaEm')
    ..aOS(5, _omitFieldNames ? '' : 'detalhe')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaudeFonteDinamica clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaudeFonteDinamica copyWith(void Function(SaudeFonteDinamica) updates) =>
      super.copyWith((message) => updates(message as SaudeFonteDinamica))
          as SaudeFonteDinamica;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SaudeFonteDinamica() / SaudeFonteDinamica.new instead')
  static SaudeFonteDinamica create() => SaudeFonteDinamica._();
  static $pb.GeneratedMessage $_createMessage() => SaudeFonteDinamica._();
  @$core.override
  SaudeFonteDinamica createEmptyInstance() => SaudeFonteDinamica._();
  @$core.pragma('dart2js:noInline')
  static SaudeFonteDinamica getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SaudeFonteDinamica>(
          SaudeFonteDinamica.$_createMessage);
  static SaudeFonteDinamica? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fonteId => $_getSZ(0);
  @$pb.TagNumber(1)
  set fonteId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFonteId() => $_has(0);
  @$pb.TagNumber(1)
  void clearFonteId() => $_clearField(1);

  @$pb.TagNumber(2)
  StatusSaudeFonteDinamica_Enum get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(StatusSaudeFonteDinamica_Enum value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get verificadoEm => $_getSZ(2);
  @$pb.TagNumber(3)
  set verificadoEm($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVerificadoEm() => $_has(2);
  @$pb.TagNumber(3)
  void clearVerificadoEm() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get ultimaColetaValidaEm => $_getSZ(3);
  @$pb.TagNumber(4)
  set ultimaColetaValidaEm($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUltimaColetaValidaEm() => $_has(3);
  @$pb.TagNumber(4)
  void clearUltimaColetaValidaEm() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get detalhe => $_getSZ(4);
  @$pb.TagNumber(5)
  set detalhe($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDetalhe() => $_has(4);
  @$pb.TagNumber(5)
  void clearDetalhe() => $_clearField(5);
}

/// Resumo diário pré-calculado de consenso multimodelo para um pico (limiar >= 1,0 mm/dia).
/// Campos contínuos usam NaN IEEE-754 quando `total_modelos == 0` ou a variável está indisponível.
class ResumoDiaPrevisao extends $pb.GeneratedMessage {
  factory ResumoDiaPrevisao({
    $core.String? dataLocal,
    $core.int? modelosComChuva,
    $core.int? totalModelos,
    $core.double? chuvaMinMm,
    $core.double? chuvaMedianaMm,
    $core.double? chuvaMaxMm,
    $core.double? tempMinC,
    $core.double? tempMaxC,
  }) {
    final result = ResumoDiaPrevisao._();
    if (dataLocal != null) result.dataLocal = dataLocal;
    if (modelosComChuva != null) result.modelosComChuva = modelosComChuva;
    if (totalModelos != null) result.totalModelos = totalModelos;
    if (chuvaMinMm != null) result.chuvaMinMm = chuvaMinMm;
    if (chuvaMedianaMm != null) result.chuvaMedianaMm = chuvaMedianaMm;
    if (chuvaMaxMm != null) result.chuvaMaxMm = chuvaMaxMm;
    if (tempMinC != null) result.tempMinC = tempMinC;
    if (tempMaxC != null) result.tempMaxC = tempMaxC;
    return result;
  }

  ResumoDiaPrevisao._();

  factory ResumoDiaPrevisao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoDiaPrevisao()..mergeFromBuffer(data, registry);
  factory ResumoDiaPrevisao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoDiaPrevisao()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResumoDiaPrevisao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ResumoDiaPrevisao.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'dataLocal')
    ..aI(2, _omitFieldNames ? '' : 'modelosComChuva')
    ..aI(3, _omitFieldNames ? '' : 'totalModelos')
    ..aD(4, _omitFieldNames ? '' : 'chuvaMinMm', fieldType: $pb.PbFieldType.OF)
    ..aD(5, _omitFieldNames ? '' : 'chuvaMedianaMm',
        fieldType: $pb.PbFieldType.OF)
    ..aD(6, _omitFieldNames ? '' : 'chuvaMaxMm', fieldType: $pb.PbFieldType.OF)
    ..aD(7, _omitFieldNames ? '' : 'tempMinC', fieldType: $pb.PbFieldType.OF)
    ..aD(8, _omitFieldNames ? '' : 'tempMaxC', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoDiaPrevisao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoDiaPrevisao copyWith(void Function(ResumoDiaPrevisao) updates) =>
      super.copyWith((message) => updates(message as ResumoDiaPrevisao))
          as ResumoDiaPrevisao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResumoDiaPrevisao() / ResumoDiaPrevisao.new instead')
  static ResumoDiaPrevisao create() => ResumoDiaPrevisao._();
  static $pb.GeneratedMessage $_createMessage() => ResumoDiaPrevisao._();
  @$core.override
  ResumoDiaPrevisao createEmptyInstance() => ResumoDiaPrevisao._();
  @$core.pragma('dart2js:noInline')
  static ResumoDiaPrevisao getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResumoDiaPrevisao>(
          ResumoDiaPrevisao.$_createMessage);
  static ResumoDiaPrevisao? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get dataLocal => $_getSZ(0);
  @$pb.TagNumber(1)
  set dataLocal($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDataLocal() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataLocal() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get modelosComChuva => $_getIZ(1);
  @$pb.TagNumber(2)
  set modelosComChuva($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelosComChuva() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelosComChuva() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get totalModelos => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalModelos($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalModelos() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalModelos() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get chuvaMinMm => $_getN(3);
  @$pb.TagNumber(4)
  set chuvaMinMm($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasChuvaMinMm() => $_has(3);
  @$pb.TagNumber(4)
  void clearChuvaMinMm() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get chuvaMedianaMm => $_getN(4);
  @$pb.TagNumber(5)
  set chuvaMedianaMm($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasChuvaMedianaMm() => $_has(4);
  @$pb.TagNumber(5)
  void clearChuvaMedianaMm() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get chuvaMaxMm => $_getN(5);
  @$pb.TagNumber(6)
  set chuvaMaxMm($core.double value) => $_setFloat(5, value);
  @$pb.TagNumber(6)
  $core.bool hasChuvaMaxMm() => $_has(5);
  @$pb.TagNumber(6)
  void clearChuvaMaxMm() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get tempMinC => $_getN(6);
  @$pb.TagNumber(7)
  set tempMinC($core.double value) => $_setFloat(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTempMinC() => $_has(6);
  @$pb.TagNumber(7)
  void clearTempMinC() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get tempMaxC => $_getN(7);
  @$pb.TagNumber(8)
  set tempMaxC($core.double value) => $_setFloat(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTempMaxC() => $_has(7);
  @$pb.TagNumber(8)
  void clearTempMaxC() => $_clearField(8);
}

/// Tipo semântico de um sub-arquivo dinâmico versionado publicado por pico em `dinamico.arestaclimb.com`.
/// Toda nova camada dinâmica por pico (ex.: comunidade/votos) DEVE ser registrada neste enum para garantir
/// governança de contrato e permitir que versões antigas do app ignorem tipos que ainda não sabem consumir.
class TipoArtefatoDinamico extends $pb.GeneratedMessage {
  factory TipoArtefatoDinamico() => TipoArtefatoDinamico._();

  TipoArtefatoDinamico._();

  factory TipoArtefatoDinamico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoArtefatoDinamico()..mergeFromBuffer(data, registry);
  factory TipoArtefatoDinamico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoArtefatoDinamico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TipoArtefatoDinamico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: TipoArtefatoDinamico.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoArtefatoDinamico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoArtefatoDinamico copyWith(void Function(TipoArtefatoDinamico) updates) =>
      super.copyWith((message) => updates(message as TipoArtefatoDinamico))
          as TipoArtefatoDinamico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TipoArtefatoDinamico() / TipoArtefatoDinamico.new instead')
  static TipoArtefatoDinamico create() => TipoArtefatoDinamico._();
  static $pb.GeneratedMessage $_createMessage() => TipoArtefatoDinamico._();
  @$core.override
  TipoArtefatoDinamico createEmptyInstance() => TipoArtefatoDinamico._();
  @$core.pragma('dart2js:noInline')
  static TipoArtefatoDinamico getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TipoArtefatoDinamico>(
          TipoArtefatoDinamico.$_createMessage);
  static TipoArtefatoDinamico? _defaultInstance;
}

/// Estilo de ascensão registrado em votos de grau ou comentários comunitários (PEA-0037).
class TipoAscensaoComunidade extends $pb.GeneratedMessage {
  factory TipoAscensaoComunidade() => TipoAscensaoComunidade._();

  TipoAscensaoComunidade._();

  factory TipoAscensaoComunidade.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoAscensaoComunidade()..mergeFromBuffer(data, registry);
  factory TipoAscensaoComunidade.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoAscensaoComunidade()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TipoAscensaoComunidade',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: TipoAscensaoComunidade.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoAscensaoComunidade clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoAscensaoComunidade copyWith(
          void Function(TipoAscensaoComunidade) updates) =>
      super.copyWith((message) => updates(message as TipoAscensaoComunidade))
          as TipoAscensaoComunidade;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TipoAscensaoComunidade() / TipoAscensaoComunidade.new instead')
  static TipoAscensaoComunidade create() => TipoAscensaoComunidade._();
  static $pb.GeneratedMessage $_createMessage() => TipoAscensaoComunidade._();
  @$core.override
  TipoAscensaoComunidade createEmptyInstance() => TipoAscensaoComunidade._();
  @$core.pragma('dart2js:noInline')
  static TipoAscensaoComunidade getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TipoAscensaoComunidade>(
          TipoAscensaoComunidade.$_createMessage);
  static TipoAscensaoComunidade? _defaultInstance;
}

/// Categoria de alerta de segurança ativo na via ou setor (PEA-0037).
class CategoriaAlertaComunidade extends $pb.GeneratedMessage {
  factory CategoriaAlertaComunidade() => CategoriaAlertaComunidade._();

  CategoriaAlertaComunidade._();

  factory CategoriaAlertaComunidade.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CategoriaAlertaComunidade()..mergeFromBuffer(data, registry);
  factory CategoriaAlertaComunidade.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CategoriaAlertaComunidade()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CategoriaAlertaComunidade',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: CategoriaAlertaComunidade.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CategoriaAlertaComunidade clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CategoriaAlertaComunidade copyWith(
          void Function(CategoriaAlertaComunidade) updates) =>
      super.copyWith((message) => updates(message as CategoriaAlertaComunidade))
          as CategoriaAlertaComunidade;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CategoriaAlertaComunidade() / CategoriaAlertaComunidade.new instead')
  static CategoriaAlertaComunidade create() => CategoriaAlertaComunidade._();
  static $pb.GeneratedMessage $_createMessage() =>
      CategoriaAlertaComunidade._();
  @$core.override
  CategoriaAlertaComunidade createEmptyInstance() =>
      CategoriaAlertaComunidade._();
  @$core.pragma('dart2js:noInline')
  static CategoriaAlertaComunidade getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CategoriaAlertaComunidade>(
          CategoriaAlertaComunidade.$_createMessage);
  static CategoriaAlertaComunidade? _defaultInstance;
}

/// Referência versionada por SHA-256 a um sub-arquivo dinâmico de um pico servido na borda R2.
class ArtefatoDinamicoPico extends $pb.GeneratedMessage {
  factory ArtefatoDinamicoPico({
    TipoArtefatoDinamico_Enum? tipo,
    $core.String? caminhoRelativo,
    $core.String? checksumSha256,
  }) {
    final result = ArtefatoDinamicoPico._();
    if (tipo != null) result.tipo = tipo;
    if (caminhoRelativo != null) result.caminhoRelativo = caminhoRelativo;
    if (checksumSha256 != null) result.checksumSha256 = checksumSha256;
    return result;
  }

  ArtefatoDinamicoPico._();

  factory ArtefatoDinamicoPico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtefatoDinamicoPico()..mergeFromBuffer(data, registry);
  factory ArtefatoDinamicoPico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtefatoDinamicoPico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtefatoDinamicoPico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArtefatoDinamicoPico.$_createMessage)
    ..aE<TipoArtefatoDinamico_Enum>(1, _omitFieldNames ? '' : 'tipo',
        enumValues: TipoArtefatoDinamico_Enum.values)
    ..aOS(2, _omitFieldNames ? '' : 'caminhoRelativo')
    ..aOS(3, _omitFieldNames ? '' : 'checksumSha256')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtefatoDinamicoPico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtefatoDinamicoPico copyWith(void Function(ArtefatoDinamicoPico) updates) =>
      super.copyWith((message) => updates(message as ArtefatoDinamicoPico))
          as ArtefatoDinamicoPico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArtefatoDinamicoPico() / ArtefatoDinamicoPico.new instead')
  static ArtefatoDinamicoPico create() => ArtefatoDinamicoPico._();
  static $pb.GeneratedMessage $_createMessage() => ArtefatoDinamicoPico._();
  @$core.override
  ArtefatoDinamicoPico createEmptyInstance() => ArtefatoDinamicoPico._();
  @$core.pragma('dart2js:noInline')
  static ArtefatoDinamicoPico getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArtefatoDinamicoPico>(
          ArtefatoDinamicoPico.$_createMessage);
  static ArtefatoDinamicoPico? _defaultInstance;

  @$pb.TagNumber(1)
  TipoArtefatoDinamico_Enum get tipo => $_getN(0);
  @$pb.TagNumber(1)
  set tipo(TipoArtefatoDinamico_Enum value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTipo() => $_has(0);
  @$pb.TagNumber(1)
  void clearTipo() => $_clearField(1);

  /// Caminho relativo à raiz do servidor dinâmico (ex.: "v1/picos/<pico_id>/previsao.binarypb").
  @$pb.TagNumber(2)
  $core.String get caminhoRelativo => $_getSZ(1);
  @$pb.TagNumber(2)
  set caminhoRelativo($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCaminhoRelativo() => $_has(1);
  @$pb.TagNumber(2)
  void clearCaminhoRelativo() => $_clearField(2);

  /// Checksum SHA-256 hexadecimal do binário publicado.
  @$pb.TagNumber(3)
  $core.String get checksumSha256 => $_getSZ(2);
  @$pb.TagNumber(3)
  set checksumSha256($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChecksumSha256() => $_has(2);
  @$pb.TagNumber(3)
  void clearChecksumSha256() => $_clearField(3);
}

/// Resumo dinâmico leve de um pico publicado no índice global (`v1/indice.binarypb`).
class ResumoDinamicoPico extends $pb.GeneratedMessage {
  factory ResumoDinamicoPico({
    $core.String? picoId,
    $core.String? atualizadoEm,
    NivelAlertaInmet_Enum? alertaInmetMaximo,
    $core.Iterable<ResumoDiaPrevisao>? diasPrevisao,
    $core.Iterable<ArtefatoDinamicoPico>? arquivos,
  }) {
    final result = ResumoDinamicoPico._();
    if (picoId != null) result.picoId = picoId;
    if (atualizadoEm != null) result.atualizadoEm = atualizadoEm;
    if (alertaInmetMaximo != null) result.alertaInmetMaximo = alertaInmetMaximo;
    if (diasPrevisao != null) result.diasPrevisao.addAll(diasPrevisao);
    if (arquivos != null) result.arquivos.addAll(arquivos);
    return result;
  }

  ResumoDinamicoPico._();

  factory ResumoDinamicoPico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoDinamicoPico()..mergeFromBuffer(data, registry);
  factory ResumoDinamicoPico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoDinamicoPico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResumoDinamicoPico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ResumoDinamicoPico.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'picoId')
    ..aOS(3, _omitFieldNames ? '' : 'atualizadoEm')
    ..aE<NivelAlertaInmet_Enum>(4, _omitFieldNames ? '' : 'alertaInmetMaximo',
        enumValues: NivelAlertaInmet_Enum.values)
    ..pPM<ResumoDiaPrevisao>(5, _omitFieldNames ? '' : 'diasPrevisao',
        subBuilder: ResumoDiaPrevisao.$_createMessage)
    ..pPM<ArtefatoDinamicoPico>(6, _omitFieldNames ? '' : 'arquivos',
        subBuilder: ArtefatoDinamicoPico.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoDinamicoPico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoDinamicoPico copyWith(void Function(ResumoDinamicoPico) updates) =>
      super.copyWith((message) => updates(message as ResumoDinamicoPico))
          as ResumoDinamicoPico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResumoDinamicoPico() / ResumoDinamicoPico.new instead')
  static ResumoDinamicoPico create() => ResumoDinamicoPico._();
  static $pb.GeneratedMessage $_createMessage() => ResumoDinamicoPico._();
  @$core.override
  ResumoDinamicoPico createEmptyInstance() => ResumoDinamicoPico._();
  @$core.pragma('dart2js:noInline')
  static ResumoDinamicoPico getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResumoDinamicoPico>(
          ResumoDinamicoPico.$_createMessage);
  static ResumoDinamicoPico? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get picoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set picoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPicoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPicoId() => $_clearField(1);

  @$pb.TagNumber(3)
  $core.String get atualizadoEm => $_getSZ(1);
  @$pb.TagNumber(3)
  set atualizadoEm($core.String value) => $_setString(1, value);
  @$pb.TagNumber(3)
  $core.bool hasAtualizadoEm() => $_has(1);
  @$pb.TagNumber(3)
  void clearAtualizadoEm() => $_clearField(3);

  @$pb.TagNumber(4)
  NivelAlertaInmet_Enum get alertaInmetMaximo => $_getN(2);
  @$pb.TagNumber(4)
  set alertaInmetMaximo(NivelAlertaInmet_Enum value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAlertaInmetMaximo() => $_has(2);
  @$pb.TagNumber(4)
  void clearAlertaInmetMaximo() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<ResumoDiaPrevisao> get diasPrevisao => $_getList(3);

  /// Lista tipada de sub-arquivos dinâmicos disponíveis para este pico (espelhando `arquivos_externos`).
  @$pb.TagNumber(6)
  $pb.PbList<ArtefatoDinamicoPico> get arquivos => $_getList(4);
}

/// Índice dinâmico global servido em borda (`https://dinamico.arestaclimb.com/v1/indice.binarypb`).
class IndiceDinamico extends $pb.GeneratedMessage {
  factory IndiceDinamico({
    $core.String? geradoEm,
    $core.Iterable<BolhaChuvaDinamica>? bolhasChuva,
    $core.Iterable<BolhaIncendioDinamica>? bolhasIncendio,
    $core.Iterable<Chuva24hPicoDinamico>? chuva24hPorPico,
    $core.Iterable<$core.String>? picosSobRadar,
    $core.Iterable<SaudeFonteDinamica>? saudeFontes,
    $core.Iterable<ResumoDinamicoPico>? resumosPicos,
  }) {
    final result = IndiceDinamico._();
    if (geradoEm != null) result.geradoEm = geradoEm;
    if (bolhasChuva != null) result.bolhasChuva.addAll(bolhasChuva);
    if (bolhasIncendio != null) result.bolhasIncendio.addAll(bolhasIncendio);
    if (chuva24hPorPico != null) result.chuva24hPorPico.addAll(chuva24hPorPico);
    if (picosSobRadar != null) result.picosSobRadar.addAll(picosSobRadar);
    if (saudeFontes != null) result.saudeFontes.addAll(saudeFontes);
    if (resumosPicos != null) result.resumosPicos.addAll(resumosPicos);
    return result;
  }

  IndiceDinamico._();

  factory IndiceDinamico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IndiceDinamico()..mergeFromBuffer(data, registry);
  factory IndiceDinamico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IndiceDinamico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IndiceDinamico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: IndiceDinamico.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'geradoEm')
    ..pPM<BolhaChuvaDinamica>(2, _omitFieldNames ? '' : 'bolhasChuva',
        subBuilder: BolhaChuvaDinamica.$_createMessage)
    ..pPM<BolhaIncendioDinamica>(3, _omitFieldNames ? '' : 'bolhasIncendio',
        subBuilder: BolhaIncendioDinamica.$_createMessage)
    ..pPM<Chuva24hPicoDinamico>(4, _omitFieldNames ? '' : 'chuva24hPorPico',
        protoName: 'chuva_24h_por_pico',
        subBuilder: Chuva24hPicoDinamico.$_createMessage)
    ..pPS(5, _omitFieldNames ? '' : 'picosSobRadar')
    ..pPM<SaudeFonteDinamica>(6, _omitFieldNames ? '' : 'saudeFontes',
        subBuilder: SaudeFonteDinamica.$_createMessage)
    ..pPM<ResumoDinamicoPico>(7, _omitFieldNames ? '' : 'resumosPicos',
        subBuilder: ResumoDinamicoPico.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IndiceDinamico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IndiceDinamico copyWith(void Function(IndiceDinamico) updates) =>
      super.copyWith((message) => updates(message as IndiceDinamico))
          as IndiceDinamico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use IndiceDinamico() / IndiceDinamico.new instead')
  static IndiceDinamico create() => IndiceDinamico._();
  static $pb.GeneratedMessage $_createMessage() => IndiceDinamico._();
  @$core.override
  IndiceDinamico createEmptyInstance() => IndiceDinamico._();
  @$core.pragma('dart2js:noInline')
  static IndiceDinamico getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IndiceDinamico>(
          IndiceDinamico.$_createMessage);
  static IndiceDinamico? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get geradoEm => $_getSZ(0);
  @$pb.TagNumber(1)
  set geradoEm($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGeradoEm() => $_has(0);
  @$pb.TagNumber(1)
  void clearGeradoEm() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<BolhaChuvaDinamica> get bolhasChuva => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<BolhaIncendioDinamica> get bolhasIncendio => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<Chuva24hPicoDinamico> get chuva24hPorPico => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get picosSobRadar => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<SaudeFonteDinamica> get saudeFontes => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<ResumoDinamicoPico> get resumosPicos => $_getList(6);
}

/// Aviso meteorológico oficial ativo do INMET cujo polígono intersecta o pico.
class AlertaOficialInmet extends $pb.GeneratedMessage {
  factory AlertaOficialInmet({
    $core.String? idAviso,
    NivelAlertaInmet_Enum? nivel,
    $core.String? evento,
    $core.String? inicioUtc,
    $core.String? fimUtc,
    $core.String? descricao,
    $core.Iterable<$core.String>? riscos,
  }) {
    final result = AlertaOficialInmet._();
    if (idAviso != null) result.idAviso = idAviso;
    if (nivel != null) result.nivel = nivel;
    if (evento != null) result.evento = evento;
    if (inicioUtc != null) result.inicioUtc = inicioUtc;
    if (fimUtc != null) result.fimUtc = fimUtc;
    if (descricao != null) result.descricao = descricao;
    if (riscos != null) result.riscos.addAll(riscos);
    return result;
  }

  AlertaOficialInmet._();

  factory AlertaOficialInmet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlertaOficialInmet()..mergeFromBuffer(data, registry);
  factory AlertaOficialInmet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlertaOficialInmet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AlertaOficialInmet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: AlertaOficialInmet.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'idAviso')
    ..aE<NivelAlertaInmet_Enum>(2, _omitFieldNames ? '' : 'nivel',
        enumValues: NivelAlertaInmet_Enum.values)
    ..aOS(3, _omitFieldNames ? '' : 'evento')
    ..aOS(4, _omitFieldNames ? '' : 'inicioUtc')
    ..aOS(5, _omitFieldNames ? '' : 'fimUtc')
    ..aOS(6, _omitFieldNames ? '' : 'descricao')
    ..pPS(7, _omitFieldNames ? '' : 'riscos')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlertaOficialInmet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlertaOficialInmet copyWith(void Function(AlertaOficialInmet) updates) =>
      super.copyWith((message) => updates(message as AlertaOficialInmet))
          as AlertaOficialInmet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AlertaOficialInmet() / AlertaOficialInmet.new instead')
  static AlertaOficialInmet create() => AlertaOficialInmet._();
  static $pb.GeneratedMessage $_createMessage() => AlertaOficialInmet._();
  @$core.override
  AlertaOficialInmet createEmptyInstance() => AlertaOficialInmet._();
  @$core.pragma('dart2js:noInline')
  static AlertaOficialInmet getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AlertaOficialInmet>(
          AlertaOficialInmet.$_createMessage);
  static AlertaOficialInmet? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get idAviso => $_getSZ(0);
  @$pb.TagNumber(1)
  set idAviso($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIdAviso() => $_has(0);
  @$pb.TagNumber(1)
  void clearIdAviso() => $_clearField(1);

  @$pb.TagNumber(2)
  NivelAlertaInmet_Enum get nivel => $_getN(1);
  @$pb.TagNumber(2)
  set nivel(NivelAlertaInmet_Enum value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasNivel() => $_has(1);
  @$pb.TagNumber(2)
  void clearNivel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get evento => $_getSZ(2);
  @$pb.TagNumber(3)
  set evento($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEvento() => $_has(2);
  @$pb.TagNumber(3)
  void clearEvento() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get inicioUtc => $_getSZ(3);
  @$pb.TagNumber(4)
  set inicioUtc($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInicioUtc() => $_has(3);
  @$pb.TagNumber(4)
  void clearInicioUtc() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get fimUtc => $_getSZ(4);
  @$pb.TagNumber(5)
  set fimUtc($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFimUtc() => $_has(4);
  @$pb.TagNumber(5)
  void clearFimUtc() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get descricao => $_getSZ(5);
  @$pb.TagNumber(6)
  set descricao($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDescricao() => $_has(5);
  @$pb.TagNumber(6)
  void clearDescricao() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get riscos => $_getList(6);
}

/// Série horária colunar bruta em UTC de uma única fonte/modelo meteorológico.
/// Vetores vazios indicam que a fonte não fornece a variável (proibido fabricar zeros).
/// Ausências pontuais dentro de uma série usam NaN IEEE-754 em `float` e `-1` em `codigo_wmo`
/// (códigos WMO válidos pertencem estritamente ao intervalo 0..99).
class SeriePrevisaoFonte extends $pb.GeneratedMessage {
  factory SeriePrevisaoFonte({
    $core.String? fonteId,
    $core.String? nomeFonte,
    $core.String? coletadoEm,
    $core.String? rodadaModeloUtc,
    $core.String? inicioUtc,
    $core.int? passoHoras,
    $core.int? horizonteHoras,
    $core.int? resolucaoNativaHoras,
    $core.Iterable<$core.double>? tempC,
    $core.Iterable<$core.double>? pontoOrvalhoC,
    $core.Iterable<$core.double>? umidadePct,
    $core.Iterable<$core.double>? chuvaMm,
    $core.Iterable<$core.double>? probChuvaPct,
    $core.Iterable<$core.double>? ventoKmh,
    $core.Iterable<$core.double>? rajadaKmh,
    $core.Iterable<$core.double>? ventoDirGraus,
    $core.Iterable<$core.double>? radiacaoSolarWm2,
    $core.Iterable<$core.int>? codigoWmo,
    $core.Iterable<$core.double>? indiceUv,
    $core.Iterable<$core.double>? indiceUvCeuLimpo,
    $core.Iterable<$core.double>? neblinaPct,
  }) {
    final result = SeriePrevisaoFonte._();
    if (fonteId != null) result.fonteId = fonteId;
    if (nomeFonte != null) result.nomeFonte = nomeFonte;
    if (coletadoEm != null) result.coletadoEm = coletadoEm;
    if (rodadaModeloUtc != null) result.rodadaModeloUtc = rodadaModeloUtc;
    if (inicioUtc != null) result.inicioUtc = inicioUtc;
    if (passoHoras != null) result.passoHoras = passoHoras;
    if (horizonteHoras != null) result.horizonteHoras = horizonteHoras;
    if (resolucaoNativaHoras != null)
      result.resolucaoNativaHoras = resolucaoNativaHoras;
    if (tempC != null) result.tempC.addAll(tempC);
    if (pontoOrvalhoC != null) result.pontoOrvalhoC.addAll(pontoOrvalhoC);
    if (umidadePct != null) result.umidadePct.addAll(umidadePct);
    if (chuvaMm != null) result.chuvaMm.addAll(chuvaMm);
    if (probChuvaPct != null) result.probChuvaPct.addAll(probChuvaPct);
    if (ventoKmh != null) result.ventoKmh.addAll(ventoKmh);
    if (rajadaKmh != null) result.rajadaKmh.addAll(rajadaKmh);
    if (ventoDirGraus != null) result.ventoDirGraus.addAll(ventoDirGraus);
    if (radiacaoSolarWm2 != null)
      result.radiacaoSolarWm2.addAll(radiacaoSolarWm2);
    if (codigoWmo != null) result.codigoWmo.addAll(codigoWmo);
    if (indiceUv != null) result.indiceUv.addAll(indiceUv);
    if (indiceUvCeuLimpo != null)
      result.indiceUvCeuLimpo.addAll(indiceUvCeuLimpo);
    if (neblinaPct != null) result.neblinaPct.addAll(neblinaPct);
    return result;
  }

  SeriePrevisaoFonte._();

  factory SeriePrevisaoFonte.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SeriePrevisaoFonte()..mergeFromBuffer(data, registry);
  factory SeriePrevisaoFonte.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SeriePrevisaoFonte()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SeriePrevisaoFonte',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: SeriePrevisaoFonte.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'fonteId')
    ..aOS(2, _omitFieldNames ? '' : 'nomeFonte')
    ..aOS(3, _omitFieldNames ? '' : 'coletadoEm')
    ..aOS(4, _omitFieldNames ? '' : 'rodadaModeloUtc')
    ..aOS(5, _omitFieldNames ? '' : 'inicioUtc')
    ..aI(6, _omitFieldNames ? '' : 'passoHoras')
    ..aI(7, _omitFieldNames ? '' : 'horizonteHoras')
    ..aI(8, _omitFieldNames ? '' : 'resolucaoNativaHoras')
    ..p<$core.double>(9, _omitFieldNames ? '' : 'tempC', $pb.PbFieldType.KF)
    ..p<$core.double>(
        10, _omitFieldNames ? '' : 'pontoOrvalhoC', $pb.PbFieldType.KF)
    ..p<$core.double>(
        11, _omitFieldNames ? '' : 'umidadePct', $pb.PbFieldType.KF)
    ..p<$core.double>(12, _omitFieldNames ? '' : 'chuvaMm', $pb.PbFieldType.KF)
    ..p<$core.double>(
        13, _omitFieldNames ? '' : 'probChuvaPct', $pb.PbFieldType.KF)
    ..p<$core.double>(14, _omitFieldNames ? '' : 'ventoKmh', $pb.PbFieldType.KF)
    ..p<$core.double>(
        15, _omitFieldNames ? '' : 'rajadaKmh', $pb.PbFieldType.KF)
    ..p<$core.double>(
        16, _omitFieldNames ? '' : 'ventoDirGraus', $pb.PbFieldType.KF)
    ..p<$core.double>(
        17, _omitFieldNames ? '' : 'radiacaoSolarWm2', $pb.PbFieldType.KF)
    ..p<$core.int>(18, _omitFieldNames ? '' : 'codigoWmo', $pb.PbFieldType.KS3)
    ..p<$core.double>(19, _omitFieldNames ? '' : 'indiceUv', $pb.PbFieldType.KF)
    ..p<$core.double>(
        20, _omitFieldNames ? '' : 'indiceUvCeuLimpo', $pb.PbFieldType.KF)
    ..p<$core.double>(
        21, _omitFieldNames ? '' : 'neblinaPct', $pb.PbFieldType.KF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SeriePrevisaoFonte clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SeriePrevisaoFonte copyWith(void Function(SeriePrevisaoFonte) updates) =>
      super.copyWith((message) => updates(message as SeriePrevisaoFonte))
          as SeriePrevisaoFonte;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SeriePrevisaoFonte() / SeriePrevisaoFonte.new instead')
  static SeriePrevisaoFonte create() => SeriePrevisaoFonte._();
  static $pb.GeneratedMessage $_createMessage() => SeriePrevisaoFonte._();
  @$core.override
  SeriePrevisaoFonte createEmptyInstance() => SeriePrevisaoFonte._();
  @$core.pragma('dart2js:noInline')
  static SeriePrevisaoFonte getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SeriePrevisaoFonte>(
          SeriePrevisaoFonte.$_createMessage);
  static SeriePrevisaoFonte? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fonteId => $_getSZ(0);
  @$pb.TagNumber(1)
  set fonteId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFonteId() => $_has(0);
  @$pb.TagNumber(1)
  void clearFonteId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get nomeFonte => $_getSZ(1);
  @$pb.TagNumber(2)
  set nomeFonte($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNomeFonte() => $_has(1);
  @$pb.TagNumber(2)
  void clearNomeFonte() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get coletadoEm => $_getSZ(2);
  @$pb.TagNumber(3)
  set coletadoEm($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasColetadoEm() => $_has(2);
  @$pb.TagNumber(3)
  void clearColetadoEm() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get rodadaModeloUtc => $_getSZ(3);
  @$pb.TagNumber(4)
  set rodadaModeloUtc($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRodadaModeloUtc() => $_has(3);
  @$pb.TagNumber(4)
  void clearRodadaModeloUtc() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get inicioUtc => $_getSZ(4);
  @$pb.TagNumber(5)
  set inicioUtc($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInicioUtc() => $_has(4);
  @$pb.TagNumber(5)
  void clearInicioUtc() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get passoHoras => $_getIZ(5);
  @$pb.TagNumber(6)
  set passoHoras($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPassoHoras() => $_has(5);
  @$pb.TagNumber(6)
  void clearPassoHoras() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get horizonteHoras => $_getIZ(6);
  @$pb.TagNumber(7)
  set horizonteHoras($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHorizonteHoras() => $_has(6);
  @$pb.TagNumber(7)
  void clearHorizonteHoras() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get resolucaoNativaHoras => $_getIZ(7);
  @$pb.TagNumber(8)
  set resolucaoNativaHoras($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasResolucaoNativaHoras() => $_has(7);
  @$pb.TagNumber(8)
  void clearResolucaoNativaHoras() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<$core.double> get tempC => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<$core.double> get pontoOrvalhoC => $_getList(9);

  @$pb.TagNumber(11)
  $pb.PbList<$core.double> get umidadePct => $_getList(10);

  @$pb.TagNumber(12)
  $pb.PbList<$core.double> get chuvaMm => $_getList(11);

  @$pb.TagNumber(13)
  $pb.PbList<$core.double> get probChuvaPct => $_getList(12);

  @$pb.TagNumber(14)
  $pb.PbList<$core.double> get ventoKmh => $_getList(13);

  @$pb.TagNumber(15)
  $pb.PbList<$core.double> get rajadaKmh => $_getList(14);

  @$pb.TagNumber(16)
  $pb.PbList<$core.double> get ventoDirGraus => $_getList(15);

  @$pb.TagNumber(17)
  $pb.PbList<$core.double> get radiacaoSolarWm2 => $_getList(16);

  @$pb.TagNumber(18)
  $pb.PbList<$core.int> get codigoWmo => $_getList(17);

  @$pb.TagNumber(19)
  $pb.PbList<$core.double> get indiceUv => $_getList(18);

  @$pb.TagNumber(20)
  $pb.PbList<$core.double> get indiceUvCeuLimpo => $_getList(19);

  @$pb.TagNumber(21)
  $pb.PbList<$core.double> get neblinaPct => $_getList(20);
}

/// Previsão multimodelo detalhada por pico (`https://dinamico.arestaclimb.com/v1/picos/{pico_id}/previsao.binarypb`).
/// Não contém consenso horário pré-calculado para permitir ocultação dinâmica de modelos na UI.
class PrevisaoPicoDetalhada extends $pb.GeneratedMessage {
  factory PrevisaoPicoDetalhada({
    $core.String? picoId,
    $core.String? geradoEm,
    $core.Iterable<AlertaOficialInmet>? alertasInmet,
    $core.Iterable<SeriePrevisaoFonte>? series,
  }) {
    final result = PrevisaoPicoDetalhada._();
    if (picoId != null) result.picoId = picoId;
    if (geradoEm != null) result.geradoEm = geradoEm;
    if (alertasInmet != null) result.alertasInmet.addAll(alertasInmet);
    if (series != null) result.series.addAll(series);
    return result;
  }

  PrevisaoPicoDetalhada._();

  factory PrevisaoPicoDetalhada.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrevisaoPicoDetalhada()..mergeFromBuffer(data, registry);
  factory PrevisaoPicoDetalhada.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrevisaoPicoDetalhada()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrevisaoPicoDetalhada',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PrevisaoPicoDetalhada.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'picoId')
    ..aOS(2, _omitFieldNames ? '' : 'geradoEm')
    ..pPM<AlertaOficialInmet>(3, _omitFieldNames ? '' : 'alertasInmet',
        subBuilder: AlertaOficialInmet.$_createMessage)
    ..pPM<SeriePrevisaoFonte>(4, _omitFieldNames ? '' : 'series',
        subBuilder: SeriePrevisaoFonte.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrevisaoPicoDetalhada clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrevisaoPicoDetalhada copyWith(
          void Function(PrevisaoPicoDetalhada) updates) =>
      super.copyWith((message) => updates(message as PrevisaoPicoDetalhada))
          as PrevisaoPicoDetalhada;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrevisaoPicoDetalhada() / PrevisaoPicoDetalhada.new instead')
  static PrevisaoPicoDetalhada create() => PrevisaoPicoDetalhada._();
  static $pb.GeneratedMessage $_createMessage() => PrevisaoPicoDetalhada._();
  @$core.override
  PrevisaoPicoDetalhada createEmptyInstance() => PrevisaoPicoDetalhada._();
  @$core.pragma('dart2js:noInline')
  static PrevisaoPicoDetalhada getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrevisaoPicoDetalhada>(
          PrevisaoPicoDetalhada.$_createMessage);
  static PrevisaoPicoDetalhada? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get picoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set picoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPicoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPicoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get geradoEm => $_getSZ(1);
  @$pb.TagNumber(2)
  set geradoEm($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGeradoEm() => $_has(1);
  @$pb.TagNumber(2)
  void clearGeradoEm() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<AlertaOficialInmet> get alertasInmet => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<SeriePrevisaoFonte> get series => $_getList(3);
}

/// Voto de percepção de grau de um escalador em uma via (1 entrada mais recente por `autor_id_publico`).
/// Não inclui nome nem avatar para preservar anonimato relativo nos votos e permitir recálculo aberto sob ODbL 1.0.
/// `delta_grau` e `grau_sugerido` usam presença explícita para distinguir `delta_grau = 0` ("grau justo") de ausente.
class VotoGrauComunidade extends $pb.GeneratedMessage {
  factory VotoGrauComunidade({
    $core.String? autorIdPublico,
    $core.int? deltaGrau,
    $core.int? grauSugerido,
    TipoAscensaoComunidade_Enum? tipoAscensao,
    $core.String? criadoEm,
  }) {
    final result = VotoGrauComunidade._();
    if (autorIdPublico != null) result.autorIdPublico = autorIdPublico;
    if (deltaGrau != null) result.deltaGrau = deltaGrau;
    if (grauSugerido != null) result.grauSugerido = grauSugerido;
    if (tipoAscensao != null) result.tipoAscensao = tipoAscensao;
    if (criadoEm != null) result.criadoEm = criadoEm;
    return result;
  }

  VotoGrauComunidade._();

  factory VotoGrauComunidade.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VotoGrauComunidade()..mergeFromBuffer(data, registry);
  factory VotoGrauComunidade.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VotoGrauComunidade()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VotoGrauComunidade',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: VotoGrauComunidade.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'autorIdPublico')
    ..aI(2, _omitFieldNames ? '' : 'deltaGrau')
    ..aI(3, _omitFieldNames ? '' : 'grauSugerido')
    ..aE<TipoAscensaoComunidade_Enum>(4, _omitFieldNames ? '' : 'tipoAscensao',
        enumValues: TipoAscensaoComunidade_Enum.values)
    ..aOS(5, _omitFieldNames ? '' : 'criadoEm')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VotoGrauComunidade clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VotoGrauComunidade copyWith(void Function(VotoGrauComunidade) updates) =>
      super.copyWith((message) => updates(message as VotoGrauComunidade))
          as VotoGrauComunidade;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VotoGrauComunidade() / VotoGrauComunidade.new instead')
  static VotoGrauComunidade create() => VotoGrauComunidade._();
  static $pb.GeneratedMessage $_createMessage() => VotoGrauComunidade._();
  @$core.override
  VotoGrauComunidade createEmptyInstance() => VotoGrauComunidade._();
  @$core.pragma('dart2js:noInline')
  static VotoGrauComunidade getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VotoGrauComunidade>(
          VotoGrauComunidade.$_createMessage);
  static VotoGrauComunidade? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get autorIdPublico => $_getSZ(0);
  @$pb.TagNumber(1)
  set autorIdPublico($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAutorIdPublico() => $_has(0);
  @$pb.TagNumber(1)
  void clearAutorIdPublico() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get deltaGrau => $_getIZ(1);
  @$pb.TagNumber(2)
  set deltaGrau($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeltaGrau() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeltaGrau() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get grauSugerido => $_getIZ(2);
  @$pb.TagNumber(3)
  set grauSugerido($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGrauSugerido() => $_has(2);
  @$pb.TagNumber(3)
  void clearGrauSugerido() => $_clearField(3);

  @$pb.TagNumber(4)
  TipoAscensaoComunidade_Enum get tipoAscensao => $_getN(3);
  @$pb.TagNumber(4)
  set tipoAscensao(TipoAscensaoComunidade_Enum value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTipoAscensao() => $_has(3);
  @$pb.TagNumber(4)
  void clearTipoAscensao() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get criadoEm => $_getSZ(4);
  @$pb.TagNumber(5)
  set criadoEm($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCriadoEm() => $_has(4);
  @$pb.TagNumber(5)
  void clearCriadoEm() => $_clearField(5);
}

/// Comentário público de beta hidratado com nome e avatar vigentes de `public.perfis`.
class ComentarioComunidade extends $pb.GeneratedMessage {
  factory ComentarioComunidade({
    $core.String? uid,
    $core.String? autorIdPublico,
    $core.String? autorNomePublico,
    $core.String? autorAvatarUrl,
    TipoAscensaoComunidade_Enum? tipoAscensao,
    $core.String? texto,
    $core.String? criadoEm,
  }) {
    final result = ComentarioComunidade._();
    if (uid != null) result.uid = uid;
    if (autorIdPublico != null) result.autorIdPublico = autorIdPublico;
    if (autorNomePublico != null) result.autorNomePublico = autorNomePublico;
    if (autorAvatarUrl != null) result.autorAvatarUrl = autorAvatarUrl;
    if (tipoAscensao != null) result.tipoAscensao = tipoAscensao;
    if (texto != null) result.texto = texto;
    if (criadoEm != null) result.criadoEm = criadoEm;
    return result;
  }

  ComentarioComunidade._();

  factory ComentarioComunidade.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComentarioComunidade()..mergeFromBuffer(data, registry);
  factory ComentarioComunidade.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComentarioComunidade()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComentarioComunidade',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ComentarioComunidade.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uid')
    ..aOS(2, _omitFieldNames ? '' : 'autorIdPublico')
    ..aOS(3, _omitFieldNames ? '' : 'autorNomePublico')
    ..aOS(4, _omitFieldNames ? '' : 'autorAvatarUrl')
    ..aE<TipoAscensaoComunidade_Enum>(5, _omitFieldNames ? '' : 'tipoAscensao',
        enumValues: TipoAscensaoComunidade_Enum.values)
    ..aOS(6, _omitFieldNames ? '' : 'texto')
    ..aOS(7, _omitFieldNames ? '' : 'criadoEm')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComentarioComunidade clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComentarioComunidade copyWith(void Function(ComentarioComunidade) updates) =>
      super.copyWith((message) => updates(message as ComentarioComunidade))
          as ComentarioComunidade;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ComentarioComunidade() / ComentarioComunidade.new instead')
  static ComentarioComunidade create() => ComentarioComunidade._();
  static $pb.GeneratedMessage $_createMessage() => ComentarioComunidade._();
  @$core.override
  ComentarioComunidade createEmptyInstance() => ComentarioComunidade._();
  @$core.pragma('dart2js:noInline')
  static ComentarioComunidade getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComentarioComunidade>(
          ComentarioComunidade.$_createMessage);
  static ComentarioComunidade? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get uid => $_getSZ(0);
  @$pb.TagNumber(1)
  set uid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get autorIdPublico => $_getSZ(1);
  @$pb.TagNumber(2)
  set autorIdPublico($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAutorIdPublico() => $_has(1);
  @$pb.TagNumber(2)
  void clearAutorIdPublico() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get autorNomePublico => $_getSZ(2);
  @$pb.TagNumber(3)
  set autorNomePublico($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAutorNomePublico() => $_has(2);
  @$pb.TagNumber(3)
  void clearAutorNomePublico() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get autorAvatarUrl => $_getSZ(3);
  @$pb.TagNumber(4)
  set autorAvatarUrl($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAutorAvatarUrl() => $_has(3);
  @$pb.TagNumber(4)
  void clearAutorAvatarUrl() => $_clearField(4);

  @$pb.TagNumber(5)
  TipoAscensaoComunidade_Enum get tipoAscensao => $_getN(4);
  @$pb.TagNumber(5)
  set tipoAscensao(TipoAscensaoComunidade_Enum value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasTipoAscensao() => $_has(4);
  @$pb.TagNumber(5)
  void clearTipoAscensao() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get texto => $_getSZ(5);
  @$pb.TagNumber(6)
  set texto($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTexto() => $_has(5);
  @$pb.TagNumber(6)
  void clearTexto() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get criadoEm => $_getSZ(6);
  @$pb.TagNumber(7)
  set criadoEm($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCriadoEm() => $_has(6);
  @$pb.TagNumber(7)
  void clearCriadoEm() => $_clearField(7);
}

/// Episódio ativo de alerta de segurança consolidado na via (episódios encerrados são omitidos).
/// `confirmadores_uids` contém a lista deduplicada e ordenada de `autor_id_publico` que abriram ou reforçaram (+1).
class AlertaAtivoComunidade extends $pb.GeneratedMessage {
  factory AlertaAtivoComunidade({
    $core.String? uid,
    CategoriaAlertaComunidade_Enum? categoria,
    $core.String? detalhe,
    $core.String? autorIdPublico,
    $core.String? autorNomePublico,
    $core.String? criadoEm,
    $core.Iterable<$core.String>? confirmadoresUids,
  }) {
    final result = AlertaAtivoComunidade._();
    if (uid != null) result.uid = uid;
    if (categoria != null) result.categoria = categoria;
    if (detalhe != null) result.detalhe = detalhe;
    if (autorIdPublico != null) result.autorIdPublico = autorIdPublico;
    if (autorNomePublico != null) result.autorNomePublico = autorNomePublico;
    if (criadoEm != null) result.criadoEm = criadoEm;
    if (confirmadoresUids != null)
      result.confirmadoresUids.addAll(confirmadoresUids);
    return result;
  }

  AlertaAtivoComunidade._();

  factory AlertaAtivoComunidade.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlertaAtivoComunidade()..mergeFromBuffer(data, registry);
  factory AlertaAtivoComunidade.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AlertaAtivoComunidade()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AlertaAtivoComunidade',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: AlertaAtivoComunidade.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uid')
    ..aE<CategoriaAlertaComunidade_Enum>(2, _omitFieldNames ? '' : 'categoria',
        enumValues: CategoriaAlertaComunidade_Enum.values)
    ..aOS(3, _omitFieldNames ? '' : 'detalhe')
    ..aOS(4, _omitFieldNames ? '' : 'autorIdPublico')
    ..aOS(5, _omitFieldNames ? '' : 'autorNomePublico')
    ..aOS(6, _omitFieldNames ? '' : 'criadoEm')
    ..pPS(7, _omitFieldNames ? '' : 'confirmadoresUids')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlertaAtivoComunidade clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AlertaAtivoComunidade copyWith(
          void Function(AlertaAtivoComunidade) updates) =>
      super.copyWith((message) => updates(message as AlertaAtivoComunidade))
          as AlertaAtivoComunidade;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AlertaAtivoComunidade() / AlertaAtivoComunidade.new instead')
  static AlertaAtivoComunidade create() => AlertaAtivoComunidade._();
  static $pb.GeneratedMessage $_createMessage() => AlertaAtivoComunidade._();
  @$core.override
  AlertaAtivoComunidade createEmptyInstance() => AlertaAtivoComunidade._();
  @$core.pragma('dart2js:noInline')
  static AlertaAtivoComunidade getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AlertaAtivoComunidade>(
          AlertaAtivoComunidade.$_createMessage);
  static AlertaAtivoComunidade? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get uid => $_getSZ(0);
  @$pb.TagNumber(1)
  set uid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUid() => $_clearField(1);

  @$pb.TagNumber(2)
  CategoriaAlertaComunidade_Enum get categoria => $_getN(1);
  @$pb.TagNumber(2)
  set categoria(CategoriaAlertaComunidade_Enum value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCategoria() => $_has(1);
  @$pb.TagNumber(2)
  void clearCategoria() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get detalhe => $_getSZ(2);
  @$pb.TagNumber(3)
  set detalhe($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDetalhe() => $_has(2);
  @$pb.TagNumber(3)
  void clearDetalhe() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get autorIdPublico => $_getSZ(3);
  @$pb.TagNumber(4)
  set autorIdPublico($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAutorIdPublico() => $_has(3);
  @$pb.TagNumber(4)
  void clearAutorIdPublico() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get autorNomePublico => $_getSZ(4);
  @$pb.TagNumber(5)
  set autorNomePublico($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAutorNomePublico() => $_has(4);
  @$pb.TagNumber(5)
  void clearAutorNomePublico() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get criadoEm => $_getSZ(5);
  @$pb.TagNumber(6)
  set criadoEm($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCriadoEm() => $_has(5);
  @$pb.TagNumber(6)
  void clearCriadoEm() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get confirmadoresUids => $_getList(6);
}

/// Camada comunitária consolidada de uma única escalada (`escalada_uid` NanoID 14c).
class ComunidadeEscalada extends $pb.GeneratedMessage {
  factory ComunidadeEscalada({
    $core.String? escaladaUid,
    $core.Iterable<VotoGrauComunidade>? votosGrau,
    $core.Iterable<ComentarioComunidade>? comentarios,
    $core.Iterable<AlertaAtivoComunidade>? alertasAtivos,
  }) {
    final result = ComunidadeEscalada._();
    if (escaladaUid != null) result.escaladaUid = escaladaUid;
    if (votosGrau != null) result.votosGrau.addAll(votosGrau);
    if (comentarios != null) result.comentarios.addAll(comentarios);
    if (alertasAtivos != null) result.alertasAtivos.addAll(alertasAtivos);
    return result;
  }

  ComunidadeEscalada._();

  factory ComunidadeEscalada.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComunidadeEscalada()..mergeFromBuffer(data, registry);
  factory ComunidadeEscalada.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComunidadeEscalada()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComunidadeEscalada',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ComunidadeEscalada.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'escaladaUid')
    ..pPM<VotoGrauComunidade>(2, _omitFieldNames ? '' : 'votosGrau',
        subBuilder: VotoGrauComunidade.$_createMessage)
    ..pPM<ComentarioComunidade>(3, _omitFieldNames ? '' : 'comentarios',
        subBuilder: ComentarioComunidade.$_createMessage)
    ..pPM<AlertaAtivoComunidade>(4, _omitFieldNames ? '' : 'alertasAtivos',
        subBuilder: AlertaAtivoComunidade.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComunidadeEscalada clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComunidadeEscalada copyWith(void Function(ComunidadeEscalada) updates) =>
      super.copyWith((message) => updates(message as ComunidadeEscalada))
          as ComunidadeEscalada;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ComunidadeEscalada() / ComunidadeEscalada.new instead')
  static ComunidadeEscalada create() => ComunidadeEscalada._();
  static $pb.GeneratedMessage $_createMessage() => ComunidadeEscalada._();
  @$core.override
  ComunidadeEscalada createEmptyInstance() => ComunidadeEscalada._();
  @$core.pragma('dart2js:noInline')
  static ComunidadeEscalada getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComunidadeEscalada>(
          ComunidadeEscalada.$_createMessage);
  static ComunidadeEscalada? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get escaladaUid => $_getSZ(0);
  @$pb.TagNumber(1)
  set escaladaUid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEscaladaUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearEscaladaUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<VotoGrauComunidade> get votosGrau => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<ComentarioComunidade> get comentarios => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<AlertaAtivoComunidade> get alertasAtivos => $_getList(3);
}

/// Pacote comunitário aberto (ODbL 1.0) publicado por pico em
/// `https://dinamico.arestaclimb.com/v1/picos/{pico_id}/comunidade.binarypb` (com espelho 1:1 `.yaml`).
/// `pico_id` utiliza o identificador canônico `ResumoCroqui.id` (`id_slug`), idêntico a `ResumoDinamicoPico.pico_id`.
/// `escaladas` deve ser ordenado deterministicamente por `escalada_uid` para estabilidade do hash SHA-256.
class ComunidadePico extends $pb.GeneratedMessage {
  factory ComunidadePico({
    $core.String? picoId,
    $core.String? geradoEm,
    $core.Iterable<ComunidadeEscalada>? escaladas,
  }) {
    final result = ComunidadePico._();
    if (picoId != null) result.picoId = picoId;
    if (geradoEm != null) result.geradoEm = geradoEm;
    if (escaladas != null) result.escaladas.addAll(escaladas);
    return result;
  }

  ComunidadePico._();

  factory ComunidadePico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComunidadePico()..mergeFromBuffer(data, registry);
  factory ComunidadePico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ComunidadePico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComunidadePico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ComunidadePico.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'picoId')
    ..aOS(2, _omitFieldNames ? '' : 'geradoEm')
    ..pPM<ComunidadeEscalada>(3, _omitFieldNames ? '' : 'escaladas',
        subBuilder: ComunidadeEscalada.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComunidadePico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComunidadePico copyWith(void Function(ComunidadePico) updates) =>
      super.copyWith((message) => updates(message as ComunidadePico))
          as ComunidadePico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ComunidadePico() / ComunidadePico.new instead')
  static ComunidadePico create() => ComunidadePico._();
  static $pb.GeneratedMessage $_createMessage() => ComunidadePico._();
  @$core.override
  ComunidadePico createEmptyInstance() => ComunidadePico._();
  @$core.pragma('dart2js:noInline')
  static ComunidadePico getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ComunidadePico>(
          ComunidadePico.$_createMessage);
  static ComunidadePico? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get picoId => $_getSZ(0);
  @$pb.TagNumber(1)
  set picoId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPicoId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPicoId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get geradoEm => $_getSZ(1);
  @$pb.TagNumber(2)
  set geradoEm($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGeradoEm() => $_has(1);
  @$pb.TagNumber(2)
  void clearGeradoEm() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<ComunidadeEscalada> get escaladas => $_getList(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
