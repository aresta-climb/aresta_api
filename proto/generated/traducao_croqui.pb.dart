// This is a generated file - do not edit.
//
// Generated from traducao_croqui.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'traducao_croqui.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'traducao_croqui.pbenum.dart';

/// Origem editorial agregada de um pacote compilado de tradução de croqui (PEA-0023).
class OrigemTraducaoPacote extends $pb.GeneratedMessage {
  factory OrigemTraducaoPacote() => OrigemTraducaoPacote._();

  OrigemTraducaoPacote._();

  factory OrigemTraducaoPacote.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OrigemTraducaoPacote()..mergeFromBuffer(data, registry);
  factory OrigemTraducaoPacote.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OrigemTraducaoPacote()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OrigemTraducaoPacote',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: OrigemTraducaoPacote.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OrigemTraducaoPacote clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OrigemTraducaoPacote copyWith(void Function(OrigemTraducaoPacote) updates) =>
      super.copyWith((message) => updates(message as OrigemTraducaoPacote))
          as OrigemTraducaoPacote;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use OrigemTraducaoPacote() / OrigemTraducaoPacote.new instead')
  static OrigemTraducaoPacote create() => OrigemTraducaoPacote._();
  static $pb.GeneratedMessage $_createMessage() => OrigemTraducaoPacote._();
  @$core.override
  OrigemTraducaoPacote createEmptyInstance() => OrigemTraducaoPacote._();
  @$core.pragma('dart2js:noInline')
  static OrigemTraducaoPacote getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OrigemTraducaoPacote>(
          OrigemTraducaoPacote.$_createMessage);
  static OrigemTraducaoPacote? _defaultInstance;
}

/// Metadados pré-computados gerados na compilação do pacote de tradução de um croqui.
/// Permite ao aplicativo exibir transparência editorial sem carregar metadados repetidos por campo.
class PrecomputadosTraducaoCroqui extends $pb.GeneratedMessage {
  factory PrecomputadosTraducaoCroqui({
    OrigemTraducaoPacote_Enum? origemGeral,
    $core.bool? contemTraducaoDesatualizada,
    $core.int? totalCamposTraduzidos,
    $core.int? totalCamposDesatualizados,
  }) {
    final result = PrecomputadosTraducaoCroqui._();
    if (origemGeral != null) result.origemGeral = origemGeral;
    if (contemTraducaoDesatualizada != null)
      result.contemTraducaoDesatualizada = contemTraducaoDesatualizada;
    if (totalCamposTraduzidos != null)
      result.totalCamposTraduzidos = totalCamposTraduzidos;
    if (totalCamposDesatualizados != null)
      result.totalCamposDesatualizados = totalCamposDesatualizados;
    return result;
  }

  PrecomputadosTraducaoCroqui._();

  factory PrecomputadosTraducaoCroqui.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosTraducaoCroqui()..mergeFromBuffer(data, registry);
  factory PrecomputadosTraducaoCroqui.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosTraducaoCroqui()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrecomputadosTraducaoCroqui',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PrecomputadosTraducaoCroqui.$_createMessage)
    ..aE<OrigemTraducaoPacote_Enum>(1, _omitFieldNames ? '' : 'origemGeral',
        enumValues: OrigemTraducaoPacote_Enum.values)
    ..aOB(2, _omitFieldNames ? '' : 'contemTraducaoDesatualizada')
    ..aI(3, _omitFieldNames ? '' : 'totalCamposTraduzidos')
    ..aI(4, _omitFieldNames ? '' : 'totalCamposDesatualizados')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosTraducaoCroqui clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosTraducaoCroqui copyWith(
          void Function(PrecomputadosTraducaoCroqui) updates) =>
      super.copyWith(
              (message) => updates(message as PrecomputadosTraducaoCroqui))
          as PrecomputadosTraducaoCroqui;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrecomputadosTraducaoCroqui() / PrecomputadosTraducaoCroqui.new instead')
  static PrecomputadosTraducaoCroqui create() =>
      PrecomputadosTraducaoCroqui._();
  static $pb.GeneratedMessage $_createMessage() =>
      PrecomputadosTraducaoCroqui._();
  @$core.override
  PrecomputadosTraducaoCroqui createEmptyInstance() =>
      PrecomputadosTraducaoCroqui._();
  @$core.pragma('dart2js:noInline')
  static PrecomputadosTraducaoCroqui getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrecomputadosTraducaoCroqui>(
          PrecomputadosTraducaoCroqui.$_createMessage);
  static PrecomputadosTraducaoCroqui? _defaultInstance;

