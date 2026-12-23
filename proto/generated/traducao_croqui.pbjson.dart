// This is a generated file - do not edit.
//
// Generated from traducao_croqui.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use origemTraducaoPacoteDescriptor instead')
const OrigemTraducaoPacote$json = {
  '1': 'OrigemTraducaoPacote',
  '4': [OrigemTraducaoPacote_Enum$json],
};

@$core.Deprecated('Use origemTraducaoPacoteDescriptor instead')
const OrigemTraducaoPacote_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'TOTALMENTE_HUMANA', '2': 1},
    {'1': 'MISTA_IA_E_HUMANA', '2': 2},
    {'1': 'TOTALMENTE_IA', '2': 3},
  ],
};

/// Descriptor for `OrigemTraducaoPacote`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List origemTraducaoPacoteDescriptor = $convert.base64Decode(
    'ChRPcmlnZW1UcmFkdWNhb1BhY290ZSJXCgRFbnVtEg4KCklOREVGSU5JRE8QABIVChFUT1RBTE'
    '1FTlRFX0hVTUFOQRABEhUKEU1JU1RBX0lBX0VfSFVNQU5BEAISEQoNVE9UQUxNRU5URV9JQRAD');

@$core.Deprecated('Use precomputadosTraducaoCroquiDescriptor instead')
const PrecomputadosTraducaoCroqui$json = {
  '1': 'PrecomputadosTraducaoCroqui',
  '2': [
    {
      '1': 'origem_geral',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.aresta.OrigemTraducaoPacote.Enum',
      '8': {
        '21': {'1': 2},
      },
      '10': 'origemGeral',
    },
    {
      '1': 'contem_traducao_desatualizada',
      '3': 2,
      '4': 1,
      '5': 8,
      '8': {
        '21': {'1': 2},
      },
      '10': 'contemTraducaoDesatualizada',
    },
    {
      '1': 'total_campos_traduzidos',
      '3': 3,
      '4': 1,
      '5': 5,
      '8': {
        '21': {'1': 2},
      },
      '10': 'totalCamposTraduzidos',
    },
    {
      '1': 'total_campos_desatualizados',
      '3': 4,
      '4': 1,
      '5': 5,
      '8': {
        '21': {'1': 2},
      },
      '10': 'totalCamposDesatualizados',
    },
  ],
};

/// Descriptor for `PrecomputadosTraducaoCroqui`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List precomputadosTraducaoCroquiDescriptor = $convert.base64Decode(
    'ChtQcmVjb21wdXRhZG9zVHJhZHVjYW9Dcm9xdWkSSwoMb3JpZ2VtX2dlcmFsGAEgASgOMiEuYX'
    'Jlc3RhLk9yaWdlbVRyYWR1Y2FvUGFjb3RlLkVudW1CBaoBAggCUgtvcmlnZW1HZXJhbBJJCh1j'
    'b250ZW1fdHJhZHVjYW9fZGVzYXR1YWxpemFkYRgCIAEoCEIFqgECCAJSG2NvbnRlbVRyYWR1Y2'
    'FvRGVzYXR1YWxpemFkYRI9Chd0b3RhbF9jYW1wb3NfdHJhZHV6aWRvcxgDIAEoBUIFqgECCAJS'
    'FXRvdGFsQ2FtcG9zVHJhZHV6aWRvcxJFCht0b3RhbF9jYW1wb3NfZGVzYXR1YWxpemFkb3MYBC'
    'ABKAVCBaoBAggCUhl0b3RhbENhbXBvc0Rlc2F0dWFsaXphZG9z');

@$core.Deprecated('Use traducaoEntidadeDescriptor instead')
const TraducaoEntidade$json = {
  '1': 'TraducaoEntidade',
  '2': [
    {
      '1': 'campos',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.aresta.TraducaoEntidade.CamposEntry',
      '10': 'campos'
    },
  ],
  '3': [TraducaoEntidade_CamposEntry$json],
};

@$core.Deprecated('Use traducaoEntidadeDescriptor instead')
const TraducaoEntidade_CamposEntry$json = {
  '1': 'CamposEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `TraducaoEntidade`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List traducaoEntidadeDescriptor = $convert.base64Decode(
    'ChBUcmFkdWNhb0VudGlkYWRlEjwKBmNhbXBvcxgBIAMoCzIkLmFyZXN0YS5UcmFkdWNhb0VudG'
    'lkYWRlLkNhbXBvc0VudHJ5UgZjYW1wb3MaOQoLQ2FtcG9zRW50cnkSEAoDa2V5GAEgASgJUgNr'
    'ZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use pacoteTraducaoCroquiDescriptor instead')
const PacoteTraducaoCroqui$json = {
  '1': 'PacoteTraducaoCroqui',
  '2': [
    {
      '1': 'croqui_uid',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {
        '21': {'1': 2},
      },
      '10': 'croquiUid',
    },
    {
      '1': 'idioma',
      '3': 2,
      '4': 1,
      '5': 9,
      '8': {
        '21': {'1': 2},
      },
      '10': 'idioma',
    },
    {
      '1': 'idioma_original',
      '3': 3,
      '4': 1,
      '5': 9,
      '8': {
        '21': {'1': 2},
      },
      '10': 'idiomaOriginal',
    },
    {
      '1': 'precomputados',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.aresta.PrecomputadosTraducaoCroqui',
      '10': 'precomputados'
    },
    {
      '1': 'entidades',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.aresta.PacoteTraducaoCroqui.EntidadesEntry',
      '10': 'entidades'
    },
  ],
  '3': [PacoteTraducaoCroqui_EntidadesEntry$json],
};

@$core.Deprecated('Use pacoteTraducaoCroquiDescriptor instead')
const PacoteTraducaoCroqui_EntidadesEntry$json = {
  '1': 'EntidadesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'value',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.TraducaoEntidade',
      '10': 'value'
    },
  ],
  '7': {'7': true},
};

/// Descriptor for `PacoteTraducaoCroqui`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pacoteTraducaoCroquiDescriptor = $convert.base64Decode(
    'ChRQYWNvdGVUcmFkdWNhb0Nyb3F1aRIkCgpjcm9xdWlfdWlkGAEgASgJQgWqAQIIAlIJY3JvcX'
    'VpVWlkEh0KBmlkaW9tYRgCIAEoCUIFqgECCAJSBmlkaW9tYRIuCg9pZGlvbWFfb3JpZ2luYWwY'
    'AyABKAlCBaoBAggCUg5pZGlvbWFPcmlnaW5hbBJJCg1wcmVjb21wdXRhZG9zGAQgASgLMiMuYX'
    'Jlc3RhLlByZWNvbXB1dGFkb3NUcmFkdWNhb0Nyb3F1aVINcHJlY29tcHV0YWRvcxJJCgllbnRp'
    'ZGFkZXMYBSADKAsyKy5hcmVzdGEuUGFjb3RlVHJhZHVjYW9Dcm9xdWkuRW50aWRhZGVzRW50cn'
    'lSCWVudGlkYWRlcxpWCg5FbnRpZGFkZXNFbnRyeRIQCgNrZXkYASABKAlSA2tleRIuCgV2YWx1'
    'ZRgCIAEoCzIYLmFyZXN0YS5UcmFkdWNhb0VudGlkYWRlUgV2YWx1ZToCOAE=');
