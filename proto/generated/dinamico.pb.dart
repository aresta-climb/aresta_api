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

import 'package:fixnum/fixnum.dart' as $fixnum;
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

/// Origem predominante da estimativa observacional de chuva passada de 6 h (PMA-0068).
class SeloProvenienciaChuvaPassada extends $pb.GeneratedMessage {
  factory SeloProvenienciaChuvaPassada() => SeloProvenienciaChuvaPassada._();

  SeloProvenienciaChuvaPassada._();

  factory SeloProvenienciaChuvaPassada.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SeloProvenienciaChuvaPassada()..mergeFromBuffer(data, registry);
  factory SeloProvenienciaChuvaPassada.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SeloProvenienciaChuvaPassada()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SeloProvenienciaChuvaPassada',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: SeloProvenienciaChuvaPassada.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SeloProvenienciaChuvaPassada clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SeloProvenienciaChuvaPassada copyWith(
          void Function(SeloProvenienciaChuvaPassada) updates) =>
      super.copyWith(
              (message) => updates(message as SeloProvenienciaChuvaPassada))
          as SeloProvenienciaChuvaPassada;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SeloProvenienciaChuvaPassada() / SeloProvenienciaChuvaPassada.new instead')
  static SeloProvenienciaChuvaPassada create() =>
      SeloProvenienciaChuvaPassada._();
  static $pb.GeneratedMessage $_createMessage() =>
      SeloProvenienciaChuvaPassada._();
  @$core.override
  SeloProvenienciaChuvaPassada createEmptyInstance() =>
      SeloProvenienciaChuvaPassada._();
  @$core.pragma('dart2js:noInline')
  static SeloProvenienciaChuvaPassada getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SeloProvenienciaChuvaPassada>(
          SeloProvenienciaChuvaPassada.$_createMessage);
  static SeloProvenienciaChuvaPassada? _defaultInstance;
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

  /// Caminho relativo à raiz do servidor dinâmico (ex.: "v1/picos/<pico_id>/comunidade.binarypb").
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

/// Resumo dinâmico leve de um pico publicado no índice global (`v1/indice.binarypb`),
/// mantendo camada comunitária ODbL 1.0 e avisos oficiais INMET em cadência de 10 min.
class ResumoDinamicoPico extends $pb.GeneratedMessage {
  factory ResumoDinamicoPico({
    $core.String? picoId,
    $core.String? atualizadoEm,
    NivelAlertaInmet_Enum? alertaInmetMaximo,
    $core.Iterable<ArtefatoDinamicoPico>? arquivos,
    $core.Iterable<AlertaOficialInmet>? alertasInmet,
  }) {
    final result = ResumoDinamicoPico._();
    if (picoId != null) result.picoId = picoId;
    if (atualizadoEm != null) result.atualizadoEm = atualizadoEm;
    if (alertaInmetMaximo != null) result.alertaInmetMaximo = alertaInmetMaximo;
    if (arquivos != null) result.arquivos.addAll(arquivos);
    if (alertasInmet != null) result.alertasInmet.addAll(alertasInmet);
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
    ..pPM<ArtefatoDinamicoPico>(6, _omitFieldNames ? '' : 'arquivos',
        subBuilder: ArtefatoDinamicoPico.$_createMessage)
    ..pPM<AlertaOficialInmet>(7, _omitFieldNames ? '' : 'alertasInmet',
        subBuilder: AlertaOficialInmet.$_createMessage)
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

  /// Lista tipada de sub-arquivos dinâmicos disponíveis para este pico (ex.: `COMUNIDADE`).
  @$pb.TagNumber(6)
  $pb.PbList<ArtefatoDinamicoPico> get arquivos => $_getList(3);

  /// Avisos meteorológicos oficiais ativos do INMET intersectando o pico (cadência 10 min).
  @$pb.TagNumber(7)
  $pb.PbList<AlertaOficialInmet> get alertasInmet => $_getList(4);
}

/// Ponteiro versionado para um shard espacial equilibrado de consenso ONNX (PMA-0068).
/// `caminho_relativo_versionado` já inclui `?v=<sha256_64hex>` para integridade e cache-bust na CDN.
class MetadadoShardConsenso extends $pb.GeneratedMessage {
  factory MetadadoShardConsenso({
    $core.int? shardId,
    $core.String? caminhoRelativoVersionado,
  }) {
    final result = MetadadoShardConsenso._();
    if (shardId != null) result.shardId = shardId;
    if (caminhoRelativoVersionado != null)
      result.caminhoRelativoVersionado = caminhoRelativoVersionado;
    return result;
  }

  MetadadoShardConsenso._();

  factory MetadadoShardConsenso.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MetadadoShardConsenso()..mergeFromBuffer(data, registry);
  factory MetadadoShardConsenso.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MetadadoShardConsenso()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MetadadoShardConsenso',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: MetadadoShardConsenso.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'shardId', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'caminhoRelativoVersionado')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MetadadoShardConsenso clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MetadadoShardConsenso copyWith(
          void Function(MetadadoShardConsenso) updates) =>
      super.copyWith((message) => updates(message as MetadadoShardConsenso))
          as MetadadoShardConsenso;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MetadadoShardConsenso() / MetadadoShardConsenso.new instead')
  static MetadadoShardConsenso create() => MetadadoShardConsenso._();
  static $pb.GeneratedMessage $_createMessage() => MetadadoShardConsenso._();
  @$core.override
  MetadadoShardConsenso createEmptyInstance() => MetadadoShardConsenso._();
  @$core.pragma('dart2js:noInline')
  static MetadadoShardConsenso getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MetadadoShardConsenso>(
          MetadadoShardConsenso.$_createMessage);
  static MetadadoShardConsenso? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get shardId => $_getIZ(0);
  @$pb.TagNumber(1)
  set shardId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasShardId() => $_has(0);
  @$pb.TagNumber(1)
  void clearShardId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get caminhoRelativoVersionado => $_getSZ(1);
  @$pb.TagNumber(2)
  set caminhoRelativoVersionado($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCaminhoRelativoVersionado() => $_has(1);
  @$pb.TagNumber(2)
  void clearCaminhoRelativoVersionado() => $_clearField(2);
}

/// Bloco de 6 h de chuva observada calibrada (Golden Set v2 / combinado_hibrido_v2).
/// Ausências reais utilizam NaN IEEE-754 em `float` (nunca valores fabricados).
class BlocoChuvaObservada6h extends $pb.GeneratedMessage {
  factory BlocoChuvaObservada6h({
    $fixnum.Int64? inicioUtcS,
    $core.double? mm,
    $core.double? prob0p2mm,
    $core.double? prob2mm,
    $core.double? prob10mm,
    SeloProvenienciaChuvaPassada_Enum? proveniencia,
  }) {
    final result = BlocoChuvaObservada6h._();
    if (inicioUtcS != null) result.inicioUtcS = inicioUtcS;
    if (mm != null) result.mm = mm;
    if (prob0p2mm != null) result.prob0p2mm = prob0p2mm;
    if (prob2mm != null) result.prob2mm = prob2mm;
    if (prob10mm != null) result.prob10mm = prob10mm;
    if (proveniencia != null) result.proveniencia = proveniencia;
    return result;
  }

  BlocoChuvaObservada6h._();

