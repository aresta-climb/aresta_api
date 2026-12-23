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

class TipoArtefatoDinamico_Enum extends $pb.ProtobufEnum {
  static const TipoArtefatoDinamico_Enum INDEFINIDO =
      TipoArtefatoDinamico_Enum._(0, _omitEnumNames ? '' : 'INDEFINIDO');
  static const TipoArtefatoDinamico_Enum PREVISAO =
      TipoArtefatoDinamico_Enum._(1, _omitEnumNames ? '' : 'PREVISAO');

  static const $core.List<TipoArtefatoDinamico_Enum> values =
      <TipoArtefatoDinamico_Enum>[
    INDEFINIDO,
    PREVISAO,
  ];

  static final $core.List<TipoArtefatoDinamico_Enum?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static TipoArtefatoDinamico_Enum? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TipoArtefatoDinamico_Enum._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
