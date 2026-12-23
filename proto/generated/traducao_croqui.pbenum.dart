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

class OrigemTraducaoPacote_Enum extends $pb.ProtobufEnum {
  static const OrigemTraducaoPacote_Enum INDEFINIDO =
      OrigemTraducaoPacote_Enum._(0, _omitEnumNames ? '' : 'INDEFINIDO');

  /// 100% dos campos traduzidos presentes no pacote foram revisados ou escritos por humanos.
  static const OrigemTraducaoPacote_Enum TOTALMENTE_HUMANA =
      OrigemTraducaoPacote_Enum._(1, _omitEnumNames ? '' : 'TOTALMENTE_HUMANA');

  /// Pacote contém tanto campos revisados por humanos quanto campos gerados por IA.
  static const OrigemTraducaoPacote_Enum MISTA_IA_E_HUMANA =
      OrigemTraducaoPacote_Enum._(2, _omitEnumNames ? '' : 'MISTA_IA_E_HUMANA');

  /// 100% dos campos traduzidos presentes no pacote foram gerados por IA.
  static const OrigemTraducaoPacote_Enum TOTALMENTE_IA =
      OrigemTraducaoPacote_Enum._(3, _omitEnumNames ? '' : 'TOTALMENTE_IA');

  static const $core.List<OrigemTraducaoPacote_Enum> values =
      <OrigemTraducaoPacote_Enum>[
    INDEFINIDO,
    TOTALMENTE_HUMANA,
    MISTA_IA_E_HUMANA,
    TOTALMENTE_IA,
  ];

  static final $core.List<OrigemTraducaoPacote_Enum?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static OrigemTraducaoPacote_Enum? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const OrigemTraducaoPacote_Enum._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