  /// Classificação editorial agregada do pacote (totalmente humana, mista ou totalmente IA).
  @$pb.TagNumber(1)
  OrigemTraducaoPacote_Enum get origemGeral => $_getN(0);
  @$pb.TagNumber(1)
  set origemGeral(OrigemTraducaoPacote_Enum value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOrigemGeral() => $_has(0);
  @$pb.TagNumber(1)
  void clearOrigemGeral() => $_clearField(1);

  /// Verdadeiro quando ao menos um campo traduzido diverge do hash atual do texto original no build.
  @$pb.TagNumber(2)
  $core.bool get contemTraducaoDesatualizada => $_getBF(1);
  @$pb.TagNumber(2)
  set contemTraducaoDesatualizada($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContemTraducaoDesatualizada() => $_has(1);
  @$pb.TagNumber(2)
  void clearContemTraducaoDesatualizada() => $_clearField(2);

  /// Quantidade total de campos traduzidos presentes neste pacote.
  @$pb.TagNumber(3)
  $core.int get totalCamposTraduzidos => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalCamposTraduzidos($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalCamposTraduzidos() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalCamposTraduzidos() => $_clearField(3);

  /// Quantidade de campos traduzidos que estavam desatualizados em relação ao original no build.
  @$pb.TagNumber(4)
  $core.int get totalCamposDesatualizados => $_getIZ(3);
  @$pb.TagNumber(4)
  set totalCamposDesatualizados($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTotalCamposDesatualizados() => $_has(3);
  @$pb.TagNumber(4)
  void clearTotalCamposDesatualizados() => $_clearField(4);
}

/// Conjunto enxuto de campos traduzidos de uma entidade identificada por seu uid NanoID 14c.
class TraducaoEntidade extends $pb.GeneratedMessage {
  factory TraducaoEntidade({
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? campos,
  }) {
    final result = TraducaoEntidade._();
    if (campos != null) result.campos.addEntries(campos);
    return result;
  }

  TraducaoEntidade._();

  factory TraducaoEntidade.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TraducaoEntidade()..mergeFromBuffer(data, registry);
  factory TraducaoEntidade.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TraducaoEntidade()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TraducaoEntidade',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: TraducaoEntidade.$_createMessage)
    ..m<$core.String, $core.String>(1, _omitFieldNames ? '' : 'campos',
        entryClassName: 'TraducaoEntidade.CamposEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('aresta'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TraducaoEntidade clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TraducaoEntidade copyWith(void Function(TraducaoEntidade) updates) =>
      super.copyWith((message) => updates(message as TraducaoEntidade))
          as TraducaoEntidade;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TraducaoEntidade() / TraducaoEntidade.new instead')
  static TraducaoEntidade create() => TraducaoEntidade._();
  static $pb.GeneratedMessage $_createMessage() => TraducaoEntidade._();
  @$core.override
  TraducaoEntidade createEmptyInstance() => TraducaoEntidade._();
  @$core.pragma('dart2js:noInline')
  static TraducaoEntidade getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TraducaoEntidade>(
          TraducaoEntidade.$_createMessage);
  static TraducaoEntidade? _defaultInstance;

  /// Chave: nome canônico do campo traduzível (ex.: "resumo", "paginas.regras.conteudo", "descricao").
  /// Valor: texto traduzido no idioma alvo (Markdown ou texto simples, conforme o campo original).
  @$pb.TagNumber(1)
  $pb.PbMap<$core.String, $core.String> get campos => $_getMap(0);
}

/// Pacote binário leve contendo todas as traduções de um croqui para um único idioma.
/// Servido no R2 em `<croqui_id>/traducoes/<idioma>.binarypb`, listado em `Croqui.arquivos_externos`
/// (com SHA-256) e anunciado em `Croqui.precomputados.idiomas_traducao_disponiveis`.
class PacoteTraducaoCroqui extends $pb.GeneratedMessage {
  factory PacoteTraducaoCroqui({
    $core.String? croquiUid,
    $core.String? idioma,
    $core.String? idiomaOriginal,
    PrecomputadosTraducaoCroqui? precomputados,
    $core.Iterable<$core.MapEntry<$core.String, TraducaoEntidade>>? entidades,
  }) {
    final result = PacoteTraducaoCroqui._();
    if (croquiUid != null) result.croquiUid = croquiUid;
    if (idioma != null) result.idioma = idioma;
    if (idiomaOriginal != null) result.idiomaOriginal = idiomaOriginal;
    if (precomputados != null) result.precomputados = precomputados;
    if (entidades != null) result.entidades.addEntries(entidades);
    return result;
  }

  PacoteTraducaoCroqui._();

  factory PacoteTraducaoCroqui.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PacoteTraducaoCroqui()..mergeFromBuffer(data, registry);
  factory PacoteTraducaoCroqui.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PacoteTraducaoCroqui()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PacoteTraducaoCroqui',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PacoteTraducaoCroqui.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'croquiUid')
    ..aOS(2, _omitFieldNames ? '' : 'idioma')
    ..aOS(3, _omitFieldNames ? '' : 'idiomaOriginal')
    ..aOM<PrecomputadosTraducaoCroqui>(
        4, _omitFieldNames ? '' : 'precomputados',
        subBuilder: PrecomputadosTraducaoCroqui.$_createMessage)
    ..m<$core.String, TraducaoEntidade>(5, _omitFieldNames ? '' : 'entidades',
        entryClassName: 'PacoteTraducaoCroqui.EntidadesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OM,
        valueCreator: TraducaoEntidade.$_createMessage,
        valueDefaultOrMaker: TraducaoEntidade.getDefault,
        packageName: const $pb.PackageName('aresta'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PacoteTraducaoCroqui clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PacoteTraducaoCroqui copyWith(void Function(PacoteTraducaoCroqui) updates) =>
      super.copyWith((message) => updates(message as PacoteTraducaoCroqui))
          as PacoteTraducaoCroqui;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PacoteTraducaoCroqui() / PacoteTraducaoCroqui.new instead')
  static PacoteTraducaoCroqui create() => PacoteTraducaoCroqui._();
  static $pb.GeneratedMessage $_createMessage() => PacoteTraducaoCroqui._();
  @$core.override
  PacoteTraducaoCroqui createEmptyInstance() => PacoteTraducaoCroqui._();
  @$core.pragma('dart2js:noInline')
  static PacoteTraducaoCroqui getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PacoteTraducaoCroqui>(
          PacoteTraducaoCroqui.$_createMessage);
  static PacoteTraducaoCroqui? _defaultInstance;

  /// UID NanoID 14c do Croqui correspondente.
  @$pb.TagNumber(1)
  $core.String get croquiUid => $_getSZ(0);
  @$pb.TagNumber(1)
  set croquiUid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCroquiUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearCroquiUid() => $_clearField(1);

  /// Tag IETF BCP 47 canônica do idioma deste pacote (ex.: "pt-BR", "en", "ja", "ar").
  @$pb.TagNumber(2)
  $core.String get idioma => $_getSZ(1);
  @$pb.TagNumber(2)
  set idioma($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIdioma() => $_has(1);
  @$pb.TagNumber(2)
  void clearIdioma() => $_clearField(2);

  /// Tag IETF BCP 47 do idioma original do croqui no momento da compilação (ex.: "pt-BR").
  @$pb.TagNumber(3)
  $core.String get idiomaOriginal => $_getSZ(2);
  @$pb.TagNumber(3)
  set idiomaOriginal($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIdiomaOriginal() => $_has(2);
  @$pb.TagNumber(3)
  void clearIdiomaOriginal() => $_clearField(3);

  /// Metadados pré-computados gerados na compilação (origem agregada e sinalizador de desatualização).
  @$pb.TagNumber(4)
  PrecomputadosTraducaoCroqui get precomputados => $_getN(3);
  @$pb.TagNumber(4)
  set precomputados(PrecomputadosTraducaoCroqui value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPrecomputados() => $_has(3);
  @$pb.TagNumber(4)
  void clearPrecomputados() => $_clearField(4);
  @$pb.TagNumber(4)
  PrecomputadosTraducaoCroqui ensurePrecomputados() => $_ensure(3);

  /// Mapa indexado pelo uid NanoID 14c de cada entidade traduzível.
  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, TraducaoEntidade> get entidades => $_getMap(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