  factory BlocoChuvaObservada6h.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BlocoChuvaObservada6h()..mergeFromBuffer(data, registry);
  factory BlocoChuvaObservada6h.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BlocoChuvaObservada6h()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlocoChuvaObservada6h',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BlocoChuvaObservada6h.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'inicioUtcS')
    ..aD(2, _omitFieldNames ? '' : 'mm', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'prob0p2mm',
        protoName: 'prob_0p2mm', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'prob2mm',
        protoName: 'prob_2mm', fieldType: $pb.PbFieldType.OF)
    ..aD(5, _omitFieldNames ? '' : 'prob10mm',
        protoName: 'prob_10mm', fieldType: $pb.PbFieldType.OF)
    ..aE<SeloProvenienciaChuvaPassada_Enum>(
        6, _omitFieldNames ? '' : 'proveniencia',
        enumValues: SeloProvenienciaChuvaPassada_Enum.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlocoChuvaObservada6h clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlocoChuvaObservada6h copyWith(
          void Function(BlocoChuvaObservada6h) updates) =>
      super.copyWith((message) => updates(message as BlocoChuvaObservada6h))
          as BlocoChuvaObservada6h;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BlocoChuvaObservada6h() / BlocoChuvaObservada6h.new instead')
  static BlocoChuvaObservada6h create() => BlocoChuvaObservada6h._();
  static $pb.GeneratedMessage $_createMessage() => BlocoChuvaObservada6h._();
  @$core.override
  BlocoChuvaObservada6h createEmptyInstance() => BlocoChuvaObservada6h._();
  @$core.pragma('dart2js:noInline')
  static BlocoChuvaObservada6h getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlocoChuvaObservada6h>(
          BlocoChuvaObservada6h.$_createMessage);
  static BlocoChuvaObservada6h? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get inicioUtcS => $_getI64(0);
  @$pb.TagNumber(1)
  set inicioUtcS($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInicioUtcS() => $_has(0);
  @$pb.TagNumber(1)
  void clearInicioUtcS() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get mm => $_getN(1);
  @$pb.TagNumber(2)
  set mm($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMm() => $_has(1);
  @$pb.TagNumber(2)
  void clearMm() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get prob0p2mm => $_getN(2);
  @$pb.TagNumber(3)
  set prob0p2mm($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProb0p2mm() => $_has(2);
  @$pb.TagNumber(3)
  void clearProb0p2mm() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get prob2mm => $_getN(3);
  @$pb.TagNumber(4)
  set prob2mm($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProb2mm() => $_has(3);
  @$pb.TagNumber(4)
  void clearProb2mm() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get prob10mm => $_getN(4);
  @$pb.TagNumber(5)
  set prob10mm($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProb10mm() => $_has(4);
  @$pb.TagNumber(5)
  void clearProb10mm() => $_clearField(5);

  @$pb.TagNumber(6)
  SeloProvenienciaChuvaPassada_Enum get proveniencia => $_getN(5);
  @$pb.TagNumber(6)
  set proveniencia(SeloProvenienciaChuvaPassada_Enum value) =>
      $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasProveniencia() => $_has(5);
  @$pb.TagNumber(6)
  void clearProveniencia() => $_clearField(6);
}

/// Bloco de 6 h de previsão calibrada de chuva (consenso ONNX).
class BlocoChuvaConsenso6h extends $pb.GeneratedMessage {
  factory BlocoChuvaConsenso6h({
    $fixnum.Int64? inicioUtcS,
    $core.double? mmEsperado,
    $core.double? mmP90,
    $core.double? prob0p2mm,
    $core.double? prob2mm,
    $core.double? prob10mm,
  }) {
    final result = BlocoChuvaConsenso6h._();
    if (inicioUtcS != null) result.inicioUtcS = inicioUtcS;
    if (mmEsperado != null) result.mmEsperado = mmEsperado;
    if (mmP90 != null) result.mmP90 = mmP90;
    if (prob0p2mm != null) result.prob0p2mm = prob0p2mm;
    if (prob2mm != null) result.prob2mm = prob2mm;
    if (prob10mm != null) result.prob10mm = prob10mm;
    return result;
  }

  BlocoChuvaConsenso6h._();

  factory BlocoChuvaConsenso6h.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BlocoChuvaConsenso6h()..mergeFromBuffer(data, registry);
  factory BlocoChuvaConsenso6h.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BlocoChuvaConsenso6h()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlocoChuvaConsenso6h',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BlocoChuvaConsenso6h.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'inicioUtcS')
    ..aD(2, _omitFieldNames ? '' : 'mmEsperado', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'mmP90', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'prob0p2mm',
        protoName: 'prob_0p2mm', fieldType: $pb.PbFieldType.OF)
    ..aD(5, _omitFieldNames ? '' : 'prob2mm',
        protoName: 'prob_2mm', fieldType: $pb.PbFieldType.OF)
    ..aD(6, _omitFieldNames ? '' : 'prob10mm',
        protoName: 'prob_10mm', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlocoChuvaConsenso6h clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlocoChuvaConsenso6h copyWith(void Function(BlocoChuvaConsenso6h) updates) =>
      super.copyWith((message) => updates(message as BlocoChuvaConsenso6h))
          as BlocoChuvaConsenso6h;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BlocoChuvaConsenso6h() / BlocoChuvaConsenso6h.new instead')
  static BlocoChuvaConsenso6h create() => BlocoChuvaConsenso6h._();
  static $pb.GeneratedMessage $_createMessage() => BlocoChuvaConsenso6h._();
  @$core.override
  BlocoChuvaConsenso6h createEmptyInstance() => BlocoChuvaConsenso6h._();
  @$core.pragma('dart2js:noInline')
  static BlocoChuvaConsenso6h getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlocoChuvaConsenso6h>(
          BlocoChuvaConsenso6h.$_createMessage);
  static BlocoChuvaConsenso6h? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get inicioUtcS => $_getI64(0);
  @$pb.TagNumber(1)
  set inicioUtcS($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInicioUtcS() => $_has(0);
  @$pb.TagNumber(1)
  void clearInicioUtcS() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get mmEsperado => $_getN(1);
  @$pb.TagNumber(2)
  set mmEsperado($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMmEsperado() => $_has(1);
  @$pb.TagNumber(2)
  void clearMmEsperado() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get mmP90 => $_getN(2);
  @$pb.TagNumber(3)
  set mmP90($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMmP90() => $_has(2);
  @$pb.TagNumber(3)
  void clearMmP90() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get prob0p2mm => $_getN(3);
  @$pb.TagNumber(4)
  set prob0p2mm($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProb0p2mm() => $_has(3);
  @$pb.TagNumber(4)
  void clearProb0p2mm() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get prob2mm => $_getN(4);
  @$pb.TagNumber(5)
  set prob2mm($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProb2mm() => $_has(4);
  @$pb.TagNumber(5)
  void clearProb2mm() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get prob10mm => $_getN(5);
  @$pb.TagNumber(6)
  set prob10mm($core.double value) => $_setFloat(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProb10mm() => $_has(5);
  @$pb.TagNumber(6)
  void clearProb10mm() => $_clearField(6);
}

/// Bloco diário (24 h BRT) de previsão calibrada de chuva (consenso ONNX).
class DiaChuvaConsenso24h extends $pb.GeneratedMessage {
  factory DiaChuvaConsenso24h({
    $core.String? dataLocal,
    $core.double? mmEsperado,
    $core.double? mmP90,
    $core.double? prob0p2mm,
    $core.double? prob2mm,
    $core.double? prob10mm,
  }) {
    final result = DiaChuvaConsenso24h._();
    if (dataLocal != null) result.dataLocal = dataLocal;
    if (mmEsperado != null) result.mmEsperado = mmEsperado;
    if (mmP90 != null) result.mmP90 = mmP90;
    if (prob0p2mm != null) result.prob0p2mm = prob0p2mm;
    if (prob2mm != null) result.prob2mm = prob2mm;
    if (prob10mm != null) result.prob10mm = prob10mm;
    return result;
  }

  DiaChuvaConsenso24h._();

  factory DiaChuvaConsenso24h.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiaChuvaConsenso24h()..mergeFromBuffer(data, registry);
  factory DiaChuvaConsenso24h.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DiaChuvaConsenso24h()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DiaChuvaConsenso24h',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: DiaChuvaConsenso24h.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'dataLocal')
    ..aD(2, _omitFieldNames ? '' : 'mmEsperado', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'mmP90', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'prob0p2mm',
        protoName: 'prob_0p2mm', fieldType: $pb.PbFieldType.OF)
    ..aD(5, _omitFieldNames ? '' : 'prob2mm',
        protoName: 'prob_2mm', fieldType: $pb.PbFieldType.OF)
    ..aD(6, _omitFieldNames ? '' : 'prob10mm',
        protoName: 'prob_10mm', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiaChuvaConsenso24h clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DiaChuvaConsenso24h copyWith(void Function(DiaChuvaConsenso24h) updates) =>
      super.copyWith((message) => updates(message as DiaChuvaConsenso24h))
          as DiaChuvaConsenso24h;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use DiaChuvaConsenso24h() / DiaChuvaConsenso24h.new instead')
  static DiaChuvaConsenso24h create() => DiaChuvaConsenso24h._();
  static $pb.GeneratedMessage $_createMessage() => DiaChuvaConsenso24h._();
  @$core.override
  DiaChuvaConsenso24h createEmptyInstance() => DiaChuvaConsenso24h._();
  @$core.pragma('dart2js:noInline')
  static DiaChuvaConsenso24h getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DiaChuvaConsenso24h>(
          DiaChuvaConsenso24h.$_createMessage);
  static DiaChuvaConsenso24h? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get dataLocal => $_getSZ(0);
  @$pb.TagNumber(1)
  set dataLocal($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDataLocal() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataLocal() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get mmEsperado => $_getN(1);
  @$pb.TagNumber(2)
  set mmEsperado($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMmEsperado() => $_has(1);
  @$pb.TagNumber(2)
  void clearMmEsperado() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get mmP90 => $_getN(2);
  @$pb.TagNumber(3)
  set mmP90($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMmP90() => $_has(2);
  @$pb.TagNumber(3)
  void clearMmP90() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get prob0p2mm => $_getN(3);
  @$pb.TagNumber(4)
  set prob0p2mm($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProb0p2mm() => $_has(3);
  @$pb.TagNumber(4)
  void clearProb0p2mm() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get prob2mm => $_getN(4);
  @$pb.TagNumber(5)
  set prob2mm($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProb2mm() => $_has(4);
  @$pb.TagNumber(5)
  void clearProb2mm() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get prob10mm => $_getN(5);
  @$pb.TagNumber(6)
  set prob10mm($core.double value) => $_setFloat(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProb10mm() => $_has(5);
  @$pb.TagNumber(6)
  void clearProb10mm() => $_clearField(6);
}

/// Série colunar de variáveis físicas calibradas de secagem/atmosfera com timestamps explícitos.
/// Usada tanto no passado (`40 × 3 h` = `120 h`) quanto no futuro (`48 × 1 h` + `40 × 3 h` = `168 h`).
/// Ausências reais utilizam NaN IEEE-754 em `float` (ex.: `transmissividade_solar` à noite).
class SerieAtmosferaSecagem extends $pb.GeneratedMessage {
  factory SerieAtmosferaSecagem({
    $core.Iterable<$fixnum.Int64>? timestampUtcS,
    $core.Iterable<$core.double>? tempC,
    $core.Iterable<$core.double>? pontoOrvalhoC,
    $core.Iterable<$core.double>? umidadePct,
    $core.Iterable<$core.double>? vpdKpa,
    $core.Iterable<$core.double>? ventoKmh,
    $core.Iterable<$core.double>? direcaoVentoGraus,
    $core.Iterable<$core.double>? radiacaoSolarWm2,
    $core.Iterable<$core.double>? transmissividadeSolar,
    $core.Iterable<$core.double>? evaporacaoPotencialMmH,
  }) {
    final result = SerieAtmosferaSecagem._();
    if (timestampUtcS != null) result.timestampUtcS.addAll(timestampUtcS);
    if (tempC != null) result.tempC.addAll(tempC);
    if (pontoOrvalhoC != null) result.pontoOrvalhoC.addAll(pontoOrvalhoC);
    if (umidadePct != null) result.umidadePct.addAll(umidadePct);
    if (vpdKpa != null) result.vpdKpa.addAll(vpdKpa);
    if (ventoKmh != null) result.ventoKmh.addAll(ventoKmh);
    if (direcaoVentoGraus != null)
      result.direcaoVentoGraus.addAll(direcaoVentoGraus);
    if (radiacaoSolarWm2 != null)
      result.radiacaoSolarWm2.addAll(radiacaoSolarWm2);
    if (transmissividadeSolar != null)
      result.transmissividadeSolar.addAll(transmissividadeSolar);
    if (evaporacaoPotencialMmH != null)
      result.evaporacaoPotencialMmH.addAll(evaporacaoPotencialMmH);
    return result;
  }

  SerieAtmosferaSecagem._();

  factory SerieAtmosferaSecagem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SerieAtmosferaSecagem()..mergeFromBuffer(data, registry);
  factory SerieAtmosferaSecagem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SerieAtmosferaSecagem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SerieAtmosferaSecagem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: SerieAtmosferaSecagem.$_createMessage)
    ..p<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'timestampUtcS', $pb.PbFieldType.K6)
    ..p<$core.double>(2, _omitFieldNames ? '' : 'tempC', $pb.PbFieldType.KF)
    ..p<$core.double>(
        3, _omitFieldNames ? '' : 'pontoOrvalhoC', $pb.PbFieldType.KF)
    ..p<$core.double>(
        4, _omitFieldNames ? '' : 'umidadePct', $pb.PbFieldType.KF)
    ..p<$core.double>(5, _omitFieldNames ? '' : 'vpdKpa', $pb.PbFieldType.KF)
    ..p<$core.double>(6, _omitFieldNames ? '' : 'ventoKmh', $pb.PbFieldType.KF)
    ..p<$core.double>(
        7, _omitFieldNames ? '' : 'direcaoVentoGraus', $pb.PbFieldType.KF)
    ..p<$core.double>(
        8, _omitFieldNames ? '' : 'radiacaoSolarWm2', $pb.PbFieldType.KF)
    ..p<$core.double>(
        9, _omitFieldNames ? '' : 'transmissividadeSolar', $pb.PbFieldType.KF)
    ..p<$core.double>(
        10, _omitFieldNames ? '' : 'evaporacaoPotencialMmH', $pb.PbFieldType.KF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SerieAtmosferaSecagem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SerieAtmosferaSecagem copyWith(
          void Function(SerieAtmosferaSecagem) updates) =>
      super.copyWith((message) => updates(message as SerieAtmosferaSecagem))
          as SerieAtmosferaSecagem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SerieAtmosferaSecagem() / SerieAtmosferaSecagem.new instead')
  static SerieAtmosferaSecagem create() => SerieAtmosferaSecagem._();
  static $pb.GeneratedMessage $_createMessage() => SerieAtmosferaSecagem._();
  @$core.override
  SerieAtmosferaSecagem createEmptyInstance() => SerieAtmosferaSecagem._();
  @$core.pragma('dart2js:noInline')
  static SerieAtmosferaSecagem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SerieAtmosferaSecagem>(
          SerieAtmosferaSecagem.$_createMessage);
  static SerieAtmosferaSecagem? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$fixnum.Int64> get timestampUtcS => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.double> get tempC => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.double> get pontoOrvalhoC => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.double> get umidadePct => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<$core.double> get vpdKpa => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.double> get ventoKmh => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<$core.double> get direcaoVentoGraus => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<$core.double> get radiacaoSolarWm2 => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<$core.double> get transmissividadeSolar => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<$core.double> get evaporacaoPotencialMmH => $_getList(9);
}

/// Bloco de 6 h de probabilidade calibrada de raios (previsão ONNX).
class BlocoRaiosConsenso6h extends $pb.GeneratedMessage {
  factory BlocoRaiosConsenso6h({
    $fixnum.Int64? inicioUtcS,
    $core.double? probRaio25kmN2,
    $core.double? probRaio15kmN2,
    $core.double? probTempestade25kmN10,
  }) {
    final result = BlocoRaiosConsenso6h._();
    if (inicioUtcS != null) result.inicioUtcS = inicioUtcS;
    if (probRaio25kmN2 != null) result.probRaio25kmN2 = probRaio25kmN2;
    if (probRaio15kmN2 != null) result.probRaio15kmN2 = probRaio15kmN2;
    if (probTempestade25kmN10 != null)
      result.probTempestade25kmN10 = probTempestade25kmN10;
    return result;
  }

  BlocoRaiosConsenso6h._();

  factory BlocoRaiosConsenso6h.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BlocoRaiosConsenso6h()..mergeFromBuffer(data, registry);
  factory BlocoRaiosConsenso6h.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BlocoRaiosConsenso6h()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlocoRaiosConsenso6h',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BlocoRaiosConsenso6h.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'inicioUtcS')
    ..aD(2, _omitFieldNames ? '' : 'probRaio25kmN2',
        protoName: 'prob_raio_25km_n2', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'probRaio15kmN2',
        protoName: 'prob_raio_15km_n2', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'probTempestade25kmN10',
        protoName: 'prob_tempestade_25km_n10', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlocoRaiosConsenso6h clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlocoRaiosConsenso6h copyWith(void Function(BlocoRaiosConsenso6h) updates) =>
      super.copyWith((message) => updates(message as BlocoRaiosConsenso6h))
          as BlocoRaiosConsenso6h;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BlocoRaiosConsenso6h() / BlocoRaiosConsenso6h.new instead')
  static BlocoRaiosConsenso6h create() => BlocoRaiosConsenso6h._();
  static $pb.GeneratedMessage $_createMessage() => BlocoRaiosConsenso6h._();
  @$core.override
  BlocoRaiosConsenso6h createEmptyInstance() => BlocoRaiosConsenso6h._();
  @$core.pragma('dart2js:noInline')
  static BlocoRaiosConsenso6h getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlocoRaiosConsenso6h>(
          BlocoRaiosConsenso6h.$_createMessage);
  static BlocoRaiosConsenso6h? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get inicioUtcS => $_getI64(0);
  @$pb.TagNumber(1)
  set inicioUtcS($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInicioUtcS() => $_has(0);
  @$pb.TagNumber(1)
  void clearInicioUtcS() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get probRaio25kmN2 => $_getN(1);
  @$pb.TagNumber(2)
  set probRaio25kmN2($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProbRaio25kmN2() => $_has(1);
  @$pb.TagNumber(2)
  void clearProbRaio25kmN2() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get probRaio15kmN2 => $_getN(2);
  @$pb.TagNumber(3)
  set probRaio15kmN2($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProbRaio15kmN2() => $_has(2);
  @$pb.TagNumber(3)
  void clearProbRaio15kmN2() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get probTempestade25kmN10 => $_getN(3);
  @$pb.TagNumber(4)
  set probTempestade25kmN10($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProbTempestade25kmN10() => $_has(3);
  @$pb.TagNumber(4)
  void clearProbTempestade25kmN10() => $_clearField(4);
}

/// Resumo diurno (`06:00–18:00 BRT`) de probabilidade calibrada de raios.
class ResumoRaiosDiurno extends $pb.GeneratedMessage {
  factory ResumoRaiosDiurno({
    $core.String? dataLocal,
    $core.double? probRaio25kmN2,
    $core.double? probRaio15kmN2,
    $core.double? probTempestade25kmN10,
  }) {
    final result = ResumoRaiosDiurno._();
    if (dataLocal != null) result.dataLocal = dataLocal;
    if (probRaio25kmN2 != null) result.probRaio25kmN2 = probRaio25kmN2;
    if (probRaio15kmN2 != null) result.probRaio15kmN2 = probRaio15kmN2;
    if (probTempestade25kmN10 != null)
      result.probTempestade25kmN10 = probTempestade25kmN10;
    return result;
  }

  ResumoRaiosDiurno._();

  factory ResumoRaiosDiurno.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoRaiosDiurno()..mergeFromBuffer(data, registry);
  factory ResumoRaiosDiurno.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoRaiosDiurno()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResumoRaiosDiurno',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ResumoRaiosDiurno.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'dataLocal')
    ..aD(2, _omitFieldNames ? '' : 'probRaio25kmN2',
        protoName: 'prob_raio_25km_n2', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'probRaio15kmN2',
        protoName: 'prob_raio_15km_n2', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'probTempestade25kmN10',
        protoName: 'prob_tempestade_25km_n10', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoRaiosDiurno clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoRaiosDiurno copyWith(void Function(ResumoRaiosDiurno) updates) =>
      super.copyWith((message) => updates(message as ResumoRaiosDiurno))
          as ResumoRaiosDiurno;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResumoRaiosDiurno() / ResumoRaiosDiurno.new instead')
  static ResumoRaiosDiurno create() => ResumoRaiosDiurno._();
  static $pb.GeneratedMessage $_createMessage() => ResumoRaiosDiurno._();
  @$core.override
  ResumoRaiosDiurno createEmptyInstance() => ResumoRaiosDiurno._();
  @$core.pragma('dart2js:noInline')
  static ResumoRaiosDiurno getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResumoRaiosDiurno>(
          ResumoRaiosDiurno.$_createMessage);
  static ResumoRaiosDiurno? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get dataLocal => $_getSZ(0);
  @$pb.TagNumber(1)
  set dataLocal($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDataLocal() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataLocal() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get probRaio25kmN2 => $_getN(1);
  @$pb.TagNumber(2)
  set probRaio25kmN2($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProbRaio25kmN2() => $_has(1);
  @$pb.TagNumber(2)
  void clearProbRaio25kmN2() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get probRaio15kmN2 => $_getN(2);
  @$pb.TagNumber(3)
  set probRaio15kmN2($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProbRaio15kmN2() => $_has(2);
  @$pb.TagNumber(3)
  void clearProbRaio15kmN2() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get probTempestade25kmN10 => $_getN(3);
  @$pb.TagNumber(4)
  set probTempestade25kmN10($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProbTempestade25kmN10() => $_has(3);
  @$pb.TagNumber(4)
  void clearProbTempestade25kmN10() => $_clearField(4);
}

/// Consenso climático unificado (5 dias passados + 7 dias futuros) de um pico identificado por `croqui_uid`.
class ConsensoClimaPico extends $pb.GeneratedMessage {
  factory ConsensoClimaPico({
    $core.String? croquiUid,
    $core.String? geradoEm,
    $core.bool? degradado,
    $core.double? chuvaPassada24hMm,
    $core.double? chuvaPassada48hMm,
    $core.double? chuvaPassada72hMm,
    $core.double? chuvaPassada120hMm,
    $core.Iterable<BlocoChuvaObservada6h>? chuvaPassada6h,
    SerieAtmosferaSecagem? atmosferaPassada3h,
    $core.Iterable<BlocoChuvaConsenso6h>? chuvaFutura6h,
    $core.Iterable<DiaChuvaConsenso24h>? chuvaFutura24h,
    SerieAtmosferaSecagem? atmosferaFutura,
    $core.Iterable<BlocoRaiosConsenso6h>? raiosFuturos6h,
    $core.Iterable<ResumoRaiosDiurno>? raiosDiurnos,
  }) {
    final result = ConsensoClimaPico._();
    if (croquiUid != null) result.croquiUid = croquiUid;
    if (geradoEm != null) result.geradoEm = geradoEm;
    if (degradado != null) result.degradado = degradado;
    if (chuvaPassada24hMm != null) result.chuvaPassada24hMm = chuvaPassada24hMm;
    if (chuvaPassada48hMm != null) result.chuvaPassada48hMm = chuvaPassada48hMm;
    if (chuvaPassada72hMm != null) result.chuvaPassada72hMm = chuvaPassada72hMm;
    if (chuvaPassada120hMm != null)
      result.chuvaPassada120hMm = chuvaPassada120hMm;
    if (chuvaPassada6h != null) result.chuvaPassada6h.addAll(chuvaPassada6h);
    if (atmosferaPassada3h != null)
      result.atmosferaPassada3h = atmosferaPassada3h;
    if (chuvaFutura6h != null) result.chuvaFutura6h.addAll(chuvaFutura6h);
    if (chuvaFutura24h != null) result.chuvaFutura24h.addAll(chuvaFutura24h);
    if (atmosferaFutura != null) result.atmosferaFutura = atmosferaFutura;
    if (raiosFuturos6h != null) result.raiosFuturos6h.addAll(raiosFuturos6h);
    if (raiosDiurnos != null) result.raiosDiurnos.addAll(raiosDiurnos);
    return result;
  }

  ConsensoClimaPico._();

  factory ConsensoClimaPico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConsensoClimaPico()..mergeFromBuffer(data, registry);
  factory ConsensoClimaPico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConsensoClimaPico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConsensoClimaPico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ConsensoClimaPico.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'croquiUid')
    ..aOS(2, _omitFieldNames ? '' : 'geradoEm')
    ..aOB(3, _omitFieldNames ? '' : 'degradado')
    ..aD(4, _omitFieldNames ? '' : 'chuvaPassada24hMm',
        protoName: 'chuva_passada_24h_mm', fieldType: $pb.PbFieldType.OF)
    ..aD(5, _omitFieldNames ? '' : 'chuvaPassada48hMm',
        protoName: 'chuva_passada_48h_mm', fieldType: $pb.PbFieldType.OF)
    ..aD(6, _omitFieldNames ? '' : 'chuvaPassada72hMm',
        protoName: 'chuva_passada_72h_mm', fieldType: $pb.PbFieldType.OF)
    ..aD(7, _omitFieldNames ? '' : 'chuvaPassada120hMm',
        protoName: 'chuva_passada_120h_mm', fieldType: $pb.PbFieldType.OF)
    ..pPM<BlocoChuvaObservada6h>(8, _omitFieldNames ? '' : 'chuvaPassada6h',
        protoName: 'chuva_passada_6h',
        subBuilder: BlocoChuvaObservada6h.$_createMessage)
    ..aOM<SerieAtmosferaSecagem>(9, _omitFieldNames ? '' : 'atmosferaPassada3h',
        protoName: 'atmosfera_passada_3h',
        subBuilder: SerieAtmosferaSecagem.$_createMessage)
    ..pPM<BlocoChuvaConsenso6h>(10, _omitFieldNames ? '' : 'chuvaFutura6h',
        protoName: 'chuva_futura_6h',
        subBuilder: BlocoChuvaConsenso6h.$_createMessage)
    ..pPM<DiaChuvaConsenso24h>(11, _omitFieldNames ? '' : 'chuvaFutura24h',
        protoName: 'chuva_futura_24h',
        subBuilder: DiaChuvaConsenso24h.$_createMessage)
    ..aOM<SerieAtmosferaSecagem>(12, _omitFieldNames ? '' : 'atmosferaFutura',
        subBuilder: SerieAtmosferaSecagem.$_createMessage)
    ..pPM<BlocoRaiosConsenso6h>(13, _omitFieldNames ? '' : 'raiosFuturos6h',
        protoName: 'raios_futuros_6h',
        subBuilder: BlocoRaiosConsenso6h.$_createMessage)
    ..pPM<ResumoRaiosDiurno>(14, _omitFieldNames ? '' : 'raiosDiurnos',
        subBuilder: ResumoRaiosDiurno.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConsensoClimaPico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConsensoClimaPico copyWith(void Function(ConsensoClimaPico) updates) =>
      super.copyWith((message) => updates(message as ConsensoClimaPico))
          as ConsensoClimaPico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ConsensoClimaPico() / ConsensoClimaPico.new instead')
  static ConsensoClimaPico create() => ConsensoClimaPico._();
  static $pb.GeneratedMessage $_createMessage() => ConsensoClimaPico._();
  @$core.override
  ConsensoClimaPico createEmptyInstance() => ConsensoClimaPico._();
  @$core.pragma('dart2js:noInline')
  static ConsensoClimaPico getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ConsensoClimaPico>(
          ConsensoClimaPico.$_createMessage);
  static ConsensoClimaPico? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get croquiUid => $_getSZ(0);
  @$pb.TagNumber(1)
  set croquiUid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCroquiUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearCroquiUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get geradoEm => $_getSZ(1);
  @$pb.TagNumber(2)
  set geradoEm($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGeradoEm() => $_has(1);
  @$pb.TagNumber(2)
  void clearGeradoEm() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get degradado => $_getBF(2);
  @$pb.TagNumber(3)
  set degradado($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDegradado() => $_has(2);
  @$pb.TagNumber(3)
  void clearDegradado() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get chuvaPassada24hMm => $_getN(3);
  @$pb.TagNumber(4)
  set chuvaPassada24hMm($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasChuvaPassada24hMm() => $_has(3);
  @$pb.TagNumber(4)
  void clearChuvaPassada24hMm() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get chuvaPassada48hMm => $_getN(4);
  @$pb.TagNumber(5)
  set chuvaPassada48hMm($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasChuvaPassada48hMm() => $_has(4);
  @$pb.TagNumber(5)
  void clearChuvaPassada48hMm() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get chuvaPassada72hMm => $_getN(5);
  @$pb.TagNumber(6)
  set chuvaPassada72hMm($core.double value) => $_setFloat(5, value);
  @$pb.TagNumber(6)
  $core.bool hasChuvaPassada72hMm() => $_has(5);
  @$pb.TagNumber(6)
  void clearChuvaPassada72hMm() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get chuvaPassada120hMm => $_getN(6);
  @$pb.TagNumber(7)
  set chuvaPassada120hMm($core.double value) => $_setFloat(6, value);
  @$pb.TagNumber(7)
  $core.bool hasChuvaPassada120hMm() => $_has(6);
  @$pb.TagNumber(7)
  void clearChuvaPassada120hMm() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<BlocoChuvaObservada6h> get chuvaPassada6h => $_getList(7);

  @$pb.TagNumber(9)
  SerieAtmosferaSecagem get atmosferaPassada3h => $_getN(8);
  @$pb.TagNumber(9)
  set atmosferaPassada3h(SerieAtmosferaSecagem value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasAtmosferaPassada3h() => $_has(8);
  @$pb.TagNumber(9)
  void clearAtmosferaPassada3h() => $_clearField(9);
  @$pb.TagNumber(9)
  SerieAtmosferaSecagem ensureAtmosferaPassada3h() => $_ensure(8);

  @$pb.TagNumber(10)
  $pb.PbList<BlocoChuvaConsenso6h> get chuvaFutura6h => $_getList(9);

  @$pb.TagNumber(11)
  $pb.PbList<DiaChuvaConsenso24h> get chuvaFutura24h => $_getList(10);

  @$pb.TagNumber(12)
  SerieAtmosferaSecagem get atmosferaFutura => $_getN(11);
  @$pb.TagNumber(12)
  set atmosferaFutura(SerieAtmosferaSecagem value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasAtmosferaFutura() => $_has(11);
  @$pb.TagNumber(12)
  void clearAtmosferaFutura() => $_clearField(12);
  @$pb.TagNumber(12)
  SerieAtmosferaSecagem ensureAtmosferaFutura() => $_ensure(11);

  @$pb.TagNumber(13)
  $pb.PbList<BlocoRaiosConsenso6h> get raiosFuturos6h => $_getList(12);

  @$pb.TagNumber(14)
  $pb.PbList<ResumoRaiosDiurno> get raiosDiurnos => $_getList(13);
}

/// Pacote regional equilibrado (`<= 50` picos ordenados por `croqui_uid`) servido na borda R2
/// (`v2/consenso/shards/sXX.binarypb` e espelho `v2/consenso/sem_wn3/shards/sXX.binarypb`).
class ShardConsensoClima extends $pb.GeneratedMessage {
  factory ShardConsensoClima({
    $core.int? shardId,
    $core.String? geradoEm,
    $core.bool? incluiWeathernext3,
    $core.String? versaoModelos,
    $core.Iterable<ConsensoClimaPico>? picos,
  }) {
    final result = ShardConsensoClima._();
    if (shardId != null) result.shardId = shardId;
    if (geradoEm != null) result.geradoEm = geradoEm;
    if (incluiWeathernext3 != null)
      result.incluiWeathernext3 = incluiWeathernext3;
    if (versaoModelos != null) result.versaoModelos = versaoModelos;
    if (picos != null) result.picos.addAll(picos);
    return result;
  }

  ShardConsensoClima._();

  factory ShardConsensoClima.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShardConsensoClima()..mergeFromBuffer(data, registry);
  factory ShardConsensoClima.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShardConsensoClima()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShardConsensoClima',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ShardConsensoClima.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'shardId', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'geradoEm')
    ..aOB(3, _omitFieldNames ? '' : 'incluiWeathernext3',
        protoName: 'inclui_weathernext_3')
    ..aOS(4, _omitFieldNames ? '' : 'versaoModelos')
    ..pPM<ConsensoClimaPico>(5, _omitFieldNames ? '' : 'picos',
        subBuilder: ConsensoClimaPico.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShardConsensoClima clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShardConsensoClima copyWith(void Function(ShardConsensoClima) updates) =>
      super.copyWith((message) => updates(message as ShardConsensoClima))
          as ShardConsensoClima;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ShardConsensoClima() / ShardConsensoClima.new instead')
  static ShardConsensoClima create() => ShardConsensoClima._();
  static $pb.GeneratedMessage $_createMessage() => ShardConsensoClima._();
  @$core.override
  ShardConsensoClima createEmptyInstance() => ShardConsensoClima._();
  @$core.pragma('dart2js:noInline')
  static ShardConsensoClima getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ShardConsensoClima>(
          ShardConsensoClima.$_createMessage);
  static ShardConsensoClima? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get shardId => $_getIZ(0);
  @$pb.TagNumber(1)
  set shardId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasShardId() => $_has(0);
  @$pb.TagNumber(1)
  void clearShardId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get geradoEm => $_getSZ(1);
  @$pb.TagNumber(2)
  set geradoEm($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGeradoEm() => $_has(1);
  @$pb.TagNumber(2)
  void clearGeradoEm() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get incluiWeathernext3 => $_getBF(2);
  @$pb.TagNumber(3)
  set incluiWeathernext3($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncluiWeathernext3() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncluiWeathernext3() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get versaoModelos => $_getSZ(3);
  @$pb.TagNumber(4)
  set versaoModelos($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVersaoModelos() => $_has(3);
  @$pb.TagNumber(4)
  void clearVersaoModelos() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<ConsensoClimaPico> get picos => $_getList(4);
}

/// Resumo diário compacto para visualização de mapa, indexado a partir de `data_inicial_local` na raiz.
class ResumoDiaConsensoMapa extends $pb.GeneratedMessage {
  factory ResumoDiaConsensoMapa({
    $core.double? probChuva2mm,
    $core.double? chuvaMm,
    $core.double? probRaio25kmN2,
    $core.double? tempMinC,
    $core.double? tempMaxC,
  }) {
    final result = ResumoDiaConsensoMapa._();
    if (probChuva2mm != null) result.probChuva2mm = probChuva2mm;
    if (chuvaMm != null) result.chuvaMm = chuvaMm;
    if (probRaio25kmN2 != null) result.probRaio25kmN2 = probRaio25kmN2;
    if (tempMinC != null) result.tempMinC = tempMinC;
    if (tempMaxC != null) result.tempMaxC = tempMaxC;
    return result;
  }

  ResumoDiaConsensoMapa._();

  factory ResumoDiaConsensoMapa.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoDiaConsensoMapa()..mergeFromBuffer(data, registry);
  factory ResumoDiaConsensoMapa.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoDiaConsensoMapa()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResumoDiaConsensoMapa',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ResumoDiaConsensoMapa.$_createMessage)
    ..aD(1, _omitFieldNames ? '' : 'probChuva2mm',
        protoName: 'prob_chuva_2mm', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'chuvaMm', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'probRaio25kmN2',
        protoName: 'prob_raio_25km_n2', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'tempMinC', fieldType: $pb.PbFieldType.OF)
    ..aD(5, _omitFieldNames ? '' : 'tempMaxC', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoDiaConsensoMapa clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoDiaConsensoMapa copyWith(
          void Function(ResumoDiaConsensoMapa) updates) =>
      super.copyWith((message) => updates(message as ResumoDiaConsensoMapa))
          as ResumoDiaConsensoMapa;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResumoDiaConsensoMapa() / ResumoDiaConsensoMapa.new instead')
  static ResumoDiaConsensoMapa create() => ResumoDiaConsensoMapa._();
  static $pb.GeneratedMessage $_createMessage() => ResumoDiaConsensoMapa._();
  @$core.override
  ResumoDiaConsensoMapa createEmptyInstance() => ResumoDiaConsensoMapa._();
  @$core.pragma('dart2js:noInline')
  static ResumoDiaConsensoMapa getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResumoDiaConsensoMapa>(
          ResumoDiaConsensoMapa.$_createMessage);
  static ResumoDiaConsensoMapa? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get probChuva2mm => $_getN(0);
  @$pb.TagNumber(1)
  set probChuva2mm($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProbChuva2mm() => $_has(0);
  @$pb.TagNumber(1)
  void clearProbChuva2mm() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get chuvaMm => $_getN(1);
  @$pb.TagNumber(2)
  set chuvaMm($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasChuvaMm() => $_has(1);
  @$pb.TagNumber(2)
  void clearChuvaMm() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get probRaio25kmN2 => $_getN(2);
  @$pb.TagNumber(3)
  set probRaio25kmN2($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProbRaio25kmN2() => $_has(2);
  @$pb.TagNumber(3)
  void clearProbRaio25kmN2() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get tempMinC => $_getN(3);
  @$pb.TagNumber(4)
  set tempMinC($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTempMinC() => $_has(3);
  @$pb.TagNumber(4)
  void clearTempMinC() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get tempMaxC => $_getN(4);
  @$pb.TagNumber(5)
  set tempMaxC($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTempMaxC() => $_has(4);
  @$pb.TagNumber(5)
  void clearTempMaxC() => $_clearField(5);
}

/// Resumo de consenso no mapa para um pico (`croqui_uid` NanoID 14c) e ponteiro `shard_id`.
class ResumoConsensoPicoMapa extends $pb.GeneratedMessage {
  factory ResumoConsensoPicoMapa({
    $core.String? croquiUid,
    $core.int? shardId,
    $core.double? chuvaPassada24hMm,
    $core.double? chuvaPassada72hMm,
    $core.Iterable<ResumoDiaConsensoMapa>? dias,
  }) {
    final result = ResumoConsensoPicoMapa._();
    if (croquiUid != null) result.croquiUid = croquiUid;
    if (shardId != null) result.shardId = shardId;
    if (chuvaPassada24hMm != null) result.chuvaPassada24hMm = chuvaPassada24hMm;
    if (chuvaPassada72hMm != null) result.chuvaPassada72hMm = chuvaPassada72hMm;
    if (dias != null) result.dias.addAll(dias);
    return result;
  }

  ResumoConsensoPicoMapa._();

  factory ResumoConsensoPicoMapa.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoConsensoPicoMapa()..mergeFromBuffer(data, registry);
  factory ResumoConsensoPicoMapa.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResumoConsensoPicoMapa()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResumoConsensoPicoMapa',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ResumoConsensoPicoMapa.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'croquiUid')
    ..aI(2, _omitFieldNames ? '' : 'shardId', fieldType: $pb.PbFieldType.OU3)
    ..aD(3, _omitFieldNames ? '' : 'chuvaPassada24hMm',
        protoName: 'chuva_passada_24h_mm', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'chuvaPassada72hMm',
        protoName: 'chuva_passada_72h_mm', fieldType: $pb.PbFieldType.OF)
    ..pPM<ResumoDiaConsensoMapa>(5, _omitFieldNames ? '' : 'dias',
        subBuilder: ResumoDiaConsensoMapa.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoConsensoPicoMapa clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResumoConsensoPicoMapa copyWith(
          void Function(ResumoConsensoPicoMapa) updates) =>
      super.copyWith((message) => updates(message as ResumoConsensoPicoMapa))
          as ResumoConsensoPicoMapa;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResumoConsensoPicoMapa() / ResumoConsensoPicoMapa.new instead')
  static ResumoConsensoPicoMapa create() => ResumoConsensoPicoMapa._();
  static $pb.GeneratedMessage $_createMessage() => ResumoConsensoPicoMapa._();
  @$core.override
  ResumoConsensoPicoMapa createEmptyInstance() => ResumoConsensoPicoMapa._();
  @$core.pragma('dart2js:noInline')
  static ResumoConsensoPicoMapa getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResumoConsensoPicoMapa>(
          ResumoConsensoPicoMapa.$_createMessage);
  static ResumoConsensoPicoMapa? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get croquiUid => $_getSZ(0);
  @$pb.TagNumber(1)
  set croquiUid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCroquiUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearCroquiUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get shardId => $_getIZ(1);
  @$pb.TagNumber(2)
  set shardId($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShardId() => $_has(1);
  @$pb.TagNumber(2)
  void clearShardId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get chuvaPassada24hMm => $_getN(2);
  @$pb.TagNumber(3)
  set chuvaPassada24hMm($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChuvaPassada24hMm() => $_has(2);
  @$pb.TagNumber(3)
  void clearChuvaPassada24hMm() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get chuvaPassada72hMm => $_getN(3);
  @$pb.TagNumber(4)
  set chuvaPassada72hMm($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasChuvaPassada72hMm() => $_has(3);
  @$pb.TagNumber(4)
  void clearChuvaPassada72hMm() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<ResumoDiaConsensoMapa> get dias => $_getList(4);
}

/// Manifesto interno Single-Writer gravado pelo `aresta_pipelines` em `v2/meta/estado_consenso*.binarypb`
/// e incorporado pelo `aresta_backend` ao compor `v1/indice.binarypb` e `v1/sem_wn3/indice.binarypb`.
class EstadoConsensoClima extends $pb.GeneratedMessage {
  factory EstadoConsensoClima({
    $core.String? geradoEm,
    $core.String? dataInicialLocal,
    $core.bool? incluiWeathernext3,
    $core.bool? degradado,
    $core.int? totalPilaresAtivos,
    $core.Iterable<$core.String>? fontesAusentes,
    $core.Iterable<SaudeFonteDinamica>? saudeFontes,
    $core.Iterable<MetadadoShardConsenso>? shards,
    $core.Iterable<ResumoConsensoPicoMapa>? resumosPicos,
  }) {
    final result = EstadoConsensoClima._();
    if (geradoEm != null) result.geradoEm = geradoEm;
    if (dataInicialLocal != null) result.dataInicialLocal = dataInicialLocal;
    if (incluiWeathernext3 != null)
      result.incluiWeathernext3 = incluiWeathernext3;
    if (degradado != null) result.degradado = degradado;
    if (totalPilaresAtivos != null)
      result.totalPilaresAtivos = totalPilaresAtivos;
    if (fontesAusentes != null) result.fontesAusentes.addAll(fontesAusentes);
    if (saudeFontes != null) result.saudeFontes.addAll(saudeFontes);
    if (shards != null) result.shards.addAll(shards);
    if (resumosPicos != null) result.resumosPicos.addAll(resumosPicos);
    return result;
  }

  EstadoConsensoClima._();

  factory EstadoConsensoClima.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EstadoConsensoClima()..mergeFromBuffer(data, registry);
  factory EstadoConsensoClima.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EstadoConsensoClima()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EstadoConsensoClima',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: EstadoConsensoClima.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'geradoEm')
    ..aOS(2, _omitFieldNames ? '' : 'dataInicialLocal')
    ..aOB(3, _omitFieldNames ? '' : 'incluiWeathernext3',
        protoName: 'inclui_weathernext_3')
    ..aOB(4, _omitFieldNames ? '' : 'degradado')
    ..aI(5, _omitFieldNames ? '' : 'totalPilaresAtivos')
    ..pPS(6, _omitFieldNames ? '' : 'fontesAusentes')
    ..pPM<SaudeFonteDinamica>(7, _omitFieldNames ? '' : 'saudeFontes',
        subBuilder: SaudeFonteDinamica.$_createMessage)
    ..pPM<MetadadoShardConsenso>(8, _omitFieldNames ? '' : 'shards',
        subBuilder: MetadadoShardConsenso.$_createMessage)
    ..pPM<ResumoConsensoPicoMapa>(9, _omitFieldNames ? '' : 'resumosPicos',
        subBuilder: ResumoConsensoPicoMapa.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EstadoConsensoClima clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EstadoConsensoClima copyWith(void Function(EstadoConsensoClima) updates) =>
      super.copyWith((message) => updates(message as EstadoConsensoClima))
          as EstadoConsensoClima;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use EstadoConsensoClima() / EstadoConsensoClima.new instead')
  static EstadoConsensoClima create() => EstadoConsensoClima._();
  static $pb.GeneratedMessage $_createMessage() => EstadoConsensoClima._();
  @$core.override
  EstadoConsensoClima createEmptyInstance() => EstadoConsensoClima._();
  @$core.pragma('dart2js:noInline')
  static EstadoConsensoClima getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EstadoConsensoClima>(
          EstadoConsensoClima.$_createMessage);
  static EstadoConsensoClima? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get geradoEm => $_getSZ(0);
  @$pb.TagNumber(1)
  set geradoEm($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGeradoEm() => $_has(0);
  @$pb.TagNumber(1)
  void clearGeradoEm() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get dataInicialLocal => $_getSZ(1);
  @$pb.TagNumber(2)
  set dataInicialLocal($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDataInicialLocal() => $_has(1);
  @$pb.TagNumber(2)
  void clearDataInicialLocal() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get incluiWeathernext3 => $_getBF(2);
  @$pb.TagNumber(3)
  set incluiWeathernext3($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncluiWeathernext3() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncluiWeathernext3() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get degradado => $_getBF(3);
  @$pb.TagNumber(4)
  set degradado($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDegradado() => $_has(3);
  @$pb.TagNumber(4)
  void clearDegradado() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get totalPilaresAtivos => $_getIZ(4);
  @$pb.TagNumber(5)
  set totalPilaresAtivos($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTotalPilaresAtivos() => $_has(4);
  @$pb.TagNumber(5)
  void clearTotalPilaresAtivos() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get fontesAusentes => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<SaudeFonteDinamica> get saudeFontes => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<MetadadoShardConsenso> get shards => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<ResumoConsensoPicoMapa> get resumosPicos => $_getList(8);
}

/// Índice dinâmico global servido em borda (`https://dinamico.arestaclimb.com/v1/indice.binarypb`
/// e espelho territorial `https://dinamico.arestaclimb.com/v1/sem_wn3/indice.binarypb`).
class IndiceDinamico extends $pb.GeneratedMessage {
  factory IndiceDinamico({
    $core.String? geradoEm,
    $core.Iterable<BolhaChuvaDinamica>? bolhasChuva,
    $core.Iterable<BolhaIncendioDinamica>? bolhasIncendio,
    $core.Iterable<Chuva24hPicoDinamico>? chuva24hPorPico,
    $core.Iterable<$core.String>? picosSobRadar,
    $core.Iterable<SaudeFonteDinamica>? saudeFontes,
    $core.Iterable<ResumoDinamicoPico>? resumosPicos,
    $core.String? consensoGeradoEm,
    $core.String? consensoDataInicialLocal,
    $core.bool? consensoDegradado,
    $core.Iterable<MetadadoShardConsenso>? shardsConsenso,
    $core.Iterable<ResumoConsensoPicoMapa>? consensosPicos,
  }) {
    final result = IndiceDinamico._();
    if (geradoEm != null) result.geradoEm = geradoEm;
    if (bolhasChuva != null) result.bolhasChuva.addAll(bolhasChuva);
    if (bolhasIncendio != null) result.bolhasIncendio.addAll(bolhasIncendio);
    if (chuva24hPorPico != null) result.chuva24hPorPico.addAll(chuva24hPorPico);
    if (picosSobRadar != null) result.picosSobRadar.addAll(picosSobRadar);
    if (saudeFontes != null) result.saudeFontes.addAll(saudeFontes);
    if (resumosPicos != null) result.resumosPicos.addAll(resumosPicos);
    if (consensoGeradoEm != null) result.consensoGeradoEm = consensoGeradoEm;
    if (consensoDataInicialLocal != null)
      result.consensoDataInicialLocal = consensoDataInicialLocal;
    if (consensoDegradado != null) result.consensoDegradado = consensoDegradado;
    if (shardsConsenso != null) result.shardsConsenso.addAll(shardsConsenso);
    if (consensosPicos != null) result.consensosPicos.addAll(consensosPicos);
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
    ..aOS(8, _omitFieldNames ? '' : 'consensoGeradoEm')
    ..aOS(9, _omitFieldNames ? '' : 'consensoDataInicialLocal')
    ..aOB(10, _omitFieldNames ? '' : 'consensoDegradado')
    ..pPM<MetadadoShardConsenso>(11, _omitFieldNames ? '' : 'shardsConsenso',
        subBuilder: MetadadoShardConsenso.$_createMessage)
    ..pPM<ResumoConsensoPicoMapa>(12, _omitFieldNames ? '' : 'consensosPicos',
        subBuilder: ResumoConsensoPicoMapa.$_createMessage)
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

  @$pb.TagNumber(8)
  $core.String get consensoGeradoEm => $_getSZ(7);
  @$pb.TagNumber(8)
  set consensoGeradoEm($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasConsensoGeradoEm() => $_has(7);
  @$pb.TagNumber(8)
  void clearConsensoGeradoEm() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get consensoDataInicialLocal => $_getSZ(8);
  @$pb.TagNumber(9)
  set consensoDataInicialLocal($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasConsensoDataInicialLocal() => $_has(8);
  @$pb.TagNumber(9)
  void clearConsensoDataInicialLocal() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get consensoDegradado => $_getBF(9);
  @$pb.TagNumber(10)
  set consensoDegradado($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasConsensoDegradado() => $_has(9);
  @$pb.TagNumber(10)
  void clearConsensoDegradado() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<MetadadoShardConsenso> get shardsConsenso => $_getList(10);

  @$pb.TagNumber(12)
  $pb.PbList<ResumoConsensoPicoMapa> get consensosPicos => $_getList(11);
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
