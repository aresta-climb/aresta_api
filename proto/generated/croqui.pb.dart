// This is a generated file - do not edit.
//
// Generated from croqui.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'beta.pb.dart' as $0;
import 'croqui.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'croqui.pbenum.dart';

/// Especifica onde o conteúdo de campos do tipo string ou bytes está localizado.
class TipoConteudo extends $pb.GeneratedMessage {
  factory TipoConteudo() => TipoConteudo._();

  TipoConteudo._();

  factory TipoConteudo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoConteudo()..mergeFromBuffer(data, registry);
  factory TipoConteudo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoConteudo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TipoConteudo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: TipoConteudo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoConteudo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoConteudo copyWith(void Function(TipoConteudo) updates) =>
      super.copyWith((message) => updates(message as TipoConteudo))
          as TipoConteudo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TipoConteudo() / TipoConteudo.new instead')
  static TipoConteudo create() => TipoConteudo._();
  static $pb.GeneratedMessage $_createMessage() => TipoConteudo._();
  @$core.override
  TipoConteudo createEmptyInstance() => TipoConteudo._();
  @$core.pragma('dart2js:noInline')
  static TipoConteudo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TipoConteudo>(
          TipoConteudo.$_createMessage);
  static TipoConteudo? _defaultInstance;
}

/// Representa a forma de organização de um campo no editor de formulário.
class CampoFormatoUi extends $pb.GeneratedMessage {
  factory CampoFormatoUi() => CampoFormatoUi._();

  CampoFormatoUi._();

  factory CampoFormatoUi.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CampoFormatoUi()..mergeFromBuffer(data, registry);
  factory CampoFormatoUi.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CampoFormatoUi()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CampoFormatoUi',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: CampoFormatoUi.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CampoFormatoUi clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CampoFormatoUi copyWith(void Function(CampoFormatoUi) updates) =>
      super.copyWith((message) => updates(message as CampoFormatoUi))
          as CampoFormatoUi;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CampoFormatoUi() / CampoFormatoUi.new instead')
  static CampoFormatoUi create() => CampoFormatoUi._();
  static $pb.GeneratedMessage $_createMessage() => CampoFormatoUi._();
  @$core.override
  CampoFormatoUi createEmptyInstance() => CampoFormatoUi._();
  @$core.pragma('dart2js:noInline')
  static CampoFormatoUi getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CampoFormatoUi>(
          CampoFormatoUi.$_createMessage);
  static CampoFormatoUi? _defaultInstance;
}

/// Representa a forma de exibição/organização de uma mensagem no editor de formulário.
class MensagemFormatoUi extends $pb.GeneratedMessage {
  factory MensagemFormatoUi() => MensagemFormatoUi._();

  MensagemFormatoUi._();

  factory MensagemFormatoUi.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MensagemFormatoUi()..mergeFromBuffer(data, registry);
  factory MensagemFormatoUi.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MensagemFormatoUi()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MensagemFormatoUi',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: MensagemFormatoUi.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MensagemFormatoUi clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MensagemFormatoUi copyWith(void Function(MensagemFormatoUi) updates) =>
      super.copyWith((message) => updates(message as MensagemFormatoUi))
          as MensagemFormatoUi;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MensagemFormatoUi() / MensagemFormatoUi.new instead')
  static MensagemFormatoUi create() => MensagemFormatoUi._();
  static $pb.GeneratedMessage $_createMessage() => MensagemFormatoUi._();
  @$core.override
  MensagemFormatoUi createEmptyInstance() => MensagemFormatoUi._();
  @$core.pragma('dart2js:noInline')
  static MensagemFormatoUi getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MensagemFormatoUi>(
          MensagemFormatoUi.$_createMessage);
  static MensagemFormatoUi? _defaultInstance;
}

/// Representa se o croqui tem desenhos extraíveis do PDF.
/// Isso indica se as linhas do croqui podem ser extraídas do PDF como desenho vetorial, o que resulta
/// em extrações de PDF de mais alta qualidade.
class Croqui_StatusDesenhoExtraivel extends $pb.GeneratedMessage {
  factory Croqui_StatusDesenhoExtraivel() => Croqui_StatusDesenhoExtraivel._();

  Croqui_StatusDesenhoExtraivel._();

  factory Croqui_StatusDesenhoExtraivel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Croqui_StatusDesenhoExtraivel()..mergeFromBuffer(data, registry);
  factory Croqui_StatusDesenhoExtraivel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Croqui_StatusDesenhoExtraivel()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Croqui.StatusDesenhoExtraivel',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Croqui_StatusDesenhoExtraivel.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Croqui_StatusDesenhoExtraivel clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Croqui_StatusDesenhoExtraivel copyWith(
          void Function(Croqui_StatusDesenhoExtraivel) updates) =>
      super.copyWith(
              (message) => updates(message as Croqui_StatusDesenhoExtraivel))
          as Croqui_StatusDesenhoExtraivel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use Croqui_StatusDesenhoExtraivel() / Croqui_StatusDesenhoExtraivel.new instead')
  static Croqui_StatusDesenhoExtraivel create() =>
      Croqui_StatusDesenhoExtraivel._();
  static $pb.GeneratedMessage $_createMessage() =>
      Croqui_StatusDesenhoExtraivel._();
  @$core.override
  Croqui_StatusDesenhoExtraivel createEmptyInstance() =>
      Croqui_StatusDesenhoExtraivel._();
  @$core.pragma('dart2js:noInline')
  static Croqui_StatusDesenhoExtraivel getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Croqui_StatusDesenhoExtraivel>(
          Croqui_StatusDesenhoExtraivel.$_createMessage);
  static Croqui_StatusDesenhoExtraivel? _defaultInstance;
}

/// Representa um croqui de escalada unificado para um local específico.
/// NEXT_ID: 35
class Croqui extends $pb.GeneratedMessage {
  factory Croqui({
    $core.String? id,
    $core.String? nome,
    @$core.Deprecated('This field is deprecated.') $core.String? descricao,
    $core.Iterable<$core.String>? creditos,
    @$core.Deprecated('This field is deprecated.') $core.Iterable<Pico>? picos,
    $core.Iterable<ArquivoExterno>? arquivosExternos,
    $core.String? caminhoThumbnail,
    $core.bool? revisadoManualmente,
    $core.bool? revisadoBoundingCircle,
    Croqui_StatusDesenhoExtraivel_Enum? statusDesenhoExtraivel,
    @$core.Deprecated('This field is deprecated.')
    $core.Iterable<Botao>? botoes,
    $core.int? ultimaMigracao,
    $core.bool? publicarCroqui,
    $core.String? uid,
    ArquivoCuradoriaBetas? curadoriaBetas,
    $core.String? cidade,
    $core.String? estado,
    $core.String? resumo,
    Coordenada? localizacao,
    $core.String? urlGoogleMaps,
    ArquivoMapas? mapasGerais,
    ArquivoMapaNavegacao? mapaNavegacao,
    $core.Iterable<SetorOuGrupo>? setoresOuGrupos,
    $core.String? nomeAssociacao,
    $core.String? urlFiliacaoAssociacao,
    $core.String? chavePixManutencao,
    $core.Iterable<Patrocinador>? patrocinadores,
    PrecomputadosCroqui? precomputados,
    ArquivoMalhaEstrada? malhaEstrada,
    PaginasCroqui? paginas,
    $core.String? idiomaOriginal,
  }) {
    final result = Croqui._();
    if (id != null) result.id = id;
    if (nome != null) result.nome = nome;
    if (descricao != null) result.descricao = descricao;
    if (creditos != null) result.creditos.addAll(creditos);
    if (picos != null) result.picos.addAll(picos);
    if (arquivosExternos != null)
      result.arquivosExternos.addAll(arquivosExternos);
    if (caminhoThumbnail != null) result.caminhoThumbnail = caminhoThumbnail;
    if (revisadoManualmente != null)
      result.revisadoManualmente = revisadoManualmente;
    if (revisadoBoundingCircle != null)
      result.revisadoBoundingCircle = revisadoBoundingCircle;
    if (statusDesenhoExtraivel != null)
      result.statusDesenhoExtraivel = statusDesenhoExtraivel;
    if (botoes != null) result.botoes.addAll(botoes);
    if (ultimaMigracao != null) result.ultimaMigracao = ultimaMigracao;
    if (publicarCroqui != null) result.publicarCroqui = publicarCroqui;
    if (uid != null) result.uid = uid;
    if (curadoriaBetas != null) result.curadoriaBetas = curadoriaBetas;
    if (cidade != null) result.cidade = cidade;
    if (estado != null) result.estado = estado;
    if (resumo != null) result.resumo = resumo;
    if (localizacao != null) result.localizacao = localizacao;
    if (urlGoogleMaps != null) result.urlGoogleMaps = urlGoogleMaps;
    if (mapasGerais != null) result.mapasGerais = mapasGerais;
    if (mapaNavegacao != null) result.mapaNavegacao = mapaNavegacao;
    if (setoresOuGrupos != null) result.setoresOuGrupos.addAll(setoresOuGrupos);
    if (nomeAssociacao != null) result.nomeAssociacao = nomeAssociacao;
    if (urlFiliacaoAssociacao != null)
      result.urlFiliacaoAssociacao = urlFiliacaoAssociacao;
    if (chavePixManutencao != null)
      result.chavePixManutencao = chavePixManutencao;
    if (patrocinadores != null) result.patrocinadores.addAll(patrocinadores);
    if (precomputados != null) result.precomputados = precomputados;
    if (malhaEstrada != null) result.malhaEstrada = malhaEstrada;
    if (paginas != null) result.paginas = paginas;
    if (idiomaOriginal != null) result.idiomaOriginal = idiomaOriginal;
    return result;
  }

  Croqui._();

