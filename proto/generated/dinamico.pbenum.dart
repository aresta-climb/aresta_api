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

class FonteDeslocamentoChuva_Enum extends $pb.ProtobufEnum {
  static const FonteDeslocamentoChuva_Enum INDEFINIDO =
      FonteDeslocamentoChuva_Enum._(0, _omitEnumNames ? '' : 'INDEFINIDO');
  static const FonteDeslocamentoChuva_Enum RADAR =
      FonteDeslocamentoChuva_Enum._(1, _omitEnumNames ? '' : 'RADAR');
  static const FonteDeslocamentoChuva_Enum INDISPONIVEL =
      FonteDeslocamentoChuva_Enum._(2, _omitEnumNames ? '' : 'INDISPONIVEL');

  static const $core.List<FonteDeslocamentoChuva_Enum> values =
      <FonteDeslocamentoChuva_Enum>[
    INDEFINIDO,
    RADAR,
    INDISPONIVEL,
  ];

  static final $core.List<FonteDeslocamentoChuva_Enum?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static FonteDeslocamentoChuva_Enum? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FonteDeslocamentoChuva_Enum._(super.value, super.name);
}

class StatusMedicaoChuvaDinamico_Enum extends $pb.ProtobufEnum {
  static const StatusMedicaoChuvaDinamico_Enum INDEFINIDO =
      StatusMedicaoChuvaDinamico_Enum._(0, _omitEnumNames ? '' : 'INDEFINIDO');
  static const StatusMedicaoChuvaDinamico_Enum MEDIDO =
      StatusMedicaoChuvaDinamico_Enum._(1, _omitEnumNames ? '' : 'MEDIDO');
  static const StatusMedicaoChuvaDinamico_Enum SEM_MEDICAO =
      StatusMedicaoChuvaDinamico_Enum._(2, _omitEnumNames ? '' : 'SEM_MEDICAO');
  static const StatusMedicaoChuvaDinamico_Enum SEM_PLUVIOMETRO =
      StatusMedicaoChuvaDinamico_Enum._(
          3, _omitEnumNames ? '' : 'SEM_PLUVIOMETRO');

  static const $core.List<StatusMedicaoChuvaDinamico_Enum> values =
      <StatusMedicaoChuvaDinamico_Enum>[
    INDEFINIDO,
    MEDIDO,
    SEM_MEDICAO,
    SEM_PLUVIOMETRO,
  ];

  static final $core.List<StatusMedicaoChuvaDinamico_Enum?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static StatusMedicaoChuvaDinamico_Enum? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusMedicaoChuvaDinamico_Enum._(super.value, super.name);
}

class StatusSaudeFonteDinamica_Enum extends $pb.ProtobufEnum {
  static const StatusSaudeFonteDinamica_Enum INDEFINIDO =
      StatusSaudeFonteDinamica_Enum._(0, _omitEnumNames ? '' : 'INDEFINIDO');
  static const StatusSaudeFonteDinamica_Enum OK =
      StatusSaudeFonteDinamica_Enum._(1, _omitEnumNames ? '' : 'OK');
  static const StatusSaudeFonteDinamica_Enum PARCIAL =
      StatusSaudeFonteDinamica_Enum._(2, _omitEnumNames ? '' : 'PARCIAL');
  static const StatusSaudeFonteDinamica_Enum DEGRADADA =
      StatusSaudeFonteDinamica_Enum._(3, _omitEnumNames ? '' : 'DEGRADADA');
  static const StatusSaudeFonteDinamica_Enum INDISPONIVEL =
      StatusSaudeFonteDinamica_Enum._(4, _omitEnumNames ? '' : 'INDISPONIVEL');

  static const $core.List<StatusSaudeFonteDinamica_Enum> values =
      <StatusSaudeFonteDinamica_Enum>[
    INDEFINIDO,
    OK,
    PARCIAL,
    DEGRADADA,
    INDISPONIVEL,
  ];

