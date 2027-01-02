// This is a generated file - do not edit.
//
// Generated from picos_parceiros.proto.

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

@$core.Deprecated('Use picoParceiroDescriptor instead')
const PicoParceiro$json = {
  '1': 'PicoParceiro',
  '2': [
    {'1': 'uid', '3': 1, '4': 1, '5': 9, '10': 'uid'},
    {'1': 'nome', '3': 2, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'cidade', '3': 3, '4': 1, '5': 9, '10': 'cidade'},
    {'1': 'estado', '3': 4, '4': 1, '5': 9, '10': 'estado'},
    {'1': 'pais_iso2', '3': 5, '4': 1, '5': 9, '10': 'paisIso2'},
    {'1': 'latitude', '3': 6, '4': 1, '5': 1, '10': 'latitude'},
    {'1': 'longitude', '3': 7, '4': 1, '5': 1, '10': 'longitude'},
    {'1': 'altitude_m', '3': 8, '4': 1, '5': 2, '10': 'altitudeM'},
    {'1': 'origem', '3': 9, '4': 1, '5': 9, '10': 'origem'},
  ],
};

/// Descriptor for `PicoParceiro`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List picoParceiroDescriptor = $convert.base64Decode(
    'CgxQaWNvUGFyY2Vpcm8SEAoDdWlkGAEgASgJUgN1aWQSEgoEbm9tZRgCIAEoCVIEbm9tZRIWCg'
    'ZjaWRhZGUYAyABKAlSBmNpZGFkZRIWCgZlc3RhZG8YBCABKAlSBmVzdGFkbxIbCglwYWlzX2lz'
    'bzIYBSABKAlSCHBhaXNJc28yEhoKCGxhdGl0dWRlGAYgASgBUghsYXRpdHVkZRIcCglsb25naX'
    'R1ZGUYByABKAFSCWxvbmdpdHVkZRIdCgphbHRpdHVkZV9tGAggASgCUglhbHRpdHVkZU0SFgoG'
    'b3JpZ2VtGAkgASgJUgZvcmlnZW0=');

@$core.Deprecated('Use catalogoPicosParceirosDescriptor instead')
const CatalogoPicosParceiros$json = {
  '1': 'CatalogoPicosParceiros',
  '2': [
    {'1': 'gerado_em', '3': 1, '4': 1, '5': 9, '10': 'geradoEm'},
    {
      '1': 'picos',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.aresta.PicoParceiro',
      '10': 'picos'
    },
  ],
};

/// Descriptor for `CatalogoPicosParceiros`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List catalogoPicosParceirosDescriptor =
    $convert.base64Decode(
        'ChZDYXRhbG9nb1BpY29zUGFyY2Vpcm9zEhsKCWdlcmFkb19lbRgBIAEoCVIIZ2VyYWRvRW0SKg'
        'oFcGljb3MYAiADKAsyFC5hcmVzdGEuUGljb1BhcmNlaXJvUgVwaWNvcw==');