  factory Croqui.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Croqui()..mergeFromBuffer(data, registry);
  factory Croqui.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Croqui()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Croqui',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Croqui.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'nome')
    ..aOS(3, _omitFieldNames ? '' : 'descricao')
    ..pPS(4, _omitFieldNames ? '' : 'creditos')
    ..pPM<Pico>(6, _omitFieldNames ? '' : 'picos',
        subBuilder: Pico.$_createMessage)
    ..pPM<ArquivoExterno>(7, _omitFieldNames ? '' : 'arquivosExternos',
        subBuilder: ArquivoExterno.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'caminhoThumbnail')
    ..aOB(9, _omitFieldNames ? '' : 'revisadoManualmente')
    ..aOB(11, _omitFieldNames ? '' : 'revisadoBoundingCircle')
    ..aE<Croqui_StatusDesenhoExtraivel_Enum>(
        13, _omitFieldNames ? '' : 'statusDesenhoExtraivel',
        enumValues: Croqui_StatusDesenhoExtraivel_Enum.values)
    ..pPM<Botao>(14, _omitFieldNames ? '' : 'botoes',
        subBuilder: Botao.$_createMessage)
    ..aI(15, _omitFieldNames ? '' : 'ultimaMigracao')
    ..aOB(16, _omitFieldNames ? '' : 'publicarCroqui')
    ..aOS(17, _omitFieldNames ? '' : 'uid')
    ..aOM<ArquivoCuradoriaBetas>(18, _omitFieldNames ? '' : 'curadoriaBetas',
        subBuilder: ArquivoCuradoriaBetas.$_createMessage)
    ..aOS(19, _omitFieldNames ? '' : 'cidade')
    ..aOS(20, _omitFieldNames ? '' : 'estado')
    ..aOS(21, _omitFieldNames ? '' : 'resumo')
    ..aOM<Coordenada>(22, _omitFieldNames ? '' : 'localizacao',
        subBuilder: Coordenada.$_createMessage)
    ..aOS(23, _omitFieldNames ? '' : 'urlGoogleMaps')
    ..aOM<ArquivoMapas>(24, _omitFieldNames ? '' : 'mapasGerais',
        subBuilder: ArquivoMapas.$_createMessage)
    ..aOM<ArquivoMapaNavegacao>(25, _omitFieldNames ? '' : 'mapaNavegacao',
        subBuilder: ArquivoMapaNavegacao.$_createMessage)
    ..pPM<SetorOuGrupo>(26, _omitFieldNames ? '' : 'setoresOuGrupos',
        subBuilder: SetorOuGrupo.$_createMessage)
    ..aOS(27, _omitFieldNames ? '' : 'nomeAssociacao')
    ..aOS(28, _omitFieldNames ? '' : 'urlFiliacaoAssociacao')
    ..aOS(29, _omitFieldNames ? '' : 'chavePixManutencao')
    ..pPM<Patrocinador>(30, _omitFieldNames ? '' : 'patrocinadores',
        subBuilder: Patrocinador.$_createMessage)
    ..aOM<PrecomputadosCroqui>(31, _omitFieldNames ? '' : 'precomputados',
        subBuilder: PrecomputadosCroqui.$_createMessage)
    ..aOM<ArquivoMalhaEstrada>(32, _omitFieldNames ? '' : 'malhaEstrada',
        subBuilder: ArquivoMalhaEstrada.$_createMessage)
    ..aOM<PaginasCroqui>(33, _omitFieldNames ? '' : 'paginas',
        subBuilder: PaginasCroqui.$_createMessage)
    ..aOS(34, _omitFieldNames ? '' : 'idiomaOriginal')
    ..hasExtensions = true;
  static final extMetadadosArquivo = $pb.Extension<MetadadosArquivoNoEditor>(
      _omitMessageNames ? '' : 'aresta.Croqui',
      _omitFieldNames ? '' : 'extMetadadosArquivo',
      1000,
      $pb.PbFieldType.OM,
      defaultOrMaker: MetadadosArquivoNoEditor.getDefault,
      subBuilder: MetadadosArquivoNoEditor.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Croqui clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Croqui copyWith(void Function(Croqui) updates) =>
      super.copyWith((message) => updates(message as Croqui)) as Croqui;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Croqui() / Croqui.new instead')
  static Croqui create() => Croqui._();
  static $pb.GeneratedMessage $_createMessage() => Croqui._();
  @$core.override
  Croqui createEmptyInstance() => Croqui._();
  @$core.pragma('dart2js:noInline')
  static Croqui getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Croqui>(Croqui.$_createMessage);
  static Croqui? _defaultInstance;

  /// Identificador único textual (slug) do croqui. Ideal formato como "br_mg_igarape_pedra_grande".
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// Nome oficial do croqui.
  @$pb.TagNumber(2)
  $core.String get nome => $_getSZ(1);
  @$pb.TagNumber(2)
  set nome($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNome() => $_has(1);
  @$pb.TagNumber(2)
  void clearNome() => $_clearField(2);

  /// Campo legado deprecado em favor de resumo (mantido oculto para dual-write v4).
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.String get descricao => $_getSZ(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  set descricao($core.String value) => $_setString(2, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.bool hasDescricao() => $_has(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  void clearDescricao() => $_clearField(3);

  /// Créditos ao criador do croqui.
  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get creditos => $_getList(3);

  /// Campo legado deprecado pela unificação na raiz de Croqui (mantido oculto para dual-write v4).
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(6)
  $pb.PbList<Pico> get picos => $_getList(4);

  /// Repositório interno de arquivos externos que não estão incluídos no .binarypb.
  @$pb.TagNumber(7)
  $pb.PbList<ArquivoExterno> get arquivosExternos => $_getList(5);

  /// Caminho para a thumbnail do croqui (imagem em miniatura para prever croquis não baixados).
  /// Essa imagem deve ter no máximo 1200x1200.
  @$pb.TagNumber(8)
  $core.String get caminhoThumbnail => $_getSZ(6);
  @$pb.TagNumber(8)
  set caminhoThumbnail($core.String value) => $_setString(6, value);
  @$pb.TagNumber(8)
  $core.bool hasCaminhoThumbnail() => $_has(6);
  @$pb.TagNumber(8)
  void clearCaminhoThumbnail() => $_clearField(8);

  /// Representa se o croqui já foi revisado manualmente para garantir qualidade.
  @$pb.TagNumber(9)
  $core.bool get revisadoManualmente => $_getBF(7);
  @$pb.TagNumber(9)
  set revisadoManualmente($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(9)
  $core.bool hasRevisadoManualmente() => $_has(7);
  @$pb.TagNumber(9)
  void clearRevisadoManualmente() => $_clearField(9);

  /// Representa se o croqui já foi revisado para ter bounding circles apropriados.
  @$pb.TagNumber(11)
  $core.bool get revisadoBoundingCircle => $_getBF(8);
  @$pb.TagNumber(11)
  set revisadoBoundingCircle($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(11)
  $core.bool hasRevisadoBoundingCircle() => $_has(8);
  @$pb.TagNumber(11)
  void clearRevisadoBoundingCircle() => $_clearField(11);

  @$pb.TagNumber(13)
  Croqui_StatusDesenhoExtraivel_Enum get statusDesenhoExtraivel => $_getN(9);
  @$pb.TagNumber(13)
  set statusDesenhoExtraivel(Croqui_StatusDesenhoExtraivel_Enum value) =>
      $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasStatusDesenhoExtraivel() => $_has(9);
  @$pb.TagNumber(13)
  void clearStatusDesenhoExtraivel() => $_clearField(13);

  /// Campo legado deprecado em favor de paginas (mantido oculto para dual-write v4).
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(14)
  $pb.PbList<Botao> get botoes => $_getList(10);

  /// Identificador da última migração aplicada a este croqui (prefixo numérico sequencial).
  @$pb.TagNumber(15)
  $core.int get ultimaMigracao => $_getIZ(11);
  @$pb.TagNumber(15)
  set ultimaMigracao($core.int value) => $_setSignedInt32(11, value);
  @$pb.TagNumber(15)
  $core.bool hasUltimaMigracao() => $_has(11);
  @$pb.TagNumber(15)
  void clearUltimaMigracao() => $_clearField(15);

  /// Define se o croqui está publicado no índice principal para os usuários do aplicativo.
  /// Se false (padrão do proto3), ele funcionará apenas como rascunho.
  @$pb.TagNumber(16)
  $core.bool get publicarCroqui => $_getBF(12);
  @$pb.TagNumber(16)
  set publicarCroqui($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(16)
  $core.bool hasPublicarCroqui() => $_has(12);
  @$pb.TagNumber(16)
  void clearPublicarCroqui() => $_clearField(16);

  /// Identificador único descentralizado permanente (NanoID 14c) do croqui.
  @$pb.TagNumber(17)
  $core.String get uid => $_getSZ(13);
  @$pb.TagNumber(17)
  set uid($core.String value) => $_setString(13, value);
  @$pb.TagNumber(17)
  $core.bool hasUid() => $_has(13);
  @$pb.TagNumber(17)
  void clearUid() => $_clearField(17);

  /// Arquivo externo contendo os candidatos e rejeitados da curadoria de betas (curadoria_betas.yaml).
  @$pb.TagNumber(18)
  ArquivoCuradoriaBetas get curadoriaBetas => $_getN(14);
  @$pb.TagNumber(18)
  set curadoriaBetas(ArquivoCuradoriaBetas value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasCuradoriaBetas() => $_has(14);
  @$pb.TagNumber(18)
  void clearCuradoriaBetas() => $_clearField(18);
  @$pb.TagNumber(18)
  ArquivoCuradoriaBetas ensureCuradoriaBetas() => $_ensure(14);

  /// Cidade (município) do local de escalada.
  @$pb.TagNumber(19)
  $core.String get cidade => $_getSZ(15);
  @$pb.TagNumber(19)
  set cidade($core.String value) => $_setString(15, value);
  @$pb.TagNumber(19)
  $core.bool hasCidade() => $_has(15);
  @$pb.TagNumber(19)
  void clearCidade() => $_clearField(19);

  /// Estado (UF) do local de escalada.
  @$pb.TagNumber(20)
  $core.String get estado => $_getSZ(16);
  @$pb.TagNumber(20)
  set estado($core.String value) => $_setString(16, value);
  @$pb.TagNumber(20)
  $core.bool hasEstado() => $_has(16);
  @$pb.TagNumber(20)
  void clearEstado() => $_clearField(20);

  /// Resumo curto do croqui exibido nos cartões da lista e vitrine (máximo recomendado de 100 palavras).
  @$pb.TagNumber(21)
  $core.String get resumo => $_getSZ(17);
  @$pb.TagNumber(21)
  set resumo($core.String value) => $_setString(17, value);
  @$pb.TagNumber(21)
  $core.bool hasResumo() => $_has(17);
  @$pb.TagNumber(21)
  void clearResumo() => $_clearField(21);

  /// Localização do ponto de referência principal (geralmente o estacionamento).
  @$pb.TagNumber(22)
  Coordenada get localizacao => $_getN(18);
  @$pb.TagNumber(22)
  set localizacao(Coordenada value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasLocalizacao() => $_has(18);
  @$pb.TagNumber(22)
  void clearLocalizacao() => $_clearField(22);
  @$pb.TagNumber(22)
  Coordenada ensureLocalizacao() => $_ensure(18);

  /// Link para o ponto de referência principal no Google Maps.
  @$pb.TagNumber(23)
  $core.String get urlGoogleMaps => $_getSZ(19);
  @$pb.TagNumber(23)
  set urlGoogleMaps($core.String value) => $_setString(19, value);
  @$pb.TagNumber(23)
  $core.bool hasUrlGoogleMaps() => $_has(19);
  @$pb.TagNumber(23)
  void clearUrlGoogleMaps() => $_clearField(23);

  /// Mapas gerais do croqui, como por exemplo mapas de acesso e visão geral.
  @$pb.TagNumber(24)
  ArquivoMapas get mapasGerais => $_getN(20);
  @$pb.TagNumber(24)
  set mapasGerais(ArquivoMapas value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasMapasGerais() => $_has(20);
  @$pb.TagNumber(24)
  void clearMapasGerais() => $_clearField(24);
  @$pb.TagNumber(24)
  ArquivoMapas ensureMapasGerais() => $_ensure(20);

  /// Grafo topológico unificado de navegação offline do croqui (mapa_navegacao.yaml).
  @$pb.TagNumber(25)
  ArquivoMapaNavegacao get mapaNavegacao => $_getN(21);
  @$pb.TagNumber(25)
  set mapaNavegacao(ArquivoMapaNavegacao value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasMapaNavegacao() => $_has(21);
  @$pb.TagNumber(25)
  void clearMapaNavegacao() => $_clearField(25);
  @$pb.TagNumber(25)
  ArquivoMapaNavegacao ensureMapaNavegacao() => $_ensure(21);

  /// Elementos de escalada contidos neste croqui (setores ou grupos).
  @$pb.TagNumber(26)
  $pb.PbList<SetorOuGrupo> get setoresOuGrupos => $_getList(22);

  /// Nome da associação local responsável (ex: ARESTA).
  @$pb.TagNumber(27)
  $core.String get nomeAssociacao => $_getSZ(23);
  @$pb.TagNumber(27)
  set nomeAssociacao($core.String value) => $_setString(23, value);
  @$pb.TagNumber(27)
  $core.bool hasNomeAssociacao() => $_has(23);
  @$pb.TagNumber(27)
  void clearNomeAssociacao() => $_clearField(27);

  /// Link para a página onde o escalador pode se afiliar.
  @$pb.TagNumber(28)
  $core.String get urlFiliacaoAssociacao => $_getSZ(24);
  @$pb.TagNumber(28)
  set urlFiliacaoAssociacao($core.String value) => $_setString(24, value);
  @$pb.TagNumber(28)
  $core.bool hasUrlFiliacaoAssociacao() => $_has(24);
  @$pb.TagNumber(28)
  void clearUrlFiliacaoAssociacao() => $_clearField(28);

  /// Chave Pix para contribuições diretas ao fundo de manutenção local.
  @$pb.TagNumber(29)
  $core.String get chavePixManutencao => $_getSZ(25);
  @$pb.TagNumber(29)
  set chavePixManutencao($core.String value) => $_setString(25, value);
  @$pb.TagNumber(29)
  $core.bool hasChavePixManutencao() => $_has(25);
  @$pb.TagNumber(29)
  void clearChavePixManutencao() => $_clearField(29);

  /// Patrocinadores atuais do croqui deste local.
  @$pb.TagNumber(30)
  $pb.PbList<Patrocinador> get patrocinadores => $_getList(26);

  /// Estatísticas pré-computadas do croqui, geradas na compilação.
  @$pb.TagNumber(31)
  PrecomputadosCroqui get precomputados => $_getN(27);
  @$pb.TagNumber(31)
  set precomputados(PrecomputadosCroqui value) => $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasPrecomputados() => $_has(27);
  @$pb.TagNumber(31)
  void clearPrecomputados() => $_clearField(31);
  @$pb.TagNumber(31)
  PrecomputadosCroqui ensurePrecomputados() => $_ensure(27);

  /// Malha de nós rodoviários do OpenStreetMap pré-computada para a localização do croqui (malha_estrada.yaml).
  @$pb.TagNumber(32)
  ArquivoMalhaEstrada get malhaEstrada => $_getN(28);
  @$pb.TagNumber(32)
  set malhaEstrada(ArquivoMalhaEstrada value) => $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasMalhaEstrada() => $_has(28);
  @$pb.TagNumber(32)
  void clearMalhaEstrada() => $_clearField(32);
  @$pb.TagNumber(32)
  ArquivoMalhaEstrada ensureMalhaEstrada() => $_ensure(28);

  /// Estrutura de páginas informativas exibidas nas seções do croqui no aplicativo.
  @$pb.TagNumber(33)
  PaginasCroqui get paginas => $_getN(29);
  @$pb.TagNumber(33)
  set paginas(PaginasCroqui value) => $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasPaginas() => $_has(29);
  @$pb.TagNumber(33)
  void clearPaginas() => $_clearField(33);
  @$pb.TagNumber(33)
  PaginasCroqui ensurePaginas() => $_ensure(29);

  /// Tag IETF BCP 47 do idioma em que o croqui foi redigido (ex.: "pt-BR", "en", "fr", "ja", "zh-Hans").
  @$pb.TagNumber(34)
  $core.String get idiomaOriginal => $_getSZ(30);
  @$pb.TagNumber(34)
  set idiomaOriginal($core.String value) => $_setString(30, value);
  @$pb.TagNumber(34)
  $core.bool hasIdiomaOriginal() => $_has(30);
  @$pb.TagNumber(34)
  void clearIdiomaOriginal() => $_clearField(34);
}

/// Página informativa em Markdown exibida em uma seção específica do croqui no aplicativo.
class PaginaTexto extends $pb.GeneratedMessage {
  factory PaginaTexto({
    $core.String? uid,
    $core.String? titulo,
    $core.String? subtitulo,
    ArquivoMarkdown? conteudo,
  }) {
    final result = PaginaTexto._();
    if (uid != null) result.uid = uid;
    if (titulo != null) result.titulo = titulo;
    if (subtitulo != null) result.subtitulo = subtitulo;
    if (conteudo != null) result.conteudo = conteudo;
    return result;
  }

  PaginaTexto._();

  factory PaginaTexto.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaginaTexto()..mergeFromBuffer(data, registry);
  factory PaginaTexto.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaginaTexto()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PaginaTexto',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PaginaTexto.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'uid')
    ..aOS(2, _omitFieldNames ? '' : 'titulo')
    ..aOS(3, _omitFieldNames ? '' : 'subtitulo')
    ..aOM<ArquivoMarkdown>(4, _omitFieldNames ? '' : 'conteudo',
        subBuilder: ArquivoMarkdown.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaginaTexto clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaginaTexto copyWith(void Function(PaginaTexto) updates) =>
      super.copyWith((message) => updates(message as PaginaTexto))
          as PaginaTexto;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PaginaTexto() / PaginaTexto.new instead')
  static PaginaTexto create() => PaginaTexto._();
  static $pb.GeneratedMessage $_createMessage() => PaginaTexto._();
  @$core.override
  PaginaTexto createEmptyInstance() => PaginaTexto._();
  @$core.pragma('dart2js:noInline')
  static PaginaTexto getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PaginaTexto>(
          PaginaTexto.$_createMessage);
  static PaginaTexto? _defaultInstance;

  /// Identificador único descentralizado permanente (NanoID 14c) da página.
  @$pb.TagNumber(1)
  $core.String get uid => $_getSZ(0);
  @$pb.TagNumber(1)
  set uid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUid() => $_clearField(1);

  /// Título exibido no card/lista do aplicativo e na árvore do editor.
  @$pb.TagNumber(2)
  $core.String get titulo => $_getSZ(1);
  @$pb.TagNumber(2)
  set titulo($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitulo() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitulo() => $_clearField(2);

  /// Subtítulo curto opcional exibido abaixo do título no card do aplicativo.
  @$pb.TagNumber(3)
  $core.String get subtitulo => $_getSZ(2);
  @$pb.TagNumber(3)
  set subtitulo($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubtitulo() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubtitulo() => $_clearField(3);

  /// Conteúdo textual em Markdown (arquivo .md externo no YAML, inline no compilado).
  @$pb.TagNumber(4)
  ArquivoMarkdown get conteudo => $_getN(3);
  @$pb.TagNumber(4)
  set conteudo(ArquivoMarkdown value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasConteudo() => $_has(3);
  @$pb.TagNumber(4)
  void clearConteudo() => $_clearField(4);
  @$pb.TagNumber(4)
  ArquivoMarkdown ensureConteudo() => $_ensure(3);
}

/// Seção de páginas informativas de um croqui (ex.: Regras, Explorar, Comunidade).
/// Combina conteúdo Markdown base opcional renderizado diretamente na seção com uma lista
/// ordenada de subpáginas exibidas abaixo do conteúdo base.
class SecaoPaginas extends $pb.GeneratedMessage {
  factory SecaoPaginas({
    ArquivoMarkdown? conteudo,
    $core.Iterable<PaginaTexto>? subpaginas,
  }) {
    final result = SecaoPaginas._();
    if (conteudo != null) result.conteudo = conteudo;
    if (subpaginas != null) result.subpaginas.addAll(subpaginas);
    return result;
  }

  SecaoPaginas._();

  factory SecaoPaginas.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SecaoPaginas()..mergeFromBuffer(data, registry);
  factory SecaoPaginas.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SecaoPaginas()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SecaoPaginas',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: SecaoPaginas.$_createMessage)
    ..aOM<ArquivoMarkdown>(1, _omitFieldNames ? '' : 'conteudo',
        subBuilder: ArquivoMarkdown.$_createMessage)
    ..pPM<PaginaTexto>(2, _omitFieldNames ? '' : 'subpaginas',
        subBuilder: PaginaTexto.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SecaoPaginas clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SecaoPaginas copyWith(void Function(SecaoPaginas) updates) =>
      super.copyWith((message) => updates(message as SecaoPaginas))
          as SecaoPaginas;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SecaoPaginas() / SecaoPaginas.new instead')
  static SecaoPaginas create() => SecaoPaginas._();
  static $pb.GeneratedMessage $_createMessage() => SecaoPaginas._();
  @$core.override
  SecaoPaginas createEmptyInstance() => SecaoPaginas._();
  @$core.pragma('dart2js:noInline')
  static SecaoPaginas getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SecaoPaginas>(
          SecaoPaginas.$_createMessage);
  static SecaoPaginas? _defaultInstance;

  /// Conteúdo Markdown base opcional da seção (arquivo .md externo no YAML, inline no compilado).
  @$pb.TagNumber(1)
  ArquivoMarkdown get conteudo => $_getN(0);
  @$pb.TagNumber(1)
  set conteudo(ArquivoMarkdown value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasConteudo() => $_has(0);
  @$pb.TagNumber(1)
  void clearConteudo() => $_clearField(1);
  @$pb.TagNumber(1)
  ArquivoMarkdown ensureConteudo() => $_ensure(0);

  /// Lista ordenada de subpáginas informativas exibidas nesta seção.
  @$pb.TagNumber(2)
  $pb.PbList<PaginaTexto> get subpaginas => $_getList(1);
}

/// Agrupa toda a estrutura de páginas informativas exibidas nas seções do croqui no aplicativo.
/// É transparente na UI do editor: seus filhos (Regras, Explorar, Comunidade) aparecem diretamente sob Croqui.
class PaginasCroqui extends $pb.GeneratedMessage {
  factory PaginasCroqui({
    SecaoPaginas? regras,
    SecaoPaginas? explorar,
    SecaoPaginas? comunidade,
  }) {
    final result = PaginasCroqui._();
    if (regras != null) result.regras = regras;
    if (explorar != null) result.explorar = explorar;
    if (comunidade != null) result.comunidade = comunidade;
    return result;
  }

  PaginasCroqui._();

  factory PaginasCroqui.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaginasCroqui()..mergeFromBuffer(data, registry);
  factory PaginasCroqui.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaginasCroqui()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PaginasCroqui',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PaginasCroqui.$_createMessage)
    ..aOM<SecaoPaginas>(5, _omitFieldNames ? '' : 'regras',
        subBuilder: SecaoPaginas.$_createMessage)
    ..aOM<SecaoPaginas>(6, _omitFieldNames ? '' : 'explorar',
        subBuilder: SecaoPaginas.$_createMessage)
    ..aOM<SecaoPaginas>(7, _omitFieldNames ? '' : 'comunidade',
        subBuilder: SecaoPaginas.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaginasCroqui clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaginasCroqui copyWith(void Function(PaginasCroqui) updates) =>
      super.copyWith((message) => updates(message as PaginasCroqui))
          as PaginasCroqui;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PaginasCroqui() / PaginasCroqui.new instead')
  static PaginasCroqui create() => PaginasCroqui._();
  static $pb.GeneratedMessage $_createMessage() => PaginasCroqui._();
  @$core.override
  PaginasCroqui createEmptyInstance() => PaginasCroqui._();
  @$core.pragma('dart2js:noInline')
  static PaginasCroqui getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PaginasCroqui>(
          PaginasCroqui.$_createMessage);
  static PaginasCroqui? _defaultInstance;

  /// Seção "Regras" (exibida primeiro no hub do croqui).
  @$pb.TagNumber(5)
  SecaoPaginas get regras => $_getN(0);
  @$pb.TagNumber(5)
  set regras(SecaoPaginas value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasRegras() => $_has(0);
  @$pb.TagNumber(5)
  void clearRegras() => $_clearField(5);
  @$pb.TagNumber(5)
  SecaoPaginas ensureRegras() => $_ensure(0);

  /// Seção "Explorar" (conteúdo base no topo, seguido do link do Google Maps e das subpáginas em ordem).
  @$pb.TagNumber(6)
  SecaoPaginas get explorar => $_getN(1);
  @$pb.TagNumber(6)
  set explorar(SecaoPaginas value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasExplorar() => $_has(1);
  @$pb.TagNumber(6)
  void clearExplorar() => $_clearField(6);
  @$pb.TagNumber(6)
  SecaoPaginas ensureExplorar() => $_ensure(1);

  /// Seção "Comunidade" (conteúdo base seguido de subpáginas como créditos, patrocinadores, parceiros e contatos).
  @$pb.TagNumber(7)
  SecaoPaginas get comunidade => $_getN(2);
  @$pb.TagNumber(7)
  set comunidade(SecaoPaginas value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasComunidade() => $_has(2);
  @$pb.TagNumber(7)
  void clearComunidade() => $_clearField(7);
  @$pb.TagNumber(7)
  SecaoPaginas ensureComunidade() => $_ensure(2);
}

/// Mensagem legada deprecada em favor de PaginaTexto em PaginasCroqui (mantida oculta para dual-write v4).
@$core.Deprecated('This message is deprecated')
class Botao extends $pb.GeneratedMessage {
  factory Botao({
    $core.String? texto,
    DestinoBotao? destino,
    $core.String? uid,
  }) {
    final result = Botao._();
    if (texto != null) result.texto = texto;
    if (destino != null) result.destino = destino;
    if (uid != null) result.uid = uid;
    return result;
  }

  Botao._();

  factory Botao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Botao()..mergeFromBuffer(data, registry);
  factory Botao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Botao()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Botao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Botao.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'texto')
    ..aOM<DestinoBotao>(2, _omitFieldNames ? '' : 'destino',
        subBuilder: DestinoBotao.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'uid');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Botao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Botao copyWith(void Function(Botao) updates) =>
      super.copyWith((message) => updates(message as Botao)) as Botao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Botao() / Botao.new instead')
  static Botao create() => Botao._();
  static $pb.GeneratedMessage $_createMessage() => Botao._();
  @$core.override
  Botao createEmptyInstance() => Botao._();
  @$core.pragma('dart2js:noInline')
  static Botao getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Botao>(Botao.$_createMessage);
  static Botao? _defaultInstance;

  /// Texto que aparecerá no botão.
  @$pb.TagNumber(1)
  $core.String get texto => $_getSZ(0);
  @$pb.TagNumber(1)
  set texto($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTexto() => $_has(0);
  @$pb.TagNumber(1)
  void clearTexto() => $_clearField(1);

  /// Representa o que será mostrado caso o botão for clicado.
  @$pb.TagNumber(2)
  DestinoBotao get destino => $_getN(1);
  @$pb.TagNumber(2)
  set destino(DestinoBotao value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDestino() => $_has(1);
  @$pb.TagNumber(2)
  void clearDestino() => $_clearField(2);
  @$pb.TagNumber(2)
  DestinoBotao ensureDestino() => $_ensure(1);

  /// Identificador único descentralizado permanente (NanoID 14c) do botão.
  @$pb.TagNumber(3)
  $core.String get uid => $_getSZ(2);
  @$pb.TagNumber(3)
  set uid($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUid() => $_has(2);
  @$pb.TagNumber(3)
  void clearUid() => $_clearField(3);
}

enum DestinoBotao_Destino { secaoTextual, notSet }

/// Mensagem legada deprecada em favor de PaginaTexto (mantida oculta para dual-write v4).
@$core.Deprecated('This message is deprecated')
class DestinoBotao extends $pb.GeneratedMessage {
  factory DestinoBotao({
    ArquivoMarkdown? secaoTextual,
  }) {
    final result = DestinoBotao._();
    if (secaoTextual != null) result.secaoTextual = secaoTextual;
    return result;
  }

  DestinoBotao._();

  factory DestinoBotao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DestinoBotao()..mergeFromBuffer(data, registry);
  factory DestinoBotao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DestinoBotao()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, DestinoBotao_Destino>
      _DestinoBotao_DestinoByTag = {
    1: DestinoBotao_Destino.secaoTextual,
    0: DestinoBotao_Destino.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DestinoBotao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: DestinoBotao.$_createMessage)
    ..oo(0, [1])
    ..aOM<ArquivoMarkdown>(1, _omitFieldNames ? '' : 'secaoTextual',
        subBuilder: ArquivoMarkdown.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DestinoBotao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DestinoBotao copyWith(void Function(DestinoBotao) updates) =>
      super.copyWith((message) => updates(message as DestinoBotao))
          as DestinoBotao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DestinoBotao() / DestinoBotao.new instead')
  static DestinoBotao create() => DestinoBotao._();
  static $pb.GeneratedMessage $_createMessage() => DestinoBotao._();
  @$core.override
  DestinoBotao createEmptyInstance() => DestinoBotao._();
  @$core.pragma('dart2js:noInline')
  static DestinoBotao getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DestinoBotao>(
          DestinoBotao.$_createMessage);
  static DestinoBotao? _defaultInstance;

  @$pb.TagNumber(1)
  DestinoBotao_Destino whichDestino() =>
      _DestinoBotao_DestinoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  void clearDestino() => $_clearField($_whichOneof(0));

  /// Uma seção textual em Markdown.
  @$pb.TagNumber(1)
  ArquivoMarkdown get secaoTextual => $_getN(0);
  @$pb.TagNumber(1)
  set secaoTextual(ArquivoMarkdown value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSecaoTextual() => $_has(0);
  @$pb.TagNumber(1)
  void clearSecaoTextual() => $_clearField(1);
  @$pb.TagNumber(1)
  ArquivoMarkdown ensureSecaoTextual() => $_ensure(0);
}

/// Informações sobre arquivos externos que não estão incluídos no .binarypb.
class ArquivoExterno extends $pb.GeneratedMessage {
  factory ArquivoExterno({
    $core.String? caminho,
    $core.String? checksumSha256,
  }) {
    final result = ArquivoExterno._();
    if (caminho != null) result.caminho = caminho;
    if (checksumSha256 != null) result.checksumSha256 = checksumSha256;
    return result;
  }

  ArquivoExterno._();

  factory ArquivoExterno.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoExterno()..mergeFromBuffer(data, registry);
  factory ArquivoExterno.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoExterno()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArquivoExterno',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArquivoExterno.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'caminho')
    ..aOS(2, _omitFieldNames ? '' : 'checksumSha256')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoExterno clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoExterno copyWith(void Function(ArquivoExterno) updates) =>
      super.copyWith((message) => updates(message as ArquivoExterno))
          as ArquivoExterno;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArquivoExterno() / ArquivoExterno.new instead')
  static ArquivoExterno create() => ArquivoExterno._();
  static $pb.GeneratedMessage $_createMessage() => ArquivoExterno._();
  @$core.override
  ArquivoExterno createEmptyInstance() => ArquivoExterno._();
  @$core.pragma('dart2js:noInline')
  static ArquivoExterno getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArquivoExterno>(
          ArquivoExterno.$_createMessage);
  static ArquivoExterno? _defaultInstance;

  /// Caminho do arquivo, relativo à localização do .binarypb.
  @$pb.TagNumber(1)
  $core.String get caminho => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminho($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminho() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminho() => $_clearField(1);

  /// Checksum SHA256 do arquivo.
  @$pb.TagNumber(2)
  $core.String get checksumSha256 => $_getSZ(1);
  @$pb.TagNumber(2)
  set checksumSha256($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasChecksumSha256() => $_has(1);
  @$pb.TagNumber(2)
  void clearChecksumSha256() => $_clearField(2);
}

/// Extensão usada para manter o estado original e de rascunho de um arquivo
/// ao ser editado pelo editor Aresta, garantindo que o ciclo de vida funcione
/// de forma isolada de `oneof arquivo`
class MetadadosArquivoNoEditor extends $pb.GeneratedMessage {
  factory MetadadosArquivoNoEditor({
    $core.String? caminhoOriginal,
    $core.String? caminhoNovo,
    $core.String? dadosJsonOriginais,
  }) {
    final result = MetadadosArquivoNoEditor._();
    if (caminhoOriginal != null) result.caminhoOriginal = caminhoOriginal;
    if (caminhoNovo != null) result.caminhoNovo = caminhoNovo;
    if (dadosJsonOriginais != null)
      result.dadosJsonOriginais = dadosJsonOriginais;
    return result;
  }

  MetadadosArquivoNoEditor._();

  factory MetadadosArquivoNoEditor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MetadadosArquivoNoEditor()..mergeFromBuffer(data, registry);
  factory MetadadosArquivoNoEditor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MetadadosArquivoNoEditor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MetadadosArquivoNoEditor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: MetadadosArquivoNoEditor.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'caminhoOriginal')
    ..aOS(2, _omitFieldNames ? '' : 'caminhoNovo')
    ..aOS(4, _omitFieldNames ? '' : 'dadosJsonOriginais')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MetadadosArquivoNoEditor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MetadadosArquivoNoEditor copyWith(
          void Function(MetadadosArquivoNoEditor) updates) =>
      super.copyWith((message) => updates(message as MetadadosArquivoNoEditor))
          as MetadadosArquivoNoEditor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MetadadosArquivoNoEditor() / MetadadosArquivoNoEditor.new instead')
  static MetadadosArquivoNoEditor create() => MetadadosArquivoNoEditor._();
  static $pb.GeneratedMessage $_createMessage() => MetadadosArquivoNoEditor._();
  @$core.override
  MetadadosArquivoNoEditor createEmptyInstance() =>
      MetadadosArquivoNoEditor._();
  @$core.pragma('dart2js:noInline')
  static MetadadosArquivoNoEditor getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MetadadosArquivoNoEditor>(
          MetadadosArquivoNoEditor.$_createMessage);
  static MetadadosArquivoNoEditor? _defaultInstance;

  /// Caminho original do arquivo em disco (se ele já existia antes da edição atual).
  /// Serve para sabermos qual arquivo antigo deletar após salvar o novo arquivo renomeado.
  @$pb.TagNumber(1)
  $core.String get caminhoOriginal => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminhoOriginal($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminhoOriginal() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminhoOriginal() => $_clearField(1);

  /// Caminho final e modificado durante a edição na UI (Shadow State).
  /// Este é o nome que o arquivo receberá em disco no momento de salvar.
  @$pb.TagNumber(2)
  $core.String get caminhoNovo => $_getSZ(1);
  @$pb.TagNumber(2)
  set caminhoNovo($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCaminhoNovo() => $_has(1);
  @$pb.TagNumber(2)
  void clearCaminhoNovo() => $_clearField(2);

  /// Estado completo original em JSON (preserva toda a ordem hierárquica das chaves para dicionários aninhados).
  @$pb.TagNumber(4)
  $core.String get dadosJsonOriginais => $_getSZ(2);
  @$pb.TagNumber(4)
  set dadosJsonOriginais($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasDadosJsonOriginais() => $_has(2);
  @$pb.TagNumber(4)
  void clearDadosJsonOriginais() => $_clearField(4);
}

enum ArquivoMarkdown_Arquivo { caminho, conteudo, notSet }

/// Representa um arquivo markdown com informações sobre o croqui.
class ArquivoMarkdown extends $pb.GeneratedMessage {
  factory ArquivoMarkdown({
    $core.String? caminho,
    $core.String? conteudo,
  }) {
    final result = ArquivoMarkdown._();
    if (caminho != null) result.caminho = caminho;
    if (conteudo != null) result.conteudo = conteudo;
    return result;
  }

  ArquivoMarkdown._();

  factory ArquivoMarkdown.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoMarkdown()..mergeFromBuffer(data, registry);
  factory ArquivoMarkdown.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoMarkdown()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ArquivoMarkdown_Arquivo>
      _ArquivoMarkdown_ArquivoByTag = {
    2: ArquivoMarkdown_Arquivo.caminho,
    3: ArquivoMarkdown_Arquivo.conteudo,
    0: ArquivoMarkdown_Arquivo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArquivoMarkdown',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArquivoMarkdown.$_createMessage)
    ..oo(0, [2, 3])
    ..aOS(2, _omitFieldNames ? '' : 'caminho')
    ..aOS(3, _omitFieldNames ? '' : 'conteudo')
    ..hasExtensions = true;
  static final extMetadadosArquivo = $pb.Extension<MetadadosArquivoNoEditor>(
      _omitMessageNames ? '' : 'aresta.ArquivoMarkdown',
      _omitFieldNames ? '' : 'extMetadadosArquivo',
      1000,
      $pb.PbFieldType.OM,
      defaultOrMaker: MetadadosArquivoNoEditor.getDefault,
      subBuilder: MetadadosArquivoNoEditor.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoMarkdown clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoMarkdown copyWith(void Function(ArquivoMarkdown) updates) =>
      super.copyWith((message) => updates(message as ArquivoMarkdown))
          as ArquivoMarkdown;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArquivoMarkdown() / ArquivoMarkdown.new instead')
  static ArquivoMarkdown create() => ArquivoMarkdown._();
  static $pb.GeneratedMessage $_createMessage() => ArquivoMarkdown._();
  @$core.override
  ArquivoMarkdown createEmptyInstance() => ArquivoMarkdown._();
  @$core.pragma('dart2js:noInline')
  static ArquivoMarkdown getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArquivoMarkdown>(
          ArquivoMarkdown.$_createMessage);
  static ArquivoMarkdown? _defaultInstance;

  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  ArquivoMarkdown_Arquivo whichArquivo() =>
      _ArquivoMarkdown_ArquivoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  void clearArquivo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(2)
  $core.String get caminho => $_getSZ(0);
  @$pb.TagNumber(2)
  set caminho($core.String value) => $_setString(0, value);
  @$pb.TagNumber(2)
  $core.bool hasCaminho() => $_has(0);
  @$pb.TagNumber(2)
  void clearCaminho() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get conteudo => $_getSZ(1);
  @$pb.TagNumber(3)
  set conteudo($core.String value) => $_setString(1, value);
  @$pb.TagNumber(3)
  $core.bool hasConteudo() => $_has(1);
  @$pb.TagNumber(3)
  void clearConteudo() => $_clearField(3);
}

/// Pré-computados para um Setor.
class PrecomputadosSetor extends $pb.GeneratedMessage {
  factory PrecomputadosSetor({
    $core.int? totalEscaladas,
    $core.int? totalEsportivas,
    $core.int? totalMoveis,
    $core.int? totalBoulders,
    $core.int? totalMultiplasEnfiadas,
    $core.int? totalHighlines,
  }) {
    final result = PrecomputadosSetor._();
    if (totalEscaladas != null) result.totalEscaladas = totalEscaladas;
    if (totalEsportivas != null) result.totalEsportivas = totalEsportivas;
    if (totalMoveis != null) result.totalMoveis = totalMoveis;
    if (totalBoulders != null) result.totalBoulders = totalBoulders;
    if (totalMultiplasEnfiadas != null)
      result.totalMultiplasEnfiadas = totalMultiplasEnfiadas;
    if (totalHighlines != null) result.totalHighlines = totalHighlines;
    return result;
  }

  PrecomputadosSetor._();

  factory PrecomputadosSetor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosSetor()..mergeFromBuffer(data, registry);
  factory PrecomputadosSetor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosSetor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrecomputadosSetor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PrecomputadosSetor.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'totalEscaladas')
    ..aI(4, _omitFieldNames ? '' : 'totalEsportivas')
    ..aI(5, _omitFieldNames ? '' : 'totalMoveis')
    ..aI(6, _omitFieldNames ? '' : 'totalBoulders')
    ..aI(7, _omitFieldNames ? '' : 'totalMultiplasEnfiadas')
    ..aI(8, _omitFieldNames ? '' : 'totalHighlines')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosSetor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosSetor copyWith(void Function(PrecomputadosSetor) updates) =>
      super.copyWith((message) => updates(message as PrecomputadosSetor))
          as PrecomputadosSetor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PrecomputadosSetor() / PrecomputadosSetor.new instead')
  static PrecomputadosSetor create() => PrecomputadosSetor._();
  static $pb.GeneratedMessage $_createMessage() => PrecomputadosSetor._();
  @$core.override
  PrecomputadosSetor createEmptyInstance() => PrecomputadosSetor._();
  @$core.pragma('dart2js:noInline')
  static PrecomputadosSetor getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrecomputadosSetor>(
          PrecomputadosSetor.$_createMessage);
  static PrecomputadosSetor? _defaultInstance;

  /// Soma total de todas as escaladas neste setor.
  @$pb.TagNumber(1)
  $core.int get totalEscaladas => $_getIZ(0);
  @$pb.TagNumber(1)
  set totalEscaladas($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTotalEscaladas() => $_has(0);
  @$pb.TagNumber(1)
  void clearTotalEscaladas() => $_clearField(1);

  @$pb.TagNumber(4)
  $core.int get totalEsportivas => $_getIZ(1);
  @$pb.TagNumber(4)
  set totalEsportivas($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(4)
  $core.bool hasTotalEsportivas() => $_has(1);
  @$pb.TagNumber(4)
  void clearTotalEsportivas() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get totalMoveis => $_getIZ(2);
  @$pb.TagNumber(5)
  set totalMoveis($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(5)
  $core.bool hasTotalMoveis() => $_has(2);
  @$pb.TagNumber(5)
  void clearTotalMoveis() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get totalBoulders => $_getIZ(3);
  @$pb.TagNumber(6)
  set totalBoulders($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(6)
  $core.bool hasTotalBoulders() => $_has(3);
  @$pb.TagNumber(6)
  void clearTotalBoulders() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get totalMultiplasEnfiadas => $_getIZ(4);
  @$pb.TagNumber(7)
  set totalMultiplasEnfiadas($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(7)
  $core.bool hasTotalMultiplasEnfiadas() => $_has(4);
  @$pb.TagNumber(7)
  void clearTotalMultiplasEnfiadas() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get totalHighlines => $_getIZ(5);
  @$pb.TagNumber(8)
  set totalHighlines($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(8)
  $core.bool hasTotalHighlines() => $_has(5);
  @$pb.TagNumber(8)
  void clearTotalHighlines() => $_clearField(8);
}

/// Pré-computados para um Grupo.
class PrecomputadosGrupo extends $pb.GeneratedMessage {
  factory PrecomputadosGrupo({
    $core.int? totalEscaladas,
    $core.int? totalEsportivas,
    $core.int? totalMoveis,
    $core.int? totalBoulders,
    $core.int? totalMultiplasEnfiadas,
    $core.int? totalHighlines,
  }) {
    final result = PrecomputadosGrupo._();
    if (totalEscaladas != null) result.totalEscaladas = totalEscaladas;
    if (totalEsportivas != null) result.totalEsportivas = totalEsportivas;
    if (totalMoveis != null) result.totalMoveis = totalMoveis;
    if (totalBoulders != null) result.totalBoulders = totalBoulders;
    if (totalMultiplasEnfiadas != null)
      result.totalMultiplasEnfiadas = totalMultiplasEnfiadas;
    if (totalHighlines != null) result.totalHighlines = totalHighlines;
    return result;
  }

  PrecomputadosGrupo._();

  factory PrecomputadosGrupo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosGrupo()..mergeFromBuffer(data, registry);
  factory PrecomputadosGrupo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosGrupo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrecomputadosGrupo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PrecomputadosGrupo.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'totalEscaladas')
    ..aI(4, _omitFieldNames ? '' : 'totalEsportivas')
    ..aI(5, _omitFieldNames ? '' : 'totalMoveis')
    ..aI(6, _omitFieldNames ? '' : 'totalBoulders')
    ..aI(7, _omitFieldNames ? '' : 'totalMultiplasEnfiadas')
    ..aI(8, _omitFieldNames ? '' : 'totalHighlines')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosGrupo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosGrupo copyWith(void Function(PrecomputadosGrupo) updates) =>
      super.copyWith((message) => updates(message as PrecomputadosGrupo))
          as PrecomputadosGrupo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PrecomputadosGrupo() / PrecomputadosGrupo.new instead')
  static PrecomputadosGrupo create() => PrecomputadosGrupo._();
  static $pb.GeneratedMessage $_createMessage() => PrecomputadosGrupo._();
  @$core.override
  PrecomputadosGrupo createEmptyInstance() => PrecomputadosGrupo._();
  @$core.pragma('dart2js:noInline')
  static PrecomputadosGrupo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrecomputadosGrupo>(
          PrecomputadosGrupo.$_createMessage);
  static PrecomputadosGrupo? _defaultInstance;

  /// Soma total de todas as escaladas em todos os setores deste grupo.
  @$pb.TagNumber(1)
  $core.int get totalEscaladas => $_getIZ(0);
  @$pb.TagNumber(1)
  set totalEscaladas($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTotalEscaladas() => $_has(0);
  @$pb.TagNumber(1)
  void clearTotalEscaladas() => $_clearField(1);

  @$pb.TagNumber(4)
  $core.int get totalEsportivas => $_getIZ(1);
  @$pb.TagNumber(4)
  set totalEsportivas($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(4)
  $core.bool hasTotalEsportivas() => $_has(1);
  @$pb.TagNumber(4)
  void clearTotalEsportivas() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get totalMoveis => $_getIZ(2);
  @$pb.TagNumber(5)
  set totalMoveis($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(5)
  $core.bool hasTotalMoveis() => $_has(2);
  @$pb.TagNumber(5)
  void clearTotalMoveis() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get totalBoulders => $_getIZ(3);
  @$pb.TagNumber(6)
  set totalBoulders($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(6)
  $core.bool hasTotalBoulders() => $_has(3);
  @$pb.TagNumber(6)
  void clearTotalBoulders() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get totalMultiplasEnfiadas => $_getIZ(4);
  @$pb.TagNumber(7)
  set totalMultiplasEnfiadas($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(7)
  $core.bool hasTotalMultiplasEnfiadas() => $_has(4);
  @$pb.TagNumber(7)
  void clearTotalMultiplasEnfiadas() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get totalHighlines => $_getIZ(5);
  @$pb.TagNumber(8)
  set totalHighlines($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(8)
  $core.bool hasTotalHighlines() => $_has(5);
  @$pb.TagNumber(8)
  void clearTotalHighlines() => $_clearField(8);
}

/// Pré-computados para o Croqui.
class PrecomputadosCroqui extends $pb.GeneratedMessage {
  factory PrecomputadosCroqui({
    $core.int? totalEscaladas,
    $core.int? totalSetores,
    $core.int? totalGrupos,
    $core.int? totalEsportivas,
    $core.int? totalMoveis,
    $core.int? totalBoulders,
    $core.int? totalMultiplasEnfiadas,
    $core.int? totalHighlines,
  }) {
    final result = PrecomputadosCroqui._();
    if (totalEscaladas != null) result.totalEscaladas = totalEscaladas;
    if (totalSetores != null) result.totalSetores = totalSetores;
    if (totalGrupos != null) result.totalGrupos = totalGrupos;
    if (totalEsportivas != null) result.totalEsportivas = totalEsportivas;
    if (totalMoveis != null) result.totalMoveis = totalMoveis;
    if (totalBoulders != null) result.totalBoulders = totalBoulders;
    if (totalMultiplasEnfiadas != null)
      result.totalMultiplasEnfiadas = totalMultiplasEnfiadas;
    if (totalHighlines != null) result.totalHighlines = totalHighlines;
    return result;
  }

  PrecomputadosCroqui._();

  factory PrecomputadosCroqui.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosCroqui()..mergeFromBuffer(data, registry);
  factory PrecomputadosCroqui.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosCroqui()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrecomputadosCroqui',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PrecomputadosCroqui.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'totalEscaladas')
    ..aI(2, _omitFieldNames ? '' : 'totalSetores')
    ..aI(3, _omitFieldNames ? '' : 'totalGrupos')
    ..aI(4, _omitFieldNames ? '' : 'totalEsportivas')
    ..aI(5, _omitFieldNames ? '' : 'totalMoveis')
    ..aI(6, _omitFieldNames ? '' : 'totalBoulders')
    ..aI(7, _omitFieldNames ? '' : 'totalMultiplasEnfiadas')
    ..aI(8, _omitFieldNames ? '' : 'totalHighlines')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosCroqui clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosCroqui copyWith(void Function(PrecomputadosCroqui) updates) =>
      super.copyWith((message) => updates(message as PrecomputadosCroqui))
          as PrecomputadosCroqui;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use PrecomputadosCroqui() / PrecomputadosCroqui.new instead')
  static PrecomputadosCroqui create() => PrecomputadosCroqui._();
  static $pb.GeneratedMessage $_createMessage() => PrecomputadosCroqui._();
  @$core.override
  PrecomputadosCroqui createEmptyInstance() => PrecomputadosCroqui._();
  @$core.pragma('dart2js:noInline')
  static PrecomputadosCroqui getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrecomputadosCroqui>(
          PrecomputadosCroqui.$_createMessage);
  static PrecomputadosCroqui? _defaultInstance;

  /// Soma total de todas as escaladas de todos os setores e grupos do croqui.
  @$pb.TagNumber(1)
  $core.int get totalEscaladas => $_getIZ(0);
  @$pb.TagNumber(1)
  set totalEscaladas($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTotalEscaladas() => $_has(0);
  @$pb.TagNumber(1)
  void clearTotalEscaladas() => $_clearField(1);

  /// Número total de setores contidos neste croqui (incluindo os que estão dentro de grupos).
  @$pb.TagNumber(2)
  $core.int get totalSetores => $_getIZ(1);
  @$pb.TagNumber(2)
  set totalSetores($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotalSetores() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalSetores() => $_clearField(2);

  /// Número total de grupos contidos neste croqui.
  @$pb.TagNumber(3)
  $core.int get totalGrupos => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalGrupos($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalGrupos() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalGrupos() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get totalEsportivas => $_getIZ(3);
  @$pb.TagNumber(4)
  set totalEsportivas($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTotalEsportivas() => $_has(3);
  @$pb.TagNumber(4)
  void clearTotalEsportivas() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get totalMoveis => $_getIZ(4);
  @$pb.TagNumber(5)
  set totalMoveis($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTotalMoveis() => $_has(4);
  @$pb.TagNumber(5)
  void clearTotalMoveis() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get totalBoulders => $_getIZ(5);
  @$pb.TagNumber(6)
  set totalBoulders($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTotalBoulders() => $_has(5);
  @$pb.TagNumber(6)
  void clearTotalBoulders() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get totalMultiplasEnfiadas => $_getIZ(6);
  @$pb.TagNumber(7)
  set totalMultiplasEnfiadas($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTotalMultiplasEnfiadas() => $_has(6);
  @$pb.TagNumber(7)
  void clearTotalMultiplasEnfiadas() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get totalHighlines => $_getIZ(7);
  @$pb.TagNumber(8)
  set totalHighlines($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTotalHighlines() => $_has(7);
  @$pb.TagNumber(8)
  void clearTotalHighlines() => $_clearField(8);
}

/// Nó rodoviário do OpenStreetMap pré-computado para estimativa offline de distância por estrada.
class NoMalhaEstrada extends $pb.GeneratedMessage {
  factory NoMalhaEstrada({
    $fixnum.Int64? noOsmId,
    $core.int? latitudeE7,
    $core.int? longitudeE7,
    $core.int? distanciaMetros,
    $core.bool? naBorda,
    $core.int? duracaoMinutos,
  }) {
    final result = NoMalhaEstrada._();
    if (noOsmId != null) result.noOsmId = noOsmId;
    if (latitudeE7 != null) result.latitudeE7 = latitudeE7;
    if (longitudeE7 != null) result.longitudeE7 = longitudeE7;
    if (distanciaMetros != null) result.distanciaMetros = distanciaMetros;
    if (naBorda != null) result.naBorda = naBorda;
    if (duracaoMinutos != null) result.duracaoMinutos = duracaoMinutos;
    return result;
  }

  NoMalhaEstrada._();

  factory NoMalhaEstrada.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoMalhaEstrada()..mergeFromBuffer(data, registry);
  factory NoMalhaEstrada.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoMalhaEstrada()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NoMalhaEstrada',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: NoMalhaEstrada.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'noOsmId')
    ..aI(2, _omitFieldNames ? '' : 'latitudeE7', fieldType: $pb.PbFieldType.OS3)
    ..aI(3, _omitFieldNames ? '' : 'longitudeE7',
        fieldType: $pb.PbFieldType.OS3)
    ..aI(4, _omitFieldNames ? '' : 'distanciaMetros')
    ..aOB(5, _omitFieldNames ? '' : 'naBorda')
    ..aI(6, _omitFieldNames ? '' : 'duracaoMinutos')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoMalhaEstrada clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoMalhaEstrada copyWith(void Function(NoMalhaEstrada) updates) =>
      super.copyWith((message) => updates(message as NoMalhaEstrada))
          as NoMalhaEstrada;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NoMalhaEstrada() / NoMalhaEstrada.new instead')
  static NoMalhaEstrada create() => NoMalhaEstrada._();
  static $pb.GeneratedMessage $_createMessage() => NoMalhaEstrada._();
  @$core.override
  NoMalhaEstrada createEmptyInstance() => NoMalhaEstrada._();
  @$core.pragma('dart2js:noInline')
  static NoMalhaEstrada getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NoMalhaEstrada>(
          NoMalhaEstrada.$_createMessage);
  static NoMalhaEstrada? _defaultInstance;

  /// Identificador original de 64 bits do nó no OpenStreetMap.
  @$pb.TagNumber(1)
  $fixnum.Int64 get noOsmId => $_getI64(0);
  @$pb.TagNumber(1)
  set noOsmId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNoOsmId() => $_has(0);
  @$pb.TagNumber(1)
  void clearNoOsmId() => $_clearField(1);

  /// Latitude do nó rodoviário no padrão E7 (graus * 10^7).
  @$pb.TagNumber(2)
  $core.int get latitudeE7 => $_getIZ(1);
  @$pb.TagNumber(2)
  set latitudeE7($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatitudeE7() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatitudeE7() => $_clearField(2);

  /// Longitude do nó rodoviário no padrão E7 (graus * 10^7).
  @$pb.TagNumber(3)
  $core.int get longitudeE7 => $_getIZ(2);
  @$pb.TagNumber(3)
  set longitudeE7($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLongitudeE7() => $_has(2);
  @$pb.TagNumber(3)
  void clearLongitudeE7() => $_clearField(3);

  /// Distância rodoviária real em metros a partir da localização do pico até este nó.
  @$pb.TagNumber(4)
  $core.int get distanciaMetros => $_getIZ(3);
  @$pb.TagNumber(4)
  set distanciaMetros($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDistanciaMetros() => $_has(3);
  @$pb.TagNumber(4)
  void clearDistanciaMetros() => $_clearField(4);

  /// Indica se o nó pertence aos anéis de borda da malha (true) ou é o ponto de ancoragem (false).
  @$pb.TagNumber(5)
  $core.bool get naBorda => $_getBF(4);
  @$pb.TagNumber(5)
  set naBorda($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNaBorda() => $_has(4);
  @$pb.TagNumber(5)
  void clearNaBorda() => $_clearField(5);

  /// Duração estimada de direção sem trânsito (em minutos) do nó até o estacionamento do pico.
  @$pb.TagNumber(6)
  $core.int get duracaoMinutos => $_getIZ(5);
  @$pb.TagNumber(6)
  set duracaoMinutos($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDuracaoMinutos() => $_has(5);
  @$pb.TagNumber(6)
  void clearDuracaoMinutos() => $_clearField(6);
}

/// Malha de nós rodoviários pré-computados a partir da localização de referência do croqui.
class MalhaEstrada extends $pb.GeneratedMessage {
  factory MalhaEstrada({
    $core.int? latitudeReferenciaE7,
    $core.int? longitudeReferenciaE7,
    $core.Iterable<NoMalhaEstrada>? nos,
    $core.int? versao,
  }) {
    final result = MalhaEstrada._();
    if (latitudeReferenciaE7 != null)
      result.latitudeReferenciaE7 = latitudeReferenciaE7;
    if (longitudeReferenciaE7 != null)
      result.longitudeReferenciaE7 = longitudeReferenciaE7;
    if (nos != null) result.nos.addAll(nos);
    if (versao != null) result.versao = versao;
    return result;
  }

  MalhaEstrada._();

  factory MalhaEstrada.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MalhaEstrada()..mergeFromBuffer(data, registry);
  factory MalhaEstrada.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MalhaEstrada()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MalhaEstrada',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: MalhaEstrada.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'latitudeReferenciaE7',
        fieldType: $pb.PbFieldType.OS3)
    ..aI(2, _omitFieldNames ? '' : 'longitudeReferenciaE7',
        fieldType: $pb.PbFieldType.OS3)
    ..pPM<NoMalhaEstrada>(3, _omitFieldNames ? '' : 'nos',
        subBuilder: NoMalhaEstrada.$_createMessage)
    ..aI(4, _omitFieldNames ? '' : 'versao')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MalhaEstrada clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MalhaEstrada copyWith(void Function(MalhaEstrada) updates) =>
      super.copyWith((message) => updates(message as MalhaEstrada))
          as MalhaEstrada;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MalhaEstrada() / MalhaEstrada.new instead')
  static MalhaEstrada create() => MalhaEstrada._();
  static $pb.GeneratedMessage $_createMessage() => MalhaEstrada._();
  @$core.override
  MalhaEstrada createEmptyInstance() => MalhaEstrada._();
  @$core.pragma('dart2js:noInline')
  static MalhaEstrada getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MalhaEstrada>(
          MalhaEstrada.$_createMessage);
  static MalhaEstrada? _defaultInstance;

  /// Latitude de referência (Croqui.localizacao.latitude) para a qual a malha foi gerada.
  @$pb.TagNumber(1)
  $core.int get latitudeReferenciaE7 => $_getIZ(0);
  @$pb.TagNumber(1)
  set latitudeReferenciaE7($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLatitudeReferenciaE7() => $_has(0);
  @$pb.TagNumber(1)
  void clearLatitudeReferenciaE7() => $_clearField(1);

  /// Longitude de referência (Croqui.localizacao.longitude) para a qual a malha foi gerada.
  @$pb.TagNumber(2)
  $core.int get longitudeReferenciaE7 => $_getIZ(1);
  @$pb.TagNumber(2)
  set longitudeReferenciaE7($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLongitudeReferenciaE7() => $_has(1);
  @$pb.TagNumber(2)
  void clearLongitudeReferenciaE7() => $_clearField(2);

  /// Lista ordenada de nós rodoviários pré-computados para o croqui.
  @$pb.TagNumber(3)
  $pb.PbList<NoMalhaEstrada> get nos => $_getList(2);

  /// Versão do algoritmo de geração da malha de pontos rodoviários.
  @$pb.TagNumber(4)
  $core.int get versao => $_getIZ(3);
  @$pb.TagNumber(4)
  set versao($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVersao() => $_has(3);
  @$pb.TagNumber(4)
  void clearVersao() => $_clearField(4);
}

/// Mensagem legada deprecada pela unificação em Croqui (mantida oculta para dual-write v4).
/// NEXT_ID: 17
@$core.Deprecated('This message is deprecated')
class Pico extends $pb.GeneratedMessage {
  factory Pico({
    $core.String? nome,
    $core.String? descricao,
    $core.String? estado,
    Coordenada? localizacao,
    $core.String? urlGoogleMaps,
    $core.String? nomeAssociacao,
    $core.String? urlFiliacaoAssociacao,
    $core.String? chavePixManutencao,
    $core.Iterable<Patrocinador>? patrocinadores,
    $core.Iterable<SetorOuGrupo>? setoresOuGrupos,
    ArquivoMapas? mapasGerais,
    PrecomputadosCroqui? precomputados,
    $core.String? cidade,
    ArquivoMalhaEstrada? malhaEstrada,
    ArquivoMapaNavegacao? mapaNavegacao,
  }) {
    final result = Pico._();
    if (nome != null) result.nome = nome;
    if (descricao != null) result.descricao = descricao;
    if (estado != null) result.estado = estado;
    if (localizacao != null) result.localizacao = localizacao;
    if (urlGoogleMaps != null) result.urlGoogleMaps = urlGoogleMaps;
    if (nomeAssociacao != null) result.nomeAssociacao = nomeAssociacao;
    if (urlFiliacaoAssociacao != null)
      result.urlFiliacaoAssociacao = urlFiliacaoAssociacao;
    if (chavePixManutencao != null)
      result.chavePixManutencao = chavePixManutencao;
    if (patrocinadores != null) result.patrocinadores.addAll(patrocinadores);
    if (setoresOuGrupos != null) result.setoresOuGrupos.addAll(setoresOuGrupos);
    if (mapasGerais != null) result.mapasGerais = mapasGerais;
    if (precomputados != null) result.precomputados = precomputados;
    if (cidade != null) result.cidade = cidade;
    if (malhaEstrada != null) result.malhaEstrada = malhaEstrada;
    if (mapaNavegacao != null) result.mapaNavegacao = mapaNavegacao;
    return result;
  }

  Pico._();

  factory Pico.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pico()..mergeFromBuffer(data, registry);
  factory Pico.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pico()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Pico',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Pico.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aOS(2, _omitFieldNames ? '' : 'descricao')
    ..aOS(3, _omitFieldNames ? '' : 'estado')
    ..aOM<Coordenada>(4, _omitFieldNames ? '' : 'localizacao',
        subBuilder: Coordenada.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'urlGoogleMaps')
    ..aOS(6, _omitFieldNames ? '' : 'nomeAssociacao')
    ..aOS(7, _omitFieldNames ? '' : 'urlFiliacaoAssociacao')
    ..aOS(8, _omitFieldNames ? '' : 'chavePixManutencao')
    ..pPM<Patrocinador>(9, _omitFieldNames ? '' : 'patrocinadores',
        subBuilder: Patrocinador.$_createMessage)
    ..pPM<SetorOuGrupo>(11, _omitFieldNames ? '' : 'setoresOuGrupos',
        subBuilder: SetorOuGrupo.$_createMessage)
    ..aOM<ArquivoMapas>(12, _omitFieldNames ? '' : 'mapasGerais',
        subBuilder: ArquivoMapas.$_createMessage)
    ..aOM<PrecomputadosCroqui>(13, _omitFieldNames ? '' : 'precomputados',
        subBuilder: PrecomputadosCroqui.$_createMessage)
    ..aOS(14, _omitFieldNames ? '' : 'cidade')
    ..aOM<ArquivoMalhaEstrada>(15, _omitFieldNames ? '' : 'malhaEstrada',
        subBuilder: ArquivoMalhaEstrada.$_createMessage)
    ..aOM<ArquivoMapaNavegacao>(16, _omitFieldNames ? '' : 'mapaNavegacao',
        subBuilder: ArquivoMapaNavegacao.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pico clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pico copyWith(void Function(Pico) updates) =>
      super.copyWith((message) => updates(message as Pico)) as Pico;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Pico() / Pico.new instead')
  static Pico create() => Pico._();
  static $pb.GeneratedMessage $_createMessage() => Pico._();
  @$core.override
  Pico createEmptyInstance() => Pico._();
  @$core.pragma('dart2js:noInline')
  static Pico getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Pico>(Pico.$_createMessage);
  static Pico? _defaultInstance;

  /// Nome oficial do pico de escalada.
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Visão geral, história e informações gerais de acesso.
  @$pb.TagNumber(2)
  $core.String get descricao => $_getSZ(1);
  @$pb.TagNumber(2)
  set descricao($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescricao() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescricao() => $_clearField(2);

  /// Estado do local de escalada.
  @$pb.TagNumber(3)
  $core.String get estado => $_getSZ(2);
  @$pb.TagNumber(3)
  set estado($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEstado() => $_has(2);
  @$pb.TagNumber(3)
  void clearEstado() => $_clearField(3);

  /// Localização do ponto de referência principal (geralmente o estacionamento).
  @$pb.TagNumber(4)
  Coordenada get localizacao => $_getN(3);
  @$pb.TagNumber(4)
  set localizacao(Coordenada value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLocalizacao() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocalizacao() => $_clearField(4);
  @$pb.TagNumber(4)
  Coordenada ensureLocalizacao() => $_ensure(3);

  /// Link para o ponto de referência principal no Google Maps.
  @$pb.TagNumber(5)
  $core.String get urlGoogleMaps => $_getSZ(4);
  @$pb.TagNumber(5)
  set urlGoogleMaps($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUrlGoogleMaps() => $_has(4);
  @$pb.TagNumber(5)
  void clearUrlGoogleMaps() => $_clearField(5);

  /// Nome da associação local responsável (ex: ARESTA).
  @$pb.TagNumber(6)
  $core.String get nomeAssociacao => $_getSZ(5);
  @$pb.TagNumber(6)
  set nomeAssociacao($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasNomeAssociacao() => $_has(5);
  @$pb.TagNumber(6)
  void clearNomeAssociacao() => $_clearField(6);

  /// Link para a página onde o escalador pode se afiliar.
  @$pb.TagNumber(7)
  $core.String get urlFiliacaoAssociacao => $_getSZ(6);
  @$pb.TagNumber(7)
  set urlFiliacaoAssociacao($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUrlFiliacaoAssociacao() => $_has(6);
  @$pb.TagNumber(7)
  void clearUrlFiliacaoAssociacao() => $_clearField(7);

  /// Chave Pix para contribuições diretas ao fundo de manutenção local.
  @$pb.TagNumber(8)
  $core.String get chavePixManutencao => $_getSZ(7);
  @$pb.TagNumber(8)
  set chavePixManutencao($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasChavePixManutencao() => $_has(7);
  @$pb.TagNumber(8)
  void clearChavePixManutencao() => $_clearField(8);

  /// Patrocinadores atuais do croqui deste local.
  @$pb.TagNumber(9)
  $pb.PbList<Patrocinador> get patrocinadores => $_getList(8);

  /// Elementos de escalada contidos neste pico (setores ou grupos).
  @$pb.TagNumber(11)
  $pb.PbList<SetorOuGrupo> get setoresOuGrupos => $_getList(9);

  /// Mapas gerais do pico, como por exemplo mapas de acesso.
  @$pb.TagNumber(12)
  ArquivoMapas get mapasGerais => $_getN(10);
  @$pb.TagNumber(12)
  set mapasGerais(ArquivoMapas value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasMapasGerais() => $_has(10);
  @$pb.TagNumber(12)
  void clearMapasGerais() => $_clearField(12);
  @$pb.TagNumber(12)
  ArquivoMapas ensureMapasGerais() => $_ensure(10);

  /// Estatísticas pré-computadas do pico, geradas na compilação.
  @$pb.TagNumber(13)
  PrecomputadosCroqui get precomputados => $_getN(11);
  @$pb.TagNumber(13)
  set precomputados(PrecomputadosCroqui value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasPrecomputados() => $_has(11);
  @$pb.TagNumber(13)
  void clearPrecomputados() => $_clearField(13);
  @$pb.TagNumber(13)
  PrecomputadosCroqui ensurePrecomputados() => $_ensure(11);

  /// Cidade (município) do local de escalada.
  @$pb.TagNumber(14)
  $core.String get cidade => $_getSZ(12);
  @$pb.TagNumber(14)
  set cidade($core.String value) => $_setString(12, value);
  @$pb.TagNumber(14)
  $core.bool hasCidade() => $_has(12);
  @$pb.TagNumber(14)
  void clearCidade() => $_clearField(14);

  /// Malha de nós rodoviários do OpenStreetMap pré-computada para a localização do pico (malha_estrada.yaml).
  @$pb.TagNumber(15)
  ArquivoMalhaEstrada get malhaEstrada => $_getN(13);
  @$pb.TagNumber(15)
  set malhaEstrada(ArquivoMalhaEstrada value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasMalhaEstrada() => $_has(13);
  @$pb.TagNumber(15)
  void clearMalhaEstrada() => $_clearField(15);
  @$pb.TagNumber(15)
  ArquivoMalhaEstrada ensureMalhaEstrada() => $_ensure(13);

  /// Grafo topológico unificado de navegação offline do pico (mapa_navegacao.yaml).
  @$pb.TagNumber(16)
  ArquivoMapaNavegacao get mapaNavegacao => $_getN(14);
  @$pb.TagNumber(16)
  set mapaNavegacao(ArquivoMapaNavegacao value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasMapaNavegacao() => $_has(14);
  @$pb.TagNumber(16)
  void clearMapaNavegacao() => $_clearField(16);
  @$pb.TagNumber(16)
  ArquivoMapaNavegacao ensureMapaNavegacao() => $_ensure(14);
}

enum ArquivoMapaNavegacao_Arquivo { caminho, conteudo, notSet }

/// Arquivo externo que contém o MapaNavegacao em formato YAML (mapa_navegacao.yaml).
class ArquivoMapaNavegacao extends $pb.GeneratedMessage {
  factory ArquivoMapaNavegacao({
    $core.String? caminho,
    MapaNavegacao? conteudo,
  }) {
    final result = ArquivoMapaNavegacao._();
    if (caminho != null) result.caminho = caminho;
    if (conteudo != null) result.conteudo = conteudo;
    return result;
  }

  ArquivoMapaNavegacao._();

  factory ArquivoMapaNavegacao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoMapaNavegacao()..mergeFromBuffer(data, registry);
  factory ArquivoMapaNavegacao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoMapaNavegacao()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ArquivoMapaNavegacao_Arquivo>
      _ArquivoMapaNavegacao_ArquivoByTag = {
    1: ArquivoMapaNavegacao_Arquivo.caminho,
    2: ArquivoMapaNavegacao_Arquivo.conteudo,
    0: ArquivoMapaNavegacao_Arquivo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArquivoMapaNavegacao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArquivoMapaNavegacao.$_createMessage)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'caminho')
    ..aOM<MapaNavegacao>(2, _omitFieldNames ? '' : 'conteudo',
        subBuilder: MapaNavegacao.$_createMessage)
    ..hasExtensions = true;
  static final extMetadadosArquivo = $pb.Extension<MetadadosArquivoNoEditor>(
      _omitMessageNames ? '' : 'aresta.ArquivoMapaNavegacao',
      _omitFieldNames ? '' : 'extMetadadosArquivo',
      1000,
      $pb.PbFieldType.OM,
      defaultOrMaker: MetadadosArquivoNoEditor.getDefault,
      subBuilder: MetadadosArquivoNoEditor.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoMapaNavegacao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoMapaNavegacao copyWith(void Function(ArquivoMapaNavegacao) updates) =>
      super.copyWith((message) => updates(message as ArquivoMapaNavegacao))
          as ArquivoMapaNavegacao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArquivoMapaNavegacao() / ArquivoMapaNavegacao.new instead')
  static ArquivoMapaNavegacao create() => ArquivoMapaNavegacao._();
  static $pb.GeneratedMessage $_createMessage() => ArquivoMapaNavegacao._();
  @$core.override
  ArquivoMapaNavegacao createEmptyInstance() => ArquivoMapaNavegacao._();
  @$core.pragma('dart2js:noInline')
  static ArquivoMapaNavegacao getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArquivoMapaNavegacao>(
          ArquivoMapaNavegacao.$_createMessage);
  static ArquivoMapaNavegacao? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  ArquivoMapaNavegacao_Arquivo whichArquivo() =>
      _ArquivoMapaNavegacao_ArquivoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearArquivo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get caminho => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminho($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminho() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminho() => $_clearField(1);

  @$pb.TagNumber(2)
  MapaNavegacao get conteudo => $_getN(1);
  @$pb.TagNumber(2)
  set conteudo(MapaNavegacao value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConteudo() => $_has(1);
  @$pb.TagNumber(2)
  void clearConteudo() => $_clearField(2);
  @$pb.TagNumber(2)
  MapaNavegacao ensureConteudo() => $_ensure(1);
}

/// Grafo topológico unificado de navegação offline de um Croqui.
class MapaNavegacao extends $pb.GeneratedMessage {
  factory MapaNavegacao({
    $core.Iterable<TrechoNavegacao>? trechos,
    $core.Iterable<Estacionamento>? estacionamentos,
    $core.Iterable<PontoDestinoEscalada>? destinos,
    $core.Iterable<MarcoNavegacao>? marcos,
    ArquivoBaseVetorial? baseVetorial,
  }) {
    final result = MapaNavegacao._();
    if (trechos != null) result.trechos.addAll(trechos);
    if (estacionamentos != null) result.estacionamentos.addAll(estacionamentos);
    if (destinos != null) result.destinos.addAll(destinos);
    if (marcos != null) result.marcos.addAll(marcos);
    if (baseVetorial != null) result.baseVetorial = baseVetorial;
    return result;
  }

  MapaNavegacao._();

  factory MapaNavegacao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MapaNavegacao()..mergeFromBuffer(data, registry);
  factory MapaNavegacao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MapaNavegacao()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MapaNavegacao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: MapaNavegacao.$_createMessage)
    ..pPM<TrechoNavegacao>(1, _omitFieldNames ? '' : 'trechos',
        subBuilder: TrechoNavegacao.$_createMessage)
    ..pPM<Estacionamento>(2, _omitFieldNames ? '' : 'estacionamentos',
        subBuilder: Estacionamento.$_createMessage)
    ..pPM<PontoDestinoEscalada>(3, _omitFieldNames ? '' : 'destinos',
        subBuilder: PontoDestinoEscalada.$_createMessage)
    ..pPM<MarcoNavegacao>(4, _omitFieldNames ? '' : 'marcos',
        subBuilder: MarcoNavegacao.$_createMessage)
    ..aOM<ArquivoBaseVetorial>(5, _omitFieldNames ? '' : 'baseVetorial',
        subBuilder: ArquivoBaseVetorial.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapaNavegacao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapaNavegacao copyWith(void Function(MapaNavegacao) updates) =>
      super.copyWith((message) => updates(message as MapaNavegacao))
          as MapaNavegacao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MapaNavegacao() / MapaNavegacao.new instead')
  static MapaNavegacao create() => MapaNavegacao._();
  static $pb.GeneratedMessage $_createMessage() => MapaNavegacao._();
  @$core.override
  MapaNavegacao createEmptyInstance() => MapaNavegacao._();
  @$core.pragma('dart2js:noInline')
  static MapaNavegacao getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MapaNavegacao>(
          MapaNavegacao.$_createMessage);
  static MapaNavegacao? _defaultInstance;

  /// Arestas de navegação conectadas por igualdade exata E7 nas extremidades.
  @$pb.TagNumber(1)
  $pb.PbList<TrechoNavegacao> get trechos => $_getList(0);

  /// Pontos canônicos de estacionamento e início de caminhada do croqui.
  @$pb.TagNumber(2)
  $pb.PbList<Estacionamento> get estacionamentos => $_getList(1);

  /// Destinos de escalada vinculados a Grupo, Setor ou Escalada via alvo_uid.
  @$pb.TagNumber(3)
  $pb.PbList<PontoDestinoEscalada> get destinos => $_getList(2);

  /// Marcos intermediários de orientação, bifurcação, água, porteira, perigo ou ancoragem de rapel.
  @$pb.TagNumber(4)
  $pb.PbList<MarcoNavegacao> get marcos => $_getList(3);

  /// Camada base vetorial e topográfica pré-computada (OSM + curvas de nível SRTM 10m/50m).
  @$pb.TagNumber(5)
  ArquivoBaseVetorial get baseVetorial => $_getN(4);
  @$pb.TagNumber(5)
  set baseVetorial(ArquivoBaseVetorial value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasBaseVetorial() => $_has(4);
  @$pb.TagNumber(5)
  void clearBaseVetorial() => $_clearField(5);
  @$pb.TagNumber(5)
  ArquivoBaseVetorial ensureBaseVetorial() => $_ensure(4);
}

/// Modalidade física de locomoção de um trecho de navegação.
class ModalidadeTrecho extends $pb.GeneratedMessage {
  factory ModalidadeTrecho() => ModalidadeTrecho._();

  ModalidadeTrecho._();

  factory ModalidadeTrecho.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModalidadeTrecho()..mergeFromBuffer(data, registry);
  factory ModalidadeTrecho.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModalidadeTrecho()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModalidadeTrecho',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ModalidadeTrecho.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModalidadeTrecho clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModalidadeTrecho copyWith(void Function(ModalidadeTrecho) updates) =>
      super.copyWith((message) => updates(message as ModalidadeTrecho))
          as ModalidadeTrecho;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModalidadeTrecho() / ModalidadeTrecho.new instead')
  static ModalidadeTrecho create() => ModalidadeTrecho._();
  static $pb.GeneratedMessage $_createMessage() => ModalidadeTrecho._();
  @$core.override
  ModalidadeTrecho createEmptyInstance() => ModalidadeTrecho._();
  @$core.pragma('dart2js:noInline')
  static ModalidadeTrecho getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModalidadeTrecho>(
          ModalidadeTrecho.$_createMessage);
  static ModalidadeTrecho? _defaultInstance;
}

/// Restrição direcional de travessia de um trecho no grafo.
class SentidoTrecho extends $pb.GeneratedMessage {
  factory SentidoTrecho() => SentidoTrecho._();

  SentidoTrecho._();

  factory SentidoTrecho.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SentidoTrecho()..mergeFromBuffer(data, registry);
  factory SentidoTrecho.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SentidoTrecho()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SentidoTrecho',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: SentidoTrecho.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SentidoTrecho clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SentidoTrecho copyWith(void Function(SentidoTrecho) updates) =>
      super.copyWith((message) => updates(message as SentidoTrecho))
          as SentidoTrecho;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SentidoTrecho() / SentidoTrecho.new instead')
  static SentidoTrecho create() => SentidoTrecho._();
  static $pb.GeneratedMessage $_createMessage() => SentidoTrecho._();
  @$core.override
  SentidoTrecho createEmptyInstance() => SentidoTrecho._();
  @$core.pragma('dart2js:noInline')
  static SentidoTrecho getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SentidoTrecho>(
          SentidoTrecho.$_createMessage);
  static SentidoTrecho? _defaultInstance;
}

/// Métricas altimétricas e durações bidirecionais pré-computadas pela função de Tobler sobre SRTM z=14.
class PrecomputadosTrecho extends $pb.GeneratedMessage {
  factory PrecomputadosTrecho({
    $core.int? extensaoMetros,
    $core.int? subidaIdaMetros,
    $core.int? descidaIdaMetros,
    $core.int? duracaoIdaSegundos,
    $core.int? duracaoVoltaSegundos,
    $core.Iterable<$core.int>? cotasMetros,
  }) {
    final result = PrecomputadosTrecho._();
    if (extensaoMetros != null) result.extensaoMetros = extensaoMetros;
    if (subidaIdaMetros != null) result.subidaIdaMetros = subidaIdaMetros;
    if (descidaIdaMetros != null) result.descidaIdaMetros = descidaIdaMetros;
    if (duracaoIdaSegundos != null)
      result.duracaoIdaSegundos = duracaoIdaSegundos;
    if (duracaoVoltaSegundos != null)
      result.duracaoVoltaSegundos = duracaoVoltaSegundos;
    if (cotasMetros != null) result.cotasMetros.addAll(cotasMetros);
    return result;
  }

  PrecomputadosTrecho._();

  factory PrecomputadosTrecho.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosTrecho()..mergeFromBuffer(data, registry);
  factory PrecomputadosTrecho.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrecomputadosTrecho()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrecomputadosTrecho',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PrecomputadosTrecho.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'extensaoMetros')
    ..aI(2, _omitFieldNames ? '' : 'subidaIdaMetros')
    ..aI(3, _omitFieldNames ? '' : 'descidaIdaMetros')
    ..aI(4, _omitFieldNames ? '' : 'duracaoIdaSegundos')
    ..aI(5, _omitFieldNames ? '' : 'duracaoVoltaSegundos')
    ..p<$core.int>(6, _omitFieldNames ? '' : 'cotasMetros', $pb.PbFieldType.KS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosTrecho clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrecomputadosTrecho copyWith(void Function(PrecomputadosTrecho) updates) =>
      super.copyWith((message) => updates(message as PrecomputadosTrecho))
          as PrecomputadosTrecho;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use PrecomputadosTrecho() / PrecomputadosTrecho.new instead')
  static PrecomputadosTrecho create() => PrecomputadosTrecho._();
  static $pb.GeneratedMessage $_createMessage() => PrecomputadosTrecho._();
  @$core.override
  PrecomputadosTrecho createEmptyInstance() => PrecomputadosTrecho._();
  @$core.pragma('dart2js:noInline')
  static PrecomputadosTrecho getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrecomputadosTrecho>(
          PrecomputadosTrecho.$_createMessage);
  static PrecomputadosTrecho? _defaultInstance;

  /// Comprimento geodésico acumulado do trecho em metros.
  @$pb.TagNumber(1)
  $core.int get extensaoMetros => $_getIZ(0);
  @$pb.TagNumber(1)
  set extensaoMetros($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasExtensaoMetros() => $_has(0);
  @$pb.TagNumber(1)
  void clearExtensaoMetros() => $_clearField(1);

  /// Ganho altimétrico acumulado na direção pontos[0] -> pontos[-1] em metros.
  @$pb.TagNumber(2)
  $core.int get subidaIdaMetros => $_getIZ(1);
  @$pb.TagNumber(2)
  set subidaIdaMetros($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSubidaIdaMetros() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubidaIdaMetros() => $_clearField(2);

  /// Perda altimétrica acumulada na direção pontos[0] -> pontos[-1] em metros.
  @$pb.TagNumber(3)
  $core.int get descidaIdaMetros => $_getIZ(2);
  @$pb.TagNumber(3)
  set descidaIdaMetros($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescidaIdaMetros() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescidaIdaMetros() => $_clearField(3);

  /// Tempo estimado de travessia na direção pontos[0] -> pontos[-1] em segundos.
  @$pb.TagNumber(4)
  $core.int get duracaoIdaSegundos => $_getIZ(3);
  @$pb.TagNumber(4)
  set duracaoIdaSegundos($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDuracaoIdaSegundos() => $_has(3);
  @$pb.TagNumber(4)
  void clearDuracaoIdaSegundos() => $_clearField(4);

  /// Tempo estimado de travessia na direção pontos[-1] -> pontos[0] em segundos (0 quando unidirecional).
  @$pb.TagNumber(5)
  $core.int get duracaoVoltaSegundos => $_getIZ(4);
  @$pb.TagNumber(5)
  set duracaoVoltaSegundos($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDuracaoVoltaSegundos() => $_has(4);
  @$pb.TagNumber(5)
  void clearDuracaoVoltaSegundos() => $_clearField(5);

  /// Cotas em metros (SRTM z=14) correspondentes a cada vértice de pontos.
  @$pb.TagNumber(6)
  $pb.PbList<$core.int> get cotasMetros => $_getList(5);
}

/// Aresta topológica de trilha, estrada interna ou rapel (conecta por extremidades E7; uid endereça traduções).
class TrechoNavegacao extends $pb.GeneratedMessage {
  factory TrechoNavegacao({
    $core.String? nome,
    ModalidadeTrecho_Enum? modalidade,
    SentidoTrecho_Enum? sentido,
    $core.Iterable<Coordenada>? pontos,
    $core.bool? ocultarExportacaoOsm,
    PrecomputadosTrecho? precomputados,
    $core.String? uid,
  }) {
    final result = TrechoNavegacao._();
    if (nome != null) result.nome = nome;
    if (modalidade != null) result.modalidade = modalidade;
    if (sentido != null) result.sentido = sentido;
    if (pontos != null) result.pontos.addAll(pontos);
    if (ocultarExportacaoOsm != null)
      result.ocultarExportacaoOsm = ocultarExportacaoOsm;
    if (precomputados != null) result.precomputados = precomputados;
    if (uid != null) result.uid = uid;
    return result;
  }

  TrechoNavegacao._();

  factory TrechoNavegacao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrechoNavegacao()..mergeFromBuffer(data, registry);
  factory TrechoNavegacao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrechoNavegacao()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrechoNavegacao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: TrechoNavegacao.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aE<ModalidadeTrecho_Enum>(2, _omitFieldNames ? '' : 'modalidade',
        enumValues: ModalidadeTrecho_Enum.values)
    ..aE<SentidoTrecho_Enum>(3, _omitFieldNames ? '' : 'sentido',
        enumValues: SentidoTrecho_Enum.values)
    ..pPM<Coordenada>(4, _omitFieldNames ? '' : 'pontos',
        subBuilder: Coordenada.$_createMessage)
    ..aOB(5, _omitFieldNames ? '' : 'ocultarExportacaoOsm')
    ..aOM<PrecomputadosTrecho>(6, _omitFieldNames ? '' : 'precomputados',
        subBuilder: PrecomputadosTrecho.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'uid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrechoNavegacao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrechoNavegacao copyWith(void Function(TrechoNavegacao) updates) =>
      super.copyWith((message) => updates(message as TrechoNavegacao))
          as TrechoNavegacao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TrechoNavegacao() / TrechoNavegacao.new instead')
  static TrechoNavegacao create() => TrechoNavegacao._();
  static $pb.GeneratedMessage $_createMessage() => TrechoNavegacao._();
  @$core.override
  TrechoNavegacao createEmptyInstance() => TrechoNavegacao._();
  @$core.pragma('dart2js:noInline')
  static TrechoNavegacao getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TrechoNavegacao>(
          TrechoNavegacao.$_createMessage);
  static TrechoNavegacao? _defaultInstance;

  /// Nome opcional do trecho (ex: "Trilha Principal", "Descida do Cume").
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Modalidade do trecho.
  @$pb.TagNumber(2)
  ModalidadeTrecho_Enum get modalidade => $_getN(1);
  @$pb.TagNumber(2)
  set modalidade(ModalidadeTrecho_Enum value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasModalidade() => $_has(1);
  @$pb.TagNumber(2)
  void clearModalidade() => $_clearField(2);

  /// Direcionalidade permitida no roteamento.
  @$pb.TagNumber(3)
  SentidoTrecho_Enum get sentido => $_getN(2);
  @$pb.TagNumber(3)
  set sentido(SentidoTrecho_Enum value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSentido() => $_has(2);
  @$pb.TagNumber(3)
  void clearSentido() => $_clearField(3);

  /// Polilinha ordenada de coordenadas E7 do trecho (extremidades definem a conectividade do grafo).
  @$pb.TagNumber(4)
  $pb.PbList<Coordenada> get pontos => $_getList(3);

  /// Indica se o trecho deve ser omitido em futuras exportações públicas para o OpenStreetMap.
  @$pb.TagNumber(5)
  $core.bool get ocultarExportacaoOsm => $_getBF(4);
  @$pb.TagNumber(5)
  set ocultarExportacaoOsm($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOcultarExportacaoOsm() => $_has(4);
  @$pb.TagNumber(5)
  void clearOcultarExportacaoOsm() => $_clearField(5);

  /// Perfil altimétrico e tempos de caminhada pré-calculados na compilação.
  @$pb.TagNumber(6)
  PrecomputadosTrecho get precomputados => $_getN(5);
  @$pb.TagNumber(6)
  set precomputados(PrecomputadosTrecho value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasPrecomputados() => $_has(5);
  @$pb.TagNumber(6)
  void clearPrecomputados() => $_clearField(6);
  @$pb.TagNumber(6)
  PrecomputadosTrecho ensurePrecomputados() => $_ensure(5);

  /// Identificador único descentralizado permanente (NanoID 14c) para endereçamento de traduções.
  @$pb.TagNumber(7)
  $core.String get uid => $_getSZ(6);
  @$pb.TagNumber(7)
  set uid($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUid() => $_has(6);
  @$pb.TagNumber(7)
  void clearUid() => $_clearField(7);
}

/// Exigência de veículo para chegar a um estacionamento do pico.
class TipoAcessoVeiculo extends $pb.GeneratedMessage {
  factory TipoAcessoVeiculo() => TipoAcessoVeiculo._();

  TipoAcessoVeiculo._();

  factory TipoAcessoVeiculo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoAcessoVeiculo()..mergeFromBuffer(data, registry);
  factory TipoAcessoVeiculo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoAcessoVeiculo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TipoAcessoVeiculo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: TipoAcessoVeiculo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoAcessoVeiculo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoAcessoVeiculo copyWith(void Function(TipoAcessoVeiculo) updates) =>
      super.copyWith((message) => updates(message as TipoAcessoVeiculo))
          as TipoAcessoVeiculo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TipoAcessoVeiculo() / TipoAcessoVeiculo.new instead')
  static TipoAcessoVeiculo create() => TipoAcessoVeiculo._();
  static $pb.GeneratedMessage $_createMessage() => TipoAcessoVeiculo._();
  @$core.override
  TipoAcessoVeiculo createEmptyInstance() => TipoAcessoVeiculo._();
  @$core.pragma('dart2js:noInline')
  static TipoAcessoVeiculo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TipoAcessoVeiculo>(
          TipoAcessoVeiculo.$_createMessage);
  static TipoAcessoVeiculo? _defaultInstance;
}

/// Ponto canônico de estacionamento e origem de caminhada no croqui.
class Estacionamento extends $pb.GeneratedMessage {
  factory Estacionamento({
    $core.String? nome,
    Coordenada? localizacao,
    TipoAcessoVeiculo_Enum? tipoVeiculo,
    $core.String? urlGoogleMaps,
    $core.String? descricao,
    $core.String? uid,
  }) {
    final result = Estacionamento._();
    if (nome != null) result.nome = nome;
    if (localizacao != null) result.localizacao = localizacao;
    if (tipoVeiculo != null) result.tipoVeiculo = tipoVeiculo;
    if (urlGoogleMaps != null) result.urlGoogleMaps = urlGoogleMaps;
    if (descricao != null) result.descricao = descricao;
    if (uid != null) result.uid = uid;
    return result;
  }

  Estacionamento._();

  factory Estacionamento.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Estacionamento()..mergeFromBuffer(data, registry);
  factory Estacionamento.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Estacionamento()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Estacionamento',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Estacionamento.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aOM<Coordenada>(2, _omitFieldNames ? '' : 'localizacao',
        subBuilder: Coordenada.$_createMessage)
    ..aE<TipoAcessoVeiculo_Enum>(3, _omitFieldNames ? '' : 'tipoVeiculo',
        enumValues: TipoAcessoVeiculo_Enum.values)
    ..aOS(4, _omitFieldNames ? '' : 'urlGoogleMaps')
    ..aOS(5, _omitFieldNames ? '' : 'descricao')
    ..aOS(6, _omitFieldNames ? '' : 'uid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Estacionamento clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Estacionamento copyWith(void Function(Estacionamento) updates) =>
      super.copyWith((message) => updates(message as Estacionamento))
          as Estacionamento;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Estacionamento() / Estacionamento.new instead')
  static Estacionamento create() => Estacionamento._();
  static $pb.GeneratedMessage $_createMessage() => Estacionamento._();
  @$core.override
  Estacionamento createEmptyInstance() => Estacionamento._();
  @$core.pragma('dart2js:noInline')
  static Estacionamento getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Estacionamento>(
          Estacionamento.$_createMessage);
  static Estacionamento? _defaultInstance;

  /// Nome identificador do estacionamento (ex: "Estacionamento Principal").
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Coordenada geográfica E7 do estacionamento.
  @$pb.TagNumber(2)
  Coordenada get localizacao => $_getN(1);
  @$pb.TagNumber(2)
  set localizacao(Coordenada value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLocalizacao() => $_has(1);
  @$pb.TagNumber(2)
  void clearLocalizacao() => $_clearField(2);
  @$pb.TagNumber(2)
  Coordenada ensureLocalizacao() => $_ensure(1);

  /// Tipo de veículo recomendado para acesso até este ponto.
  @$pb.TagNumber(3)
  TipoAcessoVeiculo_Enum get tipoVeiculo => $_getN(2);
  @$pb.TagNumber(3)
  set tipoVeiculo(TipoAcessoVeiculo_Enum value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTipoVeiculo() => $_has(2);
  @$pb.TagNumber(3)
  void clearTipoVeiculo() => $_clearField(3);

  /// Link opcional para navegação rodoviária externa (Google Maps / Waze).
  @$pb.TagNumber(4)
  $core.String get urlGoogleMaps => $_getSZ(3);
  @$pb.TagNumber(4)
  set urlGoogleMaps($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUrlGoogleMaps() => $_has(3);
  @$pb.TagNumber(4)
  void clearUrlGoogleMaps() => $_clearField(4);

  /// Observações sobre vagas, segurança, portaria ou taxas.
  @$pb.TagNumber(5)
  $core.String get descricao => $_getSZ(4);
  @$pb.TagNumber(5)
  set descricao($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDescricao() => $_has(4);
  @$pb.TagNumber(5)
  void clearDescricao() => $_clearField(5);

  /// Identificador único descentralizado permanente (NanoID 14c) para endereçamento de traduções.
  @$pb.TagNumber(6)
  $core.String get uid => $_getSZ(5);
  @$pb.TagNumber(6)
  set uid($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUid() => $_has(5);
  @$pb.TagNumber(6)
  void clearUid() => $_clearField(6);
}

/// Ponto ou área de chegada vinculada a um Grupo, Setor ou Escalada do catálogo via alvo_uid.
class PontoDestinoEscalada extends $pb.GeneratedMessage {
  factory PontoDestinoEscalada({
    $core.String? alvoUid,
    Coordenada? localizacao,
    $core.Iterable<Coordenada>? poligonoArea,
    $core.Iterable<VarianteConflitoWaypoint>? variantesConflito,
  }) {
    final result = PontoDestinoEscalada._();
    if (alvoUid != null) result.alvoUid = alvoUid;
    if (localizacao != null) result.localizacao = localizacao;
    if (poligonoArea != null) result.poligonoArea.addAll(poligonoArea);
    if (variantesConflito != null)
      result.variantesConflito.addAll(variantesConflito);
    return result;
  }

  PontoDestinoEscalada._();

  factory PontoDestinoEscalada.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PontoDestinoEscalada()..mergeFromBuffer(data, registry);
  factory PontoDestinoEscalada.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PontoDestinoEscalada()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PontoDestinoEscalada',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PontoDestinoEscalada.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'alvoUid')
    ..aOM<Coordenada>(2, _omitFieldNames ? '' : 'localizacao',
        subBuilder: Coordenada.$_createMessage)
    ..pPM<Coordenada>(3, _omitFieldNames ? '' : 'poligonoArea',
        subBuilder: Coordenada.$_createMessage)
    ..pPM<VarianteConflitoWaypoint>(
        4, _omitFieldNames ? '' : 'variantesConflito',
        subBuilder: VarianteConflitoWaypoint.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PontoDestinoEscalada clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PontoDestinoEscalada copyWith(void Function(PontoDestinoEscalada) updates) =>
      super.copyWith((message) => updates(message as PontoDestinoEscalada))
          as PontoDestinoEscalada;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PontoDestinoEscalada() / PontoDestinoEscalada.new instead')
  static PontoDestinoEscalada create() => PontoDestinoEscalada._();
  static $pb.GeneratedMessage $_createMessage() => PontoDestinoEscalada._();
  @$core.override
  PontoDestinoEscalada createEmptyInstance() => PontoDestinoEscalada._();
  @$core.pragma('dart2js:noInline')
  static PontoDestinoEscalada getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PontoDestinoEscalada>(
          PontoDestinoEscalada.$_createMessage);
  static PontoDestinoEscalada? _defaultInstance;

  /// UID NanoID 14c da entidade referenciada (Grupo, Setor ou Escalada).
  @$pb.TagNumber(1)
  $core.String get alvoUid => $_getSZ(0);
  @$pb.TagNumber(1)
  set alvoUid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAlvoUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearAlvoUid() => $_clearField(1);

  /// Coordenada E7 de ancoragem do destino na malha de trilhas.
  @$pb.TagNumber(2)
  Coordenada get localizacao => $_getN(1);
  @$pb.TagNumber(2)
  set localizacao(Coordenada value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLocalizacao() => $_has(1);
  @$pb.TagNumber(2)
  void clearLocalizacao() => $_clearField(2);
  @$pb.TagNumber(2)
  Coordenada ensureLocalizacao() => $_ensure(1);

  /// Polígono opcional delimitando o perímetro espacial do setor ou bloco.
  @$pb.TagNumber(3)
  $pb.PbList<Coordenada> get poligonoArea => $_getList(2);

  /// Variantes temporárias de waypoints conflitantes pendentes de curadoria.
  @$pb.TagNumber(4)
  $pb.PbList<VarianteConflitoWaypoint> get variantesConflito => $_getList(3);
}

/// Categoria semântica de um marco intermediário na trilha.
class TipoMarco extends $pb.GeneratedMessage {
  factory TipoMarco() => TipoMarco._();

  TipoMarco._();

  factory TipoMarco.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoMarco()..mergeFromBuffer(data, registry);
  factory TipoMarco.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoMarco()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TipoMarco',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: TipoMarco.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoMarco clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoMarco copyWith(void Function(TipoMarco) updates) =>
      super.copyWith((message) => updates(message as TipoMarco)) as TipoMarco;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TipoMarco() / TipoMarco.new instead')
  static TipoMarco create() => TipoMarco._();
  static $pb.GeneratedMessage $_createMessage() => TipoMarco._();
  @$core.override
  TipoMarco createEmptyInstance() => TipoMarco._();
  @$core.pragma('dart2js:noInline')
  static TipoMarco getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TipoMarco>(TipoMarco.$_createMessage);
  static TipoMarco? _defaultInstance;
}

/// Variante original de um waypoint GPX preservada enquanto houver conflito textual no mesmo ponto.
class VarianteConflitoWaypoint extends $pb.GeneratedMessage {
  factory VarianteConflitoWaypoint({
    $core.String? arquivoOrigem,
    $core.String? titulo,
    $core.String? descricao,
    Coordenada? localizacaoOriginal,
  }) {
    final result = VarianteConflitoWaypoint._();
    if (arquivoOrigem != null) result.arquivoOrigem = arquivoOrigem;
    if (titulo != null) result.titulo = titulo;
    if (descricao != null) result.descricao = descricao;
    if (localizacaoOriginal != null)
      result.localizacaoOriginal = localizacaoOriginal;
    return result;
  }

  VarianteConflitoWaypoint._();

  factory VarianteConflitoWaypoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VarianteConflitoWaypoint()..mergeFromBuffer(data, registry);
  factory VarianteConflitoWaypoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VarianteConflitoWaypoint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VarianteConflitoWaypoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: VarianteConflitoWaypoint.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'arquivoOrigem')
    ..aOS(2, _omitFieldNames ? '' : 'titulo')
    ..aOS(3, _omitFieldNames ? '' : 'descricao')
    ..aOM<Coordenada>(4, _omitFieldNames ? '' : 'localizacaoOriginal',
        subBuilder: Coordenada.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VarianteConflitoWaypoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VarianteConflitoWaypoint copyWith(
          void Function(VarianteConflitoWaypoint) updates) =>
      super.copyWith((message) => updates(message as VarianteConflitoWaypoint))
          as VarianteConflitoWaypoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use VarianteConflitoWaypoint() / VarianteConflitoWaypoint.new instead')
  static VarianteConflitoWaypoint create() => VarianteConflitoWaypoint._();
  static $pb.GeneratedMessage $_createMessage() => VarianteConflitoWaypoint._();
  @$core.override
  VarianteConflitoWaypoint createEmptyInstance() =>
      VarianteConflitoWaypoint._();
  @$core.pragma('dart2js:noInline')
  static VarianteConflitoWaypoint getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VarianteConflitoWaypoint>(
          VarianteConflitoWaypoint.$_createMessage);
  static VarianteConflitoWaypoint? _defaultInstance;

  /// Nome do arquivo GPX de origem.
  @$pb.TagNumber(1)
  $core.String get arquivoOrigem => $_getSZ(0);
  @$pb.TagNumber(1)
  set arquivoOrigem($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArquivoOrigem() => $_has(0);
  @$pb.TagNumber(1)
  void clearArquivoOrigem() => $_clearField(1);

  /// Título original do waypoint (<name>).
  @$pb.TagNumber(2)
  $core.String get titulo => $_getSZ(1);
  @$pb.TagNumber(2)
  set titulo($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitulo() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitulo() => $_clearField(2);

  /// Descrição original do waypoint (<desc> / <cmt>).
  @$pb.TagNumber(3)
  $core.String get descricao => $_getSZ(2);
  @$pb.TagNumber(3)
  set descricao($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescricao() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescricao() => $_clearField(3);

  /// Coordenada bruta original antes do snap na trilha.
  @$pb.TagNumber(4)
  Coordenada get localizacaoOriginal => $_getN(3);
  @$pb.TagNumber(4)
  set localizacaoOriginal(Coordenada value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLocalizacaoOriginal() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocalizacaoOriginal() => $_clearField(4);
  @$pb.TagNumber(4)
  Coordenada ensureLocalizacaoOriginal() => $_ensure(3);
}

/// Marco intermediário posicionado sobre bifurcações ou trechos da malha de navegação.
class MarcoNavegacao extends $pb.GeneratedMessage {
  factory MarcoNavegacao({
    Coordenada? localizacao,
    TipoMarco_Enum? tipo,
    $core.String? titulo,
    $core.String? descricao,
    $core.String? caminhoFoto,
    $core.Iterable<VarianteConflitoWaypoint>? variantesConflito,
    $core.String? uid,
  }) {
    final result = MarcoNavegacao._();
    if (localizacao != null) result.localizacao = localizacao;
    if (tipo != null) result.tipo = tipo;
    if (titulo != null) result.titulo = titulo;
    if (descricao != null) result.descricao = descricao;
    if (caminhoFoto != null) result.caminhoFoto = caminhoFoto;
    if (variantesConflito != null)
      result.variantesConflito.addAll(variantesConflito);
    if (uid != null) result.uid = uid;
    return result;
  }

  MarcoNavegacao._();

  factory MarcoNavegacao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarcoNavegacao()..mergeFromBuffer(data, registry);
  factory MarcoNavegacao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarcoNavegacao()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarcoNavegacao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: MarcoNavegacao.$_createMessage)
    ..aOM<Coordenada>(1, _omitFieldNames ? '' : 'localizacao',
        subBuilder: Coordenada.$_createMessage)
    ..aE<TipoMarco_Enum>(2, _omitFieldNames ? '' : 'tipo',
        enumValues: TipoMarco_Enum.values)
    ..aOS(3, _omitFieldNames ? '' : 'titulo')
    ..aOS(4, _omitFieldNames ? '' : 'descricao')
    ..aOS(5, _omitFieldNames ? '' : 'caminhoFoto')
    ..pPM<VarianteConflitoWaypoint>(
        6, _omitFieldNames ? '' : 'variantesConflito',
        subBuilder: VarianteConflitoWaypoint.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'uid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarcoNavegacao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarcoNavegacao copyWith(void Function(MarcoNavegacao) updates) =>
      super.copyWith((message) => updates(message as MarcoNavegacao))
          as MarcoNavegacao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarcoNavegacao() / MarcoNavegacao.new instead')
  static MarcoNavegacao create() => MarcoNavegacao._();
  static $pb.GeneratedMessage $_createMessage() => MarcoNavegacao._();
  @$core.override
  MarcoNavegacao createEmptyInstance() => MarcoNavegacao._();
  @$core.pragma('dart2js:noInline')
  static MarcoNavegacao getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarcoNavegacao>(
          MarcoNavegacao.$_createMessage);
  static MarcoNavegacao? _defaultInstance;

  /// Coordenada E7 do marco (ancorada na trilha ou nó de bifurcação).
  @$pb.TagNumber(1)
  Coordenada get localizacao => $_getN(0);
  @$pb.TagNumber(1)
  set localizacao(Coordenada value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLocalizacao() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocalizacao() => $_clearField(1);
  @$pb.TagNumber(1)
  Coordenada ensureLocalizacao() => $_ensure(0);

  /// Categoria semântica do marco.
  @$pb.TagNumber(2)
  TipoMarco_Enum get tipo => $_getN(1);
  @$pb.TagNumber(2)
  set tipo(TipoMarco_Enum value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTipo() => $_has(1);
  @$pb.TagNumber(2)
  void clearTipo() => $_clearField(2);

  /// Título curto de exibição no mapa.
  @$pb.TagNumber(3)
  $core.String get titulo => $_getSZ(2);
  @$pb.TagNumber(3)
  set titulo($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitulo() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitulo() => $_clearField(3);

  /// Instruções detalhadas de orientação ou segurança no ponto.
  @$pb.TagNumber(4)
  $core.String get descricao => $_getSZ(3);
  @$pb.TagNumber(4)
  set descricao($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescricao() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescricao() => $_clearField(4);

  /// Foto de referência em campo (ex.: bifurcação ou ancoragem de rapel) em WebP.
  @$pb.TagNumber(5)
  $core.String get caminhoFoto => $_getSZ(4);
  @$pb.TagNumber(5)
  set caminhoFoto($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCaminhoFoto() => $_has(4);
  @$pb.TagNumber(5)
  void clearCaminhoFoto() => $_clearField(5);

  /// Lista temporária de variantes conflitantes quando múltiplos GPXs divergem neste ponto.
  @$pb.TagNumber(6)
  $pb.PbList<VarianteConflitoWaypoint> get variantesConflito => $_getList(5);

  /// Identificador único descentralizado permanente (NanoID 14c) para endereçamento de traduções.
  @$pb.TagNumber(7)
  $core.String get uid => $_getSZ(6);
  @$pb.TagNumber(7)
  set uid($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUid() => $_has(6);
  @$pb.TagNumber(7)
  void clearUid() => $_clearField(7);
}

enum ArquivoBaseVetorial_Arquivo { caminho, conteudo, notSet }

/// Arquivo externo que contém a BaseContextoVetorial em formato YAML (base_navegacao.yaml).
class ArquivoBaseVetorial extends $pb.GeneratedMessage {
  factory ArquivoBaseVetorial({
    $core.String? caminho,
    BaseContextoVetorial? conteudo,
  }) {
    final result = ArquivoBaseVetorial._();
    if (caminho != null) result.caminho = caminho;
    if (conteudo != null) result.conteudo = conteudo;
    return result;
  }

  ArquivoBaseVetorial._();

  factory ArquivoBaseVetorial.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoBaseVetorial()..mergeFromBuffer(data, registry);
  factory ArquivoBaseVetorial.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoBaseVetorial()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ArquivoBaseVetorial_Arquivo>
      _ArquivoBaseVetorial_ArquivoByTag = {
    1: ArquivoBaseVetorial_Arquivo.caminho,
    2: ArquivoBaseVetorial_Arquivo.conteudo,
    0: ArquivoBaseVetorial_Arquivo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArquivoBaseVetorial',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArquivoBaseVetorial.$_createMessage)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'caminho')
    ..aOM<BaseContextoVetorial>(2, _omitFieldNames ? '' : 'conteudo',
        subBuilder: BaseContextoVetorial.$_createMessage)
    ..hasExtensions = true;
  static final extMetadadosArquivo = $pb.Extension<MetadadosArquivoNoEditor>(
      _omitMessageNames ? '' : 'aresta.ArquivoBaseVetorial',
      _omitFieldNames ? '' : 'extMetadadosArquivo',
      1000,
      $pb.PbFieldType.OM,
      defaultOrMaker: MetadadosArquivoNoEditor.getDefault,
      subBuilder: MetadadosArquivoNoEditor.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoBaseVetorial clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoBaseVetorial copyWith(void Function(ArquivoBaseVetorial) updates) =>
      super.copyWith((message) => updates(message as ArquivoBaseVetorial))
          as ArquivoBaseVetorial;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ArquivoBaseVetorial() / ArquivoBaseVetorial.new instead')
  static ArquivoBaseVetorial create() => ArquivoBaseVetorial._();
  static $pb.GeneratedMessage $_createMessage() => ArquivoBaseVetorial._();
  @$core.override
  ArquivoBaseVetorial createEmptyInstance() => ArquivoBaseVetorial._();
  @$core.pragma('dart2js:noInline')
  static ArquivoBaseVetorial getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArquivoBaseVetorial>(
          ArquivoBaseVetorial.$_createMessage);
  static ArquivoBaseVetorial? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  ArquivoBaseVetorial_Arquivo whichArquivo() =>
      _ArquivoBaseVetorial_ArquivoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearArquivo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get caminho => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminho($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminho() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminho() => $_clearField(1);

  @$pb.TagNumber(2)
  BaseContextoVetorial get conteudo => $_getN(1);
  @$pb.TagNumber(2)
  set conteudo(BaseContextoVetorial value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConteudo() => $_has(1);
  @$pb.TagNumber(2)
  void clearConteudo() => $_clearField(2);
  @$pb.TagNumber(2)
  BaseContextoVetorial ensureConteudo() => $_ensure(1);
}

/// Caixa delimitadora geográfica em coordenadas E7.
class CaixaGeografica extends $pb.GeneratedMessage {
  factory CaixaGeografica({
    $core.int? minLatitudeE7,
    $core.int? minLongitudeE7,
    $core.int? maxLatitudeE7,
    $core.int? maxLongitudeE7,
  }) {
    final result = CaixaGeografica._();
    if (minLatitudeE7 != null) result.minLatitudeE7 = minLatitudeE7;
    if (minLongitudeE7 != null) result.minLongitudeE7 = minLongitudeE7;
    if (maxLatitudeE7 != null) result.maxLatitudeE7 = maxLatitudeE7;
    if (maxLongitudeE7 != null) result.maxLongitudeE7 = maxLongitudeE7;
    return result;
  }

  CaixaGeografica._();

  factory CaixaGeografica.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CaixaGeografica()..mergeFromBuffer(data, registry);
  factory CaixaGeografica.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CaixaGeografica()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CaixaGeografica',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: CaixaGeografica.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'minLatitudeE7',
        fieldType: $pb.PbFieldType.OS3)
    ..aI(2, _omitFieldNames ? '' : 'minLongitudeE7',
        fieldType: $pb.PbFieldType.OS3)
    ..aI(3, _omitFieldNames ? '' : 'maxLatitudeE7',
        fieldType: $pb.PbFieldType.OS3)
    ..aI(4, _omitFieldNames ? '' : 'maxLongitudeE7',
        fieldType: $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CaixaGeografica clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CaixaGeografica copyWith(void Function(CaixaGeografica) updates) =>
      super.copyWith((message) => updates(message as CaixaGeografica))
          as CaixaGeografica;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CaixaGeografica() / CaixaGeografica.new instead')
  static CaixaGeografica create() => CaixaGeografica._();
  static $pb.GeneratedMessage $_createMessage() => CaixaGeografica._();
  @$core.override
  CaixaGeografica createEmptyInstance() => CaixaGeografica._();
  @$core.pragma('dart2js:noInline')
  static CaixaGeografica getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CaixaGeografica>(
          CaixaGeografica.$_createMessage);
  static CaixaGeografica? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get minLatitudeE7 => $_getIZ(0);
  @$pb.TagNumber(1)
  set minLatitudeE7($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMinLatitudeE7() => $_has(0);
  @$pb.TagNumber(1)
  void clearMinLatitudeE7() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get minLongitudeE7 => $_getIZ(1);
  @$pb.TagNumber(2)
  set minLongitudeE7($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMinLongitudeE7() => $_has(1);
  @$pb.TagNumber(2)
  void clearMinLongitudeE7() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get maxLatitudeE7 => $_getIZ(2);
  @$pb.TagNumber(3)
  set maxLatitudeE7($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMaxLatitudeE7() => $_has(2);
  @$pb.TagNumber(3)
  void clearMaxLatitudeE7() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get maxLongitudeE7 => $_getIZ(3);
  @$pb.TagNumber(4)
  set maxLongitudeE7($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMaxLongitudeE7() => $_has(3);
  @$pb.TagNumber(4)
  void clearMaxLongitudeE7() => $_clearField(4);
}

/// Categorias cartográficas extraídas do OpenStreetMap para o fundo vetorial offline.
class CategoriaFeicaoOsm extends $pb.GeneratedMessage {
  factory CategoriaFeicaoOsm() => CategoriaFeicaoOsm._();

  CategoriaFeicaoOsm._();

  factory CategoriaFeicaoOsm.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CategoriaFeicaoOsm()..mergeFromBuffer(data, registry);
  factory CategoriaFeicaoOsm.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CategoriaFeicaoOsm()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CategoriaFeicaoOsm',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: CategoriaFeicaoOsm.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CategoriaFeicaoOsm clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CategoriaFeicaoOsm copyWith(void Function(CategoriaFeicaoOsm) updates) =>
      super.copyWith((message) => updates(message as CategoriaFeicaoOsm))
          as CategoriaFeicaoOsm;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CategoriaFeicaoOsm() / CategoriaFeicaoOsm.new instead')
  static CategoriaFeicaoOsm create() => CategoriaFeicaoOsm._();
  static $pb.GeneratedMessage $_createMessage() => CategoriaFeicaoOsm._();
  @$core.override
  CategoriaFeicaoOsm createEmptyInstance() => CategoriaFeicaoOsm._();
  @$core.pragma('dart2js:noInline')
  static CategoriaFeicaoOsm getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CategoriaFeicaoOsm>(
          CategoriaFeicaoOsm.$_createMessage);
  static CategoriaFeicaoOsm? _defaultInstance;
}

/// Feição linear do contexto OSM compactada por deltas inteiros E7.
class FeicaoLinearCompacta extends $pb.GeneratedMessage {
  factory FeicaoLinearCompacta({
    CategoriaFeicaoOsm_Enum? categoria,
    $core.String? nome,
    $core.int? latInicialE7,
    $core.int? lonInicialE7,
    $core.Iterable<$core.int>? deltasLatLonE7,
  }) {
    final result = FeicaoLinearCompacta._();
    if (categoria != null) result.categoria = categoria;
    if (nome != null) result.nome = nome;
    if (latInicialE7 != null) result.latInicialE7 = latInicialE7;
    if (lonInicialE7 != null) result.lonInicialE7 = lonInicialE7;
    if (deltasLatLonE7 != null) result.deltasLatLonE7.addAll(deltasLatLonE7);
    return result;
  }

  FeicaoLinearCompacta._();

  factory FeicaoLinearCompacta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FeicaoLinearCompacta()..mergeFromBuffer(data, registry);
  factory FeicaoLinearCompacta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FeicaoLinearCompacta()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FeicaoLinearCompacta',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: FeicaoLinearCompacta.$_createMessage)
    ..aE<CategoriaFeicaoOsm_Enum>(1, _omitFieldNames ? '' : 'categoria',
        enumValues: CategoriaFeicaoOsm_Enum.values)
    ..aOS(2, _omitFieldNames ? '' : 'nome')
    ..aI(3, _omitFieldNames ? '' : 'latInicialE7',
        fieldType: $pb.PbFieldType.OS3)
    ..aI(4, _omitFieldNames ? '' : 'lonInicialE7',
        fieldType: $pb.PbFieldType.OS3)
    ..p<$core.int>(
        5, _omitFieldNames ? '' : 'deltasLatLonE7', $pb.PbFieldType.KS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FeicaoLinearCompacta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FeicaoLinearCompacta copyWith(void Function(FeicaoLinearCompacta) updates) =>
      super.copyWith((message) => updates(message as FeicaoLinearCompacta))
          as FeicaoLinearCompacta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FeicaoLinearCompacta() / FeicaoLinearCompacta.new instead')
  static FeicaoLinearCompacta create() => FeicaoLinearCompacta._();
  static $pb.GeneratedMessage $_createMessage() => FeicaoLinearCompacta._();
  @$core.override
  FeicaoLinearCompacta createEmptyInstance() => FeicaoLinearCompacta._();
  @$core.pragma('dart2js:noInline')
  static FeicaoLinearCompacta getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FeicaoLinearCompacta>(
          FeicaoLinearCompacta.$_createMessage);
  static FeicaoLinearCompacta? _defaultInstance;

  @$pb.TagNumber(1)
  CategoriaFeicaoOsm_Enum get categoria => $_getN(0);
  @$pb.TagNumber(1)
  set categoria(CategoriaFeicaoOsm_Enum value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCategoria() => $_has(0);
  @$pb.TagNumber(1)
  void clearCategoria() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get nome => $_getSZ(1);
  @$pb.TagNumber(2)
  set nome($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNome() => $_has(1);
  @$pb.TagNumber(2)
  void clearNome() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get latInicialE7 => $_getIZ(2);
  @$pb.TagNumber(3)
  set latInicialE7($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLatInicialE7() => $_has(2);
  @$pb.TagNumber(3)
  void clearLatInicialE7() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get lonInicialE7 => $_getIZ(3);
  @$pb.TagNumber(4)
  set lonInicialE7($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLonInicialE7() => $_has(3);
  @$pb.TagNumber(4)
  void clearLonInicialE7() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.int> get deltasLatLonE7 => $_getList(4);
}

/// Polígono de cobertura natural/água/parque do contexto OSM compactado por deltas inteiros E7.
class PoligonoCompacto extends $pb.GeneratedMessage {
  factory PoligonoCompacto({
    CategoriaFeicaoOsm_Enum? categoria,
    $core.String? nome,
    $core.int? latInicialE7,
    $core.int? lonInicialE7,
    $core.Iterable<$core.int>? deltasLatLonE7,
  }) {
    final result = PoligonoCompacto._();
    if (categoria != null) result.categoria = categoria;
    if (nome != null) result.nome = nome;
    if (latInicialE7 != null) result.latInicialE7 = latInicialE7;
    if (lonInicialE7 != null) result.lonInicialE7 = lonInicialE7;
    if (deltasLatLonE7 != null) result.deltasLatLonE7.addAll(deltasLatLonE7);
    return result;
  }

  PoligonoCompacto._();

  factory PoligonoCompacto.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PoligonoCompacto()..mergeFromBuffer(data, registry);
  factory PoligonoCompacto.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PoligonoCompacto()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PoligonoCompacto',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: PoligonoCompacto.$_createMessage)
    ..aE<CategoriaFeicaoOsm_Enum>(1, _omitFieldNames ? '' : 'categoria',
        enumValues: CategoriaFeicaoOsm_Enum.values)
    ..aOS(2, _omitFieldNames ? '' : 'nome')
    ..aI(3, _omitFieldNames ? '' : 'latInicialE7',
        fieldType: $pb.PbFieldType.OS3)
    ..aI(4, _omitFieldNames ? '' : 'lonInicialE7',
        fieldType: $pb.PbFieldType.OS3)
    ..p<$core.int>(
        5, _omitFieldNames ? '' : 'deltasLatLonE7', $pb.PbFieldType.KS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PoligonoCompacto clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PoligonoCompacto copyWith(void Function(PoligonoCompacto) updates) =>
      super.copyWith((message) => updates(message as PoligonoCompacto))
          as PoligonoCompacto;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PoligonoCompacto() / PoligonoCompacto.new instead')
  static PoligonoCompacto create() => PoligonoCompacto._();
  static $pb.GeneratedMessage $_createMessage() => PoligonoCompacto._();
  @$core.override
  PoligonoCompacto createEmptyInstance() => PoligonoCompacto._();
  @$core.pragma('dart2js:noInline')
  static PoligonoCompacto getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PoligonoCompacto>(
          PoligonoCompacto.$_createMessage);
  static PoligonoCompacto? _defaultInstance;

  @$pb.TagNumber(1)
  CategoriaFeicaoOsm_Enum get categoria => $_getN(0);
  @$pb.TagNumber(1)
  set categoria(CategoriaFeicaoOsm_Enum value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCategoria() => $_has(0);
  @$pb.TagNumber(1)
  void clearCategoria() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get nome => $_getSZ(1);
  @$pb.TagNumber(2)
  set nome($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNome() => $_has(1);
  @$pb.TagNumber(2)
  void clearNome() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get latInicialE7 => $_getIZ(2);
  @$pb.TagNumber(3)
  set latInicialE7($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLatInicialE7() => $_has(2);
  @$pb.TagNumber(3)
  void clearLatInicialE7() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get lonInicialE7 => $_getIZ(3);
  @$pb.TagNumber(4)
  set lonInicialE7($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLonInicialE7() => $_has(3);
  @$pb.TagNumber(4)
  void clearLonInicialE7() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.int> get deltasLatLonE7 => $_getList(4);
}

/// Isolinha topográfica (10m secundária / 50m mestra) extraída do SRTM z=14 e compactada por deltas E7.
class CurvaNivelCompacta extends $pb.GeneratedMessage {
  factory CurvaNivelCompacta({
    $core.int? cotaMetros,
    $core.bool? mestra,
    $core.int? latInicialE7,
    $core.int? lonInicialE7,
    $core.Iterable<$core.int>? deltasLatLonE7,
  }) {
    final result = CurvaNivelCompacta._();
    if (cotaMetros != null) result.cotaMetros = cotaMetros;
    if (mestra != null) result.mestra = mestra;
    if (latInicialE7 != null) result.latInicialE7 = latInicialE7;
    if (lonInicialE7 != null) result.lonInicialE7 = lonInicialE7;
    if (deltasLatLonE7 != null) result.deltasLatLonE7.addAll(deltasLatLonE7);
    return result;
  }

  CurvaNivelCompacta._();

  factory CurvaNivelCompacta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CurvaNivelCompacta()..mergeFromBuffer(data, registry);
  factory CurvaNivelCompacta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CurvaNivelCompacta()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CurvaNivelCompacta',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: CurvaNivelCompacta.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'cotaMetros', fieldType: $pb.PbFieldType.OS3)
    ..aOB(2, _omitFieldNames ? '' : 'mestra')
    ..aI(3, _omitFieldNames ? '' : 'latInicialE7',
        fieldType: $pb.PbFieldType.OS3)
    ..aI(4, _omitFieldNames ? '' : 'lonInicialE7',
        fieldType: $pb.PbFieldType.OS3)
    ..p<$core.int>(
        5, _omitFieldNames ? '' : 'deltasLatLonE7', $pb.PbFieldType.KS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CurvaNivelCompacta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CurvaNivelCompacta copyWith(void Function(CurvaNivelCompacta) updates) =>
      super.copyWith((message) => updates(message as CurvaNivelCompacta))
          as CurvaNivelCompacta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CurvaNivelCompacta() / CurvaNivelCompacta.new instead')
  static CurvaNivelCompacta create() => CurvaNivelCompacta._();
  static $pb.GeneratedMessage $_createMessage() => CurvaNivelCompacta._();
  @$core.override
  CurvaNivelCompacta createEmptyInstance() => CurvaNivelCompacta._();
  @$core.pragma('dart2js:noInline')
  static CurvaNivelCompacta getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CurvaNivelCompacta>(
          CurvaNivelCompacta.$_createMessage);
  static CurvaNivelCompacta? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cotaMetros => $_getIZ(0);
  @$pb.TagNumber(1)
  set cotaMetros($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCotaMetros() => $_has(0);
  @$pb.TagNumber(1)
  void clearCotaMetros() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get mestra => $_getBF(1);
  @$pb.TagNumber(2)
  set mestra($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMestra() => $_has(1);
  @$pb.TagNumber(2)
  void clearMestra() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get latInicialE7 => $_getIZ(2);
  @$pb.TagNumber(3)
  set latInicialE7($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLatInicialE7() => $_has(2);
  @$pb.TagNumber(3)
  void clearLatInicialE7() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get lonInicialE7 => $_getIZ(3);
  @$pb.TagNumber(4)
  set lonInicialE7($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLonInicialE7() => $_has(3);
  @$pb.TagNumber(4)
  void clearLonInicialE7() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.int> get deltasLatLonE7 => $_getList(4);
}

/// Camada vetorial e topográfica pré-computada para renderização 100% offline do mapa de navegação.
class BaseContextoVetorial extends $pb.GeneratedMessage {
  factory BaseContextoVetorial({
    CaixaGeografica? envelope,
    $core.int? versao,
    $core.Iterable<FeicaoLinearCompacta>? feicoesLineares,
    $core.Iterable<PoligonoCompacto>? poligonos,
    $core.Iterable<CurvaNivelCompacta>? curvasNivel,
  }) {
    final result = BaseContextoVetorial._();
    if (envelope != null) result.envelope = envelope;
    if (versao != null) result.versao = versao;
    if (feicoesLineares != null) result.feicoesLineares.addAll(feicoesLineares);
    if (poligonos != null) result.poligonos.addAll(poligonos);
    if (curvasNivel != null) result.curvasNivel.addAll(curvasNivel);
    return result;
  }

  BaseContextoVetorial._();

  factory BaseContextoVetorial.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BaseContextoVetorial()..mergeFromBuffer(data, registry);
  factory BaseContextoVetorial.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BaseContextoVetorial()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BaseContextoVetorial',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BaseContextoVetorial.$_createMessage)
    ..aOM<CaixaGeografica>(1, _omitFieldNames ? '' : 'envelope',
        subBuilder: CaixaGeografica.$_createMessage)
    ..aI(2, _omitFieldNames ? '' : 'versao')
    ..pPM<FeicaoLinearCompacta>(3, _omitFieldNames ? '' : 'feicoesLineares',
        subBuilder: FeicaoLinearCompacta.$_createMessage)
    ..pPM<PoligonoCompacto>(4, _omitFieldNames ? '' : 'poligonos',
        subBuilder: PoligonoCompacto.$_createMessage)
    ..pPM<CurvaNivelCompacta>(5, _omitFieldNames ? '' : 'curvasNivel',
        subBuilder: CurvaNivelCompacta.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BaseContextoVetorial clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BaseContextoVetorial copyWith(void Function(BaseContextoVetorial) updates) =>
      super.copyWith((message) => updates(message as BaseContextoVetorial))
          as BaseContextoVetorial;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BaseContextoVetorial() / BaseContextoVetorial.new instead')
  static BaseContextoVetorial create() => BaseContextoVetorial._();
  static $pb.GeneratedMessage $_createMessage() => BaseContextoVetorial._();
  @$core.override
  BaseContextoVetorial createEmptyInstance() => BaseContextoVetorial._();
  @$core.pragma('dart2js:noInline')
  static BaseContextoVetorial getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BaseContextoVetorial>(
          BaseContextoVetorial.$_createMessage);
  static BaseContextoVetorial? _defaultInstance;

  @$pb.TagNumber(1)
  CaixaGeografica get envelope => $_getN(0);
  @$pb.TagNumber(1)
  set envelope(CaixaGeografica value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEnvelope() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnvelope() => $_clearField(1);
  @$pb.TagNumber(1)
  CaixaGeografica ensureEnvelope() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get versao => $_getIZ(1);
  @$pb.TagNumber(2)
  set versao($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersao() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersao() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<FeicaoLinearCompacta> get feicoesLineares => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<PoligonoCompacto> get poligonos => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<CurvaNivelCompacta> get curvasNivel => $_getList(4);
}

enum ArquivoMalhaEstrada_Arquivo { caminho, conteudo, notSet }

/// Arquivo externo que contém a MalhaEstrada em formato YAML.
class ArquivoMalhaEstrada extends $pb.GeneratedMessage {
  factory ArquivoMalhaEstrada({
    $core.String? caminho,
    MalhaEstrada? conteudo,
  }) {
    final result = ArquivoMalhaEstrada._();
    if (caminho != null) result.caminho = caminho;
    if (conteudo != null) result.conteudo = conteudo;
    return result;
  }

  ArquivoMalhaEstrada._();

  factory ArquivoMalhaEstrada.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoMalhaEstrada()..mergeFromBuffer(data, registry);
  factory ArquivoMalhaEstrada.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoMalhaEstrada()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ArquivoMalhaEstrada_Arquivo>
      _ArquivoMalhaEstrada_ArquivoByTag = {
    1: ArquivoMalhaEstrada_Arquivo.caminho,
    2: ArquivoMalhaEstrada_Arquivo.conteudo,
    0: ArquivoMalhaEstrada_Arquivo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArquivoMalhaEstrada',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArquivoMalhaEstrada.$_createMessage)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'caminho')
    ..aOM<MalhaEstrada>(2, _omitFieldNames ? '' : 'conteudo',
        subBuilder: MalhaEstrada.$_createMessage)
    ..hasExtensions = true;
  static final extMetadadosArquivo = $pb.Extension<MetadadosArquivoNoEditor>(
      _omitMessageNames ? '' : 'aresta.ArquivoMalhaEstrada',
      _omitFieldNames ? '' : 'extMetadadosArquivo',
      1000,
      $pb.PbFieldType.OM,
      defaultOrMaker: MetadadosArquivoNoEditor.getDefault,
      subBuilder: MetadadosArquivoNoEditor.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoMalhaEstrada clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoMalhaEstrada copyWith(void Function(ArquivoMalhaEstrada) updates) =>
      super.copyWith((message) => updates(message as ArquivoMalhaEstrada))
          as ArquivoMalhaEstrada;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ArquivoMalhaEstrada() / ArquivoMalhaEstrada.new instead')
  static ArquivoMalhaEstrada create() => ArquivoMalhaEstrada._();
  static $pb.GeneratedMessage $_createMessage() => ArquivoMalhaEstrada._();
  @$core.override
  ArquivoMalhaEstrada createEmptyInstance() => ArquivoMalhaEstrada._();
  @$core.pragma('dart2js:noInline')
  static ArquivoMalhaEstrada getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArquivoMalhaEstrada>(
          ArquivoMalhaEstrada.$_createMessage);
  static ArquivoMalhaEstrada? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  ArquivoMalhaEstrada_Arquivo whichArquivo() =>
      _ArquivoMalhaEstrada_ArquivoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearArquivo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get caminho => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminho($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminho() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminho() => $_clearField(1);

  @$pb.TagNumber(2)
  MalhaEstrada get conteudo => $_getN(1);
  @$pb.TagNumber(2)
  set conteudo(MalhaEstrada value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConteudo() => $_has(1);
  @$pb.TagNumber(2)
  void clearConteudo() => $_clearField(2);
  @$pb.TagNumber(2)
  MalhaEstrada ensureConteudo() => $_ensure(1);
}

/// Coleção de mapas para uso externo.
class ColecaoDeMapas extends $pb.GeneratedMessage {
  factory ColecaoDeMapas({
    $core.Iterable<Mapa>? mapas,
  }) {
    final result = ColecaoDeMapas._();
    if (mapas != null) result.mapas.addAll(mapas);
    return result;
  }

  ColecaoDeMapas._();

  factory ColecaoDeMapas.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ColecaoDeMapas()..mergeFromBuffer(data, registry);
  factory ColecaoDeMapas.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ColecaoDeMapas()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ColecaoDeMapas',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ColecaoDeMapas.$_createMessage)
    ..pPM<Mapa>(1, _omitFieldNames ? '' : 'mapas',
        subBuilder: Mapa.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ColecaoDeMapas clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ColecaoDeMapas copyWith(void Function(ColecaoDeMapas) updates) =>
      super.copyWith((message) => updates(message as ColecaoDeMapas))
          as ColecaoDeMapas;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ColecaoDeMapas() / ColecaoDeMapas.new instead')
  static ColecaoDeMapas create() => ColecaoDeMapas._();
  static $pb.GeneratedMessage $_createMessage() => ColecaoDeMapas._();
  @$core.override
  ColecaoDeMapas createEmptyInstance() => ColecaoDeMapas._();
  @$core.pragma('dart2js:noInline')
  static ColecaoDeMapas getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ColecaoDeMapas>(
          ColecaoDeMapas.$_createMessage);
  static ColecaoDeMapas? _defaultInstance;

  /// Mapas da coleção.
  @$pb.TagNumber(1)
  $pb.PbList<Mapa> get mapas => $_getList(0);
}

enum ArquivoMapas_Arquivo { caminho, conteudo, notSet }

/// Arquivo externo que contém apenas uma ColecaoDeMapas em seu frontmatter.
class ArquivoMapas extends $pb.GeneratedMessage {
  factory ArquivoMapas({
    $core.String? caminho,
    ColecaoDeMapas? conteudo,
  }) {
    final result = ArquivoMapas._();
    if (caminho != null) result.caminho = caminho;
    if (conteudo != null) result.conteudo = conteudo;
    return result;
  }

  ArquivoMapas._();

  factory ArquivoMapas.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoMapas()..mergeFromBuffer(data, registry);
  factory ArquivoMapas.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoMapas()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ArquivoMapas_Arquivo>
      _ArquivoMapas_ArquivoByTag = {
    1: ArquivoMapas_Arquivo.caminho,
    2: ArquivoMapas_Arquivo.conteudo,
    0: ArquivoMapas_Arquivo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArquivoMapas',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArquivoMapas.$_createMessage)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'caminho')
    ..aOM<ColecaoDeMapas>(2, _omitFieldNames ? '' : 'conteudo',
        subBuilder: ColecaoDeMapas.$_createMessage)
    ..hasExtensions = true;
  static final extMetadadosArquivo = $pb.Extension<MetadadosArquivoNoEditor>(
      _omitMessageNames ? '' : 'aresta.ArquivoMapas',
      _omitFieldNames ? '' : 'extMetadadosArquivo',
      1000,
      $pb.PbFieldType.OM,
      defaultOrMaker: MetadadosArquivoNoEditor.getDefault,
      subBuilder: MetadadosArquivoNoEditor.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoMapas clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoMapas copyWith(void Function(ArquivoMapas) updates) =>
      super.copyWith((message) => updates(message as ArquivoMapas))
          as ArquivoMapas;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArquivoMapas() / ArquivoMapas.new instead')
  static ArquivoMapas create() => ArquivoMapas._();
  static $pb.GeneratedMessage $_createMessage() => ArquivoMapas._();
  @$core.override
  ArquivoMapas createEmptyInstance() => ArquivoMapas._();
  @$core.pragma('dart2js:noInline')
  static ArquivoMapas getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArquivoMapas>(
          ArquivoMapas.$_createMessage);
  static ArquivoMapas? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  ArquivoMapas_Arquivo whichArquivo() =>
      _ArquivoMapas_ArquivoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearArquivo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get caminho => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminho($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminho() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminho() => $_clearField(1);

  @$pb.TagNumber(2)
  ColecaoDeMapas get conteudo => $_getN(1);
  @$pb.TagNumber(2)
  set conteudo(ColecaoDeMapas value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConteudo() => $_has(1);
  @$pb.TagNumber(2)
  void clearConteudo() => $_clearField(2);
  @$pb.TagNumber(2)
  ColecaoDeMapas ensureConteudo() => $_ensure(1);
}

enum ArquivoCuradoriaBetas_Arquivo { caminho, conteudo, notSet }

/// Arquivo externo que contém a ColecaoCuradoriaBetas em seu frontmatter.
class ArquivoCuradoriaBetas extends $pb.GeneratedMessage {
  factory ArquivoCuradoriaBetas({
    $core.String? caminho,
    $0.ColecaoCuradoriaBetas? conteudo,
  }) {
    final result = ArquivoCuradoriaBetas._();
    if (caminho != null) result.caminho = caminho;
    if (conteudo != null) result.conteudo = conteudo;
    return result;
  }

  ArquivoCuradoriaBetas._();

  factory ArquivoCuradoriaBetas.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoCuradoriaBetas()..mergeFromBuffer(data, registry);
  factory ArquivoCuradoriaBetas.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoCuradoriaBetas()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ArquivoCuradoriaBetas_Arquivo>
      _ArquivoCuradoriaBetas_ArquivoByTag = {
    1: ArquivoCuradoriaBetas_Arquivo.caminho,
    2: ArquivoCuradoriaBetas_Arquivo.conteudo,
    0: ArquivoCuradoriaBetas_Arquivo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArquivoCuradoriaBetas',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArquivoCuradoriaBetas.$_createMessage)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'caminho')
    ..aOM<$0.ColecaoCuradoriaBetas>(2, _omitFieldNames ? '' : 'conteudo',
        subBuilder: $0.ColecaoCuradoriaBetas.$_createMessage)
    ..hasExtensions = true;
  static final extMetadadosArquivo = $pb.Extension<MetadadosArquivoNoEditor>(
      _omitMessageNames ? '' : 'aresta.ArquivoCuradoriaBetas',
      _omitFieldNames ? '' : 'extMetadadosArquivo',
      1000,
      $pb.PbFieldType.OM,
      defaultOrMaker: MetadadosArquivoNoEditor.getDefault,
      subBuilder: MetadadosArquivoNoEditor.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoCuradoriaBetas clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoCuradoriaBetas copyWith(
          void Function(ArquivoCuradoriaBetas) updates) =>
      super.copyWith((message) => updates(message as ArquivoCuradoriaBetas))
          as ArquivoCuradoriaBetas;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ArquivoCuradoriaBetas() / ArquivoCuradoriaBetas.new instead')
  static ArquivoCuradoriaBetas create() => ArquivoCuradoriaBetas._();
  static $pb.GeneratedMessage $_createMessage() => ArquivoCuradoriaBetas._();
  @$core.override
  ArquivoCuradoriaBetas createEmptyInstance() => ArquivoCuradoriaBetas._();
  @$core.pragma('dart2js:noInline')
  static ArquivoCuradoriaBetas getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ArquivoCuradoriaBetas>(
          ArquivoCuradoriaBetas.$_createMessage);
  static ArquivoCuradoriaBetas? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  ArquivoCuradoriaBetas_Arquivo whichArquivo() =>
      _ArquivoCuradoriaBetas_ArquivoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearArquivo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get caminho => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminho($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminho() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminho() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.ColecaoCuradoriaBetas get conteudo => $_getN(1);
  @$pb.TagNumber(2)
  set conteudo($0.ColecaoCuradoriaBetas value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConteudo() => $_has(1);
  @$pb.TagNumber(2)
  void clearConteudo() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.ColecaoCuradoriaBetas ensureConteudo() => $_ensure(1);
}

enum SetorOuGrupo_Tipo { setor, grupo, notSet }

/// Representa um elemento (Setor ou Grupo) de um Pico.
class SetorOuGrupo extends $pb.GeneratedMessage {
  factory SetorOuGrupo({
    ArquivoSetor? setor,
    ArquivoGrupo? grupo,
  }) {
    final result = SetorOuGrupo._();
    if (setor != null) result.setor = setor;
    if (grupo != null) result.grupo = grupo;
    return result;
  }

  SetorOuGrupo._();

  factory SetorOuGrupo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetorOuGrupo()..mergeFromBuffer(data, registry);
  factory SetorOuGrupo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetorOuGrupo()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SetorOuGrupo_Tipo> _SetorOuGrupo_TipoByTag =
      {
    1: SetorOuGrupo_Tipo.setor,
    2: SetorOuGrupo_Tipo.grupo,
    0: SetorOuGrupo_Tipo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetorOuGrupo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: SetorOuGrupo.$_createMessage)
    ..oo(0, [1, 2])
    ..aOM<ArquivoSetor>(1, _omitFieldNames ? '' : 'setor',
        subBuilder: ArquivoSetor.$_createMessage)
    ..aOM<ArquivoGrupo>(2, _omitFieldNames ? '' : 'grupo',
        subBuilder: ArquivoGrupo.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetorOuGrupo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetorOuGrupo copyWith(void Function(SetorOuGrupo) updates) =>
      super.copyWith((message) => updates(message as SetorOuGrupo))
          as SetorOuGrupo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetorOuGrupo() / SetorOuGrupo.new instead')
  static SetorOuGrupo create() => SetorOuGrupo._();
  static $pb.GeneratedMessage $_createMessage() => SetorOuGrupo._();
  @$core.override
  SetorOuGrupo createEmptyInstance() => SetorOuGrupo._();
  @$core.pragma('dart2js:noInline')
  static SetorOuGrupo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SetorOuGrupo>(
          SetorOuGrupo.$_createMessage);
  static SetorOuGrupo? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  SetorOuGrupo_Tipo whichTipo() => _SetorOuGrupo_TipoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearTipo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  ArquivoSetor get setor => $_getN(0);
  @$pb.TagNumber(1)
  set setor(ArquivoSetor value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSetor() => $_has(0);
  @$pb.TagNumber(1)
  void clearSetor() => $_clearField(1);
  @$pb.TagNumber(1)
  ArquivoSetor ensureSetor() => $_ensure(0);

  @$pb.TagNumber(2)
  ArquivoGrupo get grupo => $_getN(1);
  @$pb.TagNumber(2)
  set grupo(ArquivoGrupo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGrupo() => $_has(1);
  @$pb.TagNumber(2)
  void clearGrupo() => $_clearField(2);
  @$pb.TagNumber(2)
  ArquivoGrupo ensureGrupo() => $_ensure(1);
}

enum ArquivoSetor_Arquivo { caminho, conteudo, notSet }

/// Use para referenciar um outro arquivo que contenha informação de setor caso necessário.
class ArquivoSetor extends $pb.GeneratedMessage {
  factory ArquivoSetor({
    $core.String? caminho,
    Setor? conteudo,
  }) {
    final result = ArquivoSetor._();
    if (caminho != null) result.caminho = caminho;
    if (conteudo != null) result.conteudo = conteudo;
    return result;
  }

  ArquivoSetor._();

  factory ArquivoSetor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoSetor()..mergeFromBuffer(data, registry);
  factory ArquivoSetor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoSetor()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ArquivoSetor_Arquivo>
      _ArquivoSetor_ArquivoByTag = {
    1: ArquivoSetor_Arquivo.caminho,
    2: ArquivoSetor_Arquivo.conteudo,
    0: ArquivoSetor_Arquivo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArquivoSetor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArquivoSetor.$_createMessage)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'caminho')
    ..aOM<Setor>(2, _omitFieldNames ? '' : 'conteudo',
        subBuilder: Setor.$_createMessage)
    ..hasExtensions = true;
  static final extMetadadosArquivo = $pb.Extension<MetadadosArquivoNoEditor>(
      _omitMessageNames ? '' : 'aresta.ArquivoSetor',
      _omitFieldNames ? '' : 'extMetadadosArquivo',
      1000,
      $pb.PbFieldType.OM,
      defaultOrMaker: MetadadosArquivoNoEditor.getDefault,
      subBuilder: MetadadosArquivoNoEditor.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoSetor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoSetor copyWith(void Function(ArquivoSetor) updates) =>
      super.copyWith((message) => updates(message as ArquivoSetor))
          as ArquivoSetor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArquivoSetor() / ArquivoSetor.new instead')
  static ArquivoSetor create() => ArquivoSetor._();
  static $pb.GeneratedMessage $_createMessage() => ArquivoSetor._();
  @$core.override
  ArquivoSetor createEmptyInstance() => ArquivoSetor._();
  @$core.pragma('dart2js:noInline')
  static ArquivoSetor getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArquivoSetor>(
          ArquivoSetor.$_createMessage);
  static ArquivoSetor? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  ArquivoSetor_Arquivo whichArquivo() =>
      _ArquivoSetor_ArquivoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearArquivo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get caminho => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminho($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminho() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminho() => $_clearField(1);

  @$pb.TagNumber(2)
  Setor get conteudo => $_getN(1);
  @$pb.TagNumber(2)
  set conteudo(Setor value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConteudo() => $_has(1);
  @$pb.TagNumber(2)
  void clearConteudo() => $_clearField(2);
  @$pb.TagNumber(2)
  Setor ensureConteudo() => $_ensure(1);
}

enum ArquivoGrupo_Arquivo { caminho, conteudo, notSet }

/// Use para referenciar um outro arquivo que contenha informação de grupo caso necessário.
class ArquivoGrupo extends $pb.GeneratedMessage {
  factory ArquivoGrupo({
    $core.String? caminho,
    Grupo? conteudo,
  }) {
    final result = ArquivoGrupo._();
    if (caminho != null) result.caminho = caminho;
    if (conteudo != null) result.conteudo = conteudo;
    return result;
  }

  ArquivoGrupo._();

  factory ArquivoGrupo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoGrupo()..mergeFromBuffer(data, registry);
  factory ArquivoGrupo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArquivoGrupo()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ArquivoGrupo_Arquivo>
      _ArquivoGrupo_ArquivoByTag = {
    1: ArquivoGrupo_Arquivo.caminho,
    2: ArquivoGrupo_Arquivo.conteudo,
    0: ArquivoGrupo_Arquivo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArquivoGrupo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ArquivoGrupo.$_createMessage)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'caminho')
    ..aOM<Grupo>(2, _omitFieldNames ? '' : 'conteudo',
        subBuilder: Grupo.$_createMessage)
    ..hasExtensions = true;
  static final extMetadadosArquivo = $pb.Extension<MetadadosArquivoNoEditor>(
      _omitMessageNames ? '' : 'aresta.ArquivoGrupo',
      _omitFieldNames ? '' : 'extMetadadosArquivo',
      1000,
      $pb.PbFieldType.OM,
      defaultOrMaker: MetadadosArquivoNoEditor.getDefault,
      subBuilder: MetadadosArquivoNoEditor.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoGrupo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArquivoGrupo copyWith(void Function(ArquivoGrupo) updates) =>
      super.copyWith((message) => updates(message as ArquivoGrupo))
          as ArquivoGrupo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArquivoGrupo() / ArquivoGrupo.new instead')
  static ArquivoGrupo create() => ArquivoGrupo._();
  static $pb.GeneratedMessage $_createMessage() => ArquivoGrupo._();
  @$core.override
  ArquivoGrupo createEmptyInstance() => ArquivoGrupo._();
  @$core.pragma('dart2js:noInline')
  static ArquivoGrupo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArquivoGrupo>(
          ArquivoGrupo.$_createMessage);
  static ArquivoGrupo? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  ArquivoGrupo_Arquivo whichArquivo() =>
      _ArquivoGrupo_ArquivoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearArquivo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get caminho => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminho($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminho() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminho() => $_clearField(1);

  @$pb.TagNumber(2)
  Grupo get conteudo => $_getN(1);
  @$pb.TagNumber(2)
  set conteudo(Grupo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConteudo() => $_has(1);
  @$pb.TagNumber(2)
  void clearConteudo() => $_clearField(2);
  @$pb.TagNumber(2)
  Grupo ensureConteudo() => $_ensure(1);
}

/// Representa um grupo de setores (ex: Vale Oculto na Sinuosa, ou conjuntos de blocos de Boulder).
class Grupo extends $pb.GeneratedMessage {
  factory Grupo({
    $core.String? nome,
    $core.String? descricao,
    $core.Iterable<Mapa>? mapas,
    $core.Iterable<ArquivoSetor>? setores,
    $core.String? caminhoImagemCapa,
    PrecomputadosGrupo? precomputados,
    $core.String? uid,
  }) {
    final result = Grupo._();
    if (nome != null) result.nome = nome;
    if (descricao != null) result.descricao = descricao;
    if (mapas != null) result.mapas.addAll(mapas);
    if (setores != null) result.setores.addAll(setores);
    if (caminhoImagemCapa != null) result.caminhoImagemCapa = caminhoImagemCapa;
    if (precomputados != null) result.precomputados = precomputados;
    if (uid != null) result.uid = uid;
    return result;
  }

  Grupo._();

  factory Grupo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Grupo()..mergeFromBuffer(data, registry);
  factory Grupo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Grupo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Grupo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Grupo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aOS(2, _omitFieldNames ? '' : 'descricao')
    ..pPM<Mapa>(3, _omitFieldNames ? '' : 'mapas',
        subBuilder: Mapa.$_createMessage)
    ..pPM<ArquivoSetor>(4, _omitFieldNames ? '' : 'setores',
        subBuilder: ArquivoSetor.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'caminhoImagemCapa')
    ..aOM<PrecomputadosGrupo>(9, _omitFieldNames ? '' : 'precomputados',
        subBuilder: PrecomputadosGrupo.$_createMessage)
    ..aOS(10, _omitFieldNames ? '' : 'uid');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Grupo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Grupo copyWith(void Function(Grupo) updates) =>
      super.copyWith((message) => updates(message as Grupo)) as Grupo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Grupo() / Grupo.new instead')
  static Grupo create() => Grupo._();
  static $pb.GeneratedMessage $_createMessage() => Grupo._();
  @$core.override
  Grupo createEmptyInstance() => Grupo._();
  @$core.pragma('dart2js:noInline')
  static Grupo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Grupo>(Grupo.$_createMessage);
  static Grupo? _defaultInstance;

  /// Nome do grupo (ex: Vale Oculto).
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Características do grupo, acesso, etc.
  @$pb.TagNumber(2)
  $core.String get descricao => $_getSZ(1);
  @$pb.TagNumber(2)
  set descricao($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescricao() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescricao() => $_clearField(2);

  /// Mapas do grupo para detalhar os setores (geralmente mapas de acesso ou visão geral).
  @$pb.TagNumber(3)
  $pb.PbList<Mapa> get mapas => $_getList(2);

  /// Setores que compõem este grupo.
  @$pb.TagNumber(4)
  $pb.PbList<ArquivoSetor> get setores => $_getList(3);

  /// Foto de capa do grupo.
  @$pb.TagNumber(5)
  $core.String get caminhoImagemCapa => $_getSZ(4);
  @$pb.TagNumber(5)
  set caminhoImagemCapa($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCaminhoImagemCapa() => $_has(4);
  @$pb.TagNumber(5)
  void clearCaminhoImagemCapa() => $_clearField(5);

  /// Estatísticas pré-computadas do grupo, geradas na compilação.
  @$pb.TagNumber(9)
  PrecomputadosGrupo get precomputados => $_getN(5);
  @$pb.TagNumber(9)
  set precomputados(PrecomputadosGrupo value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasPrecomputados() => $_has(5);
  @$pb.TagNumber(9)
  void clearPrecomputados() => $_clearField(9);
  @$pb.TagNumber(9)
  PrecomputadosGrupo ensurePrecomputados() => $_ensure(5);

  /// Identificador único descentralizado permanente (NanoID 14c) do grupo.
  @$pb.TagNumber(10)
  $core.String get uid => $_getSZ(6);
  @$pb.TagNumber(10)
  set uid($core.String value) => $_setString(6, value);
  @$pb.TagNumber(10)
  $core.bool hasUid() => $_has(6);
  @$pb.TagNumber(10)
  void clearUid() => $_clearField(10);
}

/// Representa uma parede ou setor específico dentro de um Pico.
/// Para boulders, isso costuma ser o bloco.
/// NEXT_ID: 17
class Setor extends $pb.GeneratedMessage {
  factory Setor({
    $core.String? nome,
    $core.String? caminhoImagemCapa,
    $core.bool? sinalDeCelular,
    $core.bool? amigavelACriancas,
    $core.bool? amigavelABebes,
    $core.String? descricao,
    $core.Iterable<Escalada>? escaladas,
    $core.Iterable<Mapa>? mapas,
    PrecomputadosSetor? precomputados,
    $core.String? uid,
  }) {
    final result = Setor._();
    if (nome != null) result.nome = nome;
    if (caminhoImagemCapa != null) result.caminhoImagemCapa = caminhoImagemCapa;
    if (sinalDeCelular != null) result.sinalDeCelular = sinalDeCelular;
    if (amigavelACriancas != null) result.amigavelACriancas = amigavelACriancas;
    if (amigavelABebes != null) result.amigavelABebes = amigavelABebes;
    if (descricao != null) result.descricao = descricao;
    if (escaladas != null) result.escaladas.addAll(escaladas);
    if (mapas != null) result.mapas.addAll(mapas);
    if (precomputados != null) result.precomputados = precomputados;
    if (uid != null) result.uid = uid;
    return result;
  }

  Setor._();

  factory Setor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Setor()..mergeFromBuffer(data, registry);
  factory Setor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Setor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Setor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Setor.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aOS(5, _omitFieldNames ? '' : 'caminhoImagemCapa')
    ..aOB(6, _omitFieldNames ? '' : 'sinalDeCelular')
    ..aOB(7, _omitFieldNames ? '' : 'amigavelACriancas')
    ..aOB(8, _omitFieldNames ? '' : 'amigavelABebes')
    ..aOS(9, _omitFieldNames ? '' : 'descricao')
    ..pPM<Escalada>(11, _omitFieldNames ? '' : 'escaladas',
        subBuilder: Escalada.$_createMessage)
    ..pPM<Mapa>(13, _omitFieldNames ? '' : 'mapas',
        subBuilder: Mapa.$_createMessage)
    ..aOM<PrecomputadosSetor>(15, _omitFieldNames ? '' : 'precomputados',
        subBuilder: PrecomputadosSetor.$_createMessage)
    ..aOS(16, _omitFieldNames ? '' : 'uid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Setor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Setor copyWith(void Function(Setor) updates) =>
      super.copyWith((message) => updates(message as Setor)) as Setor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Setor() / Setor.new instead')
  static Setor create() => Setor._();
  static $pb.GeneratedMessage $_createMessage() => Setor._();
  @$core.override
  Setor createEmptyInstance() => Setor._();
  @$core.pragma('dart2js:noInline')
  static Setor getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Setor>(Setor.$_createMessage);
  static Setor? _defaultInstance;

  /// Nome do setor (ex: Savassinha).
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Foto de capa do setor.
  @$pb.TagNumber(5)
  $core.String get caminhoImagemCapa => $_getSZ(1);
  @$pb.TagNumber(5)
  set caminhoImagemCapa($core.String value) => $_setString(1, value);
  @$pb.TagNumber(5)
  $core.bool hasCaminhoImagemCapa() => $_has(1);
  @$pb.TagNumber(5)
  void clearCaminhoImagemCapa() => $_clearField(5);

  /// Possível sinal de celular no setor.
  @$pb.TagNumber(6)
  $core.bool get sinalDeCelular => $_getBF(2);
  @$pb.TagNumber(6)
  set sinalDeCelular($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(6)
  $core.bool hasSinalDeCelular() => $_has(2);
  @$pb.TagNumber(6)
  void clearSinalDeCelular() => $_clearField(6);

  /// Setor e acesso favorável a crianças.
  @$pb.TagNumber(7)
  $core.bool get amigavelACriancas => $_getBF(3);
  @$pb.TagNumber(7)
  set amigavelACriancas($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(7)
  $core.bool hasAmigavelACriancas() => $_has(3);
  @$pb.TagNumber(7)
  void clearAmigavelACriancas() => $_clearField(7);

  /// Setor e acesso favorável a bebês.
  @$pb.TagNumber(8)
  $core.bool get amigavelABebes => $_getBF(4);
  @$pb.TagNumber(8)
  set amigavelABebes($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(8)
  $core.bool hasAmigavelABebes() => $_has(4);
  @$pb.TagNumber(8)
  void clearAmigavelABebes() => $_clearField(8);

  /// Características da escalada no setor, insolação, qualidade da rocha, etc.
  @$pb.TagNumber(9)
  $core.String get descricao => $_getSZ(5);
  @$pb.TagNumber(9)
  set descricao($core.String value) => $_setString(5, value);
  @$pb.TagNumber(9)
  $core.bool hasDescricao() => $_has(5);
  @$pb.TagNumber(9)
  void clearDescricao() => $_clearField(9);

  /// Todas as escaladas deste setor.
  @$pb.TagNumber(11)
  $pb.PbList<Escalada> get escaladas => $_getList(6);

  /// Mapas do setor.
  @$pb.TagNumber(13)
  $pb.PbList<Mapa> get mapas => $_getList(7);

  /// Estatísticas pré-computadas do setor, geradas na compilação.
  @$pb.TagNumber(15)
  PrecomputadosSetor get precomputados => $_getN(8);
  @$pb.TagNumber(15)
  set precomputados(PrecomputadosSetor value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasPrecomputados() => $_has(8);
  @$pb.TagNumber(15)
  void clearPrecomputados() => $_clearField(15);
  @$pb.TagNumber(15)
  PrecomputadosSetor ensurePrecomputados() => $_ensure(8);

  /// Identificador único descentralizado permanente (NanoID 14c) do setor.
  @$pb.TagNumber(16)
  $core.String get uid => $_getSZ(9);
  @$pb.TagNumber(16)
  set uid($core.String value) => $_setString(9, value);
  @$pb.TagNumber(16)
  $core.bool hasUid() => $_has(9);
  @$pb.TagNumber(16)
  void clearUid() => $_clearField(16);
}

enum Mapa_PontoDeInteresse_TipoArea {
  retangulo,
  circulo,
  poligono,
  quadrado,
  linha,
  notSet
}

/// Representa um ponto de interesse no mapa.
class Mapa_PontoDeInteresse extends $pb.GeneratedMessage {
  factory Mapa_PontoDeInteresse({
    @$core.Deprecated('This field is deprecated.') $core.String? id,
    @$core.Deprecated('This field is deprecated.') $core.String? label,
    BoundingRetangulo? retangulo,
    BoundingCirculo? circulo,
    BoundingPoligono? poligono,
    BoundingQuadrado? quadrado,
    LinhaTrajeto? linha,
    $core.String? cor,
    $core.String? textoVisivel,
    $core.String? rotulo,
    $core.String? uid,
    $core.int? tamanhoFonte,
    $core.bool? preenchido,
  }) {
    final result = Mapa_PontoDeInteresse._();
    if (id != null) result.id = id;
    if (label != null) result.label = label;
    if (retangulo != null) result.retangulo = retangulo;
    if (circulo != null) result.circulo = circulo;
    if (poligono != null) result.poligono = poligono;
    if (quadrado != null) result.quadrado = quadrado;
    if (linha != null) result.linha = linha;
    if (cor != null) result.cor = cor;
    if (textoVisivel != null) result.textoVisivel = textoVisivel;
    if (rotulo != null) result.rotulo = rotulo;
    if (uid != null) result.uid = uid;
    if (tamanhoFonte != null) result.tamanhoFonte = tamanhoFonte;
    if (preenchido != null) result.preenchido = preenchido;
    return result;
  }

  Mapa_PontoDeInteresse._();

  factory Mapa_PontoDeInteresse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapa_PontoDeInteresse()..mergeFromBuffer(data, registry);
  factory Mapa_PontoDeInteresse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapa_PontoDeInteresse()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Mapa_PontoDeInteresse_TipoArea>
      _Mapa_PontoDeInteresse_TipoAreaByTag = {
    3: Mapa_PontoDeInteresse_TipoArea.retangulo,
    6: Mapa_PontoDeInteresse_TipoArea.circulo,
    7: Mapa_PontoDeInteresse_TipoArea.poligono,
    8: Mapa_PontoDeInteresse_TipoArea.quadrado,
    9: Mapa_PontoDeInteresse_TipoArea.linha,
    0: Mapa_PontoDeInteresse_TipoArea.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Mapa.PontoDeInteresse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Mapa_PontoDeInteresse.$_createMessage)
    ..oo(0, [3, 6, 7, 8, 9])
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOM<BoundingRetangulo>(3, _omitFieldNames ? '' : 'retangulo',
        subBuilder: BoundingRetangulo.$_createMessage)
    ..aOM<BoundingCirculo>(6, _omitFieldNames ? '' : 'circulo',
        subBuilder: BoundingCirculo.$_createMessage)
    ..aOM<BoundingPoligono>(7, _omitFieldNames ? '' : 'poligono',
        subBuilder: BoundingPoligono.$_createMessage)
    ..aOM<BoundingQuadrado>(8, _omitFieldNames ? '' : 'quadrado',
        subBuilder: BoundingQuadrado.$_createMessage)
    ..aOM<LinhaTrajeto>(9, _omitFieldNames ? '' : 'linha',
        subBuilder: LinhaTrajeto.$_createMessage)
    ..aOS(10, _omitFieldNames ? '' : 'cor')
    ..aOS(11, _omitFieldNames ? '' : 'textoVisivel')
    ..aOS(12, _omitFieldNames ? '' : 'rotulo')
    ..aOS(13, _omitFieldNames ? '' : 'uid')
    ..aI(14, _omitFieldNames ? '' : 'tamanhoFonte')
    ..aOB(15, _omitFieldNames ? '' : 'preenchido')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapa_PontoDeInteresse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapa_PontoDeInteresse copyWith(
          void Function(Mapa_PontoDeInteresse) updates) =>
      super.copyWith((message) => updates(message as Mapa_PontoDeInteresse))
          as Mapa_PontoDeInteresse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use Mapa_PontoDeInteresse() / Mapa_PontoDeInteresse.new instead')
  static Mapa_PontoDeInteresse create() => Mapa_PontoDeInteresse._();
  static $pb.GeneratedMessage $_createMessage() => Mapa_PontoDeInteresse._();
  @$core.override
  Mapa_PontoDeInteresse createEmptyInstance() => Mapa_PontoDeInteresse._();
  @$core.pragma('dart2js:noInline')
  static Mapa_PontoDeInteresse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Mapa_PontoDeInteresse>(
          Mapa_PontoDeInteresse.$_createMessage);
  static Mapa_PontoDeInteresse? _defaultInstance;

  @$pb.TagNumber(3)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  Mapa_PontoDeInteresse_TipoArea whichTipoArea() =>
      _Mapa_PontoDeInteresse_TipoAreaByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(3)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  void clearTipoArea() => $_clearField($_whichOneof(0));

  /// ID do ponto de interesse no mapa. Deprecado em favor de uid.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// Label do ponto de interesse que estava escrita no mapa. Deprecado em favor de rotulo.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  /// Bounding box retangular, angulação opcional.
  @$pb.TagNumber(3)
  BoundingRetangulo get retangulo => $_getN(2);
  @$pb.TagNumber(3)
  set retangulo(BoundingRetangulo value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRetangulo() => $_has(2);
  @$pb.TagNumber(3)
  void clearRetangulo() => $_clearField(3);
  @$pb.TagNumber(3)
  BoundingRetangulo ensureRetangulo() => $_ensure(2);

  /// Bounding area circular.
  @$pb.TagNumber(6)
  BoundingCirculo get circulo => $_getN(3);
  @$pb.TagNumber(6)
  set circulo(BoundingCirculo value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCirculo() => $_has(3);
  @$pb.TagNumber(6)
  void clearCirculo() => $_clearField(6);
  @$pb.TagNumber(6)
  BoundingCirculo ensureCirculo() => $_ensure(3);

  /// Bounding area livre poligonal.
  @$pb.TagNumber(7)
  BoundingPoligono get poligono => $_getN(4);
  @$pb.TagNumber(7)
  set poligono(BoundingPoligono value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasPoligono() => $_has(4);
  @$pb.TagNumber(7)
  void clearPoligono() => $_clearField(7);
  @$pb.TagNumber(7)
  BoundingPoligono ensurePoligono() => $_ensure(4);

  /// Bounding box quadrada.
  @$pb.TagNumber(8)
  BoundingQuadrado get quadrado => $_getN(5);
  @$pb.TagNumber(8)
  set quadrado(BoundingQuadrado value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasQuadrado() => $_has(5);
  @$pb.TagNumber(8)
  void clearQuadrado() => $_clearField(8);
  @$pb.TagNumber(8)
  BoundingQuadrado ensureQuadrado() => $_ensure(5);

  /// Traçado vetorial de linha da escalada.
  @$pb.TagNumber(9)
  LinhaTrajeto get linha => $_getN(6);
  @$pb.TagNumber(9)
  set linha(LinhaTrajeto value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasLinha() => $_has(6);
  @$pb.TagNumber(9)
  void clearLinha() => $_clearField(9);
  @$pb.TagNumber(9)
  LinhaTrajeto ensureLinha() => $_ensure(6);

  /// Cor customizada em formato hexadecimal (ex: "#FF6D00").
  /// Se omitida, o editor e o app utilizam a cor padrão.
  @$pb.TagNumber(10)
  $core.String get cor => $_getSZ(7);
  @$pb.TagNumber(10)
  set cor($core.String value) => $_setString(7, value);
  @$pb.TagNumber(10)
  $core.bool hasCor() => $_has(7);
  @$pb.TagNumber(10)
  void clearCor() => $_clearField(10);

  /// Texto explícito a ser renderizado visualmente dentro ou junto da área no mapa.
  /// Se omitido ou vazio, nenhum texto será desenhado sobre a imagem da rocha.
  @$pb.TagNumber(11)
  $core.String get textoVisivel => $_getSZ(8);
  @$pb.TagNumber(11)
  set textoVisivel($core.String value) => $_setString(8, value);
  @$pb.TagNumber(11)
  $core.bool hasTextoVisivel() => $_has(8);
  @$pb.TagNumber(11)
  void clearTextoVisivel() => $_clearField(11);

  /// Rótulo visual do ponto de interesse desenhado na rocha (ex: "11", "E1").
  @$pb.TagNumber(12)
  $core.String get rotulo => $_getSZ(9);
  @$pb.TagNumber(12)
  set rotulo($core.String value) => $_setString(9, value);
  @$pb.TagNumber(12)
  $core.bool hasRotulo() => $_has(9);
  @$pb.TagNumber(12)
  void clearRotulo() => $_clearField(12);

  /// Identificador único descentralizado permanente (NanoID 14c) do ponto de interesse.
  @$pb.TagNumber(13)
  $core.String get uid => $_getSZ(10);
  @$pb.TagNumber(13)
  set uid($core.String value) => $_setString(10, value);
  @$pb.TagNumber(13)
  $core.bool hasUid() => $_has(10);
  @$pb.TagNumber(13)
  void clearUid() => $_clearField(13);

  /// Tamanho da fonte do texto visível em pontos/pixels.
  /// Se omitido ou zero, o tamanho é calculado automaticamente a partir da geometria da área.
  @$pb.TagNumber(14)
  $core.int get tamanhoFonte => $_getIZ(11);
  @$pb.TagNumber(14)
  set tamanhoFonte($core.int value) => $_setSignedInt32(11, value);
  @$pb.TagNumber(14)
  $core.bool hasTamanhoFonte() => $_has(11);
  @$pb.TagNumber(14)
  void clearTamanhoFonte() => $_clearField(14);

  /// Define se a forma geométrica (círculo, retângulo, quadrado, polígono) deve ter preenchimento sólido (opaco).
  @$pb.TagNumber(15)
  $core.bool get preenchido => $_getBF(12);
  @$pb.TagNumber(15)
  set preenchido($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(15)
  $core.bool hasPreenchido() => $_has(12);
  @$pb.TagNumber(15)
  void clearPreenchido() => $_clearField(15);
}

/// Ajuste fino de câmera a ser utilizado quando a referência estiver selecionada.
class Mapa_AjusteDeCamera extends $pb.GeneratedMessage {
  factory Mapa_AjusteDeCamera({
    $core.int? focoIdIndice,
    $core.int? posicaoVertical,
    $core.int? posicaoHorizontal,
    $core.double? zoom,
  }) {
    final result = Mapa_AjusteDeCamera._();
    if (focoIdIndice != null) result.focoIdIndice = focoIdIndice;
    if (posicaoVertical != null) result.posicaoVertical = posicaoVertical;
    if (posicaoHorizontal != null) result.posicaoHorizontal = posicaoHorizontal;
    if (zoom != null) result.zoom = zoom;
    return result;
  }

  Mapa_AjusteDeCamera._();

  factory Mapa_AjusteDeCamera.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapa_AjusteDeCamera()..mergeFromBuffer(data, registry);
  factory Mapa_AjusteDeCamera.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapa_AjusteDeCamera()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Mapa.AjusteDeCamera',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Mapa_AjusteDeCamera.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'focoIdIndice')
    ..aI(2, _omitFieldNames ? '' : 'posicaoVertical')
    ..aI(3, _omitFieldNames ? '' : 'posicaoHorizontal')
    ..aD(4, _omitFieldNames ? '' : 'zoom', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapa_AjusteDeCamera clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapa_AjusteDeCamera copyWith(void Function(Mapa_AjusteDeCamera) updates) =>
      super.copyWith((message) => updates(message as Mapa_AjusteDeCamera))
          as Mapa_AjusteDeCamera;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use Mapa_AjusteDeCamera() / Mapa_AjusteDeCamera.new instead')
  static Mapa_AjusteDeCamera create() => Mapa_AjusteDeCamera._();
  static $pb.GeneratedMessage $_createMessage() => Mapa_AjusteDeCamera._();
  @$core.override
  Mapa_AjusteDeCamera createEmptyInstance() => Mapa_AjusteDeCamera._();
  @$core.pragma('dart2js:noInline')
  static Mapa_AjusteDeCamera getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Mapa_AjusteDeCamera>(
          Mapa_AjusteDeCamera.$_createMessage);
  static Mapa_AjusteDeCamera? _defaultInstance;

  /// Índice dentro da lista 'ids' da Referência que servirá de ponto focal principal.
  /// Se não fornecido, a engine calculará o centroide visual de toda a linha/geometria.
  @$pb.TagNumber(1)
  $core.int get focoIdIndice => $_getIZ(0);
  @$pb.TagNumber(1)
  set focoIdIndice($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFocoIdIndice() => $_has(0);
  @$pb.TagNumber(1)
  void clearFocoIdIndice() => $_clearField(1);

  /// Ajuste de enquadramento vertical (0 a 100), representando a porcentagem da tela.
  /// Exemplo: 50 tentará deixar o foco exatamente no centro vertical da tela.
  @$pb.TagNumber(2)
  $core.int get posicaoVertical => $_getIZ(1);
  @$pb.TagNumber(2)
  set posicaoVertical($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPosicaoVertical() => $_has(1);
  @$pb.TagNumber(2)
  void clearPosicaoVertical() => $_clearField(2);

  /// Ajuste de enquadramento horizontal (0 a 100), representando a porcentagem da tela.
  /// Exemplo: 50 tentará deixar o foco exatamente no centro horizontal da tela.
  @$pb.TagNumber(3)
  $core.int get posicaoHorizontal => $_getIZ(2);
  @$pb.TagNumber(3)
  set posicaoHorizontal($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPosicaoHorizontal() => $_has(2);
  @$pb.TagNumber(3)
  void clearPosicaoHorizontal() => $_clearField(3);

  /// Fator multiplicador de zoom a ser aplicado quando a referência estiver focada.
  @$pb.TagNumber(4)
  $core.double get zoom => $_getN(3);
  @$pb.TagNumber(4)
  set zoom($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasZoom() => $_has(3);
  @$pb.TagNumber(4)
  void clearZoom() => $_clearField(4);
}

/// Define uma entidade sendo referenciada (desenhada) no mapa, permitindo interligar N pontos
/// de interesse a seu destino.
class Mapa_Referencia extends $pb.GeneratedMessage {
  factory Mapa_Referencia({
    @$core.Deprecated('This field is deprecated.')
    $core.Iterable<$core.String>? ids,
    @$core.Deprecated('This field is deprecated.') $core.String? grupo,
    @$core.Deprecated('This field is deprecated.') $core.String? setor,
    @$core.Deprecated('This field is deprecated.') $core.String? escalada,
    Mapa_AjusteDeCamera? ajusteDeCamera,
    $core.String? alvoUid,
    $core.Iterable<$core.String>? pontosUids,
  }) {
    final result = Mapa_Referencia._();
    if (ids != null) result.ids.addAll(ids);
    if (grupo != null) result.grupo = grupo;
    if (setor != null) result.setor = setor;
    if (escalada != null) result.escalada = escalada;
    if (ajusteDeCamera != null) result.ajusteDeCamera = ajusteDeCamera;
    if (alvoUid != null) result.alvoUid = alvoUid;
    if (pontosUids != null) result.pontosUids.addAll(pontosUids);
    return result;
  }

  Mapa_Referencia._();

  factory Mapa_Referencia.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapa_Referencia()..mergeFromBuffer(data, registry);
  factory Mapa_Referencia.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapa_Referencia()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Mapa.Referencia',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Mapa_Referencia.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'ids')
    ..aOS(2, _omitFieldNames ? '' : 'grupo')
    ..aOS(3, _omitFieldNames ? '' : 'setor')
    ..aOS(4, _omitFieldNames ? '' : 'escalada')
    ..aOM<Mapa_AjusteDeCamera>(6, _omitFieldNames ? '' : 'ajusteDeCamera',
        subBuilder: Mapa_AjusteDeCamera.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'alvoUid')
    ..pPS(8, _omitFieldNames ? '' : 'pontosUids')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapa_Referencia clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapa_Referencia copyWith(void Function(Mapa_Referencia) updates) =>
      super.copyWith((message) => updates(message as Mapa_Referencia))
          as Mapa_Referencia;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Mapa_Referencia() / Mapa_Referencia.new instead')
  static Mapa_Referencia create() => Mapa_Referencia._();
  static $pb.GeneratedMessage $_createMessage() => Mapa_Referencia._();
  @$core.override
  Mapa_Referencia createEmptyInstance() => Mapa_Referencia._();
  @$core.pragma('dart2js:noInline')
  static Mapa_Referencia getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Mapa_Referencia>(
          Mapa_Referencia.$_createMessage);
  static Mapa_Referencia? _defaultInstance;

  /// IDs dos pontos de interesse no mapa atual que compõem a representação dessa entidade.
  /// A ordem importa: o primeiro ID é o início, os intermediários desenham o trajeto, e o último é o
  /// fim. Deprecado em favor de pontos_uids.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get ids => $_getList(0);

  /// Identificação do Grupo alvo. Deprecado em favor de alvo_uid.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.String get grupo => $_getSZ(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set grupo($core.String value) => $_setString(1, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasGrupo() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearGrupo() => $_clearField(2);

  /// Identificação do Setor alvo. Deprecado em favor de alvo_uid.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.String get setor => $_getSZ(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  set setor($core.String value) => $_setString(2, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.bool hasSetor() => $_has(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  void clearSetor() => $_clearField(3);

  /// Identificação da Escalada (via, boulder, highline) alvo. Deprecado em favor de alvo_uid.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  $core.String get escalada => $_getSZ(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  set escalada($core.String value) => $_setString(3, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  $core.bool hasEscalada() => $_has(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  void clearEscalada() => $_clearField(4);

  /// Ajustes finos opcionais de visualização ao focar nesta referência.
  @$pb.TagNumber(6)
  Mapa_AjusteDeCamera get ajusteDeCamera => $_getN(4);
  @$pb.TagNumber(6)
  set ajusteDeCamera(Mapa_AjusteDeCamera value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasAjusteDeCamera() => $_has(4);
  @$pb.TagNumber(6)
  void clearAjusteDeCamera() => $_clearField(6);
  @$pb.TagNumber(6)
  Mapa_AjusteDeCamera ensureAjusteDeCamera() => $_ensure(4);

  /// UID da entidade alvo referenciada (Escalada, Setor ou Grupo).
  @$pb.TagNumber(7)
  $core.String get alvoUid => $_getSZ(5);
  @$pb.TagNumber(7)
  set alvoUid($core.String value) => $_setString(5, value);
  @$pb.TagNumber(7)
  $core.bool hasAlvoUid() => $_has(5);
  @$pb.TagNumber(7)
  void clearAlvoUid() => $_clearField(7);

  /// Lista ordenada de UIDs dos pontos de interesse que compõem o traçado da escalada no mapa.
  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get pontosUids => $_getList(6);
}

/// Representa um mapa do setor.
class Mapa extends $pb.GeneratedMessage {
  factory Mapa({
    $core.String? caminhoImagemMapa,
    $core.int? larguraMapa,
    $core.int? alturaMapa,
    $core.Iterable<Mapa_PontoDeInteresse>? pontosDeInteresse,
    $core.Iterable<Mapa_Referencia>? referencias,
  }) {
    final result = Mapa._();
    if (caminhoImagemMapa != null) result.caminhoImagemMapa = caminhoImagemMapa;
    if (larguraMapa != null) result.larguraMapa = larguraMapa;
    if (alturaMapa != null) result.alturaMapa = alturaMapa;
    if (pontosDeInteresse != null)
      result.pontosDeInteresse.addAll(pontosDeInteresse);
    if (referencias != null) result.referencias.addAll(referencias);
    return result;
  }

  Mapa._();

  factory Mapa.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapa()..mergeFromBuffer(data, registry);
  factory Mapa.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mapa()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Mapa',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Mapa.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'caminhoImagemMapa')
    ..aI(2, _omitFieldNames ? '' : 'larguraMapa')
    ..aI(3, _omitFieldNames ? '' : 'alturaMapa')
    ..pPM<Mapa_PontoDeInteresse>(4, _omitFieldNames ? '' : 'pontosDeInteresse',
        subBuilder: Mapa_PontoDeInteresse.$_createMessage)
    ..pPM<Mapa_Referencia>(6, _omitFieldNames ? '' : 'referencias',
        subBuilder: Mapa_Referencia.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapa clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mapa copyWith(void Function(Mapa) updates) =>
      super.copyWith((message) => updates(message as Mapa)) as Mapa;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Mapa() / Mapa.new instead')
  static Mapa create() => Mapa._();
  static $pb.GeneratedMessage $_createMessage() => Mapa._();
  @$core.override
  Mapa createEmptyInstance() => Mapa._();
  @$core.pragma('dart2js:noInline')
  static Mapa getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Mapa>(Mapa.$_createMessage);
  static Mapa? _defaultInstance;

  /// Caminho do arquivo (geralmente em .webp) contendo a foto desenhada da parede.
  @$pb.TagNumber(1)
  $core.String get caminhoImagemMapa => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminhoImagemMapa($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminhoImagemMapa() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminhoImagemMapa() => $_clearField(1);

  /// Largura do mapa em pixels.
  @$pb.TagNumber(2)
  $core.int get larguraMapa => $_getIZ(1);
  @$pb.TagNumber(2)
  set larguraMapa($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLarguraMapa() => $_has(1);
  @$pb.TagNumber(2)
  void clearLarguraMapa() => $_clearField(2);

  /// Altura do mapa em pixels.
  @$pb.TagNumber(3)
  $core.int get alturaMapa => $_getIZ(2);
  @$pb.TagNumber(3)
  set alturaMapa($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAlturaMapa() => $_has(2);
  @$pb.TagNumber(3)
  void clearAlturaMapa() => $_clearField(3);

  /// Posição de cada ponto de interesse.
  @$pb.TagNumber(4)
  $pb.PbList<Mapa_PontoDeInteresse> get pontosDeInteresse => $_getList(3);

  /// Lista de referências visuais que conectam os pontos de interesse no mapa às entidades lógicas do
  /// banco de dados.
  @$pb.TagNumber(6)
  $pb.PbList<Mapa_Referencia> get referencias => $_getList(4);
}

/// Circulo de enquadramento / bounding area circular de parte da imagem.
class BoundingCirculo extends $pb.GeneratedMessage {
  factory BoundingCirculo({
    $core.int? x,
    $core.int? y,
    $core.int? raio,
  }) {
    final result = BoundingCirculo._();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (raio != null) result.raio = raio;
    return result;
  }

  BoundingCirculo._();

  factory BoundingCirculo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BoundingCirculo()..mergeFromBuffer(data, registry);
  factory BoundingCirculo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BoundingCirculo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BoundingCirculo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BoundingCirculo.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'x')
    ..aI(2, _omitFieldNames ? '' : 'y')
    ..aI(3, _omitFieldNames ? '' : 'raio')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BoundingCirculo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BoundingCirculo copyWith(void Function(BoundingCirculo) updates) =>
      super.copyWith((message) => updates(message as BoundingCirculo))
          as BoundingCirculo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BoundingCirculo() / BoundingCirculo.new instead')
  static BoundingCirculo create() => BoundingCirculo._();
  static $pb.GeneratedMessage $_createMessage() => BoundingCirculo._();
  @$core.override
  BoundingCirculo createEmptyInstance() => BoundingCirculo._();
  @$core.pragma('dart2js:noInline')
  static BoundingCirculo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BoundingCirculo>(
          BoundingCirculo.$_createMessage);
  static BoundingCirculo? _defaultInstance;

  /// Coordenadas (x, y) do centro do círculo em pixels.
  @$pb.TagNumber(1)
  $core.int get x => $_getIZ(0);
  @$pb.TagNumber(1)
  set x($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get y => $_getIZ(1);
  @$pb.TagNumber(2)
  set y($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  /// Raio do círculo em pixels.
  @$pb.TagNumber(3)
  $core.int get raio => $_getIZ(2);
  @$pb.TagNumber(3)
  set raio($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRaio() => $_has(2);
  @$pb.TagNumber(3)
  void clearRaio() => $_clearField(3);
}

/// Quadrado de enquadramento de parte da imagem.
/// Definido pela posição central (x, y) e o tamanho do lado.
class BoundingQuadrado extends $pb.GeneratedMessage {
  factory BoundingQuadrado({
    $core.int? x,
    $core.int? y,
    $core.int? lado,
  }) {
    final result = BoundingQuadrado._();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (lado != null) result.lado = lado;
    return result;
  }

  BoundingQuadrado._();

  factory BoundingQuadrado.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BoundingQuadrado()..mergeFromBuffer(data, registry);
  factory BoundingQuadrado.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BoundingQuadrado()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BoundingQuadrado',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BoundingQuadrado.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'x')
    ..aI(2, _omitFieldNames ? '' : 'y')
    ..aI(3, _omitFieldNames ? '' : 'lado')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BoundingQuadrado clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BoundingQuadrado copyWith(void Function(BoundingQuadrado) updates) =>
      super.copyWith((message) => updates(message as BoundingQuadrado))
          as BoundingQuadrado;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BoundingQuadrado() / BoundingQuadrado.new instead')
  static BoundingQuadrado create() => BoundingQuadrado._();
  static $pb.GeneratedMessage $_createMessage() => BoundingQuadrado._();
  @$core.override
  BoundingQuadrado createEmptyInstance() => BoundingQuadrado._();
  @$core.pragma('dart2js:noInline')
  static BoundingQuadrado getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BoundingQuadrado>(
          BoundingQuadrado.$_createMessage);
  static BoundingQuadrado? _defaultInstance;

  /// Coordenadas (x, y) do centro do quadrado em pixels.
  @$pb.TagNumber(1)
  $core.int get x => $_getIZ(0);
  @$pb.TagNumber(1)
  set x($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get y => $_getIZ(1);
  @$pb.TagNumber(2)
  set y($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  /// Tamanho do lado do quadrado em pixels.
  @$pb.TagNumber(3)
  $core.int get lado => $_getIZ(2);
  @$pb.TagNumber(3)
  set lado($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLado() => $_has(2);
  @$pb.TagNumber(3)
  void clearLado() => $_clearField(3);
}

/// Caixa de enquadramento / bounding box retangular de parte da imagem.
/// Definido pela posição central (x, y), comprimento e largura.
/// Opcionalmente aceita um ângulo para especificar a box de maneira angulada.
class BoundingRetangulo extends $pb.GeneratedMessage {
  factory BoundingRetangulo({
    $core.int? x,
    $core.int? y,
    $core.int? comprimento,
    $core.int? largura,
    $core.int? anguloGrausX100,
  }) {
    final result = BoundingRetangulo._();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (comprimento != null) result.comprimento = comprimento;
    if (largura != null) result.largura = largura;
    if (anguloGrausX100 != null) result.anguloGrausX100 = anguloGrausX100;
    return result;
  }

  BoundingRetangulo._();

  factory BoundingRetangulo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BoundingRetangulo()..mergeFromBuffer(data, registry);
  factory BoundingRetangulo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BoundingRetangulo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BoundingRetangulo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BoundingRetangulo.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'x')
    ..aI(2, _omitFieldNames ? '' : 'y')
    ..aI(5, _omitFieldNames ? '' : 'comprimento')
    ..aI(6, _omitFieldNames ? '' : 'largura')
    ..aI(7, _omitFieldNames ? '' : 'anguloGrausX100',
        fieldType: $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BoundingRetangulo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BoundingRetangulo copyWith(void Function(BoundingRetangulo) updates) =>
      super.copyWith((message) => updates(message as BoundingRetangulo))
          as BoundingRetangulo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BoundingRetangulo() / BoundingRetangulo.new instead')
  static BoundingRetangulo create() => BoundingRetangulo._();
  static $pb.GeneratedMessage $_createMessage() => BoundingRetangulo._();
  @$core.override
  BoundingRetangulo createEmptyInstance() => BoundingRetangulo._();
  @$core.pragma('dart2js:noInline')
  static BoundingRetangulo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BoundingRetangulo>(
          BoundingRetangulo.$_createMessage);
  static BoundingRetangulo? _defaultInstance;

  /// Coordenadas (x, y) do centro da caixa em pixels.
  @$pb.TagNumber(1)
  $core.int get x => $_getIZ(0);
  @$pb.TagNumber(1)
  set x($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get y => $_getIZ(1);
  @$pb.TagNumber(2)
  set y($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  /// Comprimento (eixo horizontal local) e largura (eixo vertical local) em pixels.
  @$pb.TagNumber(5)
  $core.int get comprimento => $_getIZ(2);
  @$pb.TagNumber(5)
  set comprimento($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(5)
  $core.bool hasComprimento() => $_has(2);
  @$pb.TagNumber(5)
  void clearComprimento() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get largura => $_getIZ(3);
  @$pb.TagNumber(6)
  set largura($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(6)
  $core.bool hasLargura() => $_has(3);
  @$pb.TagNumber(6)
  void clearLargura() => $_clearField(6);

  /// Ângulo em graus * 10^2 (sentido horário, relativo ao eixo horizontal).
  @$pb.TagNumber(7)
  $core.int get anguloGrausX100 => $_getIZ(4);
  @$pb.TagNumber(7)
  set anguloGrausX100($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(7)
  $core.bool hasAnguloGrausX100() => $_has(4);
  @$pb.TagNumber(7)
  void clearAnguloGrausX100() => $_clearField(7);
}

/// Área de enquadramento livre poligonal para parte da imagem.
class BoundingPoligono extends $pb.GeneratedMessage {
  factory BoundingPoligono({
    $core.Iterable<$core.int>? coordenadas,
  }) {
    final result = BoundingPoligono._();
    if (coordenadas != null) result.coordenadas.addAll(coordenadas);
    return result;
  }

  BoundingPoligono._();

  factory BoundingPoligono.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BoundingPoligono()..mergeFromBuffer(data, registry);
  factory BoundingPoligono.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BoundingPoligono()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BoundingPoligono',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: BoundingPoligono.$_createMessage)
    ..p<$core.int>(1, _omitFieldNames ? '' : 'coordenadas', $pb.PbFieldType.K3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BoundingPoligono clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BoundingPoligono copyWith(void Function(BoundingPoligono) updates) =>
      super.copyWith((message) => updates(message as BoundingPoligono))
          as BoundingPoligono;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BoundingPoligono() / BoundingPoligono.new instead')
  static BoundingPoligono create() => BoundingPoligono._();
  static $pb.GeneratedMessage $_createMessage() => BoundingPoligono._();
  @$core.override
  BoundingPoligono createEmptyInstance() => BoundingPoligono._();
  @$core.pragma('dart2js:noInline')
  static BoundingPoligono getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BoundingPoligono>(
          BoundingPoligono.$_createMessage);
  static BoundingPoligono? _defaultInstance;

  /// Coordenadas dos pontos que formam a área, na ordem.
  /// x1, y1, x2, y2, x3, y3, x4, y4, etc...
  @$pb.TagNumber(1)
  $pb.PbList<$core.int> get coordenadas => $_getList(0);
}

enum LinhaTrajeto_Representacao { conteudo, compilado, notSet }

/// Representa o traçado vetorial de uma via ou boulder na rocha.
class LinhaTrajeto extends $pb.GeneratedMessage {
  factory LinhaTrajeto({
    LinhaTrajeto_EstiloTraco? estilo,
    DadosConteudoLinha? conteudo,
    DadosCompiladosLinha? compilado,
    $core.int? espessura,
  }) {
    final result = LinhaTrajeto._();
    if (estilo != null) result.estilo = estilo;
    if (conteudo != null) result.conteudo = conteudo;
    if (compilado != null) result.compilado = compilado;
    if (espessura != null) result.espessura = espessura;
    return result;
  }

  LinhaTrajeto._();

  factory LinhaTrajeto.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinhaTrajeto()..mergeFromBuffer(data, registry);
  factory LinhaTrajeto.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinhaTrajeto()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, LinhaTrajeto_Representacao>
      _LinhaTrajeto_RepresentacaoByTag = {
    2: LinhaTrajeto_Representacao.conteudo,
    3: LinhaTrajeto_Representacao.compilado,
    0: LinhaTrajeto_Representacao.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinhaTrajeto',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: LinhaTrajeto.$_createMessage)
    ..oo(0, [2, 3])
    ..aE<LinhaTrajeto_EstiloTraco>(1, _omitFieldNames ? '' : 'estilo',
        enumValues: LinhaTrajeto_EstiloTraco.values)
    ..aOM<DadosConteudoLinha>(2, _omitFieldNames ? '' : 'conteudo',
        subBuilder: DadosConteudoLinha.$_createMessage)
    ..aOM<DadosCompiladosLinha>(3, _omitFieldNames ? '' : 'compilado',
        subBuilder: DadosCompiladosLinha.$_createMessage)
    ..aI(4, _omitFieldNames ? '' : 'espessura')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinhaTrajeto clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinhaTrajeto copyWith(void Function(LinhaTrajeto) updates) =>
      super.copyWith((message) => updates(message as LinhaTrajeto))
          as LinhaTrajeto;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LinhaTrajeto() / LinhaTrajeto.new instead')
  static LinhaTrajeto create() => LinhaTrajeto._();
  static $pb.GeneratedMessage $_createMessage() => LinhaTrajeto._();
  @$core.override
  LinhaTrajeto createEmptyInstance() => LinhaTrajeto._();
  @$core.pragma('dart2js:noInline')
  static LinhaTrajeto getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LinhaTrajeto>(
          LinhaTrajeto.$_createMessage);
  static LinhaTrajeto? _defaultInstance;

  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  LinhaTrajeto_Representacao whichRepresentacao() =>
      _LinhaTrajeto_RepresentacaoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  void clearRepresentacao() => $_clearField($_whichOneof(0));

  /// Estilo visual do traçado.
  @$pb.TagNumber(1)
  LinhaTrajeto_EstiloTraco get estilo => $_getN(0);
  @$pb.TagNumber(1)
  set estilo(LinhaTrajeto_EstiloTraco value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEstilo() => $_has(0);
  @$pb.TagNumber(1)
  void clearEstilo() => $_clearField(1);

  /// Dados semânticos editáveis pelo usuário no editor e salvos no YAML.
  @$pb.TagNumber(2)
  DadosConteudoLinha get conteudo => $_getN(1);
  @$pb.TagNumber(2)
  set conteudo(DadosConteudoLinha value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasConteudo() => $_has(1);
  @$pb.TagNumber(2)
  void clearConteudo() => $_clearField(2);
  @$pb.TagNumber(2)
  DadosConteudoLinha ensureConteudo() => $_ensure(1);

  /// Dados pré-calculados na compilação para aceleração por GPU no aplicativo.
  @$pb.TagNumber(3)
  DadosCompiladosLinha get compilado => $_getN(2);
  @$pb.TagNumber(3)
  set compilado(DadosCompiladosLinha value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCompilado() => $_has(2);
  @$pb.TagNumber(3)
  void clearCompilado() => $_clearField(3);
  @$pb.TagNumber(3)
  DadosCompiladosLinha ensureCompilado() => $_ensure(2);

  /// Espessura do traço em pixels (padrão: 3).
  @$pb.TagNumber(4)
  $core.int get espessura => $_getIZ(3);
  @$pb.TagNumber(4)
  set espessura($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEspessura() => $_has(3);
  @$pb.TagNumber(4)
  void clearEspessura() => $_clearField(4);
}

/// Dados semânticos editáveis de uma linha de traçado.
class DadosConteudoLinha extends $pb.GeneratedMessage {
  factory DadosConteudoLinha({
    $core.Iterable<NoTrajeto>? nos,
  }) {
    final result = DadosConteudoLinha._();
    if (nos != null) result.nos.addAll(nos);
    return result;
  }

  DadosConteudoLinha._();

  factory DadosConteudoLinha.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DadosConteudoLinha()..mergeFromBuffer(data, registry);
  factory DadosConteudoLinha.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DadosConteudoLinha()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DadosConteudoLinha',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: DadosConteudoLinha.$_createMessage)
    ..pPM<NoTrajeto>(1, _omitFieldNames ? '' : 'nos',
        subBuilder: NoTrajeto.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DadosConteudoLinha clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DadosConteudoLinha copyWith(void Function(DadosConteudoLinha) updates) =>
      super.copyWith((message) => updates(message as DadosConteudoLinha))
          as DadosConteudoLinha;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DadosConteudoLinha() / DadosConteudoLinha.new instead')
  static DadosConteudoLinha create() => DadosConteudoLinha._();
  static $pb.GeneratedMessage $_createMessage() => DadosConteudoLinha._();
  @$core.override
  DadosConteudoLinha createEmptyInstance() => DadosConteudoLinha._();
  @$core.pragma('dart2js:noInline')
  static DadosConteudoLinha getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DadosConteudoLinha>(
          DadosConteudoLinha.$_createMessage);
  static DadosConteudoLinha? _defaultInstance;

  /// Lista ordenada de nós que compõem o traçado da via.
  @$pb.TagNumber(1)
  $pb.PbList<NoTrajeto> get nos => $_getList(0);
}

/// Representa um nó (vértice) na linha de traçado da via.
class NoTrajeto extends $pb.GeneratedMessage {
  factory NoTrajeto({
    $core.int? x,
    $core.int? y,
    NoTrajeto_TipoNo? tipo,
    $core.String? rotulo,
    $core.int? raio,
    $core.int? tamanhoFonte,
    $core.String? cor,
  }) {
    final result = NoTrajeto._();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (tipo != null) result.tipo = tipo;
    if (rotulo != null) result.rotulo = rotulo;
    if (raio != null) result.raio = raio;
    if (tamanhoFonte != null) result.tamanhoFonte = tamanhoFonte;
    if (cor != null) result.cor = cor;
    return result;
  }

  NoTrajeto._();

  factory NoTrajeto.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoTrajeto()..mergeFromBuffer(data, registry);
  factory NoTrajeto.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoTrajeto()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NoTrajeto',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: NoTrajeto.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'x')
    ..aI(2, _omitFieldNames ? '' : 'y')
    ..aE<NoTrajeto_TipoNo>(3, _omitFieldNames ? '' : 'tipo',
        enumValues: NoTrajeto_TipoNo.values)
    ..aOS(4, _omitFieldNames ? '' : 'rotulo')
    ..aI(5, _omitFieldNames ? '' : 'raio')
    ..aI(6, _omitFieldNames ? '' : 'tamanhoFonte')
    ..aOS(7, _omitFieldNames ? '' : 'cor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoTrajeto clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoTrajeto copyWith(void Function(NoTrajeto) updates) =>
      super.copyWith((message) => updates(message as NoTrajeto)) as NoTrajeto;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NoTrajeto() / NoTrajeto.new instead')
  static NoTrajeto create() => NoTrajeto._();
  static $pb.GeneratedMessage $_createMessage() => NoTrajeto._();
  @$core.override
  NoTrajeto createEmptyInstance() => NoTrajeto._();
  @$core.pragma('dart2js:noInline')
  static NoTrajeto getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NoTrajeto>(NoTrajeto.$_createMessage);
  static NoTrajeto? _defaultInstance;

  /// Coordenada X do nó em pixels na imagem.
  @$pb.TagNumber(1)
  $core.int get x => $_getIZ(0);
  @$pb.TagNumber(1)
  set x($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  /// Coordenada Y do nó em pixels na imagem.
  @$pb.TagNumber(2)
  $core.int get y => $_getIZ(1);
  @$pb.TagNumber(2)
  set y($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  /// Tipo semântico deste nó.
  @$pb.TagNumber(3)
  NoTrajeto_TipoNo get tipo => $_getN(2);
  @$pb.TagNumber(3)
  set tipo(NoTrajeto_TipoNo value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTipo() => $_has(2);
  @$pb.TagNumber(3)
  void clearTipo() => $_clearField(3);

  /// Rótulo textual opcional específico deste nó (ex: "01", "P1", "SS").
  @$pb.TagNumber(4)
  $core.String get rotulo => $_getSZ(3);
  @$pb.TagNumber(4)
  set rotulo($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRotulo() => $_has(3);
  @$pb.TagNumber(4)
  void clearRotulo() => $_clearField(4);

  /// Raio do círculo identificador em pixels (se omitido ou 0, padrão: 12).
  @$pb.TagNumber(5)
  $core.int get raio => $_getIZ(4);
  @$pb.TagNumber(5)
  set raio($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRaio() => $_has(4);
  @$pb.TagNumber(5)
  void clearRaio() => $_clearField(5);

  /// Tamanho da fonte do rótulo em pontos (se omitido ou 0, padrão: 8).
  @$pb.TagNumber(6)
  $core.int get tamanhoFonte => $_getIZ(5);
  @$pb.TagNumber(6)
  set tamanhoFonte($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTamanhoFonte() => $_has(5);
  @$pb.TagNumber(6)
  void clearTamanhoFonte() => $_clearField(6);

  /// Cor customizada individual deste nó em formato hexadecimal (ex: "#FF6D00").
  /// Quando ausente, herda a cor da linha pai (ou o padrão específico de CRUX/Círculo Identificador).
  @$pb.TagNumber(7)
  $core.String get cor => $_getSZ(6);
  @$pb.TagNumber(7)
  set cor($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCor() => $_has(6);
  @$pb.TagNumber(7)
  void clearCor() => $_clearField(7);
}

/// Dados pré-calculados pelo compilador para renderização direta via GPU no app.
class DadosCompiladosLinha extends $pb.GeneratedMessage {
  factory DadosCompiladosLinha({
    $core.String? caminhoSvg,
    BoundingRetangulo? caixaDelimitadora,
    $core.Iterable<MarcadorCompilado>? marcadores,
  }) {
    final result = DadosCompiladosLinha._();
    if (caminhoSvg != null) result.caminhoSvg = caminhoSvg;
    if (caixaDelimitadora != null) result.caixaDelimitadora = caixaDelimitadora;
    if (marcadores != null) result.marcadores.addAll(marcadores);
    return result;
  }

  DadosCompiladosLinha._();

  factory DadosCompiladosLinha.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DadosCompiladosLinha()..mergeFromBuffer(data, registry);
  factory DadosCompiladosLinha.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DadosCompiladosLinha()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DadosCompiladosLinha',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: DadosCompiladosLinha.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'caminhoSvg')
    ..aOM<BoundingRetangulo>(2, _omitFieldNames ? '' : 'caixaDelimitadora',
        subBuilder: BoundingRetangulo.$_createMessage)
    ..pPM<MarcadorCompilado>(3, _omitFieldNames ? '' : 'marcadores',
        subBuilder: MarcadorCompilado.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DadosCompiladosLinha clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DadosCompiladosLinha copyWith(void Function(DadosCompiladosLinha) updates) =>
      super.copyWith((message) => updates(message as DadosCompiladosLinha))
          as DadosCompiladosLinha;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DadosCompiladosLinha() / DadosCompiladosLinha.new instead')
  static DadosCompiladosLinha create() => DadosCompiladosLinha._();
  static $pb.GeneratedMessage $_createMessage() => DadosCompiladosLinha._();
  @$core.override
  DadosCompiladosLinha createEmptyInstance() => DadosCompiladosLinha._();
  @$core.pragma('dart2js:noInline')
  static DadosCompiladosLinha getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DadosCompiladosLinha>(
          DadosCompiladosLinha.$_createMessage);
  static DadosCompiladosLinha? _defaultInstance;

  /// Caminho SVG padrão contendo comandos de Bézier Cúbica ("M ... C ...").
  @$pb.TagNumber(1)
  $core.String get caminhoSvg => $_getSZ(0);
  @$pb.TagNumber(1)
  set caminhoSvg($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCaminhoSvg() => $_has(0);
  @$pb.TagNumber(1)
  void clearCaminhoSvg() => $_clearField(1);

  /// Caixa delimitadora pré-calculada para enquadramento instantâneo de câmera.
  @$pb.TagNumber(2)
  BoundingRetangulo get caixaDelimitadora => $_getN(1);
  @$pb.TagNumber(2)
  set caixaDelimitadora(BoundingRetangulo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCaixaDelimitadora() => $_has(1);
  @$pb.TagNumber(2)
  void clearCaixaDelimitadora() => $_clearField(2);
  @$pb.TagNumber(2)
  BoundingRetangulo ensureCaixaDelimitadora() => $_ensure(1);

  /// Marcadores pré-posicionados com coordenadas e ângulos de rotação calculados.
  @$pb.TagNumber(3)
  $pb.PbList<MarcadorCompilado> get marcadores => $_getList(2);
}

/// Marcador posicionado ao longo da linha compilada.
class MarcadorCompilado extends $pb.GeneratedMessage {
  factory MarcadorCompilado({
    $core.int? x,
    $core.int? y,
    $core.int? anguloGrausX100,
    NoTrajeto_TipoNo? tipo,
    $core.String? rotulo,
    $core.int? raio,
    $core.int? tamanhoFonte,
    $core.String? cor,
  }) {
    final result = MarcadorCompilado._();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (anguloGrausX100 != null) result.anguloGrausX100 = anguloGrausX100;
    if (tipo != null) result.tipo = tipo;
    if (rotulo != null) result.rotulo = rotulo;
    if (raio != null) result.raio = raio;
    if (tamanhoFonte != null) result.tamanhoFonte = tamanhoFonte;
    if (cor != null) result.cor = cor;
    return result;
  }

  MarcadorCompilado._();

  factory MarcadorCompilado.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarcadorCompilado()..mergeFromBuffer(data, registry);
  factory MarcadorCompilado.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarcadorCompilado()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarcadorCompilado',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: MarcadorCompilado.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'x')
    ..aI(2, _omitFieldNames ? '' : 'y')
    ..aI(3, _omitFieldNames ? '' : 'anguloGrausX100',
        fieldType: $pb.PbFieldType.OS3)
    ..aE<NoTrajeto_TipoNo>(4, _omitFieldNames ? '' : 'tipo',
        enumValues: NoTrajeto_TipoNo.values)
    ..aOS(5, _omitFieldNames ? '' : 'rotulo')
    ..aI(6, _omitFieldNames ? '' : 'raio')
    ..aI(7, _omitFieldNames ? '' : 'tamanhoFonte')
    ..aOS(8, _omitFieldNames ? '' : 'cor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarcadorCompilado clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarcadorCompilado copyWith(void Function(MarcadorCompilado) updates) =>
      super.copyWith((message) => updates(message as MarcadorCompilado))
          as MarcadorCompilado;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarcadorCompilado() / MarcadorCompilado.new instead')
  static MarcadorCompilado create() => MarcadorCompilado._();
  static $pb.GeneratedMessage $_createMessage() => MarcadorCompilado._();
  @$core.override
  MarcadorCompilado createEmptyInstance() => MarcadorCompilado._();
  @$core.pragma('dart2js:noInline')
  static MarcadorCompilado getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarcadorCompilado>(
          MarcadorCompilado.$_createMessage);
  static MarcadorCompilado? _defaultInstance;

  /// Coordenadas (x, y) do marcador em pixels.
  @$pb.TagNumber(1)
  $core.int get x => $_getIZ(0);
  @$pb.TagNumber(1)
  set x($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get y => $_getIZ(1);
  @$pb.TagNumber(2)
  set y($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  /// Ângulo tangencial da curva em graus * 10^2 para rotação do ícone.
  @$pb.TagNumber(3)
  $core.int get anguloGrausX100 => $_getIZ(2);
  @$pb.TagNumber(3)
  set anguloGrausX100($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAnguloGrausX100() => $_has(2);
  @$pb.TagNumber(3)
  void clearAnguloGrausX100() => $_clearField(3);

  /// Tipo semântico do nó representado por este marcador.
  @$pb.TagNumber(4)
  NoTrajeto_TipoNo get tipo => $_getN(3);
  @$pb.TagNumber(4)
  set tipo(NoTrajeto_TipoNo value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTipo() => $_has(3);
  @$pb.TagNumber(4)
  void clearTipo() => $_clearField(4);

  /// Rótulo textual associado (se houver).
  @$pb.TagNumber(5)
  $core.String get rotulo => $_getSZ(4);
  @$pb.TagNumber(5)
  set rotulo($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRotulo() => $_has(4);
  @$pb.TagNumber(5)
  void clearRotulo() => $_clearField(5);

  /// Raio do marcador circular em pixels (se aplicável).
  @$pb.TagNumber(6)
  $core.int get raio => $_getIZ(5);
  @$pb.TagNumber(6)
  set raio($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRaio() => $_has(5);
  @$pb.TagNumber(6)
  void clearRaio() => $_clearField(6);

  /// Tamanho da fonte do rótulo em pontos (se aplicável).
  @$pb.TagNumber(7)
  $core.int get tamanhoFonte => $_getIZ(6);
  @$pb.TagNumber(7)
  set tamanhoFonte($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTamanhoFonte() => $_has(6);
  @$pb.TagNumber(7)
  void clearTamanhoFonte() => $_clearField(7);

  /// Cor customizada individual deste marcador em formato hexadecimal (se aplicável).
  @$pb.TagNumber(8)
  $core.String get cor => $_getSZ(7);
  @$pb.TagNumber(8)
  set cor($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCor() => $_has(7);
  @$pb.TagNumber(8)
  void clearCor() => $_clearField(8);
}

enum Escalada_Tipo {
  viaEsportiva,
  viaMovel,
  boulder,
  viaMultiplasEnfiadas,
  highline,
  notSet
}

/// Representa uma escalada de qualquer tipo.
class Escalada extends $pb.GeneratedMessage {
  factory Escalada({
    ViaEsportiva? viaEsportiva,
    ViaMovel? viaMovel,
    Boulder? boulder,
    ViaMultiplasEnfiadas? viaMultiplasEnfiadas,
    Highline? highline,
    $core.Iterable<$0.MidiaBeta>? betas,
    $core.Iterable<Mapa>? mapas,
    $core.String? uid,
  }) {
    final result = Escalada._();
    if (viaEsportiva != null) result.viaEsportiva = viaEsportiva;
    if (viaMovel != null) result.viaMovel = viaMovel;
    if (boulder != null) result.boulder = boulder;
    if (viaMultiplasEnfiadas != null)
      result.viaMultiplasEnfiadas = viaMultiplasEnfiadas;
    if (highline != null) result.highline = highline;
    if (betas != null) result.betas.addAll(betas);
    if (mapas != null) result.mapas.addAll(mapas);
    if (uid != null) result.uid = uid;
    return result;
  }

  Escalada._();

  factory Escalada.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Escalada()..mergeFromBuffer(data, registry);
  factory Escalada.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Escalada()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Escalada_Tipo> _Escalada_TipoByTag = {
    1: Escalada_Tipo.viaEsportiva,
    2: Escalada_Tipo.viaMovel,
    3: Escalada_Tipo.boulder,
    4: Escalada_Tipo.viaMultiplasEnfiadas,
    5: Escalada_Tipo.highline,
    0: Escalada_Tipo.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Escalada',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Escalada.$_createMessage)
    ..oo(0, [1, 2, 3, 4, 5])
    ..aOM<ViaEsportiva>(1, _omitFieldNames ? '' : 'viaEsportiva',
        subBuilder: ViaEsportiva.$_createMessage)
    ..aOM<ViaMovel>(2, _omitFieldNames ? '' : 'viaMovel',
        subBuilder: ViaMovel.$_createMessage)
    ..aOM<Boulder>(3, _omitFieldNames ? '' : 'boulder',
        subBuilder: Boulder.$_createMessage)
    ..aOM<ViaMultiplasEnfiadas>(
        4, _omitFieldNames ? '' : 'viaMultiplasEnfiadas',
        subBuilder: ViaMultiplasEnfiadas.$_createMessage)
    ..aOM<Highline>(5, _omitFieldNames ? '' : 'highline',
        subBuilder: Highline.$_createMessage)
    ..pPM<$0.MidiaBeta>(6, _omitFieldNames ? '' : 'betas',
        subBuilder: $0.MidiaBeta.$_createMessage)
    ..pPM<Mapa>(7, _omitFieldNames ? '' : 'mapas',
        subBuilder: Mapa.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'uid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Escalada clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Escalada copyWith(void Function(Escalada) updates) =>
      super.copyWith((message) => updates(message as Escalada)) as Escalada;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Escalada() / Escalada.new instead')
  static Escalada create() => Escalada._();
  static $pb.GeneratedMessage $_createMessage() => Escalada._();
  @$core.override
  Escalada createEmptyInstance() => Escalada._();
  @$core.pragma('dart2js:noInline')
  static Escalada getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Escalada>(Escalada.$_createMessage);
  static Escalada? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  Escalada_Tipo whichTipo() => _Escalada_TipoByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  void clearTipo() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  ViaEsportiva get viaEsportiva => $_getN(0);
  @$pb.TagNumber(1)
  set viaEsportiva(ViaEsportiva value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasViaEsportiva() => $_has(0);
  @$pb.TagNumber(1)
  void clearViaEsportiva() => $_clearField(1);
  @$pb.TagNumber(1)
  ViaEsportiva ensureViaEsportiva() => $_ensure(0);

  @$pb.TagNumber(2)
  ViaMovel get viaMovel => $_getN(1);
  @$pb.TagNumber(2)
  set viaMovel(ViaMovel value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasViaMovel() => $_has(1);
  @$pb.TagNumber(2)
  void clearViaMovel() => $_clearField(2);
  @$pb.TagNumber(2)
  ViaMovel ensureViaMovel() => $_ensure(1);

  @$pb.TagNumber(3)
  Boulder get boulder => $_getN(2);
  @$pb.TagNumber(3)
  set boulder(Boulder value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBoulder() => $_has(2);
  @$pb.TagNumber(3)
  void clearBoulder() => $_clearField(3);
  @$pb.TagNumber(3)
  Boulder ensureBoulder() => $_ensure(2);

  @$pb.TagNumber(4)
  ViaMultiplasEnfiadas get viaMultiplasEnfiadas => $_getN(3);
  @$pb.TagNumber(4)
  set viaMultiplasEnfiadas(ViaMultiplasEnfiadas value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasViaMultiplasEnfiadas() => $_has(3);
  @$pb.TagNumber(4)
  void clearViaMultiplasEnfiadas() => $_clearField(4);
  @$pb.TagNumber(4)
  ViaMultiplasEnfiadas ensureViaMultiplasEnfiadas() => $_ensure(3);

  @$pb.TagNumber(5)
  Highline get highline => $_getN(4);
  @$pb.TagNumber(5)
  set highline(Highline value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasHighline() => $_has(4);
  @$pb.TagNumber(5)
  void clearHighline() => $_clearField(5);
  @$pb.TagNumber(5)
  Highline ensureHighline() => $_ensure(4);

  /// Lista de vídeos e postagens de mídia demonstrando o beta desta escalada.
  @$pb.TagNumber(6)
  $pb.PbList<$0.MidiaBeta> get betas => $_getList(5);

  /// Mapas específicos desta escalada (ex: saída de boulder, detalhes de enfiadas, etc).
  @$pb.TagNumber(7)
  $pb.PbList<Mapa> get mapas => $_getList(6);

  /// Identificador único descentralizado permanente (NanoID 14c) da escalada.
  @$pb.TagNumber(8)
  $core.String get uid => $_getSZ(7);
  @$pb.TagNumber(8)
  set uid($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasUid() => $_has(7);
  @$pb.TagNumber(8)
  void clearUid() => $_clearField(8);
}

/// Representa uma linha de escalada esportiva (via) individual de uma enfiada e somente com proteções fixas.
/// NEXT_ID: 20
class ViaEsportiva extends $pb.GeneratedMessage {
  factory ViaEsportiva({
    $core.String? nome,
    GrauVia_GrauVia? dificuldade,
    GrauArtificial_GrauArtificial? dificuldadeArtificial,
    GrauExposicao_GrauExposicao? exposicao,
    TipoParede_TipoParede? tipoParede,
    $core.int? extensao,
    $core.int? quantidadeProtecoesIntermediarias,
    $core.int? quantidadeProtecoesParada,
    $core.String? tipoAncoragem,
    $core.Iterable<$core.String>? conquistadores,
    $core.String? dataAbertura,
    $core.String? dataManutencao,
    $core.String? descricao,
    $core.String? urlVideoBeta,
    $core.String? chavePixManutencao,
    $core.bool? destaque,
  }) {
    final result = ViaEsportiva._();
    if (nome != null) result.nome = nome;
    if (dificuldade != null) result.dificuldade = dificuldade;
    if (dificuldadeArtificial != null)
      result.dificuldadeArtificial = dificuldadeArtificial;
    if (exposicao != null) result.exposicao = exposicao;
    if (tipoParede != null) result.tipoParede = tipoParede;
    if (extensao != null) result.extensao = extensao;
    if (quantidadeProtecoesIntermediarias != null)
      result.quantidadeProtecoesIntermediarias =
          quantidadeProtecoesIntermediarias;
    if (quantidadeProtecoesParada != null)
      result.quantidadeProtecoesParada = quantidadeProtecoesParada;
    if (tipoAncoragem != null) result.tipoAncoragem = tipoAncoragem;
    if (conquistadores != null) result.conquistadores.addAll(conquistadores);
    if (dataAbertura != null) result.dataAbertura = dataAbertura;
    if (dataManutencao != null) result.dataManutencao = dataManutencao;
    if (descricao != null) result.descricao = descricao;
    if (urlVideoBeta != null) result.urlVideoBeta = urlVideoBeta;
    if (chavePixManutencao != null)
      result.chavePixManutencao = chavePixManutencao;
    if (destaque != null) result.destaque = destaque;
    return result;
  }

  ViaEsportiva._();

  factory ViaEsportiva.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViaEsportiva()..mergeFromBuffer(data, registry);
  factory ViaEsportiva.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViaEsportiva()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ViaEsportiva',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ViaEsportiva.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aE<GrauVia_GrauVia>(2, _omitFieldNames ? '' : 'dificuldade',
        enumValues: GrauVia_GrauVia.values)
    ..aE<GrauArtificial_GrauArtificial>(
        3, _omitFieldNames ? '' : 'dificuldadeArtificial',
        enumValues: GrauArtificial_GrauArtificial.values)
    ..aE<GrauExposicao_GrauExposicao>(4, _omitFieldNames ? '' : 'exposicao',
        enumValues: GrauExposicao_GrauExposicao.values)
    ..aE<TipoParede_TipoParede>(5, _omitFieldNames ? '' : 'tipoParede',
        enumValues: TipoParede_TipoParede.values)
    ..aI(6, _omitFieldNames ? '' : 'extensao')
    ..aI(7, _omitFieldNames ? '' : 'quantidadeProtecoesIntermediarias')
    ..aI(8, _omitFieldNames ? '' : 'quantidadeProtecoesParada')
    ..aOS(9, _omitFieldNames ? '' : 'tipoAncoragem')
    ..pPS(10, _omitFieldNames ? '' : 'conquistadores')
    ..aOS(11, _omitFieldNames ? '' : 'dataAbertura')
    ..aOS(12, _omitFieldNames ? '' : 'dataManutencao')
    ..aOS(13, _omitFieldNames ? '' : 'descricao')
    ..aOS(14, _omitFieldNames ? '' : 'urlVideoBeta')
    ..aOS(15, _omitFieldNames ? '' : 'chavePixManutencao')
    ..aOB(18, _omitFieldNames ? '' : 'destaque')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViaEsportiva clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViaEsportiva copyWith(void Function(ViaEsportiva) updates) =>
      super.copyWith((message) => updates(message as ViaEsportiva))
          as ViaEsportiva;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ViaEsportiva() / ViaEsportiva.new instead')
  static ViaEsportiva create() => ViaEsportiva._();
  static $pb.GeneratedMessage $_createMessage() => ViaEsportiva._();
  @$core.override
  ViaEsportiva createEmptyInstance() => ViaEsportiva._();
  @$core.pragma('dart2js:noInline')
  static ViaEsportiva getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ViaEsportiva>(
          ViaEsportiva.$_createMessage);
  static ViaEsportiva? _defaultInstance;

  /// Nome da via.
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Grau de dificuldade em livre da via (ex "BR_6sup").
  @$pb.TagNumber(2)
  GrauVia_GrauVia get dificuldade => $_getN(1);
  @$pb.TagNumber(2)
  set dificuldade(GrauVia_GrauVia value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDificuldade() => $_has(1);
  @$pb.TagNumber(2)
  void clearDificuldade() => $_clearField(2);

  /// Grau de escalada em artificial, se houver trechos de artificial (ex: "A1", "A2").
  @$pb.TagNumber(3)
  GrauArtificial_GrauArtificial get dificuldadeArtificial => $_getN(2);
  @$pb.TagNumber(3)
  set dificuldadeArtificial(GrauArtificial_GrauArtificial value) =>
      $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDificuldadeArtificial() => $_has(2);
  @$pb.TagNumber(3)
  void clearDificuldadeArtificial() => $_clearField(3);

  /// Grau de exposição da via. Normalmente não preenchido em vias esportivas, que
  /// costumam ser "E1".
  @$pb.TagNumber(4)
  GrauExposicao_GrauExposicao get exposicao => $_getN(3);
  @$pb.TagNumber(4)
  set exposicao(GrauExposicao_GrauExposicao value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasExposicao() => $_has(3);
  @$pb.TagNumber(4)
  void clearExposicao() => $_clearField(4);

  /// Tipo de parede predominante (negativo, vertical, positivo).
  @$pb.TagNumber(5)
  TipoParede_TipoParede get tipoParede => $_getN(4);
  @$pb.TagNumber(5)
  set tipoParede(TipoParede_TipoParede value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasTipoParede() => $_has(4);
  @$pb.TagNumber(5)
  void clearTipoParede() => $_clearField(5);

  /// Extensão da via, em metros.
  @$pb.TagNumber(6)
  $core.int get extensao => $_getIZ(5);
  @$pb.TagNumber(6)
  set extensao($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasExtensao() => $_has(5);
  @$pb.TagNumber(6)
  void clearExtensao() => $_clearField(6);

  /// Número de proteções fixas intermediárias (chapeletas) na via (define quantas costuras levar).
  @$pb.TagNumber(7)
  $core.int get quantidadeProtecoesIntermediarias => $_getIZ(6);
  @$pb.TagNumber(7)
  set quantidadeProtecoesIntermediarias($core.int value) =>
      $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasQuantidadeProtecoesIntermediarias() => $_has(6);
  @$pb.TagNumber(7)
  void clearQuantidadeProtecoesIntermediarias() => $_clearField(7);

  /// Número de proteções fixas na parada da via (define quantas costuras levar).
  @$pb.TagNumber(8)
  $core.int get quantidadeProtecoesParada => $_getIZ(7);
  @$pb.TagNumber(8)
  set quantidadeProtecoesParada($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasQuantidadeProtecoesParada() => $_has(7);
  @$pb.TagNumber(8)
  void clearQuantidadeProtecoesParada() => $_clearField(8);

  /// TODO: Tipo da parada (ex: "Corrente", "Pinus", "Parabolt Duplo").
  @$pb.TagNumber(9)
  $core.String get tipoAncoragem => $_getSZ(8);
  @$pb.TagNumber(9)
  set tipoAncoragem($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasTipoAncoragem() => $_has(8);
  @$pb.TagNumber(9)
  void clearTipoAncoragem() => $_clearField(9);

  /// Nomes dos conquistadores.
  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get conquistadores => $_getList(9);

  /// Data de abertura da via (ex: "1997" ou "1997-06" ou "1997-06-30").
  @$pb.TagNumber(11)
  $core.String get dataAbertura => $_getSZ(10);
  @$pb.TagNumber(11)
  set dataAbertura($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasDataAbertura() => $_has(10);
  @$pb.TagNumber(11)
  void clearDataAbertura() => $_clearField(11);

  /// Data da última manutenção da via (ex: "1997" ou "1997-06" ou "1997-06-30").
  @$pb.TagNumber(12)
  $core.String get dataManutencao => $_getSZ(11);
  @$pb.TagNumber(12)
  set dataManutencao($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDataManutencao() => $_has(11);
  @$pb.TagNumber(12)
  void clearDataManutencao() => $_clearField(12);

  /// Dicas de segurança, movimentação chave (beta) e equipamentos recomendados.
  @$pb.TagNumber(13)
  $core.String get descricao => $_getSZ(12);
  @$pb.TagNumber(13)
  set descricao($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasDescricao() => $_has(12);
  @$pb.TagNumber(13)
  void clearDescricao() => $_clearField(13);

  /// URL local do arquivo .mp4 para o vídeo demonstrativo do beta (se baixado via Wi-Fi).
  @$pb.TagNumber(14)
  $core.String get urlVideoBeta => $_getSZ(13);
  @$pb.TagNumber(14)
  set urlVideoBeta($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasUrlVideoBeta() => $_has(13);
  @$pb.TagNumber(14)
  void clearUrlVideoBeta() => $_clearField(14);

  /// Chave Pix do mantenedor ou conquistador específico desta via.
  @$pb.TagNumber(15)
  $core.String get chavePixManutencao => $_getSZ(14);
  @$pb.TagNumber(15)
  set chavePixManutencao($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasChavePixManutencao() => $_has(14);
  @$pb.TagNumber(15)
  void clearChavePixManutencao() => $_clearField(15);

  /// Se é um destaque para o setor.
  @$pb.TagNumber(18)
  $core.bool get destaque => $_getBF(15);
  @$pb.TagNumber(18)
  set destaque($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(18)
  $core.bool hasDestaque() => $_has(15);
  @$pb.TagNumber(18)
  void clearDestaque() => $_clearField(18);
}

/// Representa uma linha de escalada (via) individual de uma enfiada ou totalmente móvel ou mista com proteções fixas.
/// NEXT_ID: 23
class ViaMovel extends $pb.GeneratedMessage {
  factory ViaMovel({
    $core.String? nome,
    GrauVia_GrauVia? dificuldade,
    GrauExposicao_GrauExposicao? exposicao,
    TipoParede_TipoParede? tipoParede,
    $core.int? extensao,
    $core.int? quantidadeProtecoesIntermediarias,
    $core.int? quantidadeProtecoesParada,
    $core.String? protecoesMoveis,
    $core.String? tipoAncoragem,
    $core.Iterable<$core.String>? conquistadores,
    $core.String? dataAbertura,
    $core.String? dataManutencao,
    $core.String? descricao,
    $core.String? urlVideoBeta,
    $core.String? chavePixManutencao,
    GrauArtificial_GrauArtificial? dificuldadeArtificial,
    GrauVia_GrauVia? dificuldadeArtificialEmLivre,
    $core.bool? destaque,
  }) {
    final result = ViaMovel._();
    if (nome != null) result.nome = nome;
    if (dificuldade != null) result.dificuldade = dificuldade;
    if (exposicao != null) result.exposicao = exposicao;
    if (tipoParede != null) result.tipoParede = tipoParede;
    if (extensao != null) result.extensao = extensao;
    if (quantidadeProtecoesIntermediarias != null)
      result.quantidadeProtecoesIntermediarias =
          quantidadeProtecoesIntermediarias;
    if (quantidadeProtecoesParada != null)
      result.quantidadeProtecoesParada = quantidadeProtecoesParada;
    if (protecoesMoveis != null) result.protecoesMoveis = protecoesMoveis;
    if (tipoAncoragem != null) result.tipoAncoragem = tipoAncoragem;
    if (conquistadores != null) result.conquistadores.addAll(conquistadores);
    if (dataAbertura != null) result.dataAbertura = dataAbertura;
    if (dataManutencao != null) result.dataManutencao = dataManutencao;
    if (descricao != null) result.descricao = descricao;
    if (urlVideoBeta != null) result.urlVideoBeta = urlVideoBeta;
    if (chavePixManutencao != null)
      result.chavePixManutencao = chavePixManutencao;
    if (dificuldadeArtificial != null)
      result.dificuldadeArtificial = dificuldadeArtificial;
    if (dificuldadeArtificialEmLivre != null)
      result.dificuldadeArtificialEmLivre = dificuldadeArtificialEmLivre;
    if (destaque != null) result.destaque = destaque;
    return result;
  }

  ViaMovel._();

  factory ViaMovel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViaMovel()..mergeFromBuffer(data, registry);
  factory ViaMovel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViaMovel()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ViaMovel',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ViaMovel.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aE<GrauVia_GrauVia>(2, _omitFieldNames ? '' : 'dificuldade',
        enumValues: GrauVia_GrauVia.values)
    ..aE<GrauExposicao_GrauExposicao>(3, _omitFieldNames ? '' : 'exposicao',
        enumValues: GrauExposicao_GrauExposicao.values)
    ..aE<TipoParede_TipoParede>(4, _omitFieldNames ? '' : 'tipoParede',
        enumValues: TipoParede_TipoParede.values)
    ..aI(5, _omitFieldNames ? '' : 'extensao')
    ..aI(6, _omitFieldNames ? '' : 'quantidadeProtecoesIntermediarias')
    ..aI(7, _omitFieldNames ? '' : 'quantidadeProtecoesParada')
    ..aOS(8, _omitFieldNames ? '' : 'protecoesMoveis')
    ..aOS(9, _omitFieldNames ? '' : 'tipoAncoragem')
    ..pPS(10, _omitFieldNames ? '' : 'conquistadores')
    ..aOS(11, _omitFieldNames ? '' : 'dataAbertura')
    ..aOS(12, _omitFieldNames ? '' : 'dataManutencao')
    ..aOS(13, _omitFieldNames ? '' : 'descricao')
    ..aOS(14, _omitFieldNames ? '' : 'urlVideoBeta')
    ..aOS(15, _omitFieldNames ? '' : 'chavePixManutencao')
    ..aE<GrauArtificial_GrauArtificial>(
        17, _omitFieldNames ? '' : 'dificuldadeArtificial',
        enumValues: GrauArtificial_GrauArtificial.values)
    ..aE<GrauVia_GrauVia>(
        18, _omitFieldNames ? '' : 'dificuldadeArtificialEmLivre',
        enumValues: GrauVia_GrauVia.values)
    ..aOB(20, _omitFieldNames ? '' : 'destaque')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViaMovel clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViaMovel copyWith(void Function(ViaMovel) updates) =>
      super.copyWith((message) => updates(message as ViaMovel)) as ViaMovel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ViaMovel() / ViaMovel.new instead')
  static ViaMovel create() => ViaMovel._();
  static $pb.GeneratedMessage $_createMessage() => ViaMovel._();
  @$core.override
  ViaMovel createEmptyInstance() => ViaMovel._();
  @$core.pragma('dart2js:noInline')
  static ViaMovel getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ViaMovel>(ViaMovel.$_createMessage);
  static ViaMovel? _defaultInstance;

  /// Nome da via.
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Grau de dificuldade em livre da via (ex "BR_6sup").
  @$pb.TagNumber(2)
  GrauVia_GrauVia get dificuldade => $_getN(1);
  @$pb.TagNumber(2)
  set dificuldade(GrauVia_GrauVia value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDificuldade() => $_has(1);
  @$pb.TagNumber(2)
  void clearDificuldade() => $_clearField(2);

  /// Grau de exposição da via.
  @$pb.TagNumber(3)
  GrauExposicao_GrauExposicao get exposicao => $_getN(2);
  @$pb.TagNumber(3)
  set exposicao(GrauExposicao_GrauExposicao value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasExposicao() => $_has(2);
  @$pb.TagNumber(3)
  void clearExposicao() => $_clearField(3);

  /// Tipo de parede predominante (negativo, vertical, positivo).
  @$pb.TagNumber(4)
  TipoParede_TipoParede get tipoParede => $_getN(3);
  @$pb.TagNumber(4)
  set tipoParede(TipoParede_TipoParede value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTipoParede() => $_has(3);
  @$pb.TagNumber(4)
  void clearTipoParede() => $_clearField(4);

  /// Extensão da via, em metros.
  @$pb.TagNumber(5)
  $core.int get extensao => $_getIZ(4);
  @$pb.TagNumber(5)
  set extensao($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasExtensao() => $_has(4);
  @$pb.TagNumber(5)
  void clearExtensao() => $_clearField(5);

  /// Número de proteções fixas intermediárias (chapeletas) na via.
  @$pb.TagNumber(6)
  $core.int get quantidadeProtecoesIntermediarias => $_getIZ(5);
  @$pb.TagNumber(6)
  set quantidadeProtecoesIntermediarias($core.int value) =>
      $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQuantidadeProtecoesIntermediarias() => $_has(5);
  @$pb.TagNumber(6)
  void clearQuantidadeProtecoesIntermediarias() => $_clearField(6);

  /// Número de proteções fixas na parada da via.
  @$pb.TagNumber(7)
  $core.int get quantidadeProtecoesParada => $_getIZ(6);
  @$pb.TagNumber(7)
  set quantidadeProtecoesParada($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasQuantidadeProtecoesParada() => $_has(6);
  @$pb.TagNumber(7)
  void clearQuantidadeProtecoesParada() => $_clearField(7);

  /// Tipo de proteções móveis a serem usadas na via. Descrição textual.
  @$pb.TagNumber(8)
  $core.String get protecoesMoveis => $_getSZ(7);
  @$pb.TagNumber(8)
  set protecoesMoveis($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasProtecoesMoveis() => $_has(7);
  @$pb.TagNumber(8)
  void clearProtecoesMoveis() => $_clearField(8);

  /// TODO: Tipo da parada (ex: "Corrente", "Pinus", "Parabolt Duplo").
  @$pb.TagNumber(9)
  $core.String get tipoAncoragem => $_getSZ(8);
  @$pb.TagNumber(9)
  set tipoAncoragem($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasTipoAncoragem() => $_has(8);
  @$pb.TagNumber(9)
  void clearTipoAncoragem() => $_clearField(9);

  /// Nomes dos conquistadores.
  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get conquistadores => $_getList(9);

  /// Data de abertura da via (ex: "1997" ou "1997-06" ou "1997-06-30").
  @$pb.TagNumber(11)
  $core.String get dataAbertura => $_getSZ(10);
  @$pb.TagNumber(11)
  set dataAbertura($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasDataAbertura() => $_has(10);
  @$pb.TagNumber(11)
  void clearDataAbertura() => $_clearField(11);

  /// Data da última manutenção da via (ex: "1997" ou "1997-06" ou "1997-06-30").
  @$pb.TagNumber(12)
  $core.String get dataManutencao => $_getSZ(11);
  @$pb.TagNumber(12)
  set dataManutencao($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDataManutencao() => $_has(11);
  @$pb.TagNumber(12)
  void clearDataManutencao() => $_clearField(12);

  /// Dicas de segurança, movimentação chave (beta) e equipamentos recomendados.
  @$pb.TagNumber(13)
  $core.String get descricao => $_getSZ(12);
  @$pb.TagNumber(13)
  set descricao($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasDescricao() => $_has(12);
  @$pb.TagNumber(13)
  void clearDescricao() => $_clearField(13);

  /// URL local do arquivo .mp4 para o vídeo demonstrativo do beta (se baixado via Wi-Fi).
  @$pb.TagNumber(14)
  $core.String get urlVideoBeta => $_getSZ(13);
  @$pb.TagNumber(14)
  set urlVideoBeta($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasUrlVideoBeta() => $_has(13);
  @$pb.TagNumber(14)
  void clearUrlVideoBeta() => $_clearField(14);

  /// Chave Pix do mantenedor ou conquistador específico desta via.
  @$pb.TagNumber(15)
  $core.String get chavePixManutencao => $_getSZ(14);
  @$pb.TagNumber(15)
  set chavePixManutencao($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasChavePixManutencao() => $_has(14);
  @$pb.TagNumber(15)
  void clearChavePixManutencao() => $_clearField(15);

  /// Grau de escalada em artificial, se houver trechos de artificial (ex: "A1", "A2").
  @$pb.TagNumber(17)
  GrauArtificial_GrauArtificial get dificuldadeArtificial => $_getN(15);
  @$pb.TagNumber(17)
  set dificuldadeArtificial(GrauArtificial_GrauArtificial value) =>
      $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasDificuldadeArtificial() => $_has(15);
  @$pb.TagNumber(17)
  void clearDificuldadeArtificial() => $_clearField(17);

  /// Grau do lance em artificial se escalado em livre.
  @$pb.TagNumber(18)
  GrauVia_GrauVia get dificuldadeArtificialEmLivre => $_getN(16);
  @$pb.TagNumber(18)
  set dificuldadeArtificialEmLivre(GrauVia_GrauVia value) =>
      $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasDificuldadeArtificialEmLivre() => $_has(16);
  @$pb.TagNumber(18)
  void clearDificuldadeArtificialEmLivre() => $_clearField(18);

  /// Se é um destaque para o setor.
  @$pb.TagNumber(20)
  $core.bool get destaque => $_getBF(17);
  @$pb.TagNumber(20)
  set destaque($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(20)
  $core.bool hasDestaque() => $_has(17);
  @$pb.TagNumber(20)
  void clearDestaque() => $_clearField(20);
}

/// Representa uma linha de boulder individual.
/// NEXT_ID: 14
class Boulder extends $pb.GeneratedMessage {
  factory Boulder({
    $core.String? nome,
    GrauBoulder_GrauBoulder? dificuldade,
    TipoParede_TipoParede? tipoParede,
    $core.Iterable<$core.String>? conquistadores,
    $core.String? dataAbertura,
    $core.String? descricao,
    $core.String? urlVideoBeta,
    $core.String? chavePixManutencao,
    $core.bool? destaque,
  }) {
    final result = Boulder._();
    if (nome != null) result.nome = nome;
    if (dificuldade != null) result.dificuldade = dificuldade;
    if (tipoParede != null) result.tipoParede = tipoParede;
    if (conquistadores != null) result.conquistadores.addAll(conquistadores);
    if (dataAbertura != null) result.dataAbertura = dataAbertura;
    if (descricao != null) result.descricao = descricao;
    if (urlVideoBeta != null) result.urlVideoBeta = urlVideoBeta;
    if (chavePixManutencao != null)
      result.chavePixManutencao = chavePixManutencao;
    if (destaque != null) result.destaque = destaque;
    return result;
  }

  Boulder._();

  factory Boulder.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Boulder()..mergeFromBuffer(data, registry);
  factory Boulder.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Boulder()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Boulder',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Boulder.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aE<GrauBoulder_GrauBoulder>(2, _omitFieldNames ? '' : 'dificuldade',
        enumValues: GrauBoulder_GrauBoulder.values)
    ..aE<TipoParede_TipoParede>(3, _omitFieldNames ? '' : 'tipoParede',
        enumValues: TipoParede_TipoParede.values)
    ..pPS(4, _omitFieldNames ? '' : 'conquistadores')
    ..aOS(5, _omitFieldNames ? '' : 'dataAbertura')
    ..aOS(6, _omitFieldNames ? '' : 'descricao')
    ..aOS(7, _omitFieldNames ? '' : 'urlVideoBeta')
    ..aOS(8, _omitFieldNames ? '' : 'chavePixManutencao')
    ..aOB(11, _omitFieldNames ? '' : 'destaque')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Boulder clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Boulder copyWith(void Function(Boulder) updates) =>
      super.copyWith((message) => updates(message as Boulder)) as Boulder;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Boulder() / Boulder.new instead')
  static Boulder create() => Boulder._();
  static $pb.GeneratedMessage $_createMessage() => Boulder._();
  @$core.override
  Boulder createEmptyInstance() => Boulder._();
  @$core.pragma('dart2js:noInline')
  static Boulder getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Boulder>(Boulder.$_createMessage);
  static Boulder? _defaultInstance;

  /// Nome do boulder.
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Grau de dificuldade (ex: "V3", "V8").
  @$pb.TagNumber(2)
  GrauBoulder_GrauBoulder get dificuldade => $_getN(1);
  @$pb.TagNumber(2)
  set dificuldade(GrauBoulder_GrauBoulder value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDificuldade() => $_has(1);
  @$pb.TagNumber(2)
  void clearDificuldade() => $_clearField(2);

  /// Tipo de parede predominante (negativo, vertical, positivo).
  @$pb.TagNumber(3)
  TipoParede_TipoParede get tipoParede => $_getN(2);
  @$pb.TagNumber(3)
  set tipoParede(TipoParede_TipoParede value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTipoParede() => $_has(2);
  @$pb.TagNumber(3)
  void clearTipoParede() => $_clearField(3);

  /// Nomes dos conquistadores ou primeira ascensão.
  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get conquistadores => $_getList(3);

  /// Data de abertura do boulder (ex: "1997" ou "1997-06" ou "1997-06-30").
  @$pb.TagNumber(5)
  $core.String get dataAbertura => $_getSZ(4);
  @$pb.TagNumber(5)
  set dataAbertura($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDataAbertura() => $_has(4);
  @$pb.TagNumber(5)
  void clearDataAbertura() => $_clearField(5);

  /// Dicas de segurança, movimentação chave (beta) e número/posicionamento de crashpads recomendados.
  @$pb.TagNumber(6)
  $core.String get descricao => $_getSZ(5);
  @$pb.TagNumber(6)
  set descricao($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDescricao() => $_has(5);
  @$pb.TagNumber(6)
  void clearDescricao() => $_clearField(6);

  /// URL local do arquivo .mp4 para o vídeo demonstrativo do beta (se baixado via Wi-Fi).
  @$pb.TagNumber(7)
  $core.String get urlVideoBeta => $_getSZ(6);
  @$pb.TagNumber(7)
  set urlVideoBeta($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUrlVideoBeta() => $_has(6);
  @$pb.TagNumber(7)
  void clearUrlVideoBeta() => $_clearField(7);

  /// Chave Pix do mantenedor ou conquistador específico deste boulder.
  @$pb.TagNumber(8)
  $core.String get chavePixManutencao => $_getSZ(7);
  @$pb.TagNumber(8)
  set chavePixManutencao($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasChavePixManutencao() => $_has(7);
  @$pb.TagNumber(8)
  void clearChavePixManutencao() => $_clearField(8);

  /// Se é um destaque para o setor.
  @$pb.TagNumber(11)
  $core.bool get destaque => $_getBF(8);
  @$pb.TagNumber(11)
  set destaque($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(11)
  $core.bool hasDestaque() => $_has(8);
  @$pb.TagNumber(11)
  void clearDestaque() => $_clearField(11);
}

/// Representa uma via de escalada de múltiplas enfiadas.
/// NEXT_ID: 28
class ViaMultiplasEnfiadas extends $pb.GeneratedMessage {
  factory ViaMultiplasEnfiadas({
    $core.String? nome,
    GrauVia_GrauVia? dificuldadeMedia,
    GrauVia_GrauVia? dificuldadeMaxima,
    GrauArtificial_GrauArtificial? dificuldadeArtificial,
    GrauVia_GrauVia? dificuldadeArtificialEmLivre,
    GrauExposicao_GrauExposicao? exposicao,
    GrauDuracao_GrauDuracao? duracao,
    $core.int? numeroEnfiadas,
    $core.int? comprimentoTotal,
    $core.int? comprimentoMaiorEnfiada,
    ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas? tipoViaMultiplasEnfiadas,
    $core.String? equipamentoRecomendado,
    $core.Iterable<Escalada>? enfiadas,
    $core.String? descricao,
    $core.Iterable<$core.String>? conquistadores,
    $core.String? dataAbertura,
    $core.String? dataManutencao,
    $core.String? urlVideoBeta,
    $core.String? chavePixManutencao,
    $core.int? quantidadeCosturasIntermediarias,
    $core.int? quantidadeEquipamentosParada,
    $core.bool? destaque,
  }) {
    final result = ViaMultiplasEnfiadas._();
    if (nome != null) result.nome = nome;
    if (dificuldadeMedia != null) result.dificuldadeMedia = dificuldadeMedia;
    if (dificuldadeMaxima != null) result.dificuldadeMaxima = dificuldadeMaxima;
    if (dificuldadeArtificial != null)
      result.dificuldadeArtificial = dificuldadeArtificial;
    if (dificuldadeArtificialEmLivre != null)
      result.dificuldadeArtificialEmLivre = dificuldadeArtificialEmLivre;
    if (exposicao != null) result.exposicao = exposicao;
    if (duracao != null) result.duracao = duracao;
    if (numeroEnfiadas != null) result.numeroEnfiadas = numeroEnfiadas;
    if (comprimentoTotal != null) result.comprimentoTotal = comprimentoTotal;
    if (comprimentoMaiorEnfiada != null)
      result.comprimentoMaiorEnfiada = comprimentoMaiorEnfiada;
    if (tipoViaMultiplasEnfiadas != null)
      result.tipoViaMultiplasEnfiadas = tipoViaMultiplasEnfiadas;
    if (equipamentoRecomendado != null)
      result.equipamentoRecomendado = equipamentoRecomendado;
    if (enfiadas != null) result.enfiadas.addAll(enfiadas);
    if (descricao != null) result.descricao = descricao;
    if (conquistadores != null) result.conquistadores.addAll(conquistadores);
    if (dataAbertura != null) result.dataAbertura = dataAbertura;
    if (dataManutencao != null) result.dataManutencao = dataManutencao;
    if (urlVideoBeta != null) result.urlVideoBeta = urlVideoBeta;
    if (chavePixManutencao != null)
      result.chavePixManutencao = chavePixManutencao;
    if (quantidadeCosturasIntermediarias != null)
      result.quantidadeCosturasIntermediarias =
          quantidadeCosturasIntermediarias;
    if (quantidadeEquipamentosParada != null)
      result.quantidadeEquipamentosParada = quantidadeEquipamentosParada;
    if (destaque != null) result.destaque = destaque;
    return result;
  }

  ViaMultiplasEnfiadas._();

  factory ViaMultiplasEnfiadas.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViaMultiplasEnfiadas()..mergeFromBuffer(data, registry);
  factory ViaMultiplasEnfiadas.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ViaMultiplasEnfiadas()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ViaMultiplasEnfiadas',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: ViaMultiplasEnfiadas.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aE<GrauVia_GrauVia>(2, _omitFieldNames ? '' : 'dificuldadeMedia',
        enumValues: GrauVia_GrauVia.values)
    ..aE<GrauVia_GrauVia>(3, _omitFieldNames ? '' : 'dificuldadeMaxima',
        enumValues: GrauVia_GrauVia.values)
    ..aE<GrauArtificial_GrauArtificial>(
        4, _omitFieldNames ? '' : 'dificuldadeArtificial',
        enumValues: GrauArtificial_GrauArtificial.values)
    ..aE<GrauVia_GrauVia>(
        5, _omitFieldNames ? '' : 'dificuldadeArtificialEmLivre',
        enumValues: GrauVia_GrauVia.values)
    ..aE<GrauExposicao_GrauExposicao>(6, _omitFieldNames ? '' : 'exposicao',
        enumValues: GrauExposicao_GrauExposicao.values)
    ..aE<GrauDuracao_GrauDuracao>(7, _omitFieldNames ? '' : 'duracao',
        enumValues: GrauDuracao_GrauDuracao.values)
    ..aI(8, _omitFieldNames ? '' : 'numeroEnfiadas')
    ..aI(9, _omitFieldNames ? '' : 'comprimentoTotal')
    ..aI(10, _omitFieldNames ? '' : 'comprimentoMaiorEnfiada')
    ..aE<ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas>(
        11, _omitFieldNames ? '' : 'tipoViaMultiplasEnfiadas',
        enumValues: ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas.values)
    ..aOS(12, _omitFieldNames ? '' : 'equipamentoRecomendado')
    ..pPM<Escalada>(13, _omitFieldNames ? '' : 'enfiadas',
        subBuilder: Escalada.$_createMessage)
    ..aOS(14, _omitFieldNames ? '' : 'descricao')
    ..pPS(15, _omitFieldNames ? '' : 'conquistadores')
    ..aOS(16, _omitFieldNames ? '' : 'dataAbertura')
    ..aOS(17, _omitFieldNames ? '' : 'dataManutencao')
    ..aOS(18, _omitFieldNames ? '' : 'urlVideoBeta')
    ..aOS(19, _omitFieldNames ? '' : 'chavePixManutencao')
    ..aI(22, _omitFieldNames ? '' : 'quantidadeCosturasIntermediarias')
    ..aI(23, _omitFieldNames ? '' : 'quantidadeEquipamentosParada')
    ..aOB(25, _omitFieldNames ? '' : 'destaque')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViaMultiplasEnfiadas clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ViaMultiplasEnfiadas copyWith(void Function(ViaMultiplasEnfiadas) updates) =>
      super.copyWith((message) => updates(message as ViaMultiplasEnfiadas))
          as ViaMultiplasEnfiadas;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ViaMultiplasEnfiadas() / ViaMultiplasEnfiadas.new instead')
  static ViaMultiplasEnfiadas create() => ViaMultiplasEnfiadas._();
  static $pb.GeneratedMessage $_createMessage() => ViaMultiplasEnfiadas._();
  @$core.override
  ViaMultiplasEnfiadas createEmptyInstance() => ViaMultiplasEnfiadas._();
  @$core.pragma('dart2js:noInline')
  static ViaMultiplasEnfiadas getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ViaMultiplasEnfiadas>(
          ViaMultiplasEnfiadas.$_createMessage);
  static ViaMultiplasEnfiadas? _defaultInstance;

  /// Nome da via.
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Grau de dificuldade médio da via (ex: "5sup", "7a").
  @$pb.TagNumber(2)
  GrauVia_GrauVia get dificuldadeMedia => $_getN(1);
  @$pb.TagNumber(2)
  set dificuldadeMedia(GrauVia_GrauVia value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDificuldadeMedia() => $_has(1);
  @$pb.TagNumber(2)
  void clearDificuldadeMedia() => $_clearField(2);

  /// Grau de dificuldade do lance mais difícil da via (ex: "5sup", "7a").
  @$pb.TagNumber(3)
  GrauVia_GrauVia get dificuldadeMaxima => $_getN(2);
  @$pb.TagNumber(3)
  set dificuldadeMaxima(GrauVia_GrauVia value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDificuldadeMaxima() => $_has(2);
  @$pb.TagNumber(3)
  void clearDificuldadeMaxima() => $_clearField(3);

  /// Grau de escalada em artificial, se houver trechos de artificial (ex: "A1", "A2").
  @$pb.TagNumber(4)
  GrauArtificial_GrauArtificial get dificuldadeArtificial => $_getN(3);
  @$pb.TagNumber(4)
  set dificuldadeArtificial(GrauArtificial_GrauArtificial value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasDificuldadeArtificial() => $_has(3);
  @$pb.TagNumber(4)
  void clearDificuldadeArtificial() => $_clearField(4);

  /// Grau do lance em artificial se escalado em livre.
  @$pb.TagNumber(5)
  GrauVia_GrauVia get dificuldadeArtificialEmLivre => $_getN(4);
  @$pb.TagNumber(5)
  set dificuldadeArtificialEmLivre(GrauVia_GrauVia value) =>
      $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasDificuldadeArtificialEmLivre() => $_has(4);
  @$pb.TagNumber(5)
  void clearDificuldadeArtificialEmLivre() => $_clearField(5);

  /// Grau de exposição da via trad (ex: "E2", "E3"). Determina a qualidade/risco das proteções.
  @$pb.TagNumber(6)
  GrauExposicao_GrauExposicao get exposicao => $_getN(5);
  @$pb.TagNumber(6)
  set exposicao(GrauExposicao_GrauExposicao value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasExposicao() => $_has(5);
  @$pb.TagNumber(6)
  void clearExposicao() => $_clearField(6);

  /// Duração estimada para escalar a via.
  @$pb.TagNumber(7)
  GrauDuracao_GrauDuracao get duracao => $_getN(6);
  @$pb.TagNumber(7)
  set duracao(GrauDuracao_GrauDuracao value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasDuracao() => $_has(6);
  @$pb.TagNumber(7)
  void clearDuracao() => $_clearField(7);

  /// Número de enfiadas.
  @$pb.TagNumber(8)
  $core.int get numeroEnfiadas => $_getIZ(7);
  @$pb.TagNumber(8)
  set numeroEnfiadas($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasNumeroEnfiadas() => $_has(7);
  @$pb.TagNumber(8)
  void clearNumeroEnfiadas() => $_clearField(8);

  /// Comprimento total da via.
  @$pb.TagNumber(9)
  $core.int get comprimentoTotal => $_getIZ(8);
  @$pb.TagNumber(9)
  set comprimentoTotal($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasComprimentoTotal() => $_has(8);
  @$pb.TagNumber(9)
  void clearComprimentoTotal() => $_clearField(9);

  /// Comprimento da maior enfiada da via.
  @$pb.TagNumber(10)
  $core.int get comprimentoMaiorEnfiada => $_getIZ(9);
  @$pb.TagNumber(10)
  set comprimentoMaiorEnfiada($core.int value) => $_setSignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasComprimentoMaiorEnfiada() => $_has(9);
  @$pb.TagNumber(10)
  void clearComprimentoMaiorEnfiada() => $_clearField(10);

  @$pb.TagNumber(11)
  ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas get tipoViaMultiplasEnfiadas =>
      $_getN(10);
  @$pb.TagNumber(11)
  set tipoViaMultiplasEnfiadas(
          ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas value) =>
      $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasTipoViaMultiplasEnfiadas() => $_has(10);
  @$pb.TagNumber(11)
  void clearTipoViaMultiplasEnfiadas() => $_clearField(11);

  /// Descrição do rack/equipamentos móveis recomendados (ex: "Camalots duplos #0.3-3, 1 jogo stoppers").
  @$pb.TagNumber(12)
  $core.String get equipamentoRecomendado => $_getSZ(11);
  @$pb.TagNumber(12)
  set equipamentoRecomendado($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasEquipamentoRecomendado() => $_has(11);
  @$pb.TagNumber(12)
  void clearEquipamentoRecomendado() => $_clearField(12);

  /// Detalhamento de cada enfiada da via, se houver.
  @$pb.TagNumber(13)
  $pb.PbList<Escalada> get enfiadas => $_getList(12);

  /// Relato por escrito do croqui (enfiada por enfiada, orientações, etc).
  @$pb.TagNumber(14)
  $core.String get descricao => $_getSZ(13);
  @$pb.TagNumber(14)
  set descricao($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasDescricao() => $_has(13);
  @$pb.TagNumber(14)
  void clearDescricao() => $_clearField(14);

  /// Nome dos conquistadores.
  @$pb.TagNumber(15)
  $pb.PbList<$core.String> get conquistadores => $_getList(14);

  /// Data de abertura da via (ex: "1997" ou "1997-06" ou "1997-06-30").
  @$pb.TagNumber(16)
  $core.String get dataAbertura => $_getSZ(15);
  @$pb.TagNumber(16)
  set dataAbertura($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasDataAbertura() => $_has(15);
  @$pb.TagNumber(16)
  void clearDataAbertura() => $_clearField(16);

  /// Data da última manutenção da via.
  @$pb.TagNumber(17)
  $core.String get dataManutencao => $_getSZ(16);
  @$pb.TagNumber(17)
  set dataManutencao($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasDataManutencao() => $_has(16);
  @$pb.TagNumber(17)
  void clearDataManutencao() => $_clearField(17);

  /// URL local do arquivo .mp4 para o vídeo demonstrativo do beta (se baixado via Wi-Fi).
  @$pb.TagNumber(18)
  $core.String get urlVideoBeta => $_getSZ(17);
  @$pb.TagNumber(18)
  set urlVideoBeta($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasUrlVideoBeta() => $_has(17);
  @$pb.TagNumber(18)
  void clearUrlVideoBeta() => $_clearField(18);

  /// Chave Pix do mantenedor ou conquistador específico desta via.
  @$pb.TagNumber(19)
  $core.String get chavePixManutencao => $_getSZ(18);
  @$pb.TagNumber(19)
  set chavePixManutencao($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasChavePixManutencao() => $_has(18);
  @$pb.TagNumber(19)
  void clearChavePixManutencao() => $_clearField(19);

  /// Número de costuras a levar para proteções intermediárias por enfiada.
  @$pb.TagNumber(22)
  $core.int get quantidadeCosturasIntermediarias => $_getIZ(19);
  @$pb.TagNumber(22)
  set quantidadeCosturasIntermediarias($core.int value) =>
      $_setSignedInt32(19, value);
  @$pb.TagNumber(22)
  $core.bool hasQuantidadeCosturasIntermediarias() => $_has(19);
  @$pb.TagNumber(22)
  void clearQuantidadeCosturasIntermediarias() => $_clearField(22);

  /// Número de equipamentos a levar para proteções nas paradas da via.
  @$pb.TagNumber(23)
  $core.int get quantidadeEquipamentosParada => $_getIZ(20);
  @$pb.TagNumber(23)
  set quantidadeEquipamentosParada($core.int value) =>
      $_setSignedInt32(20, value);
  @$pb.TagNumber(23)
  $core.bool hasQuantidadeEquipamentosParada() => $_has(20);
  @$pb.TagNumber(23)
  void clearQuantidadeEquipamentosParada() => $_clearField(23);

  /// Se é um destaque para o setor.
  @$pb.TagNumber(25)
  $core.bool get destaque => $_getBF(21);
  @$pb.TagNumber(25)
  set destaque($core.bool value) => $_setBool(21, value);
  @$pb.TagNumber(25)
  $core.bool hasDestaque() => $_has(21);
  @$pb.TagNumber(25)
  void clearDestaque() => $_clearField(25);
}

/// Um highline montado na rocha.
/// NEXT_ID: 18
class Highline extends $pb.GeneratedMessage {
  factory Highline({
    $core.String? nome,
    $core.int? distancia,
    $core.int? altura,
    $core.int? exposicao,
    $core.Iterable<$core.String>? conquistadores,
    $core.String? dataAbertura,
    $core.String? dataManutencao,
    $core.String? descricaoAcesso,
    $core.String? descricaoAncoragem,
    $core.String? descricao,
    $core.String? urlVideoBeta,
    $core.String? chavePixManutencao,
    $core.bool? destaque,
  }) {
    final result = Highline._();
    if (nome != null) result.nome = nome;
    if (distancia != null) result.distancia = distancia;
    if (altura != null) result.altura = altura;
    if (exposicao != null) result.exposicao = exposicao;
    if (conquistadores != null) result.conquistadores.addAll(conquistadores);
    if (dataAbertura != null) result.dataAbertura = dataAbertura;
    if (dataManutencao != null) result.dataManutencao = dataManutencao;
    if (descricaoAcesso != null) result.descricaoAcesso = descricaoAcesso;
    if (descricaoAncoragem != null)
      result.descricaoAncoragem = descricaoAncoragem;
    if (descricao != null) result.descricao = descricao;
    if (urlVideoBeta != null) result.urlVideoBeta = urlVideoBeta;
    if (chavePixManutencao != null)
      result.chavePixManutencao = chavePixManutencao;
    if (destaque != null) result.destaque = destaque;
    return result;
  }

  Highline._();

  factory Highline.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Highline()..mergeFromBuffer(data, registry);
  factory Highline.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Highline()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Highline',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Highline.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aI(2, _omitFieldNames ? '' : 'distancia')
    ..aI(3, _omitFieldNames ? '' : 'altura')
    ..aI(4, _omitFieldNames ? '' : 'exposicao')
    ..pPS(5, _omitFieldNames ? '' : 'conquistadores')
    ..aOS(6, _omitFieldNames ? '' : 'dataAbertura')
    ..aOS(7, _omitFieldNames ? '' : 'dataManutencao')
    ..aOS(8, _omitFieldNames ? '' : 'descricaoAcesso')
    ..aOS(9, _omitFieldNames ? '' : 'descricaoAncoragem')
    ..aOS(10, _omitFieldNames ? '' : 'descricao')
    ..aOS(11, _omitFieldNames ? '' : 'urlVideoBeta')
    ..aOS(12, _omitFieldNames ? '' : 'chavePixManutencao')
    ..aOB(15, _omitFieldNames ? '' : 'destaque')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Highline clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Highline copyWith(void Function(Highline) updates) =>
      super.copyWith((message) => updates(message as Highline)) as Highline;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Highline() / Highline.new instead')
  static Highline create() => Highline._();
  static $pb.GeneratedMessage $_createMessage() => Highline._();
  @$core.override
  Highline createEmptyInstance() => Highline._();
  @$core.pragma('dart2js:noInline')
  static Highline getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Highline>(Highline.$_createMessage);
  static Highline? _defaultInstance;

  /// Nome do highline.
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Distância do highline.
  @$pb.TagNumber(2)
  $core.int get distancia => $_getIZ(1);
  @$pb.TagNumber(2)
  set distancia($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDistancia() => $_has(1);
  @$pb.TagNumber(2)
  void clearDistancia() => $_clearField(2);

  /// Altura do highline.
  @$pb.TagNumber(3)
  $core.int get altura => $_getIZ(2);
  @$pb.TagNumber(3)
  set altura($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAltura() => $_has(2);
  @$pb.TagNumber(3)
  void clearAltura() => $_clearField(3);

  /// Exposição do highline.
  @$pb.TagNumber(4)
  $core.int get exposicao => $_getIZ(3);
  @$pb.TagNumber(4)
  set exposicao($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExposicao() => $_has(3);
  @$pb.TagNumber(4)
  void clearExposicao() => $_clearField(4);

  /// Nome dos conquistadores.
  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get conquistadores => $_getList(4);

  /// Data de abertura do highline (ex: "1997" ou "1997-06" ou "1997-06-30").
  @$pb.TagNumber(6)
  $core.String get dataAbertura => $_getSZ(5);
  @$pb.TagNumber(6)
  set dataAbertura($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDataAbertura() => $_has(5);
  @$pb.TagNumber(6)
  void clearDataAbertura() => $_clearField(6);

  /// Data da última manutenção do highline.
  @$pb.TagNumber(7)
  $core.String get dataManutencao => $_getSZ(6);
  @$pb.TagNumber(7)
  set dataManutencao($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDataManutencao() => $_has(6);
  @$pb.TagNumber(7)
  void clearDataManutencao() => $_clearField(7);

  /// Descrição do acesso do highline.
  @$pb.TagNumber(8)
  $core.String get descricaoAcesso => $_getSZ(7);
  @$pb.TagNumber(8)
  set descricaoAcesso($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDescricaoAcesso() => $_has(7);
  @$pb.TagNumber(8)
  void clearDescricaoAcesso() => $_clearField(8);

  /// Descrição da ancoragem do highline.
  @$pb.TagNumber(9)
  $core.String get descricaoAncoragem => $_getSZ(8);
  @$pb.TagNumber(9)
  set descricaoAncoragem($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDescricaoAncoragem() => $_has(8);
  @$pb.TagNumber(9)
  void clearDescricaoAncoragem() => $_clearField(9);

  /// Outras descrições do highline.
  @$pb.TagNumber(10)
  $core.String get descricao => $_getSZ(9);
  @$pb.TagNumber(10)
  set descricao($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDescricao() => $_has(9);
  @$pb.TagNumber(10)
  void clearDescricao() => $_clearField(10);

  /// URL local do arquivo .mp4 para o vídeo demonstrativo do beta (se baixado via Wi-Fi).
  @$pb.TagNumber(11)
  $core.String get urlVideoBeta => $_getSZ(10);
  @$pb.TagNumber(11)
  set urlVideoBeta($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasUrlVideoBeta() => $_has(10);
  @$pb.TagNumber(11)
  void clearUrlVideoBeta() => $_clearField(11);

  /// Chave Pix do mantenedor ou conquistador específico deste highline.
  @$pb.TagNumber(12)
  $core.String get chavePixManutencao => $_getSZ(11);
  @$pb.TagNumber(12)
  set chavePixManutencao($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasChavePixManutencao() => $_has(11);
  @$pb.TagNumber(12)
  void clearChavePixManutencao() => $_clearField(12);

  /// Se é um destaque para o setor.
  @$pb.TagNumber(15)
  $core.bool get destaque => $_getBF(12);
  @$pb.TagNumber(15)
  set destaque($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(15)
  $core.bool hasDestaque() => $_has(12);
  @$pb.TagNumber(15)
  void clearDestaque() => $_clearField(15);
}

/// Dados de um patrocinador que apoia financeiramente a manutenção ou os croquis.
class Patrocinador extends $pb.GeneratedMessage {
  factory Patrocinador({
    $core.String? nome,
    $core.String? mensagem,
    $core.String? urlLogo,
    $core.String? urlLink,
    $core.String? uid,
  }) {
    final result = Patrocinador._();
    if (nome != null) result.nome = nome;
    if (mensagem != null) result.mensagem = mensagem;
    if (urlLogo != null) result.urlLogo = urlLogo;
    if (urlLink != null) result.urlLink = urlLink;
    if (uid != null) result.uid = uid;
    return result;
  }

  Patrocinador._();

  factory Patrocinador.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Patrocinador()..mergeFromBuffer(data, registry);
  factory Patrocinador.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Patrocinador()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Patrocinador',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Patrocinador.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'nome')
    ..aOS(2, _omitFieldNames ? '' : 'mensagem')
    ..aOS(3, _omitFieldNames ? '' : 'urlLogo')
    ..aOS(4, _omitFieldNames ? '' : 'urlLink')
    ..aOS(5, _omitFieldNames ? '' : 'uid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Patrocinador clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Patrocinador copyWith(void Function(Patrocinador) updates) =>
      super.copyWith((message) => updates(message as Patrocinador))
          as Patrocinador;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Patrocinador() / Patrocinador.new instead')
  static Patrocinador create() => Patrocinador._();
  static $pb.GeneratedMessage $_createMessage() => Patrocinador._();
  @$core.override
  Patrocinador createEmptyInstance() => Patrocinador._();
  @$core.pragma('dart2js:noInline')
  static Patrocinador getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Patrocinador>(
          Patrocinador.$_createMessage);
  static Patrocinador? _defaultInstance;

  /// Nome da empresa ou entidade apoiadora.
  @$pb.TagNumber(1)
  $core.String get nome => $_getSZ(0);
  @$pb.TagNumber(1)
  set nome($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNome() => $_has(0);
  @$pb.TagNumber(1)
  void clearNome() => $_clearField(1);

  /// Slogan curto ou mensagem de agradecimento.
  @$pb.TagNumber(2)
  $core.String get mensagem => $_getSZ(1);
  @$pb.TagNumber(2)
  set mensagem($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMensagem() => $_has(1);
  @$pb.TagNumber(2)
  void clearMensagem() => $_clearField(2);

  /// URL do arquivo de imagem da marca do patrocinador.
  @$pb.TagNumber(3)
  $core.String get urlLogo => $_getSZ(2);
  @$pb.TagNumber(3)
  set urlLogo($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrlLogo() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrlLogo() => $_clearField(3);

  /// Link para o site oficial ou Instagram do patrocinador.
  @$pb.TagNumber(4)
  $core.String get urlLink => $_getSZ(3);
  @$pb.TagNumber(4)
  set urlLink($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUrlLink() => $_has(3);
  @$pb.TagNumber(4)
  void clearUrlLink() => $_clearField(4);

  /// Identificador único descentralizado permanente (NanoID 14c) para endereçamento de traduções.
  @$pb.TagNumber(5)
  $core.String get uid => $_getSZ(4);
  @$pb.TagNumber(5)
  set uid($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUid() => $_has(4);
  @$pb.TagNumber(5)
  void clearUid() => $_clearField(5);
}

/// Estrutura de geolocalização.
///
/// Utiliza-se o padrão E7 para armazenamento de coordenadas. Esse padrão representa basicamente
/// pegar a coordenada (por exemplo a retornada pelo Google Maps) e multiplicar o valor por 10^7.
/// Para obter a coordenada novamente, basta dividir o valor por 10^7.
///
/// Isso utiliza basicamente metade do espaço de armazenamento comparado com tipo double, e ainda
/// permite precisão de 1,1cm no pior caso para as coordenadas.
/// Utiliza-se sintaxe alternativa para economizar espaço
///
/// scripts/deploy_generated.py automaticamente converte as coordenadas de arquivos .yaml e .md que
/// forem colados como doubles para esse formato E7.
class Coordenada extends $pb.GeneratedMessage {
  factory Coordenada({
    $core.int? latitude,
    $core.int? longitude,
  }) {
    final result = Coordenada._();
    if (latitude != null) result.latitude = latitude;
    if (longitude != null) result.longitude = longitude;
    return result;
  }

  Coordenada._();

  factory Coordenada.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Coordenada()..mergeFromBuffer(data, registry);
  factory Coordenada.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Coordenada()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Coordenada',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: Coordenada.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'latitude', fieldType: $pb.PbFieldType.OS3)
    ..aI(2, _omitFieldNames ? '' : 'longitude', fieldType: $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Coordenada clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Coordenada copyWith(void Function(Coordenada) updates) =>
      super.copyWith((message) => updates(message as Coordenada)) as Coordenada;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Coordenada() / Coordenada.new instead')
  static Coordenada create() => Coordenada._();
  static $pb.GeneratedMessage $_createMessage() => Coordenada._();
  @$core.override
  Coordenada createEmptyInstance() => Coordenada._();
  @$core.pragma('dart2js:noInline')
  static Coordenada getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Coordenada>(Coordenada.$_createMessage);
  static Coordenada? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get latitude => $_getIZ(0);
  @$pb.TagNumber(1)
  set latitude($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLatitude() => $_has(0);
  @$pb.TagNumber(1)
  void clearLatitude() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get longitude => $_getIZ(1);
  @$pb.TagNumber(2)
  set longitude($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLongitude() => $_has(1);
  @$pb.TagNumber(2)
  void clearLongitude() => $_clearField(2);
}

/// Tipo de uma parede.
class TipoParede extends $pb.GeneratedMessage {
  factory TipoParede() => TipoParede._();

  TipoParede._();

  factory TipoParede.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoParede()..mergeFromBuffer(data, registry);
  factory TipoParede.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TipoParede()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TipoParede',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: TipoParede.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoParede clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TipoParede copyWith(void Function(TipoParede) updates) =>
      super.copyWith((message) => updates(message as TipoParede)) as TipoParede;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TipoParede() / TipoParede.new instead')
  static TipoParede create() => TipoParede._();
  static $pb.GeneratedMessage $_createMessage() => TipoParede._();
  @$core.override
  TipoParede createEmptyInstance() => TipoParede._();
  @$core.pragma('dart2js:noInline')
  static TipoParede getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TipoParede>(TipoParede.$_createMessage);
  static TipoParede? _defaultInstance;
}

/// Representa grau de dificuldade de vias de escalada em livre, em vários estilos de graduações
/// diferentes.
/// Referência: https://www.thecrag.com/en/article/grades
class GrauVia extends $pb.GeneratedMessage {
  factory GrauVia() => GrauVia._();

  GrauVia._();

  factory GrauVia.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauVia()..mergeFromBuffer(data, registry);
  factory GrauVia.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauVia()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GrauVia',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: GrauVia.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauVia clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauVia copyWith(void Function(GrauVia) updates) =>
      super.copyWith((message) => updates(message as GrauVia)) as GrauVia;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GrauVia() / GrauVia.new instead')
  static GrauVia create() => GrauVia._();
  static $pb.GeneratedMessage $_createMessage() => GrauVia._();
  @$core.override
  GrauVia createEmptyInstance() => GrauVia._();
  @$core.pragma('dart2js:noInline')
  static GrauVia getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GrauVia>(GrauVia.$_createMessage);
  static GrauVia? _defaultInstance;
}

/// Representa grau de dificuldade de boulders, em vários estilos de graduações
/// diferentes.
/// Referência: https://www.thecrag.com/en/article/grades
class GrauBoulder extends $pb.GeneratedMessage {
  factory GrauBoulder() => GrauBoulder._();

  GrauBoulder._();

  factory GrauBoulder.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauBoulder()..mergeFromBuffer(data, registry);
  factory GrauBoulder.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauBoulder()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GrauBoulder',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: GrauBoulder.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauBoulder clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauBoulder copyWith(void Function(GrauBoulder) updates) =>
      super.copyWith((message) => updates(message as GrauBoulder))
          as GrauBoulder;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GrauBoulder() / GrauBoulder.new instead')
  static GrauBoulder create() => GrauBoulder._();
  static $pb.GeneratedMessage $_createMessage() => GrauBoulder._();
  @$core.override
  GrauBoulder createEmptyInstance() => GrauBoulder._();
  @$core.pragma('dart2js:noInline')
  static GrauBoulder getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GrauBoulder>(
          GrauBoulder.$_createMessage);
  static GrauBoulder? _defaultInstance;
}

/// Representa grau de dificuldade de escalada em artificial.
/// Referência: https://agmontanhismo.org/conheca-sobre-graduacao-de-vias/
class GrauArtificial extends $pb.GeneratedMessage {
  factory GrauArtificial() => GrauArtificial._();

  GrauArtificial._();

  factory GrauArtificial.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauArtificial()..mergeFromBuffer(data, registry);
  factory GrauArtificial.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauArtificial()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GrauArtificial',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: GrauArtificial.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauArtificial clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauArtificial copyWith(void Function(GrauArtificial) updates) =>
      super.copyWith((message) => updates(message as GrauArtificial))
          as GrauArtificial;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GrauArtificial() / GrauArtificial.new instead')
  static GrauArtificial create() => GrauArtificial._();
  static $pb.GeneratedMessage $_createMessage() => GrauArtificial._();
  @$core.override
  GrauArtificial createEmptyInstance() => GrauArtificial._();
  @$core.pragma('dart2js:noInline')
  static GrauArtificial getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GrauArtificial>(
          GrauArtificial.$_createMessage);
  static GrauArtificial? _defaultInstance;
}

/// Representa grau de duração de uma via tradicional.
/// Referência: https://agmontanhismo.org/conheca-sobre-graduacao-de-vias/
class GrauDuracao extends $pb.GeneratedMessage {
  factory GrauDuracao() => GrauDuracao._();

  GrauDuracao._();

  factory GrauDuracao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauDuracao()..mergeFromBuffer(data, registry);
  factory GrauDuracao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauDuracao()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GrauDuracao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: GrauDuracao.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauDuracao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauDuracao copyWith(void Function(GrauDuracao) updates) =>
      super.copyWith((message) => updates(message as GrauDuracao))
          as GrauDuracao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GrauDuracao() / GrauDuracao.new instead')
  static GrauDuracao create() => GrauDuracao._();
  static $pb.GeneratedMessage $_createMessage() => GrauDuracao._();
  @$core.override
  GrauDuracao createEmptyInstance() => GrauDuracao._();
  @$core.pragma('dart2js:noInline')
  static GrauDuracao getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GrauDuracao>(
          GrauDuracao.$_createMessage);
  static GrauDuracao? _defaultInstance;
}

/// Representa grau de exposição de uma via tradicional.
/// Referência: https://agmontanhismo.org/conheca-sobre-graduacao-de-vias/
class GrauExposicao extends $pb.GeneratedMessage {
  factory GrauExposicao() => GrauExposicao._();

  GrauExposicao._();

  factory GrauExposicao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauExposicao()..mergeFromBuffer(data, registry);
  factory GrauExposicao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GrauExposicao()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GrauExposicao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: GrauExposicao.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauExposicao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GrauExposicao copyWith(void Function(GrauExposicao) updates) =>
      super.copyWith((message) => updates(message as GrauExposicao))
          as GrauExposicao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GrauExposicao() / GrauExposicao.new instead')
  static GrauExposicao create() => GrauExposicao._();
  static $pb.GeneratedMessage $_createMessage() => GrauExposicao._();
  @$core.override
  GrauExposicao createEmptyInstance() => GrauExposicao._();
  @$core.pragma('dart2js:noInline')
  static GrauExposicao getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GrauExposicao>(
          GrauExposicao.$_createMessage);
  static GrauExposicao? _defaultInstance;
}

/// Origem editorial de um campo traduzido em um pacote de tradução de croqui (PEA-0023).
class OrigemTraducao extends $pb.GeneratedMessage {
  factory OrigemTraducao() => OrigemTraducao._();

  OrigemTraducao._();

  factory OrigemTraducao.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OrigemTraducao()..mergeFromBuffer(data, registry);
  factory OrigemTraducao.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OrigemTraducao()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OrigemTraducao',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: OrigemTraducao.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OrigemTraducao clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OrigemTraducao copyWith(void Function(OrigemTraducao) updates) =>
      super.copyWith((message) => updates(message as OrigemTraducao))
          as OrigemTraducao;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OrigemTraducao() / OrigemTraducao.new instead')
  static OrigemTraducao create() => OrigemTraducao._();
  static $pb.GeneratedMessage $_createMessage() => OrigemTraducao._();
  @$core.override
  OrigemTraducao createEmptyInstance() => OrigemTraducao._();
  @$core.pragma('dart2js:noInline')
  static OrigemTraducao getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OrigemTraducao>(
          OrigemTraducao.$_createMessage);
  static OrigemTraducao? _defaultInstance;
}

/// Valor traduzido de um único campo textual de uma entidade do croqui.
class CampoTraduzido extends $pb.GeneratedMessage {
  factory CampoTraduzido({
    $core.String? texto,
    OrigemTraducao_Enum? origem,
    $core.bool? desatualizada,
  }) {
    final result = CampoTraduzido._();
    if (texto != null) result.texto = texto;
    if (origem != null) result.origem = origem;
    if (desatualizada != null) result.desatualizada = desatualizada;
    return result;
  }

  CampoTraduzido._();

  factory CampoTraduzido.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CampoTraduzido()..mergeFromBuffer(data, registry);
  factory CampoTraduzido.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CampoTraduzido()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CampoTraduzido',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'aresta'),
      createEmptyInstance: CampoTraduzido.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'texto')
    ..aE<OrigemTraducao_Enum>(2, _omitFieldNames ? '' : 'origem',
        enumValues: OrigemTraducao_Enum.values)
    ..aOB(3, _omitFieldNames ? '' : 'desatualizada')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CampoTraduzido clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CampoTraduzido copyWith(void Function(CampoTraduzido) updates) =>
      super.copyWith((message) => updates(message as CampoTraduzido))
          as CampoTraduzido;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CampoTraduzido() / CampoTraduzido.new instead')
  static CampoTraduzido create() => CampoTraduzido._();
  static $pb.GeneratedMessage $_createMessage() => CampoTraduzido._();
  @$core.override
  CampoTraduzido createEmptyInstance() => CampoTraduzido._();
  @$core.pragma('dart2js:noInline')
  static CampoTraduzido getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CampoTraduzido>(
          CampoTraduzido.$_createMessage);
  static CampoTraduzido? _defaultInstance;

  /// Texto traduzido no idioma alvo (Markdown ou texto simples, conforme o campo original).
  @$pb.TagNumber(1)
  $core.String get texto => $_getSZ(0);
  @$pb.TagNumber(1)
  set texto($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTexto() => $_has(0);
  @$pb.TagNumber(1)
  void clearTexto() => $_clearField(1);

  /// Indica se a tradução atual foi produzida por IA ou revisada por humano.
  @$pb.TagNumber(2)
  OrigemTraducao_Enum get origem => $_getN(1);
  @$pb.TagNumber(2)
  set origem(OrigemTraducao_Enum value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOrigem() => $_has(1);
  @$pb.TagNumber(2)
  void clearOrigem() => $_clearField(2);

  /// Verdadeiro quando hash_origem no sidecar diverge do SHA-256 atual do texto original no build.
  @$pb.TagNumber(3)
  $core.bool get desatualizada => $_getBF(2);
  @$pb.TagNumber(3)
  set desatualizada($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDesatualizada() => $_has(2);
  @$pb.TagNumber(3)
  void clearDesatualizada() => $_clearField(3);
}

/// Conjunto de campos traduzidos de uma entidade identificada por seu uid NanoID 14c.
class TraducaoEntidade extends $pb.GeneratedMessage {
  factory TraducaoEntidade({
    $core.Iterable<$core.MapEntry<$core.String, CampoTraduzido>>? campos,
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
    ..m<$core.String, CampoTraduzido>(1, _omitFieldNames ? '' : 'campos',
        entryClassName: 'TraducaoEntidade.CamposEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OM,
        valueCreator: CampoTraduzido.$_createMessage,
        valueDefaultOrMaker: CampoTraduzido.getDefault,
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
  @$pb.TagNumber(1)
  $pb.PbMap<$core.String, CampoTraduzido> get campos => $_getMap(0);
}

/// Pacote binário leve contendo todas as traduções de um croqui para um único idioma.
/// Servido no R2 em `<croqui_id>/traducoes/<idioma>.binarypb` e indexado em `Croqui.arquivos_externos`.
class PacoteTraducaoCroqui extends $pb.GeneratedMessage {
  factory PacoteTraducaoCroqui({
    $core.String? croquiUid,
    $core.String? idioma,
    $core.String? idiomaOriginal,
    $core.Iterable<$core.MapEntry<$core.String, TraducaoEntidade>>? entidades,
  }) {
    final result = PacoteTraducaoCroqui._();
    if (croquiUid != null) result.croquiUid = croquiUid;
    if (idioma != null) result.idioma = idioma;
    if (idiomaOriginal != null) result.idiomaOriginal = idiomaOriginal;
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
    ..m<$core.String, TraducaoEntidade>(4, _omitFieldNames ? '' : 'entidades',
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

  /// Mapa indexado pelo uid NanoID 14c de cada entidade traduzível.
  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, TraducaoEntidade> get entidades => $_getMap(3);
}

class CroquiExt {
  static final mimeType = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'mimeType',
      50001,
      $pb.PbFieldType.OS);
  static final textoNaUi = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'textoNaUi',
      50002,
      $pb.PbFieldType.OS);
  static final tipoConteudo = $pb.Extension<TipoConteudo_Enum>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'tipoConteudo',
      50003,
      $pb.PbFieldType.OE,
      defaultOrMaker: TipoConteudo_Enum.INDEFINIDO,
      valueOf: TipoConteudo_Enum.valueOf,
      enumValues: TipoConteudo_Enum.values);
  static final mensagem = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'mensagem',
      50004,
      $pb.PbFieldType.OS);
  static final conteudoMarkdown = $pb.Extension<$core.bool>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'conteudoMarkdown',
      50005,
      $pb.PbFieldType.OB);
  static final formatoNaUi = $pb.Extension<CampoFormatoUi_Enum>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'formatoNaUi',
      50006,
      $pb.PbFieldType.OE,
      defaultOrMaker: CampoFormatoUi_Enum.INDEFINIDO,
      valueOf: CampoFormatoUi_Enum.valueOf,
      enumValues: CampoFormatoUi_Enum.values);
  static final oneofDefault = $pb.Extension<$core.bool>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'oneofDefault',
      50007,
      $pb.PbFieldType.OB);
  static final tituloNaUi = $pb.Extension<$core.bool>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'tituloNaUi',
      50008,
      $pb.PbFieldType.OB);
  static final booleanoTextoIndefinido = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'booleanoTextoIndefinido',
      50009,
      $pb.PbFieldType.OS);
  static final booleanoTextoSim = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'booleanoTextoSim',
      50010,
      $pb.PbFieldType.OS);
  static final booleanoTextoNao = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'booleanoTextoNao',
      50011,
      $pb.PbFieldType.OS);
  static final nomeArquivoImagem = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'nomeArquivoImagem',
      50012,
      $pb.PbFieldType.OS);
  static final avancado = $pb.Extension<$core.bool>(
      _omitMessageNames ? '' : 'google.protobuf.FieldOptions',
      _omitFieldNames ? '' : 'avancado',
      50013,
      $pb.PbFieldType.OB);
  static final mensagemTextoNaUi = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.MessageOptions',
      _omitFieldNames ? '' : 'mensagemTextoNaUi',
      50001,
      $pb.PbFieldType.OS);
  static final mensagemFormatoNaUi = $pb.Extension<MensagemFormatoUi_Enum>(
      _omitMessageNames ? '' : 'google.protobuf.MessageOptions',
      _omitFieldNames ? '' : 'mensagemFormatoNaUi',
      50002,
      $pb.PbFieldType.OE,
      defaultOrMaker: MensagemFormatoUi_Enum.INDEFINIDO,
      valueOf: MensagemFormatoUi_Enum.valueOf,
      enumValues: MensagemFormatoUi_Enum.values);
  static final enumTextoNaUi = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.EnumValueOptions',
      _omitFieldNames ? '' : 'enumTextoNaUi',
      50001,
      $pb.PbFieldType.OS);
  static void registerAllExtensions($pb.ExtensionRegistry registry) {
    registry.add(mimeType);
    registry.add(textoNaUi);
    registry.add(tipoConteudo);
    registry.add(mensagem);
    registry.add(conteudoMarkdown);
    registry.add(formatoNaUi);
    registry.add(oneofDefault);
    registry.add(tituloNaUi);
    registry.add(booleanoTextoIndefinido);
    registry.add(booleanoTextoSim);
    registry.add(booleanoTextoNao);
    registry.add(nomeArquivoImagem);
    registry.add(avancado);
    registry.add(mensagemTextoNaUi);
    registry.add(mensagemFormatoNaUi);
    registry.add(enumTextoNaUi);
  }
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
