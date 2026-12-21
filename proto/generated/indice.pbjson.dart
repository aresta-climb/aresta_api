// This is a generated file - do not edit.
//
// Generated from indice.proto.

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

@$core.Deprecated('Use indiceDescriptor instead')
const Indice$json = {
  '1': 'Indice',
  '2': [
    {
      '1': 'croquis',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.aresta.ResumoCroqui',
      '10': 'croquis'
    },
    {'1': 'versao_catalogo', '3': 3, '4': 1, '5': 9, '10': 'versaoCatalogo'},
  ],
  '9': [
    {'1': 1, '2': 2},
  ],
  '10': ['url_base'],
};

/// Descriptor for `Indice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List indiceDescriptor = $convert.base64Decode(
    'CgZJbmRpY2USLgoHY3JvcXVpcxgCIAMoCzIULmFyZXN0YS5SZXN1bW9Dcm9xdWlSB2Nyb3F1aX'
    'MSJwoPdmVyc2FvX2NhdGFsb2dvGAMgASgJUg52ZXJzYW9DYXRhbG9nb0oECAEQAlIIdXJsX2Jh'
    'c2U=');

@$core.Deprecated('Use precomputadosResumoCroquiDescriptor instead')
const PrecomputadosResumoCroqui$json = {
  '1': 'PrecomputadosResumoCroqui',
  '2': [
    {'1': 'total_escaladas', '3': 1, '4': 1, '5': 5, '10': 'totalEscaladas'},
    {'1': 'total_setores', '3': 2, '4': 1, '5': 5, '10': 'totalSetores'},
    {'1': 'total_grupos', '3': 3, '4': 1, '5': 5, '10': 'totalGrupos'},
    {'1': 'total_esportivas', '3': 4, '4': 1, '5': 5, '10': 'totalEsportivas'},
    {'1': 'total_moveis', '3': 5, '4': 1, '5': 5, '10': 'totalMoveis'},
    {'1': 'total_boulders', '3': 6, '4': 1, '5': 5, '10': 'totalBoulders'},
    {
      '1': 'total_multiplas_enfiadas',
      '3': 7,
      '4': 1,
      '5': 5,
      '10': 'totalMultiplasEnfiadas'
    },
    {'1': 'total_highlines', '3': 8, '4': 1, '5': 5, '10': 'totalHighlines'},
    {
      '1': 'tamanho_download_bytes',
      '3': 9,
      '4': 1,
      '5': 3,
      '10': 'tamanhoDownloadBytes'
    },
    {'1': 'nota_qualidade', '3': 10, '4': 1, '5': 5, '10': 'notaQualidade'},
  ],
};

/// Descriptor for `PrecomputadosResumoCroqui`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List precomputadosResumoCroquiDescriptor = $convert.base64Decode(
    'ChlQcmVjb21wdXRhZG9zUmVzdW1vQ3JvcXVpEicKD3RvdGFsX2VzY2FsYWRhcxgBIAEoBVIOdG'
    '90YWxFc2NhbGFkYXMSIwoNdG90YWxfc2V0b3JlcxgCIAEoBVIMdG90YWxTZXRvcmVzEiEKDHRv'
    'dGFsX2dydXBvcxgDIAEoBVILdG90YWxHcnVwb3MSKQoQdG90YWxfZXNwb3J0aXZhcxgEIAEoBV'
    'IPdG90YWxFc3BvcnRpdmFzEiEKDHRvdGFsX21vdmVpcxgFIAEoBVILdG90YWxNb3ZlaXMSJQoO'
    'dG90YWxfYm91bGRlcnMYBiABKAVSDXRvdGFsQm91bGRlcnMSOAoYdG90YWxfbXVsdGlwbGFzX2'
    'VuZmlhZGFzGAcgASgFUhZ0b3RhbE11bHRpcGxhc0VuZmlhZGFzEicKD3RvdGFsX2hpZ2hsaW5l'
    'cxgIIAEoBVIOdG90YWxIaWdobGluZXMSNAoWdGFtYW5ob19kb3dubG9hZF9ieXRlcxgJIAEoA1'
    'IUdGFtYW5ob0Rvd25sb2FkQnl0ZXMSJQoObm90YV9xdWFsaWRhZGUYCiABKAVSDW5vdGFRdWFs'
    'aWRhZGU=');

@$core.Deprecated('Use resumoCroquiDescriptor instead')
const ResumoCroqui$json = {
  '1': 'ResumoCroqui',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'croqui_uid', '3': 12, '4': 1, '5': 9, '10': 'croquiUid'},
    {'1': 'nome', '3': 2, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'cidade', '3': 14, '4': 1, '5': 9, '10': 'cidade'},
    {'1': 'estado', '3': 15, '4': 1, '5': 9, '10': 'estado'},
    {'1': 'caminho_relativo', '3': 5, '4': 1, '5': 9, '10': 'caminhoRelativo'},
    {
      '1': 'checksum_sha256_croqui',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'checksumSha256Croqui'
    },
    {
      '1': 'checksum_sha256_thumbnail',
      '3': 8,
      '4': 1,
      '5': 9,
      '10': 'checksumSha256Thumbnail'
    },
    {
      '1': 'timestamp_update',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'timestampUpdate'
    },
    {
      '1': 'localizacao',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.aresta.Coordenada',
      '10': 'localizacao'
    },
    {
      '1': 'precomputados',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.aresta.PrecomputadosResumoCroqui',
      '10': 'precomputados'
    },
  ],
  '9': [
    {'1': 3, '2': 4},
    {'1': 4, '2': 5},
    {'1': 7, '2': 8},
    {'1': 13, '2': 14},
  ],
  '10': ['descricao', 'data_update', 'nome_arquivo', 'resumo'],
};

/// Descriptor for `ResumoCroqui`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resumoCroquiDescriptor = $convert.base64Decode(
    'CgxSZXN1bW9Dcm9xdWkSDgoCaWQYASABKAlSAmlkEh0KCmNyb3F1aV91aWQYDCABKAlSCWNyb3'
    'F1aVVpZBISCgRub21lGAIgASgJUgRub21lEhYKBmNpZGFkZRgOIAEoCVIGY2lkYWRlEhYKBmVz'
    'dGFkbxgPIAEoCVIGZXN0YWRvEikKEGNhbWluaG9fcmVsYXRpdm8YBSABKAlSD2NhbWluaG9SZW'
    'xhdGl2bxI0ChZjaGVja3N1bV9zaGEyNTZfY3JvcXVpGAYgASgJUhRjaGVja3N1bVNoYTI1NkNy'
    'b3F1aRI6ChljaGVja3N1bV9zaGEyNTZfdGh1bWJuYWlsGAggASgJUhdjaGVja3N1bVNoYTI1Nl'
    'RodW1ibmFpbBJFChB0aW1lc3RhbXBfdXBkYXRlGAkgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRp'
    'bWVzdGFtcFIPdGltZXN0YW1wVXBkYXRlEjQKC2xvY2FsaXphY2FvGAogASgLMhIuYXJlc3RhLk'
    'Nvb3JkZW5hZGFSC2xvY2FsaXphY2FvEkcKDXByZWNvbXB1dGFkb3MYCyABKAsyIS5hcmVzdGEu'
    'UHJlY29tcHV0YWRvc1Jlc3Vtb0Nyb3F1aVINcHJlY29tcHV0YWRvc0oECAMQBEoECAQQBUoECA'
    'cQCEoECA0QDlIJZGVzY3JpY2FvUgtkYXRhX3VwZGF0ZVIMbm9tZV9hcnF1aXZvUgZyZXN1bW8=');