  static final $core.List<StatusSaudeFonteDinamica_Enum?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static StatusSaudeFonteDinamica_Enum? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusSaudeFonteDinamica_Enum._(super.value, super.name);
}

class NivelAlertaInmet_Enum extends $pb.ProtobufEnum {
  static const NivelAlertaInmet_Enum INDEFINIDO =
      NivelAlertaInmet_Enum._(0, _omitEnumNames ? '' : 'INDEFINIDO');
  static const NivelAlertaInmet_Enum NENHUM =
      NivelAlertaInmet_Enum._(1, _omitEnumNames ? '' : 'NENHUM');
  static const NivelAlertaInmet_Enum PERIGO_POTENCIAL =
      NivelAlertaInmet_Enum._(2, _omitEnumNames ? '' : 'PERIGO_POTENCIAL');
  static const NivelAlertaInmet_Enum PERIGO =
      NivelAlertaInmet_Enum._(3, _omitEnumNames ? '' : 'PERIGO');
  static const NivelAlertaInmet_Enum GRANDE_PERIGO =
      NivelAlertaInmet_Enum._(4, _omitEnumNames ? '' : 'GRANDE_PERIGO');

  static const $core.List<NivelAlertaInmet_Enum> values =
      <NivelAlertaInmet_Enum>[
    INDEFINIDO,
    NENHUM,
    PERIGO_POTENCIAL,
    PERIGO,
    GRANDE_PERIGO,
  ];

  static final $core.List<NivelAlertaInmet_Enum?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static NivelAlertaInmet_Enum? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const NivelAlertaInmet_Enum._(super.value, super.name);
}

class SeloProvenienciaChuvaPassada_Enum extends $pb.ProtobufEnum {
  static const SeloProvenienciaChuvaPassada_Enum INDEFINIDO =
      SeloProvenienciaChuvaPassada_Enum._(
          0, _omitEnumNames ? '' : 'INDEFINIDO');
  static const SeloProvenienciaChuvaPassada_Enum HIBRIDO_CEMADEN =
      SeloProvenienciaChuvaPassada_Enum._(
          1, _omitEnumNames ? '' : 'HIBRIDO_CEMADEN');
  static const SeloProvenienciaChuvaPassada_Enum SATELITE_COMPLETO =
      SeloProvenienciaChuvaPassada_Enum._(
          2, _omitEnumNames ? '' : 'SATELITE_COMPLETO');
  static const SeloProvenienciaChuvaPassada_Enum SATELITE_MERGE_PARDIG =
      SeloProvenienciaChuvaPassada_Enum._(
          3, _omitEnumNames ? '' : 'SATELITE_MERGE_PARDIG');
  static const SeloProvenienciaChuvaPassada_Enum SATELITE_MERGE_RECENTE =
      SeloProvenienciaChuvaPassada_Enum._(
          4, _omitEnumNames ? '' : 'SATELITE_MERGE_RECENTE');
  static const SeloProvenienciaChuvaPassada_Enum INDISPONIVEL =
      SeloProvenienciaChuvaPassada_Enum._(
          5, _omitEnumNames ? '' : 'INDISPONIVEL');

  static const $core.List<SeloProvenienciaChuvaPassada_Enum> values =
      <SeloProvenienciaChuvaPassada_Enum>[
    INDEFINIDO,
    HIBRIDO_CEMADEN,
    SATELITE_COMPLETO,
    SATELITE_MERGE_PARDIG,
    SATELITE_MERGE_RECENTE,
    INDISPONIVEL,
  ];

  static final $core.List<SeloProvenienciaChuvaPassada_Enum?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static SeloProvenienciaChuvaPassada_Enum? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SeloProvenienciaChuvaPassada_Enum._(super.value, super.name);
}

