// This is a generated file - do not edit.
//
// Generated from picos_parceiros.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// Ponto público de escalada cadastrado por parceiro (fora de `database/`),
/// identificado permanentemente por NanoID de 14 caracteres (`uid`).
class PicoParceiro extends $pb.GeneratedMessage {
  factory PicoParceiro({
    $core.String? uid,
    $core.String? nome,
    $core.String? cidade,
    $core.String? estado,
    $core.String? paisIso2,
    $core.double? latitude,
    $core.double? longitude,
    $core.double? altitudeM,
    $core.String? origem,
  }) {
    final result = PicoParceiro._();
    if (uid != null) result.uid = uid;
    if (nome != null) result.nome = nome;
    if (cidade != null) result.cidade = cidade;
    if (estado != null) result.estado = estado;
    if (paisIso2 != null) result.paisIso2 = paisIso2;
    if (latitude != null) result.latitude = latitude;
    if (longitude != null) result.longitude = longitude;
    if (altitudeM != null) result.altitudeM = altitudeM;
    if (origem != null) result.origem = origem;
    return result;
  }

  PicoParceiro._();

  factory PicoParceiro.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PicoParceiro()..mergeFromBuffer(data, registry);
  factory PicoParceiro.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PicoParceiro()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PicoParceiro',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PicoParceiro.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uid')
    ..aOS(2, _omitFieldNames ? '' : 'nome')
    ..aOS(3, _omitFieldNames ? '' : 'cidade')
    ..aOS(4, _omitFieldNames ? '' : 'estado')
    ..aOS(5, _omitFieldNames ? '' : 'paisIso2')
    ..aD(6, _omitFieldNames ? '' : 'latitude')
    ..aD(7, _omitFieldNames ? '' : 'longitude')
    ..aD(8, _omitFieldNames ? '' : 'altitudeM', fieldType: $pb.PbFieldType.OF)
    ..aOS(9, _omitFieldNames ? '' : 'origem')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PicoParceiro clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PicoParceiro copyWith(void Function(PicoParceiro) updates) =>
      super.copyWith((message) => updates(message as PicoParceiro))
          as PicoParceiro;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PicoParceiro() / PicoParceiro.new instead')
  static PicoParceiro create() => PicoParceiro._();
  static $pb.GeneratedMessage $_createMessage() => PicoParceiro._();
  @$core.override
  PicoParceiro createEmptyInstance() => PicoParceiro._();
  @$core.pragma('dart2js:noInline')
  static PicoParceiro getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PicoParceiro>(
          PicoParceiro.$_createMessage);
  static PicoParceiro? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get uid => $_getSZ(0);
  @$pb.TagNumber(1)
  set uid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get nome => $_getSZ(1);
  @$pb.TagNumber(2)
  set nome($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNome() => $_has(1);
  @$pb.TagNumber(2)
  void clearNome() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cidade => $_getSZ(2);
  @$pb.TagNumber(3)
  set cidade($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCidade() => $_has(2);
  @$pb.TagNumber(3)
  void clearCidade() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get estado => $_getSZ(3);
  @$pb.TagNumber(4)
  set estado($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEstado() => $_has(3);
  @$pb.TagNumber(4)
  void clearEstado() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get paisIso2 => $_getSZ(4);
  @$pb.TagNumber(5)
  set paisIso2($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPaisIso2() => $_has(4);
  @$pb.TagNumber(5)
  void clearPaisIso2() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get latitude => $_getN(5);
  @$pb.TagNumber(6)
  set latitude($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLatitude() => $_has(5);
  @$pb.TagNumber(6)
  void clearLatitude() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get longitude => $_getN(6);
  @$pb.TagNumber(7)
  set longitude($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLongitude() => $_has(6);
  @$pb.TagNumber(7)
  void clearLongitude() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get altitudeM => $_getN(7);
  @$pb.TagNumber(8)
  set altitudeM($core.double value) => $_setFloat(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAltitudeM() => $_has(7);
  @$pb.TagNumber(8)
  void clearAltitudeM() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get origem => $_getSZ(8);
  @$pb.TagNumber(9)
  set origem($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasOrigem() => $_has(8);
  @$pb.TagNumber(9)
  void clearOrigem() => $_clearField(9);
}

/// Catálogo compilado de picos parceiros publicado em
/// `https://serving.arestaclimb.com/{versao_serving}/picos_parceiros.binarypb` (PMA-0068).
class CatalogoPicosParceiros extends $pb.GeneratedMessage {
  factory CatalogoPicosParceiros({
    $core.String? geradoEm,
    $core.Iterable<PicoParceiro>? picos,
  }) {
    final result = CatalogoPicosParceiros._();
    if (geradoEm != null) result.geradoEm = geradoEm;
    if (picos != null) result.picos.addAll(picos);
    return result;
  }

  CatalogoPicosParceiros._();

  factory CatalogoPicosParceiros.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CatalogoPicosParceiros()..mergeFromBuffer(data, registry);
  factory CatalogoPicosParceiros.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CatalogoPicosParceiros()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CatalogoPicosParceiros',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: CatalogoPicosParceiros.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'geradoEm')
    ..pPM<PicoParceiro>(2, _omitFieldNames ? '' : 'picos',
        subBuilder: PicoParceiro.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CatalogoPicosParceiros clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CatalogoPicosParceiros copyWith(
          void Function(CatalogoPicosParceiros) updates) =>
      super.copyWith((message) => updates(message as CatalogoPicosParceiros))
          as CatalogoPicosParceiros;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CatalogoPicosParceiros() / CatalogoPicosParceiros.new instead')
  static CatalogoPicosParceiros create() => CatalogoPicosParceiros._();
  static $pb.GeneratedMessage $_createMessage() => CatalogoPicosParceiros._();
  @$core.override
  CatalogoPicosParceiros createEmptyInstance() => CatalogoPicosParceiros._();
  @$core.pragma('dart2js:noInline')
  static CatalogoPicosParceiros getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CatalogoPicosParceiros>(
          CatalogoPicosParceiros.$_createMessage);
  static CatalogoPicosParceiros? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get geradoEm => $_getSZ(0);
  @$pb.TagNumber(1)
  set geradoEm($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGeradoEm() => $_has(0);
  @$pb.TagNumber(1)
  void clearGeradoEm() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<PicoParceiro> get picos => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