class TipoArtefatoDinamico_Enum extends $pb.ProtobufEnum {
  static const TipoArtefatoDinamico_Enum INDEFINIDO =
      TipoArtefatoDinamico_Enum._(0, _omitEnumNames ? '' : 'INDEFINIDO');
  static const TipoArtefatoDinamico_Enum COMUNIDADE =
      TipoArtefatoDinamico_Enum._(2, _omitEnumNames ? '' : 'COMUNIDADE');

  static const $core.List<TipoArtefatoDinamico_Enum> values =
      <TipoArtefatoDinamico_Enum>[
    INDEFINIDO,
    COMUNIDADE,
  ];

  static final $core.Map<$core.int, TipoArtefatoDinamico_Enum> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static TipoArtefatoDinamico_Enum? valueOf($core.int value) => _byValue[value];

  const TipoArtefatoDinamico_Enum._(super.value, super.name);
}

class TipoAscensaoComunidade_Enum extends $pb.ProtobufEnum {
  static const TipoAscensaoComunidade_Enum INDEFINIDO =
      TipoAscensaoComunidade_Enum._(0, _omitEnumNames ? '' : 'INDEFINIDO');
  static const TipoAscensaoComunidade_Enum A_VISTA =
      TipoAscensaoComunidade_Enum._(1, _omitEnumNames ? '' : 'A_VISTA');
  static const TipoAscensaoComunidade_Enum FLASH =
      TipoAscensaoComunidade_Enum._(2, _omitEnumNames ? '' : 'FLASH');
  static const TipoAscensaoComunidade_Enum TRABALHADO =
      TipoAscensaoComunidade_Enum._(3, _omitEnumNames ? '' : 'TRABALHADO');
  static const TipoAscensaoComunidade_Enum TENTATIVA =
      TipoAscensaoComunidade_Enum._(4, _omitEnumNames ? '' : 'TENTATIVA');

  static const $core.List<TipoAscensaoComunidade_Enum> values =
      <TipoAscensaoComunidade_Enum>[
    INDEFINIDO,
    A_VISTA,
    FLASH,
    TRABALHADO,
    TENTATIVA,
  ];

  static final $core.List<TipoAscensaoComunidade_Enum?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static TipoAscensaoComunidade_Enum? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TipoAscensaoComunidade_Enum._(super.value, super.name);
}

class CategoriaAlertaComunidade_Enum extends $pb.ProtobufEnum {
  static const CategoriaAlertaComunidade_Enum INDEFINIDO =
      CategoriaAlertaComunidade_Enum._(0, _omitEnumNames ? '' : 'INDEFINIDO');
  static const CategoriaAlertaComunidade_Enum FAUNA =
      CategoriaAlertaComunidade_Enum._(1, _omitEnumNames ? '' : 'FAUNA');
  static const CategoriaAlertaComunidade_Enum ROCHA_AGARRA_INSTAVEL =
      CategoriaAlertaComunidade_Enum._(
          2, _omitEnumNames ? '' : 'ROCHA_AGARRA_INSTAVEL');
  static const CategoriaAlertaComunidade_Enum PROTECAO_PRECARIA =
      CategoriaAlertaComunidade_Enum._(
          3, _omitEnumNames ? '' : 'PROTECAO_PRECARIA');
  static const CategoriaAlertaComunidade_Enum EXPOSICAO_E4_MAIS =
      CategoriaAlertaComunidade_Enum._(
          4, _omitEnumNames ? '' : 'EXPOSICAO_E4_MAIS');

  static const $core.List<CategoriaAlertaComunidade_Enum> values =
      <CategoriaAlertaComunidade_Enum>[
    INDEFINIDO,
    FAUNA,
    ROCHA_AGARRA_INSTAVEL,
    PROTECAO_PRECARIA,
    EXPOSICAO_E4_MAIS,
  ];

  static final $core.List<CategoriaAlertaComunidade_Enum?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static CategoriaAlertaComunidade_Enum? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CategoriaAlertaComunidade_Enum._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
