// This is a generated file - do not edit.
//
// Generated from croqui.proto.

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

@$core.Deprecated('Use tipoConteudoDescriptor instead')
const TipoConteudo$json = {
  '1': 'TipoConteudo',
  '4': [TipoConteudo_Enum$json],
};

@$core.Deprecated('Use tipoConteudoDescriptor instead')
const TipoConteudo_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'INLINE', '2': 1},
    {'1': 'CAMINHO', '2': 2},
  ],
};

/// Descriptor for `TipoConteudo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tipoConteudoDescriptor = $convert.base64Decode(
    'CgxUaXBvQ29udGV1ZG8iLwoERW51bRIOCgpJTkRFRklOSURPEAASCgoGSU5MSU5FEAESCwoHQ0'
    'FNSU5ITxAC');

@$core.Deprecated('Use campoFormatoUiDescriptor instead')
const CampoFormatoUi$json = {
  '1': 'CampoFormatoUi',
  '4': [CampoFormatoUi_Enum$json],
};

@$core.Deprecated('Use campoFormatoUiDescriptor instead')
const CampoFormatoUi_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'INLINE', '2': 1},
    {'1': 'INVISIVEL', '2': 2},
    {'1': 'TEXTO_CURTO', '2': 3},
    {'1': 'TEXTO_LONGO', '2': 4},
    {'1': 'MARKDOWN', '2': 5},
    {'1': 'LATITUDE_E7', '2': 6},
    {'1': 'LONGITUDE_E7', '2': 7},
    {'1': 'IMAGEM', '2': 8},
    {'1': 'NOME_ARQUIVO', '2': 9},
  ],
};

/// Descriptor for `CampoFormatoUi`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List campoFormatoUiDescriptor = $convert.base64Decode(
    'Cg5DYW1wb0Zvcm1hdG9VaSKiAQoERW51bRIOCgpJTkRFRklOSURPEAASCgoGSU5MSU5FEAESDQ'
    'oJSU5WSVNJVkVMEAISDwoLVEVYVE9fQ1VSVE8QAxIPCgtURVhUT19MT05HTxAEEgwKCE1BUktE'
    'T1dOEAUSDwoLTEFUSVRVREVfRTcQBhIQCgxMT05HSVRVREVfRTcQBxIKCgZJTUFHRU0QCBIQCg'
    'xOT01FX0FSUVVJVk8QCQ==');

@$core.Deprecated('Use mensagemFormatoUiDescriptor instead')
const MensagemFormatoUi$json = {
  '1': 'MensagemFormatoUi',
  '4': [MensagemFormatoUi_Enum$json],
};

@$core.Deprecated('Use mensagemFormatoUiDescriptor instead')
const MensagemFormatoUi_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'SEPARADO', '2': 1},
    {'1': 'INLINE', '2': 2},
    {'1': 'ONEOF', '2': 3},
    {'1': 'INVISIVEL', '2': 4},
    {'1': 'ONEOF_CONTEUDO', '2': 5},
    {'1': 'MAPA', '2': 6},
    {'1': 'COORDENADA', '2': 7},
    {'1': 'TRANSPARENTE', '2': 8},
  ],
};

/// Descriptor for `MensagemFormatoUi`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mensagemFormatoUiDescriptor = $convert.base64Decode(
    'ChFNZW5zYWdlbUZvcm1hdG9VaSKKAQoERW51bRIOCgpJTkRFRklOSURPEAASDAoIU0VQQVJBRE'
    '8QARIKCgZJTkxJTkUQAhIJCgVPTkVPRhADEg0KCUlOVklTSVZFTBAEEhIKDk9ORU9GX0NPTlRF'
    'VURPEAUSCAoETUFQQRAGEg4KCkNPT1JERU5BREEQBxIQCgxUUkFOU1BBUkVOVEUQCA==');

@$core.Deprecated('Use croquiDescriptor instead')
const Croqui$json = {
  '1': 'Croqui',
  '2': [
    {'1': 'uid', '3': 17, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'nome', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'nome'},
    {'1': 'cidade', '3': 19, '4': 1, '5': 9, '8': {}, '10': 'cidade'},
    {'1': 'estado', '3': 20, '4': 1, '5': 9, '8': {}, '10': 'estado'},
    {'1': 'resumo', '3': 21, '4': 1, '5': 9, '8': {}, '10': 'resumo'},
    {
      '1': 'localizacao',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.aresta.Coordenada',
      '8': {},
      '10': 'localizacao'
    },
    {
      '1': 'url_google_maps',
      '3': 23,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlGoogleMaps'
    },
    {
      '1': 'caminho_thumbnail',
      '3': 8,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'caminhoThumbnail'
    },
    {'1': 'creditos', '3': 4, '4': 3, '5': 9, '8': {}, '10': 'creditos'},
    {
      '1': 'publicar_croqui',
      '3': 16,
      '4': 1,
      '5': 8,
      '8': {},
      '10': 'publicarCroqui'
    },
    {
      '1': 'idioma_original',
      '3': 34,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'idiomaOriginal'
    },
    {
      '1': 'paginas',
      '3': 33,
      '4': 1,
      '5': 11,
      '6': '.aresta.PaginasCroqui',
      '8': {},
      '10': 'paginas'
    },
    {
      '1': 'mapas_gerais',
      '3': 24,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoMapas',
      '8': {},
      '10': 'mapasGerais'
    },
    {
      '1': 'mapa_navegacao',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoMapaNavegacao',
      '8': {},
      '10': 'mapaNavegacao'
    },
    {
      '1': 'setores_ou_grupos',
      '3': 26,
      '4': 3,
      '5': 11,
      '6': '.aresta.SetorOuGrupo',
      '10': 'setoresOuGrupos'
    },
    {'1': 'id', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'id'},
    {
      '1': 'nome_associacao',
      '3': 27,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'nomeAssociacao'
    },
    {
      '1': 'url_filiacao_associacao',
      '3': 28,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlFiliacaoAssociacao'
    },
    {
      '1': 'chave_pix_manutencao',
      '3': 29,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'chavePixManutencao'
    },
    {
      '1': 'patrocinadores',
      '3': 30,
      '4': 3,
      '5': 11,
      '6': '.aresta.Patrocinador',
      '8': {},
      '10': 'patrocinadores'
    },
    {
      '1': 'revisado_manualmente',
      '3': 9,
      '4': 1,
      '5': 8,
      '8': {},
      '10': 'revisadoManualmente'
    },
    {
      '1': 'revisado_bounding_circle',
      '3': 11,
      '4': 1,
      '5': 8,
      '8': {},
      '10': 'revisadoBoundingCircle'
    },
    {
      '1': 'status_desenho_extraivel',
      '3': 13,
      '4': 1,
      '5': 14,
      '6': '.aresta.Croqui.StatusDesenhoExtraivel.Enum',
      '8': {},
      '10': 'statusDesenhoExtraivel'
    },
    {
      '1': 'precomputados',
      '3': 31,
      '4': 1,
      '5': 11,
      '6': '.aresta.PrecomputadosCroqui',
      '8': {},
      '10': 'precomputados'
    },
    {
      '1': 'malha_estrada',
      '3': 32,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoMalhaEstrada',
      '8': {},
      '10': 'malhaEstrada'
    },
    {
      '1': 'curadoria_betas',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoCuradoriaBetas',
      '8': {},
      '10': 'curadoriaBetas'
    },
    {
      '1': 'arquivos_externos',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.aresta.ArquivoExterno',
      '8': {},
      '10': 'arquivosExternos'
    },
    {
      '1': 'ultima_migracao',
      '3': 15,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'ultimaMigracao'
    },
    {
      '1': 'descricao',
      '3': 3,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'descricao',
    },
    {
      '1': 'picos',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.aresta.Pico',
      '8': {'3': true},
      '10': 'picos',
    },
    {
      '1': 'botoes',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.aresta.Botao',
      '8': {'3': true},
      '10': 'botoes',
    },
  ],
  '3': [Croqui_StatusDesenhoExtraivel$json],
  '5': [
    {'1': 1000, '2': 536870912},
  ],
  '6': [
    {
      '1': 'ext_metadados_arquivo',
      '2': '.aresta.Croqui',
      '3': 1000,
      '4': 1,
      '5': 11,
      '6': '.aresta.MetadadosArquivoNoEditor',
      '10': 'extMetadadosArquivo'
    },
  ],
  '9': [
    {'1': 5, '2': 6},
    {'1': 10, '2': 11},
    {'1': 12, '2': 13},
  ],
};

@$core.Deprecated('Use croquiDescriptor instead')
const Croqui_StatusDesenhoExtraivel$json = {
  '1': 'StatusDesenhoExtraivel',
  '4': [Croqui_StatusDesenhoExtraivel_Enum$json],
};

@$core.Deprecated('Use croquiDescriptor instead')
const Croqui_StatusDesenhoExtraivel_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'NAO_TEM_DESENHO', '2': 1, '3': {}},
    {'1': 'TEM_DESENHO_MAS_NAO_EXTRAIDO', '2': 2, '3': {}},
    {'1': 'DESENHO_EXTRAIDO', '2': 3, '3': {}},
  ],
};

/// Descriptor for `Croqui`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List croquiDescriptor = $convert.base64Decode(
    'CgZDcm9xdWkSFgoDdWlkGBEgASgJQgSwtRgCUgN1aWQSGAoEbm9tZRgCIAEoCUIEwLUYAVIEbm'
    '9tZRIiCgZjaWRhZGUYEyABKAlCCpK1GAZDaWRhZGVSBmNpZGFkZRIiCgZlc3RhZG8YFCABKAlC'
    'CpK1GAZFc3RhZG9SBmVzdGFkbxImCgZyZXN1bW8YFSABKAlCDpK1GAZSZXN1bW+wtRgEUgZyZX'
    'N1bW8SRwoLbG9jYWxpemFjYW8YFiABKAsyEi5hcmVzdGEuQ29vcmRlbmFkYUIRkrUYDUxvY2Fs'
    'aXphw6fDo29SC2xvY2FsaXphY2FvEjsKD3VybF9nb29nbGVfbWFwcxgXIAEoCUITkrUYD1VSTC'
    'BHb29nbGUgTWFwc1INdXJsR29vZ2xlTWFwcxJpChFjYW1pbmhvX3RodW1ibmFpbBgIIAEoCUI8'
    'irUYCmltYWdlL3dlYnCStRgQVGh1bWJuYWlsIC8gQ2FwYZi1GAKwtRgI4rUYDnRodW1ibmFpbC'
    '53ZWJwUhBjYW1pbmhvVGh1bWJuYWlsEikKCGNyZWRpdG9zGAQgAygJQg2StRgJQ3LDqWRpdG9z'
    'UghjcmVkaXRvcxJnCg9wdWJsaWNhcl9jcm9xdWkYECABKAhCPpK1GA9QdWJsaWNhciBDcm9xdW'
    'nKtRgOTsOjbyBpbmZvcm1hZG/StRgJUHVibGljYWRv2rUYCFJhc2N1bmhvUg5wdWJsaWNhckNy'
    'b3F1aRI8Cg9pZGlvbWFfb3JpZ2luYWwYIiABKAlCE5K1GA9JZGlvbWEgT3JpZ2luYWxSDmlkaW'
    '9tYU9yaWdpbmFsEkcKB3BhZ2luYXMYISABKAsyFS5hcmVzdGEuUGFnaW5hc0Nyb3F1aUIWkrUY'
    'ElDDoWdpbmFzIGRvIENyb3F1aVIHcGFnaW5hcxJJCgxtYXBhc19nZXJhaXMYGCABKAsyFC5hcm'
    'VzdGEuQXJxdWl2b01hcGFzQhCStRgMTWFwYXMgR2VyYWlzUgttYXBhc0dlcmFpcxJcCg5tYXBh'
    'X25hdmVnYWNhbxgZIAEoCzIcLmFyZXN0YS5BcnF1aXZvTWFwYU5hdmVnYWNhb0IXkrUYE01hcG'
    'EgZGUgTmF2ZWdhw6fDo29SDW1hcGFOYXZlZ2FjYW8SQAoRc2V0b3Jlc19vdV9ncnVwb3MYGiAD'
    'KAsyFC5hcmVzdGEuU2V0b3JPdUdydXBvUg9zZXRvcmVzT3VHcnVwb3MSFAoCaWQYASABKAlCBO'
    'i1GAFSAmlkEkUKD25vbWVfYXNzb2NpYWNhbxgbIAEoCUIckrUYFE5vbWUgZGEgQXNzb2NpYcOn'
    'w6Nv6LUYAVIObm9tZUFzc29jaWFjYW8SUQoXdXJsX2ZpbGlhY2FvX2Fzc29jaWFjYW8YHCABKA'
    'lCGZK1GBFVUkwgZGUgRmlsaWHDp8Ojb+i1GAFSFXVybEZpbGlhY2FvQXNzb2NpYWNhbxJVChRj'
    'aGF2ZV9waXhfbWFudXRlbmNhbxgdIAEoCUIjkrUYG0NoYXZlIFBpeCBwYXJhIE1hbnV0ZW7Dp8'
    'Ojb+i1GAFSEmNoYXZlUGl4TWFudXRlbmNhbxJCCg5wYXRyb2NpbmFkb3JlcxgeIAMoCzIULmFy'
    'ZXN0YS5QYXRyb2NpbmFkb3JCBOi1GAFSDnBhdHJvY2luYWRvcmVzEn4KFHJldmlzYWRvX21hbn'
    'VhbG1lbnRlGAkgASgIQkuStRgUUmV2aXNhZG8gTWFudWFsbWVudGXKtRgOTsOjbyBpbmZvcm1h'
    'ZG/StRgIUmV2aXNhZG/atRgNTsOjbyByZXZpc2Fkb+i1GAFSE3JldmlzYWRvTWFudWFsbWVudG'
    'USiQEKGHJldmlzYWRvX2JvdW5kaW5nX2NpcmNsZRgLIAEoCEJPkrUYGFJldmlzYWRvIEJvdW5k'
    'aW5nIENpcmNsZcq1GA5Ow6NvIGluZm9ybWFkb9K1GAhSZXZpc2Fkb9q1GA1Ow6NvIHJldmlzYW'
    'Rv6LUYAVIWcmV2aXNhZG9Cb3VuZGluZ0NpcmNsZRJqChhzdGF0dXNfZGVzZW5ob19leHRyYWl2'
    'ZWwYDSABKA4yKi5hcmVzdGEuQ3JvcXVpLlN0YXR1c0Rlc2VuaG9FeHRyYWl2ZWwuRW51bUIE6L'
    'UYAVIWc3RhdHVzRGVzZW5ob0V4dHJhaXZlbBJHCg1wcmVjb21wdXRhZG9zGB8gASgLMhsuYXJl'
    'c3RhLlByZWNvbXB1dGFkb3NDcm9xdWlCBLC1GAJSDXByZWNvbXB1dGFkb3MSRgoNbWFsaGFfZX'
    'N0cmFkYRggIAEoCzIbLmFyZXN0YS5BcnF1aXZvTWFsaGFFc3RyYWRhQgSwtRgCUgxtYWxoYUVz'
    'dHJhZGESTAoPY3VyYWRvcmlhX2JldGFzGBIgASgLMh0uYXJlc3RhLkFycXVpdm9DdXJhZG9yaW'
    'FCZXRhc0IEsLUYAlIOY3VyYWRvcmlhQmV0YXMSSQoRYXJxdWl2b3NfZXh0ZXJub3MYByADKAsy'
    'Fi5hcmVzdGEuQXJxdWl2b0V4dGVybm9CBLC1GAJSEGFycXVpdm9zRXh0ZXJub3MSLQoPdWx0aW'
    '1hX21pZ3JhY2FvGA8gASgFQgSwtRgCUg51bHRpbWFNaWdyYWNhbxIkCglkZXNjcmljYW8YAyAB'
    'KAlCBhgBsLUYAlIJZGVzY3JpY2FvEioKBXBpY29zGAYgAygLMgwuYXJlc3RhLlBpY29CBhgBsL'
    'UYAlIFcGljb3MSLQoGYm90b2VzGA4gAygLMg0uYXJlc3RhLkJvdGFvQgYYAbC1GAJSBmJvdG9l'
    'cxrUAQoWU3RhdHVzRGVzZW5ob0V4dHJhaXZlbCK5AQoERW51bRIOCgpJTkRFRklOSURPEAASKQ'
    'oPTkFPX1RFTV9ERVNFTkhPEAEaFIq1GBBOw6NvIHRlbSBkZXNlbmhvEkkKHFRFTV9ERVNFTkhP'
    'X01BU19OQU9fRVhUUkFJRE8QAhonirUYI1RlbSBkZXNlbmhvLCBtYXMgbsOjbyBmb2kgZXh0cm'
    'HDrWRvEisKEERFU0VOSE9fRVhUUkFJRE8QAxoVirUYEURlc2VuaG8gZXh0cmHDrWRvKgkI6AcQ'
    'gICAgAIyZQoVZXh0X21ldGFkYWRvc19hcnF1aXZvEg4uYXJlc3RhLkNyb3F1aRjoByABKAsyIC'
    '5hcmVzdGEuTWV0YWRhZG9zQXJxdWl2b05vRWRpdG9yUhNleHRNZXRhZGFkb3NBcnF1aXZvSgQI'
    'BRAGSgQIChALSgQIDBAN');

@$core.Deprecated('Use paginaTextoDescriptor instead')
const PaginaTexto$json = {
  '1': 'PaginaTexto',
  '2': [
    {'1': 'uid', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'titulo', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'titulo'},
    {'1': 'subtitulo', '3': 3, '4': 1, '5': 9, '8': {}, '10': 'subtitulo'},
    {
      '1': 'conteudo',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoMarkdown',
      '8': {},
      '10': 'conteudo'
    },
  ],
  '7': {},
};

/// Descriptor for `PaginaTexto`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paginaTextoDescriptor = $convert.base64Decode(
    'CgtQYWdpbmFUZXh0bxIWCgN1aWQYASABKAlCBLC1GAJSA3VpZBInCgZ0aXR1bG8YAiABKAlCD5'
    'K1GAdUw610dWxvwLUYAVIGdGl0dWxvEiwKCXN1YnRpdHVsbxgDIAEoCUIOkrUYClN1YnTDrXR1'
    'bG9SCXN1YnRpdHVsbxJCCghjb250ZXVkbxgEIAEoCzIXLmFyZXN0YS5BcnF1aXZvTWFya2Rvd2'
    '5CDZK1GAlDb250ZcO6ZG9SCGNvbnRldWRvOg+KtRgHUMOhZ2luYZC1GAE=');

@$core.Deprecated('Use secaoPaginasDescriptor instead')
const SecaoPaginas$json = {
  '1': 'SecaoPaginas',
  '2': [
    {
      '1': 'conteudo',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoMarkdown',
      '8': {},
      '10': 'conteudo'
    },
    {
      '1': 'subpaginas',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.aresta.PaginaTexto',
      '8': {},
      '10': 'subpaginas'
    },
  ],
  '7': {},
};

/// Descriptor for `SecaoPaginas`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List secaoPaginasDescriptor = $convert.base64Decode(
    'CgxTZWNhb1BhZ2luYXMSTQoIY29udGV1ZG8YASABKAsyFy5hcmVzdGEuQXJxdWl2b01hcmtkb3'
    'duQhiStRgUQ29udGXDumRvIGRhIFNlw6fDo29SCGNvbnRldWRvEkQKCnN1YnBhZ2luYXMYAiAD'
    'KAsyEy5hcmVzdGEuUGFnaW5hVGV4dG9CD5K1GAtTdWJww6FnaW5hc1IKc3VicGFnaW5hczoPir'
    'UYB1Nlw6fDo2+QtRgB');

@$core.Deprecated('Use paginasCroquiDescriptor instead')
const PaginasCroqui$json = {
  '1': 'PaginasCroqui',
  '2': [
    {
      '1': 'regras',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.aresta.SecaoPaginas',
      '8': {},
      '10': 'regras'
    },
    {
      '1': 'explorar',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.aresta.SecaoPaginas',
      '8': {},
      '10': 'explorar'
    },
    {
      '1': 'comunidade',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.aresta.SecaoPaginas',
      '8': {},
      '10': 'comunidade'
    },
  ],
  '7': {},
  '9': [
    {'1': 1, '2': 2},
    {'1': 2, '2': 3},
    {'1': 3, '2': 4},
    {'1': 4, '2': 5},
  ],
  '10': ['capa'],
};

/// Descriptor for `PaginasCroqui`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paginasCroquiDescriptor = $convert.base64Decode(
    'Cg1QYWdpbmFzQ3JvcXVpEjgKBnJlZ3JhcxgFIAEoCzIULmFyZXN0YS5TZWNhb1BhZ2luYXNCCp'
    'K1GAZSZWdyYXNSBnJlZ3JhcxI+CghleHBsb3JhchgGIAEoCzIULmFyZXN0YS5TZWNhb1BhZ2lu'
    'YXNCDJK1GAhFeHBsb3JhclIIZXhwbG9yYXISRAoKY29tdW5pZGFkZRgHIAEoCzIULmFyZXN0YS'
    '5TZWNhb1BhZ2luYXNCDpK1GApDb211bmlkYWRlUgpjb211bmlkYWRlOhqKtRgSUMOhZ2luYXMg'
    'ZG8gQ3JvcXVpkLUYCEoECAEQAkoECAIQA0oECAMQBEoECAQQBVIEY2FwYQ==');

@$core.Deprecated('Use botaoDescriptor instead')
const Botao$json = {
  '1': 'Botao',
  '2': [
    {'1': 'uid', '3': 3, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'texto', '3': 1, '4': 1, '5': 9, '10': 'texto'},
    {
      '1': 'destino',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.DestinoBotao',
      '10': 'destino'
    },
  ],
  '7': {'3': true},
};

/// Descriptor for `Botao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List botaoDescriptor = $convert.base64Decode(
    'CgVCb3RhbxIWCgN1aWQYAyABKAlCBLC1GAJSA3VpZBIUCgV0ZXh0bxgBIAEoCVIFdGV4dG8SLg'
    'oHZGVzdGlubxgCIAEoCzIULmFyZXN0YS5EZXN0aW5vQm90YW9SB2Rlc3Rpbm86BhgBkLUYBA==');

@$core.Deprecated('Use destinoBotaoDescriptor instead')
const DestinoBotao$json = {
  '1': 'DestinoBotao',
  '2': [
    {
      '1': 'secao_textual',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoMarkdown',
      '9': 0,
      '10': 'secaoTextual'
    },
  ],
  '7': {'3': true},
  '8': [
    {'1': 'destino'},
  ],
};

/// Descriptor for `DestinoBotao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List destinoBotaoDescriptor = $convert.base64Decode(
    'CgxEZXN0aW5vQm90YW8SPgoNc2VjYW9fdGV4dHVhbBgBIAEoCzIXLmFyZXN0YS5BcnF1aXZvTW'
    'Fya2Rvd25IAFIMc2VjYW9UZXh0dWFsOgYYAZC1GARCCQoHZGVzdGlubw==');

@$core.Deprecated('Use arquivoExternoDescriptor instead')
const ArquivoExterno$json = {
  '1': 'ArquivoExterno',
  '2': [
    {'1': 'caminho', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'caminho'},
    {'1': 'checksum_sha256', '3': 2, '4': 1, '5': 9, '10': 'checksumSha256'},
  ],
  '7': {},
};

/// Descriptor for `ArquivoExterno`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List arquivoExternoDescriptor = $convert.base64Decode(
    'Cg5BcnF1aXZvRXh0ZXJubxIeCgdjYW1pbmhvGAEgASgJQgSYtRgCUgdjYW1pbmhvEicKD2NoZW'
    'Nrc3VtX3NoYTI1NhgCIAEoCVIOY2hlY2tzdW1TaGEyNTY6BJC1GAQ=');

@$core.Deprecated('Use metadadosArquivoNoEditorDescriptor instead')
const MetadadosArquivoNoEditor$json = {
  '1': 'MetadadosArquivoNoEditor',
  '2': [
    {
      '1': 'caminho_original',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'caminhoOriginal'
    },
    {'1': 'caminho_novo', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'caminhoNovo'},
    {
      '1': 'dados_json_originais',
      '3': 4,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dadosJsonOriginais'
    },
  ],
  '9': [
    {'1': 3, '2': 4},
  ],
};

/// Descriptor for `MetadadosArquivoNoEditor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List metadadosArquivoNoEditorDescriptor = $convert.base64Decode(
    'ChhNZXRhZGFkb3NBcnF1aXZvTm9FZGl0b3ISLwoQY2FtaW5ob19vcmlnaW5hbBgBIAEoCUIEsL'
    'UYAlIPY2FtaW5ob09yaWdpbmFsEjoKDGNhbWluaG9fbm92bxgCIAEoCUIXkrUYD05vbWUgZG8g'
    'YXJxdWl2b7C1GAlSC2NhbWluaG9Ob3ZvEjYKFGRhZG9zX2pzb25fb3JpZ2luYWlzGAQgASgJQg'
    'SwtRgCUhJkYWRvc0pzb25PcmlnaW5haXNKBAgDEAQ=');

@$core.Deprecated('Use arquivoMarkdownDescriptor instead')
const ArquivoMarkdown$json = {
  '1': 'ArquivoMarkdown',
  '2': [
    {'1': 'caminho', '3': 2, '4': 1, '5': 9, '8': {}, '9': 0, '10': 'caminho'},
    {
      '1': 'conteudo',
      '3': 3,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 0,
      '10': 'conteudo'
    },
  ],
  '5': [
    {'1': 1000, '2': 536870912},
  ],
  '6': [
    {
      '1': 'ext_metadados_arquivo',
      '2': '.aresta.ArquivoMarkdown',
      '3': 1000,
      '4': 1,
      '5': 11,
      '6': '.aresta.MetadadosArquivoNoEditor',
      '10': 'extMetadadosArquivo'
    },
  ],
  '7': {},
  '8': [
    {'1': 'arquivo'},
  ],
  '9': [
    {'1': 1, '2': 2},
  ],
};

/// Descriptor for `ArquivoMarkdown`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List arquivoMarkdownDescriptor = $convert.base64Decode(
    'Cg9BcnF1aXZvTWFya2Rvd24SNQoHY2FtaW5obxgCIAEoCUIZirUYDXRleHQvbWFya2Rvd26YtR'
    'gCuLUYAUgAUgdjYW1pbmhvEjcKCGNvbnRldWRvGAMgASgJQhmKtRgNdGV4dC9tYXJrZG93bpi1'
    'GAGwtRgFSABSCGNvbnRldWRvKgkI6AcQgICAgAIybgoVZXh0X21ldGFkYWRvc19hcnF1aXZvEh'
    'cuYXJlc3RhLkFycXVpdm9NYXJrZG93bhjoByABKAsyIC5hcmVzdGEuTWV0YWRhZG9zQXJxdWl2'
    'b05vRWRpdG9yUhNleHRNZXRhZGFkb3NBcnF1aXZvOgSQtRgFQgkKB2FycXVpdm9KBAgBEAI=');

@$core.Deprecated('Use precomputadosSetorDescriptor instead')
const PrecomputadosSetor$json = {
  '1': 'PrecomputadosSetor',
  '2': [
    {'1': 'total_escaladas', '3': 1, '4': 1, '5': 5, '10': 'totalEscaladas'},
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
  ],
  '7': {},
};

/// Descriptor for `PrecomputadosSetor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List precomputadosSetorDescriptor = $convert.base64Decode(
    'ChJQcmVjb21wdXRhZG9zU2V0b3ISJwoPdG90YWxfZXNjYWxhZGFzGAEgASgFUg50b3RhbEVzY2'
    'FsYWRhcxIpChB0b3RhbF9lc3BvcnRpdmFzGAQgASgFUg90b3RhbEVzcG9ydGl2YXMSIQoMdG90'
    'YWxfbW92ZWlzGAUgASgFUgt0b3RhbE1vdmVpcxIlCg50b3RhbF9ib3VsZGVycxgGIAEoBVINdG'
    '90YWxCb3VsZGVycxI4Chh0b3RhbF9tdWx0aXBsYXNfZW5maWFkYXMYByABKAVSFnRvdGFsTXVs'
    'dGlwbGFzRW5maWFkYXMSJwoPdG90YWxfaGlnaGxpbmVzGAggASgFUg50b3RhbEhpZ2hsaW5lcz'
    'oEkLUYBA==');

@$core.Deprecated('Use precomputadosGrupoDescriptor instead')
const PrecomputadosGrupo$json = {
  '1': 'PrecomputadosGrupo',
  '2': [
    {'1': 'total_escaladas', '3': 1, '4': 1, '5': 5, '10': 'totalEscaladas'},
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
  ],
  '7': {},
};

/// Descriptor for `PrecomputadosGrupo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List precomputadosGrupoDescriptor = $convert.base64Decode(
    'ChJQcmVjb21wdXRhZG9zR3J1cG8SJwoPdG90YWxfZXNjYWxhZGFzGAEgASgFUg50b3RhbEVzY2'
    'FsYWRhcxIpChB0b3RhbF9lc3BvcnRpdmFzGAQgASgFUg90b3RhbEVzcG9ydGl2YXMSIQoMdG90'
    'YWxfbW92ZWlzGAUgASgFUgt0b3RhbE1vdmVpcxIlCg50b3RhbF9ib3VsZGVycxgGIAEoBVINdG'
    '90YWxCb3VsZGVycxI4Chh0b3RhbF9tdWx0aXBsYXNfZW5maWFkYXMYByABKAVSFnRvdGFsTXVs'
    'dGlwbGFzRW5maWFkYXMSJwoPdG90YWxfaGlnaGxpbmVzGAggASgFUg50b3RhbEhpZ2hsaW5lcz'
    'oEkLUYBA==');

@$core.Deprecated('Use precomputadosCroquiDescriptor instead')
const PrecomputadosCroqui$json = {
  '1': 'PrecomputadosCroqui',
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
  ],
  '7': {},
};

/// Descriptor for `PrecomputadosCroqui`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List precomputadosCroquiDescriptor = $convert.base64Decode(
    'ChNQcmVjb21wdXRhZG9zQ3JvcXVpEicKD3RvdGFsX2VzY2FsYWRhcxgBIAEoBVIOdG90YWxFc2'
    'NhbGFkYXMSIwoNdG90YWxfc2V0b3JlcxgCIAEoBVIMdG90YWxTZXRvcmVzEiEKDHRvdGFsX2dy'
    'dXBvcxgDIAEoBVILdG90YWxHcnVwb3MSKQoQdG90YWxfZXNwb3J0aXZhcxgEIAEoBVIPdG90YW'
    'xFc3BvcnRpdmFzEiEKDHRvdGFsX21vdmVpcxgFIAEoBVILdG90YWxNb3ZlaXMSJQoOdG90YWxf'
    'Ym91bGRlcnMYBiABKAVSDXRvdGFsQm91bGRlcnMSOAoYdG90YWxfbXVsdGlwbGFzX2VuZmlhZG'
    'FzGAcgASgFUhZ0b3RhbE11bHRpcGxhc0VuZmlhZGFzEicKD3RvdGFsX2hpZ2hsaW5lcxgIIAEo'
    'BVIOdG90YWxIaWdobGluZXM6BJC1GAQ=');

@$core.Deprecated('Use noMalhaEstradaDescriptor instead')
const NoMalhaEstrada$json = {
  '1': 'NoMalhaEstrada',
  '2': [
    {'1': 'no_osm_id', '3': 1, '4': 1, '5': 3, '10': 'noOsmId'},
    {'1': 'latitude_e7', '3': 2, '4': 1, '5': 17, '10': 'latitudeE7'},
    {'1': 'longitude_e7', '3': 3, '4': 1, '5': 17, '10': 'longitudeE7'},
    {'1': 'distancia_metros', '3': 4, '4': 1, '5': 5, '10': 'distanciaMetros'},
    {'1': 'na_borda', '3': 5, '4': 1, '5': 8, '10': 'naBorda'},
    {'1': 'duracao_minutos', '3': 6, '4': 1, '5': 5, '10': 'duracaoMinutos'},
  ],
  '7': {},
};

/// Descriptor for `NoMalhaEstrada`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List noMalhaEstradaDescriptor = $convert.base64Decode(
    'Cg5Ob01hbGhhRXN0cmFkYRIaCglub19vc21faWQYASABKANSB25vT3NtSWQSHwoLbGF0aXR1ZG'
    'VfZTcYAiABKBFSCmxhdGl0dWRlRTcSIQoMbG9uZ2l0dWRlX2U3GAMgASgRUgtsb25naXR1ZGVF'
    'NxIpChBkaXN0YW5jaWFfbWV0cm9zGAQgASgFUg9kaXN0YW5jaWFNZXRyb3MSGQoIbmFfYm9yZG'
    'EYBSABKAhSB25hQm9yZGESJwoPZHVyYWNhb19taW51dG9zGAYgASgFUg5kdXJhY2FvTWludXRv'
    'czoEkLUYBA==');

@$core.Deprecated('Use malhaEstradaDescriptor instead')
const MalhaEstrada$json = {
  '1': 'MalhaEstrada',
  '2': [
    {
      '1': 'latitude_referencia_e7',
      '3': 1,
      '4': 1,
      '5': 17,
      '10': 'latitudeReferenciaE7'
    },
    {
      '1': 'longitude_referencia_e7',
      '3': 2,
      '4': 1,
      '5': 17,
      '10': 'longitudeReferenciaE7'
    },
    {
      '1': 'nos',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.aresta.NoMalhaEstrada',
      '10': 'nos'
    },
    {'1': 'versao', '3': 4, '4': 1, '5': 5, '10': 'versao'},
  ],
  '7': {},
};

/// Descriptor for `MalhaEstrada`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List malhaEstradaDescriptor = $convert.base64Decode(
    'CgxNYWxoYUVzdHJhZGESNAoWbGF0aXR1ZGVfcmVmZXJlbmNpYV9lNxgBIAEoEVIUbGF0aXR1ZG'
    'VSZWZlcmVuY2lhRTcSNgoXbG9uZ2l0dWRlX3JlZmVyZW5jaWFfZTcYAiABKBFSFWxvbmdpdHVk'
    'ZVJlZmVyZW5jaWFFNxIoCgNub3MYAyADKAsyFi5hcmVzdGEuTm9NYWxoYUVzdHJhZGFSA25vcx'
    'IWCgZ2ZXJzYW8YBCABKAVSBnZlcnNhbzoEkLUYBA==');

@$core.Deprecated('Use picoDescriptor instead')
const Pico$json = {
  '1': 'Pico',
  '2': [
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'nome'},
    {'1': 'descricao', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {'1': 'cidade', '3': 14, '4': 1, '5': 9, '8': {}, '10': 'cidade'},
    {'1': 'estado', '3': 3, '4': 1, '5': 9, '10': 'estado'},
    {
      '1': 'localizacao',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.aresta.Coordenada',
      '8': {},
      '10': 'localizacao'
    },
    {
      '1': 'url_google_maps',
      '3': 5,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlGoogleMaps'
    },
    {
      '1': 'nome_associacao',
      '3': 6,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'nomeAssociacao'
    },
    {
      '1': 'url_filiacao_associacao',
      '3': 7,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlFiliacaoAssociacao'
    },
    {
      '1': 'chave_pix_manutencao',
      '3': 8,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'chavePixManutencao'
    },
    {
      '1': 'patrocinadores',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.aresta.Patrocinador',
      '8': {},
      '10': 'patrocinadores'
    },
    {
      '1': 'setores_ou_grupos',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.aresta.SetorOuGrupo',
      '10': 'setoresOuGrupos'
    },
    {
      '1': 'mapas_gerais',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoMapas',
      '8': {},
      '10': 'mapasGerais'
    },
    {
      '1': 'precomputados',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.aresta.PrecomputadosCroqui',
      '8': {},
      '10': 'precomputados'
    },
    {
      '1': 'malha_estrada',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoMalhaEstrada',
      '8': {},
      '10': 'malhaEstrada'
    },
    {
      '1': 'mapa_navegacao',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoMapaNavegacao',
      '8': {},
      '10': 'mapaNavegacao'
    },
  ],
  '7': {'3': true},
  '9': [
    {'1': 10, '2': 11},
  ],
};

/// Descriptor for `Pico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List picoDescriptor = $convert.base64Decode(
    'CgRQaWNvEhgKBG5vbWUYASABKAlCBMC1GAFSBG5vbWUSIgoJZGVzY3JpY2FvGAIgASgJQgSotR'
    'gBUglkZXNjcmljYW8SIgoGY2lkYWRlGA4gASgJQgqStRgGQ2lkYWRlUgZjaWRhZGUSFgoGZXN0'
    'YWRvGAMgASgJUgZlc3RhZG8SRwoLbG9jYWxpemFjYW8YBCABKAsyEi5hcmVzdGEuQ29vcmRlbm'
    'FkYUIRkrUYDUxvY2FsaXphw6fDo29SC2xvY2FsaXphY2FvEjsKD3VybF9nb29nbGVfbWFwcxgF'
    'IAEoCUITkrUYD1VSTCBHb29nbGUgTWFwc1INdXJsR29vZ2xlTWFwcxItCg9ub21lX2Fzc29jaW'
    'FjYW8YBiABKAlCBOi1GAFSDm5vbWVBc3NvY2lhY2FvElEKF3VybF9maWxpYWNhb19hc3NvY2lh'
    'Y2FvGAcgASgJQhmStRgRVVJMIGRlIEZpbGlhw6fDo2/otRgBUhV1cmxGaWxpYWNhb0Fzc29jaW'
    'FjYW8SVQoUY2hhdmVfcGl4X21hbnV0ZW5jYW8YCCABKAlCI5K1GBtDaGF2ZSBQaXggcGFyYSBN'
    'YW51dGVuw6fDo2/otRgBUhJjaGF2ZVBpeE1hbnV0ZW5jYW8SQgoOcGF0cm9jaW5hZG9yZXMYCS'
    'ADKAsyFC5hcmVzdGEuUGF0cm9jaW5hZG9yQgTotRgBUg5wYXRyb2NpbmFkb3JlcxJAChFzZXRv'
    'cmVzX291X2dydXBvcxgLIAMoCzIULmFyZXN0YS5TZXRvck91R3J1cG9SD3NldG9yZXNPdUdydX'
    'BvcxJJCgxtYXBhc19nZXJhaXMYDCABKAsyFC5hcmVzdGEuQXJxdWl2b01hcGFzQhCStRgMTWFw'
    'YXMgR2VyYWlzUgttYXBhc0dlcmFpcxJHCg1wcmVjb21wdXRhZG9zGA0gASgLMhsuYXJlc3RhLl'
    'ByZWNvbXB1dGFkb3NDcm9xdWlCBLC1GAJSDXByZWNvbXB1dGFkb3MSRgoNbWFsaGFfZXN0cmFk'
    'YRgPIAEoCzIbLmFyZXN0YS5BcnF1aXZvTWFsaGFFc3RyYWRhQgSwtRgCUgxtYWxoYUVzdHJhZG'
    'ESXAoObWFwYV9uYXZlZ2FjYW8YECABKAsyHC5hcmVzdGEuQXJxdWl2b01hcGFOYXZlZ2FjYW9C'
    'F5K1GBNNYXBhIGRlIE5hdmVnYcOnw6NvUg1tYXBhTmF2ZWdhY2FvOgYYAZC1GARKBAgKEAs=');

@$core.Deprecated('Use arquivoMapaNavegacaoDescriptor instead')
const ArquivoMapaNavegacao$json = {
  '1': 'ArquivoMapaNavegacao',
  '2': [
    {'1': 'caminho', '3': 1, '4': 1, '5': 9, '8': {}, '9': 0, '10': 'caminho'},
    {
      '1': 'conteudo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.MapaNavegacao',
      '8': {},
      '9': 0,
      '10': 'conteudo'
    },
  ],
  '5': [
    {'1': 1000, '2': 536870912},
  ],
  '6': [
    {
      '1': 'ext_metadados_arquivo',
      '2': '.aresta.ArquivoMapaNavegacao',
      '3': 1000,
      '4': 1,
      '5': 11,
      '6': '.aresta.MetadadosArquivoNoEditor',
      '10': 'extMetadadosArquivo'
    },
  ],
  '7': {},
  '8': [
    {'1': 'arquivo'},
  ],
};

/// Descriptor for `ArquivoMapaNavegacao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List arquivoMapaNavegacaoDescriptor = $convert.base64Decode(
    'ChRBcnF1aXZvTWFwYU5hdmVnYWNhbxJSCgdjYW1pbmhvGAEgASgJQjaKtRgSYXBwbGljYXRpb2'
    '4veC15YW1smLUYAqK1GBRhcmVzdGEuTWFwYU5hdmVnYWNhb7i1GAFIAFIHY2FtaW5obxI5Cghj'
    'b250ZXVkbxgCIAEoCzIVLmFyZXN0YS5NYXBhTmF2ZWdhY2FvQgSYtRgBSABSCGNvbnRldWRvKg'
    'kI6AcQgICAgAIycwoVZXh0X21ldGFkYWRvc19hcnF1aXZvEhwuYXJlc3RhLkFycXVpdm9NYXBh'
    'TmF2ZWdhY2FvGOgHIAEoCzIgLmFyZXN0YS5NZXRhZGFkb3NBcnF1aXZvTm9FZGl0b3JSE2V4dE'
    '1ldGFkYWRvc0FycXVpdm86BJC1GAVCCQoHYXJxdWl2bw==');

@$core.Deprecated('Use mapaNavegacaoDescriptor instead')
const MapaNavegacao$json = {
  '1': 'MapaNavegacao',
  '2': [
    {
      '1': 'trechos',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.aresta.TrechoNavegacao',
      '8': {},
      '10': 'trechos'
    },
    {
      '1': 'estacionamentos',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.aresta.Estacionamento',
      '8': {},
      '10': 'estacionamentos'
    },
    {
      '1': 'destinos',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.aresta.PontoDestinoEscalada',
      '8': {},
      '10': 'destinos'
    },
    {
      '1': 'marcos',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.MarcoNavegacao',
      '8': {},
      '10': 'marcos'
    },
    {
      '1': 'base_vetorial',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoBaseVetorial',
      '8': {},
      '10': 'baseVetorial'
    },
  ],
  '7': {},
};

/// Descriptor for `MapaNavegacao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mapaNavegacaoDescriptor = $convert.base64Decode(
    'Cg1NYXBhTmF2ZWdhY2FvEj4KB3RyZWNob3MYASADKAsyFy5hcmVzdGEuVHJlY2hvTmF2ZWdhY2'
    'FvQguStRgHVHJlY2hvc1IHdHJlY2hvcxJVCg9lc3RhY2lvbmFtZW50b3MYAiADKAsyFi5hcmVz'
    'dGEuRXN0YWNpb25hbWVudG9CE5K1GA9Fc3RhY2lvbmFtZW50b3NSD2VzdGFjaW9uYW1lbnRvcx'
    'JSCghkZXN0aW5vcxgDIAMoCzIcLmFyZXN0YS5Qb250b0Rlc3Rpbm9Fc2NhbGFkYUIYkrUYFERl'
    'c3Rpbm9zIGRlIEVzY2FsYWRhUghkZXN0aW5vcxJJCgZtYXJjb3MYBCADKAsyFi5hcmVzdGEuTW'
    'FyY29OYXZlZ2FjYW9CGZK1GBVNYXJjb3MgZGUgTmF2ZWdhw6fDo29SBm1hcmNvcxJGCg1iYXNl'
    'X3ZldG9yaWFsGAUgASgLMhsuYXJlc3RhLkFycXVpdm9CYXNlVmV0b3JpYWxCBLC1GAJSDGJhc2'
    'VWZXRvcmlhbDoEkLUYBg==');

@$core.Deprecated('Use modalidadeTrechoDescriptor instead')
const ModalidadeTrecho$json = {
  '1': 'ModalidadeTrecho',
  '4': [ModalidadeTrecho_Enum$json],
  '7': {},
};

@$core.Deprecated('Use modalidadeTrechoDescriptor instead')
const ModalidadeTrecho_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'ESTRADA_PAVIMENTADA', '2': 1, '3': {}},
    {'1': 'ESTRADA_TERRA', '2': 2, '3': {}},
    {'1': 'ESTRADA_4X4', '2': 3, '3': {}},
    {'1': 'TRILHA_FACIL', '2': 4, '3': {}},
    {'1': 'TRILHA_INGREME', '2': 5, '3': {}},
    {'1': 'TREPA_PEDRA_CABO', '2': 6, '3': {}},
    {'1': 'RAPEL', '2': 7, '3': {}},
  ],
};

/// Descriptor for `ModalidadeTrecho`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modalidadeTrechoDescriptor = $convert.base64Decode(
    'ChBNb2RhbGlkYWRlVHJlY2hvIrYCCgRFbnVtEg4KCklOREVGSU5JRE8QABIwChNFU1RSQURBX1'
    'BBVklNRU5UQURBEAEaF4q1GBNFc3RyYWRhIFBhdmltZW50YWRhEicKDUVTVFJBREFfVEVSUkEQ'
    'AhoUirUYEEVzdHJhZGEgZGUgVGVycmESIAoLRVNUUkFEQV80WDQQAxoPirUYC0VzdHJhZGEgNH'
    'g0Ei8KDFRSSUxIQV9GQUNJTBAEGh2KtRgZVHJpbGhhIEbDoWNpbCAvIENhbWluaGFkYRInCg5U'
    'UklMSEFfSU5HUkVNRRAFGhOKtRgPVHJpbGhhIMONbmdyZW1lEjEKEFRSRVBBX1BFRFJBX0NBQk'
    '8QBhobirUYF1RyZXBhLVBlZHJhIC8gQ2FibyBGaXhvEhQKBVJBUEVMEAcaCYq1GAVSYXBlbDoE'
    'kLUYAg==');

@$core.Deprecated('Use sentidoTrechoDescriptor instead')
const SentidoTrecho$json = {
  '1': 'SentidoTrecho',
  '4': [SentidoTrecho_Enum$json],
  '7': {},
};

@$core.Deprecated('Use sentidoTrechoDescriptor instead')
const SentidoTrecho_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'BIDIRECIONAL', '2': 0, '3': {}},
    {'1': 'APENAS_ORIGEM_DESTINO', '2': 1, '3': {}},
  ],
};

/// Descriptor for `SentidoTrecho`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sentidoTrechoDescriptor = $convert.base64Decode(
    'Cg1TZW50aWRvVHJlY2hvIoEBCgRFbnVtEjAKDEJJRElSRUNJT05BTBAAGh6KtRgaQmlkaXJlY2'
    'lvbmFsIChJZGEgZSBWb2x0YSkSRwoVQVBFTkFTX09SSUdFTV9ERVNUSU5PEAEaLIq1GChVbmlk'
    'aXJlY2lvbmFsIChBcGVuYXMgT3JpZ2VtIC0+IERlc3Rpbm8pOgSQtRgC');

@$core.Deprecated('Use precomputadosTrechoDescriptor instead')
const PrecomputadosTrecho$json = {
  '1': 'PrecomputadosTrecho',
  '2': [
    {'1': 'extensao_metros', '3': 1, '4': 1, '5': 5, '10': 'extensaoMetros'},
    {'1': 'subida_ida_metros', '3': 2, '4': 1, '5': 5, '10': 'subidaIdaMetros'},
    {
      '1': 'descida_ida_metros',
      '3': 3,
      '4': 1,
      '5': 5,
      '10': 'descidaIdaMetros'
    },
    {
      '1': 'duracao_ida_segundos',
      '3': 4,
      '4': 1,
      '5': 5,
      '10': 'duracaoIdaSegundos'
    },
    {
      '1': 'duracao_volta_segundos',
      '3': 5,
      '4': 1,
      '5': 5,
      '10': 'duracaoVoltaSegundos'
    },
    {
      '1': 'cotas_metros',
      '3': 6,
      '4': 3,
      '5': 17,
      '8': {
        '21': {'3': 1},
      },
      '10': 'cotasMetros',
    },
  ],
  '7': {},
};

/// Descriptor for `PrecomputadosTrecho`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List precomputadosTrechoDescriptor = $convert.base64Decode(
    'ChNQcmVjb21wdXRhZG9zVHJlY2hvEicKD2V4dGVuc2FvX21ldHJvcxgBIAEoBVIOZXh0ZW5zYW'
    '9NZXRyb3MSKgoRc3ViaWRhX2lkYV9tZXRyb3MYAiABKAVSD3N1YmlkYUlkYU1ldHJvcxIsChJk'
    'ZXNjaWRhX2lkYV9tZXRyb3MYAyABKAVSEGRlc2NpZGFJZGFNZXRyb3MSMAoUZHVyYWNhb19pZG'
    'Ffc2VndW5kb3MYBCABKAVSEmR1cmFjYW9JZGFTZWd1bmRvcxI0ChZkdXJhY2FvX3ZvbHRhX3Nl'
    'Z3VuZG9zGAUgASgFUhRkdXJhY2FvVm9sdGFTZWd1bmRvcxIoCgxjb3Rhc19tZXRyb3MYBiADKB'
    'FCBaoBAhgBUgtjb3Rhc01ldHJvczoEkLUYBA==');

@$core.Deprecated('Use trechoNavegacaoDescriptor instead')
const TrechoNavegacao$json = {
  '1': 'TrechoNavegacao',
  '2': [
    {'1': 'uid', '3': 7, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'nome'},
    {
      '1': 'modalidade',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.ModalidadeTrecho.Enum',
      '8': {},
      '10': 'modalidade'
    },
    {
      '1': 'sentido',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.aresta.SentidoTrecho.Enum',
      '8': {},
      '10': 'sentido'
    },
    {
      '1': 'pontos',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.Coordenada',
      '8': {},
      '10': 'pontos'
    },
    {
      '1': 'ocultar_exportacao_osm',
      '3': 5,
      '4': 1,
      '5': 8,
      '8': {},
      '10': 'ocultarExportacaoOsm'
    },
    {
      '1': 'precomputados',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.aresta.PrecomputadosTrecho',
      '8': {},
      '10': 'precomputados'
    },
  ],
  '7': {},
};

/// Descriptor for `TrechoNavegacao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trechoNavegacaoDescriptor = $convert.base64Decode(
    'Cg9UcmVjaG9OYXZlZ2FjYW8SFgoDdWlkGAcgASgJQgSwtRgCUgN1aWQSIAoEbm9tZRgBIAEoCU'
    'IMkrUYBE5vbWXAtRgBUgRub21lEk0KCm1vZGFsaWRhZGUYAiABKA4yHS5hcmVzdGEuTW9kYWxp'
    'ZGFkZVRyZWNoby5FbnVtQg6StRgKTW9kYWxpZGFkZVIKbW9kYWxpZGFkZRJBCgdzZW50aWRvGA'
    'MgASgOMhouYXJlc3RhLlNlbnRpZG9UcmVjaG8uRW51bUILkrUYB1NlbnRpZG9SB3NlbnRpZG8S'
    'NgoGcG9udG9zGAQgAygLMhIuYXJlc3RhLkNvb3JkZW5hZGFCCpK1GAZQb250b3NSBnBvbnRvcx'
    'JVChZvY3VsdGFyX2V4cG9ydGFjYW9fb3NtGAUgASgIQh+StRgbT2N1bHRhciBuYSBFeHBvcnRh'
    'w6fDo28gT1NNUhRvY3VsdGFyRXhwb3J0YWNhb09zbRJHCg1wcmVjb21wdXRhZG9zGAYgASgLMh'
    'suYXJlc3RhLlByZWNvbXB1dGFkb3NUcmVjaG9CBLC1GAJSDXByZWNvbXB1dGFkb3M6BJC1GAI=');

@$core.Deprecated('Use tipoAcessoVeiculoDescriptor instead')
const TipoAcessoVeiculo$json = {
  '1': 'TipoAcessoVeiculo',
  '4': [TipoAcessoVeiculo_Enum$json],
  '7': {},
};

@$core.Deprecated('Use tipoAcessoVeiculoDescriptor instead')
const TipoAcessoVeiculo_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'PASSEIO', '2': 1, '3': {}},
    {'1': 'ALTO', '2': 2, '3': {}},
    {'1': 'QUATRO_POR_QUATRO', '2': 3, '3': {}},
  ],
};

/// Descriptor for `TipoAcessoVeiculo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tipoAcessoVeiculoDescriptor = $convert.base64Decode(
    'ChFUaXBvQWNlc3NvVmVpY3VsbyKFAQoERW51bRIOCgpJTkRFRklOSURPEAASJwoHUEFTU0VJTx'
    'ABGhqKtRgWQ2Fycm8gZGUgUGFzc2VpbyBDb211bRIbCgRBTFRPEAIaEYq1GA1WZcOtY3VsbyBB'
    'bHRvEicKEVFVQVRST19QT1JfUVVBVFJPEAMaEIq1GAxUcmHDp8OjbyA0eDQ6BJC1GAI=');

@$core.Deprecated('Use estacionamentoDescriptor instead')
const Estacionamento$json = {
  '1': 'Estacionamento',
  '2': [
    {'1': 'uid', '3': 6, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'nome'},
    {
      '1': 'localizacao',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.Coordenada',
      '8': {},
      '10': 'localizacao'
    },
    {
      '1': 'tipo_veiculo',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.aresta.TipoAcessoVeiculo.Enum',
      '8': {},
      '10': 'tipoVeiculo'
    },
    {
      '1': 'url_google_maps',
      '3': 4,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlGoogleMaps'
    },
    {'1': 'descricao', '3': 5, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
  ],
  '7': {},
};

/// Descriptor for `Estacionamento`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List estacionamentoDescriptor = $convert.base64Decode(
    'Cg5Fc3RhY2lvbmFtZW50bxIWCgN1aWQYBiABKAlCBLC1GAJSA3VpZBIgCgRub21lGAEgASgJQg'
    'yStRgETm9tZcC1GAFSBG5vbWUSRwoLbG9jYWxpemFjYW8YAiABKAsyEi5hcmVzdGEuQ29vcmRl'
    'bmFkYUIRkrUYDUxvY2FsaXphw6fDo29SC2xvY2FsaXphY2FvElcKDHRpcG9fdmVpY3VsbxgDIA'
    'EoDjIeLmFyZXN0YS5UaXBvQWNlc3NvVmVpY3Vsby5FbnVtQhSStRgQVGlwbyBkZSBWZcOtY3Vs'
    'b1ILdGlwb1ZlaWN1bG8SOwoPdXJsX2dvb2dsZV9tYXBzGAQgASgJQhOStRgPVVJMIEdvb2dsZS'
    'BNYXBzUg11cmxHb29nbGVNYXBzEjEKCWRlc2NyaWNhbxgFIAEoCUITkrUYC0Rlc2NyacOnw6Nv'
    'sLUYBFIJZGVzY3JpY2FvOgSQtRgC');

@$core.Deprecated('Use pontoDestinoEscaladaDescriptor instead')
const PontoDestinoEscalada$json = {
  '1': 'PontoDestinoEscalada',
  '2': [
    {'1': 'alvo_uid', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'alvoUid'},
    {
      '1': 'localizacao',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.Coordenada',
      '8': {},
      '10': 'localizacao'
    },
    {
      '1': 'poligono_area',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.aresta.Coordenada',
      '8': {},
      '10': 'poligonoArea'
    },
    {
      '1': 'variantes_conflito',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.VarianteConflitoWaypoint',
      '8': {},
      '10': 'variantesConflito'
    },
  ],
  '7': {},
};

/// Descriptor for `PontoDestinoEscalada`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pontoDestinoEscaladaDescriptor = $convert.base64Decode(
    'ChRQb250b0Rlc3Rpbm9Fc2NhbGFkYRIuCghhbHZvX3VpZBgBIAEoCUITkrUYC1VJRCBkbyBBbH'
    'ZvsLUYAlIHYWx2b1VpZBJHCgtsb2NhbGl6YWNhbxgCIAEoCzISLmFyZXN0YS5Db29yZGVuYWRh'
    'QhGStRgNTG9jYWxpemHDp8Ojb1ILbG9jYWxpemFjYW8STwoNcG9saWdvbm9fYXJlYRgDIAMoCz'
    'ISLmFyZXN0YS5Db29yZGVuYWRhQhaStRgSUG9sw61nb25vIGRhIMOBcmVhUgxwb2xpZ29ub0Fy'
    'ZWESagoSdmFyaWFudGVzX2NvbmZsaXRvGAQgAygLMiAuYXJlc3RhLlZhcmlhbnRlQ29uZmxpdG'
    '9XYXlwb2ludEIZkrUYFVZhcmlhbnRlcyBlbSBDb25mbGl0b1IRdmFyaWFudGVzQ29uZmxpdG86'
    'BJC1GAI=');

@$core.Deprecated('Use tipoMarcoDescriptor instead')
const TipoMarco$json = {
  '1': 'TipoMarco',
  '4': [TipoMarco_Enum$json],
  '7': {},
};

@$core.Deprecated('Use tipoMarcoDescriptor instead')
const TipoMarco_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'ORIENTACAO_BIFURCACAO', '2': 1, '3': {}},
    {'1': 'ANCORAGEM_RAPEL', '2': 2, '3': {}},
    {'1': 'TRECHO_TECNICO', '2': 3, '3': {}},
    {'1': 'PORTEIRA', '2': 4, '3': {}},
    {'1': 'AGUA', '2': 5, '3': {}},
    {'1': 'PERIGO', '2': 6, '3': {}},
    {'1': 'SINAL_CELULAR', '2': 7, '3': {}},
  ],
};

/// Descriptor for `TipoMarco`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tipoMarcoDescriptor = $convert.base64Decode(
    'CglUaXBvTWFyY28i2gIKBEVudW0SDgoKSU5ERUZJTklETxAAEjoKFU9SSUVOVEFDQU9fQklGVV'
    'JDQUNBTxABGh+KtRgbT3JpZW50YcOnw6NvIC8gQmlmdXJjYcOnw6NvEisKD0FOQ09SQUdFTV9S'
    'QVBFTBACGhaKtRgSQW5jb3JhZ2VtIGRlIFJhcGVsEi4KDlRSRUNIT19URUNOSUNPEAMaGoq1GB'
    'ZUcmVjaG8gVMOpY25pY28gLyBDYWJvEiQKCFBPUlRFSVJBEAQaFoq1GBJQb3J0ZWlyYSAvIENh'
    'bmNlbGESHAoEQUdVQRAFGhKKtRgOUG9udG8gZGUgw4FndWESMwoGUEVSSUdPEAYaJ4q1GCNBdG'
    'Vuw6fDo28gLyBQZXJpZ28gKEFiZWxoYXMsIFF1ZWRhKRIwCg1TSU5BTF9DRUxVTEFSEAcaHYq1'
    'GBlQb250byBkZSBTaW5hbCBkZSBDZWx1bGFyOgSQtRgC');

@$core.Deprecated('Use varianteConflitoWaypointDescriptor instead')
const VarianteConflitoWaypoint$json = {
  '1': 'VarianteConflitoWaypoint',
  '2': [
    {
      '1': 'arquivo_origem',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'arquivoOrigem'
    },
    {'1': 'titulo', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'titulo'},
    {'1': 'descricao', '3': 3, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {
      '1': 'localizacao_original',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.aresta.Coordenada',
      '8': {},
      '10': 'localizacaoOriginal'
    },
  ],
  '7': {},
};

/// Descriptor for `VarianteConflitoWaypoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List varianteConflitoWaypointDescriptor = $convert.base64Decode(
    'ChhWYXJpYW50ZUNvbmZsaXRvV2F5cG9pbnQSPAoOYXJxdWl2b19vcmlnZW0YASABKAlCFZK1GB'
    'FBcnF1aXZvIGRlIE9yaWdlbVINYXJxdWl2b09yaWdlbRInCgZ0aXR1bG8YAiABKAlCD5K1GAdU'
    'w610dWxvwLUYAVIGdGl0dWxvEjEKCWRlc2NyaWNhbxgDIAEoCUITkrUYC0Rlc2NyacOnw6NvsL'
    'UYBFIJZGVzY3JpY2FvEmEKFGxvY2FsaXphY2FvX29yaWdpbmFsGAQgASgLMhIuYXJlc3RhLkNv'
    'b3JkZW5hZGFCGpK1GBZMb2NhbGl6YcOnw6NvIE9yaWdpbmFsUhNsb2NhbGl6YWNhb09yaWdpbm'
    'FsOgSQtRgC');

@$core.Deprecated('Use marcoNavegacaoDescriptor instead')
const MarcoNavegacao$json = {
  '1': 'MarcoNavegacao',
  '2': [
    {
      '1': 'localizacao',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.aresta.Coordenada',
      '8': {},
      '10': 'localizacao'
    },
    {
      '1': 'tipo',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.TipoMarco.Enum',
      '8': {},
      '10': 'tipo'
    },
    {'1': 'titulo', '3': 3, '4': 1, '5': 9, '8': {}, '10': 'titulo'},
    {'1': 'descricao', '3': 4, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {'1': 'caminho_foto', '3': 5, '4': 1, '5': 9, '8': {}, '10': 'caminhoFoto'},
    {
      '1': 'variantes_conflito',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.aresta.VarianteConflitoWaypoint',
      '8': {},
      '10': 'variantesConflito'
    },
    {'1': 'uid', '3': 7, '4': 1, '5': 9, '8': {}, '10': 'uid'},
  ],
  '7': {},
};

/// Descriptor for `MarcoNavegacao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marcoNavegacaoDescriptor = $convert.base64Decode(
    'Cg5NYXJjb05hdmVnYWNhbxJHCgtsb2NhbGl6YWNhbxgBIAEoCzISLmFyZXN0YS5Db29yZGVuYW'
    'RhQhGStRgNTG9jYWxpemHDp8Ojb1ILbG9jYWxpemFjYW8SPQoEdGlwbxgCIAEoDjIWLmFyZXN0'
    'YS5UaXBvTWFyY28uRW51bUIRkrUYDVRpcG8gZGUgTWFyY29SBHRpcG8SJwoGdGl0dWxvGAMgAS'
    'gJQg+StRgHVMOtdHVsb8C1GAFSBnRpdHVsbxIxCglkZXNjcmljYW8YBCABKAlCE5K1GAtEZXNj'
    'cmnDp8Ojb7C1GARSCWRlc2NyaWNhbxJKCgxjYW1pbmhvX2ZvdG8YBSABKAlCJ4q1GAppbWFnZS'
    '93ZWJwkrUYDUZvdG8gZG8gTWFyY2+YtRgCsLUYCFILY2FtaW5ob0ZvdG8SagoSdmFyaWFudGVz'
    'X2NvbmZsaXRvGAYgAygLMiAuYXJlc3RhLlZhcmlhbnRlQ29uZmxpdG9XYXlwb2ludEIZkrUYFV'
    'ZhcmlhbnRlcyBlbSBDb25mbGl0b1IRdmFyaWFudGVzQ29uZmxpdG8SFgoDdWlkGAcgASgJQgSw'
    'tRgCUgN1aWQ6BJC1GAI=');

@$core.Deprecated('Use arquivoBaseVetorialDescriptor instead')
const ArquivoBaseVetorial$json = {
  '1': 'ArquivoBaseVetorial',
  '2': [
    {'1': 'caminho', '3': 1, '4': 1, '5': 9, '8': {}, '9': 0, '10': 'caminho'},
    {
      '1': 'conteudo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.BaseContextoVetorial',
      '8': {},
      '9': 0,
      '10': 'conteudo'
    },
  ],
  '5': [
    {'1': 1000, '2': 536870912},
  ],
  '6': [
    {
      '1': 'ext_metadados_arquivo',
      '2': '.aresta.ArquivoBaseVetorial',
      '3': 1000,
      '4': 1,
      '5': 11,
      '6': '.aresta.MetadadosArquivoNoEditor',
      '10': 'extMetadadosArquivo'
    },
  ],
  '7': {},
  '8': [
    {'1': 'arquivo'},
  ],
};

/// Descriptor for `ArquivoBaseVetorial`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List arquivoBaseVetorialDescriptor = $convert.base64Decode(
    'ChNBcnF1aXZvQmFzZVZldG9yaWFsElkKB2NhbWluaG8YASABKAlCPYq1GBJhcHBsaWNhdGlvbi'
    '94LXlhbWyYtRgCorUYG2FyZXN0YS5CYXNlQ29udGV4dG9WZXRvcmlhbLi1GAFIAFIHY2FtaW5o'
    'bxJACghjb250ZXVkbxgCIAEoCzIcLmFyZXN0YS5CYXNlQ29udGV4dG9WZXRvcmlhbEIEmLUYAU'
    'gAUghjb250ZXVkbyoJCOgHEICAgIACMnIKFWV4dF9tZXRhZGFkb3NfYXJxdWl2bxIbLmFyZXN0'
    'YS5BcnF1aXZvQmFzZVZldG9yaWFsGOgHIAEoCzIgLmFyZXN0YS5NZXRhZGFkb3NBcnF1aXZvTm'
    '9FZGl0b3JSE2V4dE1ldGFkYWRvc0FycXVpdm86BJC1GAVCCQoHYXJxdWl2bw==');

@$core.Deprecated('Use caixaGeograficaDescriptor instead')
const CaixaGeografica$json = {
  '1': 'CaixaGeografica',
  '2': [
    {'1': 'min_latitude_e7', '3': 1, '4': 1, '5': 17, '10': 'minLatitudeE7'},
    {'1': 'min_longitude_e7', '3': 2, '4': 1, '5': 17, '10': 'minLongitudeE7'},
    {'1': 'max_latitude_e7', '3': 3, '4': 1, '5': 17, '10': 'maxLatitudeE7'},
    {'1': 'max_longitude_e7', '3': 4, '4': 1, '5': 17, '10': 'maxLongitudeE7'},
  ],
  '7': {},
};

/// Descriptor for `CaixaGeografica`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List caixaGeograficaDescriptor = $convert.base64Decode(
    'Cg9DYWl4YUdlb2dyYWZpY2ESJgoPbWluX2xhdGl0dWRlX2U3GAEgASgRUg1taW5MYXRpdHVkZU'
    'U3EigKEG1pbl9sb25naXR1ZGVfZTcYAiABKBFSDm1pbkxvbmdpdHVkZUU3EiYKD21heF9sYXRp'
    'dHVkZV9lNxgDIAEoEVINbWF4TGF0aXR1ZGVFNxIoChBtYXhfbG9uZ2l0dWRlX2U3GAQgASgRUg'
    '5tYXhMb25naXR1ZGVFNzoEkLUYBA==');

@$core.Deprecated('Use categoriaFeicaoOsmDescriptor instead')
const CategoriaFeicaoOsm$json = {
  '1': 'CategoriaFeicaoOsm',
  '4': [CategoriaFeicaoOsm_Enum$json],
  '7': {},
};

@$core.Deprecated('Use categoriaFeicaoOsmDescriptor instead')
const CategoriaFeicaoOsm_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'HIDROGRAFIA', '2': 1},
    {'1': 'AGUA', '2': 2},
    {'1': 'ROCHA_FALECIA', '2': 3},
    {'1': 'MATA_VEGETACAO', '2': 4},
    {'1': 'LIMITE_PARQUE', '2': 5},
    {'1': 'VIA_PAVIMENTADA', '2': 6},
    {'1': 'VIA_TERRA', '2': 7},
    {'1': 'CAMINHO_TRILHA', '2': 8},
  ],
};

/// Descriptor for `CategoriaFeicaoOsm`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List categoriaFeicaoOsmDescriptor = $convert.base64Decode(
    'ChJDYXRlZ29yaWFGZWljYW9Pc20iowEKBEVudW0SDgoKSU5ERUZJTklETxAAEg8KC0hJRFJPR1'
    'JBRklBEAESCAoEQUdVQRACEhEKDVJPQ0hBX0ZBTEVDSUEQAxISCg5NQVRBX1ZFR0VUQUNBTxAE'
    'EhEKDUxJTUlURV9QQVJRVUUQBRITCg9WSUFfUEFWSU1FTlRBREEQBhINCglWSUFfVEVSUkEQBx'
    'ISCg5DQU1JTkhPX1RSSUxIQRAIOgSQtRgE');

@$core.Deprecated('Use feicaoLinearCompactaDescriptor instead')
const FeicaoLinearCompacta$json = {
  '1': 'FeicaoLinearCompacta',
  '2': [
    {
      '1': 'categoria',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.aresta.CategoriaFeicaoOsm.Enum',
      '10': 'categoria'
    },
    {'1': 'nome', '3': 2, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'lat_inicial_e7', '3': 3, '4': 1, '5': 17, '10': 'latInicialE7'},
    {'1': 'lon_inicial_e7', '3': 4, '4': 1, '5': 17, '10': 'lonInicialE7'},
    {
      '1': 'deltas_lat_lon_e7',
      '3': 5,
      '4': 3,
      '5': 17,
      '8': {
        '21': {'3': 1},
      },
      '10': 'deltasLatLonE7',
    },
  ],
  '7': {},
};

/// Descriptor for `FeicaoLinearCompacta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List feicaoLinearCompactaDescriptor = $convert.base64Decode(
    'ChRGZWljYW9MaW5lYXJDb21wYWN0YRI9CgljYXRlZ29yaWEYASABKA4yHy5hcmVzdGEuQ2F0ZW'
    'dvcmlhRmVpY2FvT3NtLkVudW1SCWNhdGVnb3JpYRISCgRub21lGAIgASgJUgRub21lEiQKDmxh'
    'dF9pbmljaWFsX2U3GAMgASgRUgxsYXRJbmljaWFsRTcSJAoObG9uX2luaWNpYWxfZTcYBCABKB'
    'FSDGxvbkluaWNpYWxFNxIwChFkZWx0YXNfbGF0X2xvbl9lNxgFIAMoEUIFqgECGAFSDmRlbHRh'
    'c0xhdExvbkU3OgSQtRgE');

@$core.Deprecated('Use poligonoCompactoDescriptor instead')
const PoligonoCompacto$json = {
  '1': 'PoligonoCompacto',
  '2': [
    {
      '1': 'categoria',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.aresta.CategoriaFeicaoOsm.Enum',
      '10': 'categoria'
    },
    {'1': 'nome', '3': 2, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'lat_inicial_e7', '3': 3, '4': 1, '5': 17, '10': 'latInicialE7'},
    {'1': 'lon_inicial_e7', '3': 4, '4': 1, '5': 17, '10': 'lonInicialE7'},
    {
      '1': 'deltas_lat_lon_e7',
      '3': 5,
      '4': 3,
      '5': 17,
      '8': {
        '21': {'3': 1},
      },
      '10': 'deltasLatLonE7',
    },
  ],
  '7': {},
};

/// Descriptor for `PoligonoCompacto`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List poligonoCompactoDescriptor = $convert.base64Decode(
    'ChBQb2xpZ29ub0NvbXBhY3RvEj0KCWNhdGVnb3JpYRgBIAEoDjIfLmFyZXN0YS5DYXRlZ29yaW'
    'FGZWljYW9Pc20uRW51bVIJY2F0ZWdvcmlhEhIKBG5vbWUYAiABKAlSBG5vbWUSJAoObGF0X2lu'
    'aWNpYWxfZTcYAyABKBFSDGxhdEluaWNpYWxFNxIkCg5sb25faW5pY2lhbF9lNxgEIAEoEVIMbG'
    '9uSW5pY2lhbEU3EjAKEWRlbHRhc19sYXRfbG9uX2U3GAUgAygRQgWqAQIYAVIOZGVsdGFzTGF0'
    'TG9uRTc6BJC1GAQ=');

@$core.Deprecated('Use curvaNivelCompactaDescriptor instead')
const CurvaNivelCompacta$json = {
  '1': 'CurvaNivelCompacta',
  '2': [
    {'1': 'cota_metros', '3': 1, '4': 1, '5': 17, '10': 'cotaMetros'},
    {'1': 'mestra', '3': 2, '4': 1, '5': 8, '10': 'mestra'},
    {'1': 'lat_inicial_e7', '3': 3, '4': 1, '5': 17, '10': 'latInicialE7'},
    {'1': 'lon_inicial_e7', '3': 4, '4': 1, '5': 17, '10': 'lonInicialE7'},
    {
      '1': 'deltas_lat_lon_e7',
      '3': 5,
      '4': 3,
      '5': 17,
      '8': {
        '21': {'3': 1},
      },
      '10': 'deltasLatLonE7',
    },
  ],
  '7': {},
};

/// Descriptor for `CurvaNivelCompacta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List curvaNivelCompactaDescriptor = $convert.base64Decode(
    'ChJDdXJ2YU5pdmVsQ29tcGFjdGESHwoLY290YV9tZXRyb3MYASABKBFSCmNvdGFNZXRyb3MSFg'
    'oGbWVzdHJhGAIgASgIUgZtZXN0cmESJAoObGF0X2luaWNpYWxfZTcYAyABKBFSDGxhdEluaWNp'
    'YWxFNxIkCg5sb25faW5pY2lhbF9lNxgEIAEoEVIMbG9uSW5pY2lhbEU3EjAKEWRlbHRhc19sYX'
    'RfbG9uX2U3GAUgAygRQgWqAQIYAVIOZGVsdGFzTGF0TG9uRTc6BJC1GAQ=');

@$core.Deprecated('Use baseContextoVetorialDescriptor instead')
const BaseContextoVetorial$json = {
  '1': 'BaseContextoVetorial',
  '2': [
    {
      '1': 'envelope',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.aresta.CaixaGeografica',
      '10': 'envelope'
    },
    {'1': 'versao', '3': 2, '4': 1, '5': 5, '10': 'versao'},
    {
      '1': 'feicoes_lineares',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.aresta.FeicaoLinearCompacta',
      '10': 'feicoesLineares'
    },
    {
      '1': 'poligonos',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.PoligonoCompacto',
      '10': 'poligonos'
    },
    {
      '1': 'curvas_nivel',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.aresta.CurvaNivelCompacta',
      '10': 'curvasNivel'
    },
  ],
  '7': {},
};

/// Descriptor for `BaseContextoVetorial`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List baseContextoVetorialDescriptor = $convert.base64Decode(
    'ChRCYXNlQ29udGV4dG9WZXRvcmlhbBIzCghlbnZlbG9wZRgBIAEoCzIXLmFyZXN0YS5DYWl4YU'
    'dlb2dyYWZpY2FSCGVudmVsb3BlEhYKBnZlcnNhbxgCIAEoBVIGdmVyc2FvEkcKEGZlaWNvZXNf'
    'bGluZWFyZXMYAyADKAsyHC5hcmVzdGEuRmVpY2FvTGluZWFyQ29tcGFjdGFSD2ZlaWNvZXNMaW'
    '5lYXJlcxI2Cglwb2xpZ29ub3MYBCADKAsyGC5hcmVzdGEuUG9saWdvbm9Db21wYWN0b1IJcG9s'
    'aWdvbm9zEj0KDGN1cnZhc19uaXZlbBgFIAMoCzIaLmFyZXN0YS5DdXJ2YU5pdmVsQ29tcGFjdG'
    'FSC2N1cnZhc05pdmVsOgSQtRgE');

@$core.Deprecated('Use arquivoMalhaEstradaDescriptor instead')
const ArquivoMalhaEstrada$json = {
  '1': 'ArquivoMalhaEstrada',
  '2': [
    {'1': 'caminho', '3': 1, '4': 1, '5': 9, '8': {}, '9': 0, '10': 'caminho'},
    {
      '1': 'conteudo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.MalhaEstrada',
      '8': {},
      '9': 0,
      '10': 'conteudo'
    },
  ],
  '5': [
    {'1': 1000, '2': 536870912},
  ],
  '6': [
    {
      '1': 'ext_metadados_arquivo',
      '2': '.aresta.ArquivoMalhaEstrada',
      '3': 1000,
      '4': 1,
      '5': 11,
      '6': '.aresta.MetadadosArquivoNoEditor',
      '10': 'extMetadadosArquivo'
    },
  ],
  '7': {},
  '8': [
    {'1': 'arquivo'},
  ],
};

/// Descriptor for `ArquivoMalhaEstrada`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List arquivoMalhaEstradaDescriptor = $convert.base64Decode(
    'ChNBcnF1aXZvTWFsaGFFc3RyYWRhElEKB2NhbWluaG8YASABKAlCNYq1GBJhcHBsaWNhdGlvbi'
    '94LXlhbWyYtRgCorUYE2FyZXN0YS5NYWxoYUVzdHJhZGG4tRgBSABSB2NhbWluaG8SOAoIY29u'
    'dGV1ZG8YAiABKAsyFC5hcmVzdGEuTWFsaGFFc3RyYWRhQgSYtRgBSABSCGNvbnRldWRvKgkI6A'
    'cQgICAgAIycgoVZXh0X21ldGFkYWRvc19hcnF1aXZvEhsuYXJlc3RhLkFycXVpdm9NYWxoYUVz'
    'dHJhZGEY6AcgASgLMiAuYXJlc3RhLk1ldGFkYWRvc0FycXVpdm9Ob0VkaXRvclITZXh0TWV0YW'
    'RhZG9zQXJxdWl2bzoEkLUYBUIJCgdhcnF1aXZv');

@$core.Deprecated('Use colecaoDeMapasDescriptor instead')
const ColecaoDeMapas$json = {
  '1': 'ColecaoDeMapas',
  '2': [
    {'1': 'mapas', '3': 1, '4': 3, '5': 11, '6': '.aresta.Mapa', '10': 'mapas'},
  ],
  '7': {},
};

/// Descriptor for `ColecaoDeMapas`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List colecaoDeMapasDescriptor = $convert.base64Decode(
    'Cg5Db2xlY2FvRGVNYXBhcxIiCgVtYXBhcxgBIAMoCzIMLmFyZXN0YS5NYXBhUgVtYXBhczoEkL'
    'UYAg==');

@$core.Deprecated('Use arquivoMapasDescriptor instead')
const ArquivoMapas$json = {
  '1': 'ArquivoMapas',
  '2': [
    {'1': 'caminho', '3': 1, '4': 1, '5': 9, '8': {}, '9': 0, '10': 'caminho'},
    {
      '1': 'conteudo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.ColecaoDeMapas',
      '8': {},
      '9': 0,
      '10': 'conteudo'
    },
  ],
  '5': [
    {'1': 1000, '2': 536870912},
  ],
  '6': [
    {
      '1': 'ext_metadados_arquivo',
      '2': '.aresta.ArquivoMapas',
      '3': 1000,
      '4': 1,
      '5': 11,
      '6': '.aresta.MetadadosArquivoNoEditor',
      '10': 'extMetadadosArquivo'
    },
  ],
  '7': {},
  '8': [
    {'1': 'arquivo'},
  ],
};

/// Descriptor for `ArquivoMapas`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List arquivoMapasDescriptor = $convert.base64Decode(
    'CgxBcnF1aXZvTWFwYXMSTgoHY2FtaW5obxgBIAEoCUIyirUYDXRleHQvbWFya2Rvd26YtRgCor'
    'UYFWFyZXN0YS5Db2xlY2FvRGVNYXBhc7i1GAFIAFIHY2FtaW5obxI6Cghjb250ZXVkbxgCIAEo'
    'CzIWLmFyZXN0YS5Db2xlY2FvRGVNYXBhc0IEmLUYAUgAUghjb250ZXVkbyoJCOgHEICAgIACMm'
    'sKFWV4dF9tZXRhZGFkb3NfYXJxdWl2bxIULmFyZXN0YS5BcnF1aXZvTWFwYXMY6AcgASgLMiAu'
    'YXJlc3RhLk1ldGFkYWRvc0FycXVpdm9Ob0VkaXRvclITZXh0TWV0YWRhZG9zQXJxdWl2bzoEkL'
    'UYBUIJCgdhcnF1aXZv');

@$core.Deprecated('Use arquivoCuradoriaBetasDescriptor instead')
const ArquivoCuradoriaBetas$json = {
  '1': 'ArquivoCuradoriaBetas',
  '2': [
    {'1': 'caminho', '3': 1, '4': 1, '5': 9, '8': {}, '9': 0, '10': 'caminho'},
    {
      '1': 'conteudo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.ColecaoCuradoriaBetas',
      '8': {},
      '9': 0,
      '10': 'conteudo'
    },
  ],
  '5': [
    {'1': 1000, '2': 536870912},
  ],
  '6': [
    {
      '1': 'ext_metadados_arquivo',
      '2': '.aresta.ArquivoCuradoriaBetas',
      '3': 1000,
      '4': 1,
      '5': 11,
      '6': '.aresta.MetadadosArquivoNoEditor',
      '10': 'extMetadadosArquivo'
    },
  ],
  '7': {},
  '8': [
    {'1': 'arquivo'},
  ],
};

/// Descriptor for `ArquivoCuradoriaBetas`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List arquivoCuradoriaBetasDescriptor = $convert.base64Decode(
    'ChVBcnF1aXZvQ3VyYWRvcmlhQmV0YXMSVQoHY2FtaW5obxgBIAEoCUI5irUYDXRleHQvbWFya2'
    'Rvd26YtRgCorUYHGFyZXN0YS5Db2xlY2FvQ3VyYWRvcmlhQmV0YXO4tRgBSABSB2NhbWluaG8S'
    'QQoIY29udGV1ZG8YAiABKAsyHS5hcmVzdGEuQ29sZWNhb0N1cmFkb3JpYUJldGFzQgSYtRgBSA'
    'BSCGNvbnRldWRvKgkI6AcQgICAgAIydAoVZXh0X21ldGFkYWRvc19hcnF1aXZvEh0uYXJlc3Rh'
    'LkFycXVpdm9DdXJhZG9yaWFCZXRhcxjoByABKAsyIC5hcmVzdGEuTWV0YWRhZG9zQXJxdWl2b0'
    '5vRWRpdG9yUhNleHRNZXRhZGFkb3NBcnF1aXZvOgSQtRgFQgkKB2FycXVpdm8=');

@$core.Deprecated('Use setorOuGrupoDescriptor instead')
const SetorOuGrupo$json = {
  '1': 'SetorOuGrupo',
  '2': [
    {
      '1': 'setor',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoSetor',
      '9': 0,
      '10': 'setor'
    },
    {
      '1': 'grupo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.ArquivoGrupo',
      '9': 0,
      '10': 'grupo'
    },
  ],
  '7': {},
  '8': [
    {'1': 'tipo'},
  ],
};

/// Descriptor for `SetorOuGrupo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setorOuGrupoDescriptor = $convert.base64Decode(
    'CgxTZXRvck91R3J1cG8SLAoFc2V0b3IYASABKAsyFC5hcmVzdGEuQXJxdWl2b1NldG9ySABSBX'
    'NldG9yEiwKBWdydXBvGAIgASgLMhQuYXJlc3RhLkFycXVpdm9HcnVwb0gAUgVncnVwbzoEkLUY'
    'A0IGCgR0aXBv');

@$core.Deprecated('Use arquivoSetorDescriptor instead')
const ArquivoSetor$json = {
  '1': 'ArquivoSetor',
  '2': [
    {'1': 'caminho', '3': 1, '4': 1, '5': 9, '8': {}, '9': 0, '10': 'caminho'},
    {
      '1': 'conteudo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.Setor',
      '8': {},
      '9': 0,
      '10': 'conteudo'
    },
  ],
  '5': [
    {'1': 1000, '2': 536870912},
  ],
  '6': [
    {
      '1': 'ext_metadados_arquivo',
      '2': '.aresta.ArquivoSetor',
      '3': 1000,
      '4': 1,
      '5': 11,
      '6': '.aresta.MetadadosArquivoNoEditor',
      '10': 'extMetadadosArquivo'
    },
  ],
  '7': {},
  '8': [
    {'1': 'arquivo'},
  ],
};

/// Descriptor for `ArquivoSetor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List arquivoSetorDescriptor = $convert.base64Decode(
    'CgxBcnF1aXZvU2V0b3ISRQoHY2FtaW5obxgBIAEoCUIpirUYDXRleHQvbWFya2Rvd26YtRgCor'
    'UYDGFyZXN0YS5TZXRvcri1GAFIAFIHY2FtaW5obxIxCghjb250ZXVkbxgCIAEoCzINLmFyZXN0'
    'YS5TZXRvckIEmLUYAUgAUghjb250ZXVkbyoJCOgHEICAgIACMmsKFWV4dF9tZXRhZGFkb3NfYX'
    'JxdWl2bxIULmFyZXN0YS5BcnF1aXZvU2V0b3IY6AcgASgLMiAuYXJlc3RhLk1ldGFkYWRvc0Fy'
    'cXVpdm9Ob0VkaXRvclITZXh0TWV0YWRhZG9zQXJxdWl2bzoEkLUYBUIJCgdhcnF1aXZv');

@$core.Deprecated('Use arquivoGrupoDescriptor instead')
const ArquivoGrupo$json = {
  '1': 'ArquivoGrupo',
  '2': [
    {'1': 'caminho', '3': 1, '4': 1, '5': 9, '8': {}, '9': 0, '10': 'caminho'},
    {
      '1': 'conteudo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.Grupo',
      '8': {},
      '9': 0,
      '10': 'conteudo'
    },
  ],
  '5': [
    {'1': 1000, '2': 536870912},
  ],
  '6': [
    {
      '1': 'ext_metadados_arquivo',
      '2': '.aresta.ArquivoGrupo',
      '3': 1000,
      '4': 1,
      '5': 11,
      '6': '.aresta.MetadadosArquivoNoEditor',
      '10': 'extMetadadosArquivo'
    },
  ],
  '7': {},
  '8': [
    {'1': 'arquivo'},
  ],
};

/// Descriptor for `ArquivoGrupo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List arquivoGrupoDescriptor = $convert.base64Decode(
    'CgxBcnF1aXZvR3J1cG8SRQoHY2FtaW5obxgBIAEoCUIpirUYDXRleHQvbWFya2Rvd26YtRgCor'
    'UYDGFyZXN0YS5HcnVwb7i1GAFIAFIHY2FtaW5obxIxCghjb250ZXVkbxgCIAEoCzINLmFyZXN0'
    'YS5HcnVwb0IEmLUYAUgAUghjb250ZXVkbyoJCOgHEICAgIACMmsKFWV4dF9tZXRhZGFkb3NfYX'
    'JxdWl2bxIULmFyZXN0YS5BcnF1aXZvR3J1cG8Y6AcgASgLMiAuYXJlc3RhLk1ldGFkYWRvc0Fy'
    'cXVpdm9Ob0VkaXRvclITZXh0TWV0YWRhZG9zQXJxdWl2bzoEkLUYBUIJCgdhcnF1aXZv');

@$core.Deprecated('Use grupoDescriptor instead')
const Grupo$json = {
  '1': 'Grupo',
  '2': [
    {'1': 'uid', '3': 10, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'nome'},
    {
      '1': 'caminho_imagem_capa',
      '3': 5,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'caminhoImagemCapa'
    },
    {'1': 'descricao', '3': 2, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {'1': 'mapas', '3': 3, '4': 3, '5': 11, '6': '.aresta.Mapa', '10': 'mapas'},
    {
      '1': 'setores',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.ArquivoSetor',
      '10': 'setores'
    },
    {
      '1': 'precomputados',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.aresta.PrecomputadosGrupo',
      '8': {},
      '10': 'precomputados'
    },
  ],
  '7': {},
  '9': [
    {'1': 6, '2': 7},
    {'1': 7, '2': 8},
    {'1': 8, '2': 9},
  ],
  '10': ['localizacao_estacionamento', 'localizacao_escalada'],
};

/// Descriptor for `Grupo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List grupoDescriptor = $convert.base64Decode(
    'CgVHcnVwbxIWCgN1aWQYCiABKAlCBLC1GAJSA3VpZBIYCgRub21lGAEgASgJQgTAtRgBUgRub2'
    '1lElYKE2NhbWluaG9faW1hZ2VtX2NhcGEYBSABKAlCJoq1GAppbWFnZS93ZWJwkrUYDEZvdG8g'
    'ZGUgQ2FwYZi1GAKwtRgIUhFjYW1pbmhvSW1hZ2VtQ2FwYRIxCglkZXNjcmljYW8YAiABKAlCE5'
    'K1GAtEZXNjcmnDp8Ojb6i1GAFSCWRlc2NyaWNhbxIiCgVtYXBhcxgDIAMoCzIMLmFyZXN0YS5N'
    'YXBhUgVtYXBhcxIuCgdzZXRvcmVzGAQgAygLMhQuYXJlc3RhLkFycXVpdm9TZXRvclIHc2V0b3'
    'JlcxJGCg1wcmVjb21wdXRhZG9zGAkgASgLMhouYXJlc3RhLlByZWNvbXB1dGFkb3NHcnVwb0IE'
    'sLUYAlINcHJlY29tcHV0YWRvczoEkLUYAUoECAYQB0oECAcQCEoECAgQCVIabG9jYWxpemFjYW'
    '9fZXN0YWNpb25hbWVudG9SFGxvY2FsaXphY2FvX2VzY2FsYWRh');

@$core.Deprecated('Use setorDescriptor instead')
const Setor$json = {
  '1': 'Setor',
  '2': [
    {'1': 'uid', '3': 16, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '8': {}, '10': 'nome'},
    {
      '1': 'caminho_imagem_capa',
      '3': 5,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'caminhoImagemCapa'
    },
    {'1': 'descricao', '3': 9, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {
      '1': 'sinal_de_celular',
      '3': 6,
      '4': 1,
      '5': 8,
      '8': {},
      '10': 'sinalDeCelular'
    },
    {
      '1': 'amigavel_a_criancas',
      '3': 7,
      '4': 1,
      '5': 8,
      '8': {},
      '10': 'amigavelACriancas'
    },
    {
      '1': 'amigavel_a_bebes',
      '3': 8,
      '4': 1,
      '5': 8,
      '8': {},
      '10': 'amigavelABebes'
    },
    {
      '1': 'mapas',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.aresta.Mapa',
      '10': 'mapas'
    },
    {
      '1': 'escaladas',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.aresta.Escalada',
      '10': 'escaladas'
    },
    {
      '1': 'precomputados',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.aresta.PrecomputadosSetor',
      '8': {},
      '10': 'precomputados'
    },
  ],
  '7': {},
  '9': [
    {'1': 2, '2': 3},
    {'1': 3, '2': 4},
    {'1': 4, '2': 5},
    {'1': 12, '2': 13},
    {'1': 14, '2': 15},
  ],
  '10': ['localizacao_estacionamento', 'localizacao_escalada', 'trilhas'],
};

/// Descriptor for `Setor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setorDescriptor = $convert.base64Decode(
    'CgVTZXRvchIWCgN1aWQYECABKAlCBLC1GAJSA3VpZBIYCgRub21lGAEgASgJQgTAtRgBUgRub2'
    '1lElYKE2NhbWluaG9faW1hZ2VtX2NhcGEYBSABKAlCJoq1GAppbWFnZS93ZWJwkrUYDEZvdG8g'
    'ZGUgQ2FwYZi1GAKwtRgIUhFjYW1pbmhvSW1hZ2VtQ2FwYRIxCglkZXNjcmljYW8YCSABKAlCE5'
    'K1GAtEZXNjcmnDp8Ojb6i1GAFSCWRlc2NyaWNhbxJxChBzaW5hbF9kZV9jZWx1bGFyGAYgASgI'
    'QkeStRgQU2luYWwgZGUgQ2VsdWxhcsq1GA5Ow6NvIGluZm9ybWFkb9K1GAxQb3NzdWkgc2luYW'
    'zatRgJU2VtIHNpbmFs6LUYAVIOc2luYWxEZUNlbHVsYXISnQEKE2FtaWdhdmVsX2FfY3JpYW5j'
    'YXMYByABKAhCbZK1GBVBbWlnw6F2ZWwgYSBDcmlhbsOnYXPKtRgOTsOjbyBpbmZvcm1hZG/StR'
    'gXQWRlcXVhZG8gcGFyYSBjcmlhbsOnYXPatRgfTsOjbyByZWNvbWVuZGFkbyBwYXJhIGNyaWFu'
    'w6dhc+i1GAFSEWFtaWdhdmVsQUNyaWFuY2FzEo4BChBhbWlnYXZlbF9hX2JlYmVzGAggASgIQm'
    'SStRgSQW1pZ8OhdmVsIGEgQmViw6pzyrUYDk7Do28gaW5mb3JtYWRv0rUYFEFkZXF1YWRvIHBh'
    'cmEgYmViw6pz2rUYHE7Do28gcmVjb21lbmRhZG8gcGFyYSBiZWLDqnPotRgBUg5hbWlnYXZlbE'
    'FCZWJlcxIiCgVtYXBhcxgNIAMoCzIMLmFyZXN0YS5NYXBhUgVtYXBhcxIuCgllc2NhbGFkYXMY'
    'CyADKAsyEC5hcmVzdGEuRXNjYWxhZGFSCWVzY2FsYWRhcxJGCg1wcmVjb21wdXRhZG9zGA8gAS'
    'gLMhouYXJlc3RhLlByZWNvbXB1dGFkb3NTZXRvckIEsLUYAlINcHJlY29tcHV0YWRvczoEkLUY'
    'AUoECAIQA0oECAMQBEoECAQQBUoECAwQDUoECA4QD1IabG9jYWxpemFjYW9fZXN0YWNpb25hbW'
    'VudG9SFGxvY2FsaXphY2FvX2VzY2FsYWRhUgd0cmlsaGFz');

@$core.Deprecated('Use mapaDescriptor instead')
const Mapa$json = {
  '1': 'Mapa',
  '2': [
    {
      '1': 'caminho_imagem_mapa',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'caminhoImagemMapa'
    },
    {'1': 'largura_mapa', '3': 2, '4': 1, '5': 5, '8': {}, '10': 'larguraMapa'},
    {'1': 'altura_mapa', '3': 3, '4': 1, '5': 5, '8': {}, '10': 'alturaMapa'},
    {
      '1': 'pontos_de_interesse',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.Mapa.PontoDeInteresse',
      '10': 'pontosDeInteresse'
    },
    {
      '1': 'referencias',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.aresta.Mapa.Referencia',
      '10': 'referencias'
    },
  ],
  '3': [
    Mapa_PontoDeInteresse$json,
    Mapa_AjusteDeCamera$json,
    Mapa_Referencia$json
  ],
  '7': {},
  '9': [
    {'1': 5, '2': 6},
  ],
};

@$core.Deprecated('Use mapaDescriptor instead')
const Mapa_PontoDeInteresse$json = {
  '1': 'PontoDeInteresse',
  '2': [
    {'1': 'uid', '3': 13, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {
      '1': 'id',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'id',
    },
    {
      '1': 'label',
      '3': 2,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'label',
    },
    {'1': 'rotulo', '3': 12, '4': 1, '5': 9, '8': {}, '10': 'rotulo'},
    {
      '1': 'texto_visivel',
      '3': 11,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'textoVisivel'
    },
    {
      '1': 'tamanho_fonte',
      '3': 14,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'tamanhoFonte'
    },
    {'1': 'cor', '3': 10, '4': 1, '5': 9, '8': {}, '10': 'cor'},
    {'1': 'preenchido', '3': 15, '4': 1, '5': 8, '8': {}, '10': 'preenchido'},
    {
      '1': 'circulo',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.aresta.BoundingCirculo',
      '9': 0,
      '10': 'circulo'
    },
    {
      '1': 'quadrado',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.aresta.BoundingQuadrado',
      '9': 0,
      '10': 'quadrado'
    },
    {
      '1': 'retangulo',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.aresta.BoundingRetangulo',
      '9': 0,
      '10': 'retangulo'
    },
    {
      '1': 'poligono',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.aresta.BoundingPoligono',
      '8': {},
      '9': 0,
      '10': 'poligono'
    },
    {
      '1': 'linha',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.aresta.LinhaTrajeto',
      '8': {},
      '9': 0,
      '10': 'linha'
    },
  ],
  '7': {},
  '8': [
    {'1': 'tipo_area'},
  ],
};

@$core.Deprecated('Use mapaDescriptor instead')
const Mapa_AjusteDeCamera$json = {
  '1': 'AjusteDeCamera',
  '2': [
    {'1': 'foco_id_indice', '3': 1, '4': 1, '5': 5, '10': 'focoIdIndice'},
    {'1': 'posicao_vertical', '3': 2, '4': 1, '5': 5, '10': 'posicaoVertical'},
    {
      '1': 'posicao_horizontal',
      '3': 3,
      '4': 1,
      '5': 5,
      '10': 'posicaoHorizontal'
    },
    {'1': 'zoom', '3': 4, '4': 1, '5': 2, '10': 'zoom'},
  ],
  '7': {},
};

@$core.Deprecated('Use mapaDescriptor instead')
const Mapa_Referencia$json = {
  '1': 'Referencia',
  '2': [
    {'1': 'alvo_uid', '3': 7, '4': 1, '5': 9, '8': {}, '10': 'alvoUid'},
    {'1': 'pontos_uids', '3': 8, '4': 3, '5': 9, '8': {}, '10': 'pontosUids'},
    {
      '1': 'ids',
      '3': 1,
      '4': 3,
      '5': 9,
      '8': {'3': true},
      '10': 'ids',
    },
    {
      '1': 'grupo',
      '3': 2,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'grupo',
    },
    {
      '1': 'setor',
      '3': 3,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'setor',
    },
    {
      '1': 'escalada',
      '3': 4,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'escalada',
    },
    {
      '1': 'ajuste_de_camera',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.aresta.Mapa.AjusteDeCamera',
      '10': 'ajusteDeCamera'
    },
  ],
  '7': {},
  '9': [
    {'1': 5, '2': 6},
  ],
  '10': ['indice_mapa_alvo'],
};

/// Descriptor for `Mapa`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mapaDescriptor = $convert.base64Decode(
    'CgRNYXBhEkIKE2NhbWluaG9faW1hZ2VtX21hcGEYASABKAlCEoq1GAppbWFnZS93ZWJwmLUYAl'
    'IRY2FtaW5ob0ltYWdlbU1hcGESNgoMbGFyZ3VyYV9tYXBhGAIgASgFQhOStRgPTGFyZ3VyYSBk'
    'byBNYXBhUgtsYXJndXJhTWFwYRIzCgthbHR1cmFfbWFwYRgDIAEoBUISkrUYDkFsdHVyYSBkby'
    'BNYXBhUgphbHR1cmFNYXBhEk0KE3BvbnRvc19kZV9pbnRlcmVzc2UYBCADKAsyHS5hcmVzdGEu'
    'TWFwYS5Qb250b0RlSW50ZXJlc3NlUhFwb250b3NEZUludGVyZXNzZRI5CgtyZWZlcmVuY2lhcx'
    'gGIAMoCzIXLmFyZXN0YS5NYXBhLlJlZmVyZW5jaWFSC3JlZmVyZW5jaWFzGp4FChBQb250b0Rl'
    'SW50ZXJlc3NlEhYKA3VpZBgNIAEoCUIEsLUYAlIDdWlkEhIKAmlkGAEgASgJQgIYAVICaWQSGA'
    'oFbGFiZWwYAiABKAlCAhgBUgVsYWJlbBItCgZyb3R1bG8YDCABKAlCFZK1GBFSw7N0dWxvIG5h'
    'IEltYWdlbVIGcm90dWxvEj8KDXRleHRvX3Zpc2l2ZWwYCyABKAlCGpK1GBZUZXh0byBWaXPDrX'
    'ZlbCBubyBNYXBhUgx0ZXh0b1Zpc2l2ZWwSOQoNdGFtYW5ob19mb250ZRgOIAEoBUIUkrUYEFRh'
    'bWFuaG8gZGEgRm9udGVSDHRhbWFuaG9Gb250ZRIZCgNjb3IYCiABKAlCB5K1GANDb3JSA2Nvch'
    'I2CgpwcmVlbmNoaWRvGA8gASgIQhaStRgSUHJlZW5jaGlkbyAoT3BhY28pUgpwcmVlbmNoaWRv'
    'EjMKB2NpcmN1bG8YBiABKAsyFy5hcmVzdGEuQm91bmRpbmdDaXJjdWxvSABSB2NpcmN1bG8SNg'
    'oIcXVhZHJhZG8YCCABKAsyGC5hcmVzdGEuQm91bmRpbmdRdWFkcmFkb0gAUghxdWFkcmFkbxI5'
    'CglyZXRhbmd1bG8YAyABKAsyGS5hcmVzdGEuQm91bmRpbmdSZXRhbmd1bG9IAFIJcmV0YW5ndW'
    'xvEkcKCHBvbGlnb25vGAcgASgLMhguYXJlc3RhLkJvdW5kaW5nUG9saWdvbm9CD5K1GAvDgXJl'
    'YSBMaXZyZUgAUghwb2xpZ29ubxJCCgVsaW5oYRgJIAEoCzIULmFyZXN0YS5MaW5oYVRyYWpldG'
    '9CFJK1GBBMaW5oYSBkbyBUcmFqZXRvSABSBWxpbmhhOgSQtRgCQgsKCXRpcG9fYXJlYRqqAQoO'
    'QWp1c3RlRGVDYW1lcmESJAoOZm9jb19pZF9pbmRpY2UYASABKAVSDGZvY29JZEluZGljZRIpCh'
    'Bwb3NpY2FvX3ZlcnRpY2FsGAIgASgFUg9wb3NpY2FvVmVydGljYWwSLQoScG9zaWNhb19ob3Jp'
    'em9udGFsGAMgASgFUhFwb3NpY2FvSG9yaXpvbnRhbBISCgR6b29tGAQgASgCUgR6b29tOgSQtR'
    'gCGsUCCgpSZWZlcmVuY2lhEi4KCGFsdm9fdWlkGAcgASgJQhOStRgLVUlEIGRvIEFsdm+wtRgC'
    'UgdhbHZvVWlkEjgKC3BvbnRvc191aWRzGAggAygJQheStRgPVUlEcyBkb3MgUG9udG9zsLUYAl'
    'IKcG9udG9zVWlkcxIUCgNpZHMYASADKAlCAhgBUgNpZHMSGAoFZ3J1cG8YAiABKAlCAhgBUgVn'
    'cnVwbxIYCgVzZXRvchgDIAEoCUICGAFSBXNldG9yEh4KCGVzY2FsYWRhGAQgASgJQgIYAVIIZX'
    'NjYWxhZGESRQoQYWp1c3RlX2RlX2NhbWVyYRgGIAEoCzIbLmFyZXN0YS5NYXBhLkFqdXN0ZURl'
    'Q2FtZXJhUg5hanVzdGVEZUNhbWVyYToEkLUYAkoECAUQBlIQaW5kaWNlX21hcGFfYWx2bzoEkL'
    'UYBkoECAUQBg==');

@$core.Deprecated('Use boundingCirculoDescriptor instead')
const BoundingCirculo$json = {
  '1': 'BoundingCirculo',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 5, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 5, '10': 'y'},
    {'1': 'raio', '3': 3, '4': 1, '5': 5, '10': 'raio'},
  ],
  '7': {},
};

/// Descriptor for `BoundingCirculo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List boundingCirculoDescriptor = $convert.base64Decode(
    'Cg9Cb3VuZGluZ0NpcmN1bG8SDAoBeBgBIAEoBVIBeBIMCgF5GAIgASgFUgF5EhIKBHJhaW8YAy'
    'ABKAVSBHJhaW86BJC1GAI=');

@$core.Deprecated('Use boundingQuadradoDescriptor instead')
const BoundingQuadrado$json = {
  '1': 'BoundingQuadrado',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 5, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 5, '10': 'y'},
    {'1': 'lado', '3': 3, '4': 1, '5': 5, '10': 'lado'},
  ],
  '7': {},
};

/// Descriptor for `BoundingQuadrado`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List boundingQuadradoDescriptor = $convert.base64Decode(
    'ChBCb3VuZGluZ1F1YWRyYWRvEgwKAXgYASABKAVSAXgSDAoBeRgCIAEoBVIBeRISCgRsYWRvGA'
    'MgASgFUgRsYWRvOgSQtRgC');

@$core.Deprecated('Use boundingRetanguloDescriptor instead')
const BoundingRetangulo$json = {
  '1': 'BoundingRetangulo',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 5, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 5, '10': 'y'},
    {'1': 'comprimento', '3': 5, '4': 1, '5': 5, '10': 'comprimento'},
    {'1': 'largura', '3': 6, '4': 1, '5': 5, '10': 'largura'},
    {
      '1': 'angulo_graus_x100',
      '3': 7,
      '4': 1,
      '5': 17,
      '8': {},
      '10': 'anguloGrausX100'
    },
  ],
  '7': {},
  '9': [
    {'1': 3, '2': 4},
    {'1': 4, '2': 5},
  ],
};

/// Descriptor for `BoundingRetangulo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List boundingRetanguloDescriptor = $convert.base64Decode(
    'ChFCb3VuZGluZ1JldGFuZ3VsbxIMCgF4GAEgASgFUgF4EgwKAXkYAiABKAVSAXkSIAoLY29tcH'
    'JpbWVudG8YBSABKAVSC2NvbXByaW1lbnRvEhgKB2xhcmd1cmEYBiABKAVSB2xhcmd1cmESRQoR'
    'YW5ndWxvX2dyYXVzX3gxMDAYByABKBFCGZK1GBXDgm5ndWxvIChncmF1cyAqIDEwMClSD2FuZ3'
    'Vsb0dyYXVzWDEwMDoEkLUYAkoECAMQBEoECAQQBQ==');

@$core.Deprecated('Use boundingPoligonoDescriptor instead')
const BoundingPoligono$json = {
  '1': 'BoundingPoligono',
  '2': [
    {'1': 'coordenadas', '3': 1, '4': 3, '5': 5, '10': 'coordenadas'},
  ],
  '7': {},
};

/// Descriptor for `BoundingPoligono`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List boundingPoligonoDescriptor = $convert.base64Decode(
    'ChBCb3VuZGluZ1BvbGlnb25vEiAKC2Nvb3JkZW5hZGFzGAEgAygFUgtjb29yZGVuYWRhczoEkL'
    'UYAg==');

@$core.Deprecated('Use linhaTrajetoDescriptor instead')
const LinhaTrajeto$json = {
  '1': 'LinhaTrajeto',
  '2': [
    {
      '1': 'estilo',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.aresta.LinhaTrajeto.EstiloTraco',
      '8': {},
      '10': 'estilo'
    },
    {'1': 'espessura', '3': 4, '4': 1, '5': 5, '8': {}, '10': 'espessura'},
    {
      '1': 'conteudo',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.DadosConteudoLinha',
      '8': {},
      '9': 0,
      '10': 'conteudo'
    },
    {
      '1': 'compilado',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.aresta.DadosCompiladosLinha',
      '8': {},
      '9': 0,
      '10': 'compilado'
    },
  ],
  '4': [LinhaTrajeto_EstiloTraco$json],
  '7': {},
  '8': [
    {'1': 'representacao'},
  ],
};

@$core.Deprecated('Use linhaTrajetoDescriptor instead')
const LinhaTrajeto_EstiloTraco$json = {
  '1': 'EstiloTraco',
  '2': [
    {'1': 'TRACEJADO', '2': 0, '3': {}},
    {'1': 'SOLIDO', '2': 1, '3': {}},
    {'1': 'PONTILHADO', '2': 2, '3': {}},
    {'1': 'CAMINHADA', '2': 3, '3': {}},
  ],
};

/// Descriptor for `LinhaTrajeto`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List linhaTrajetoDescriptor = $convert.base64Decode(
    'CgxMaW5oYVRyYWpldG8STgoGZXN0aWxvGAEgASgOMiAuYXJlc3RhLkxpbmhhVHJhamV0by5Fc3'
    'RpbG9UcmFjb0IUkrUYEEVzdGlsbyBkbyBUcmHDp29SBmVzdGlsbxIrCgllc3Blc3N1cmEYBCAB'
    'KAVCDZK1GAlFc3Blc3N1cmFSCWVzcGVzc3VyYRJHCghjb250ZXVkbxgCIAEoCzIaLmFyZXN0YS'
    '5EYWRvc0NvbnRldWRvTGluaGFCDZK1GAlDb250ZcO6ZG9IAFIIY29udGV1ZG8SQgoJY29tcGls'
    'YWRvGAMgASgLMhwuYXJlc3RhLkRhZG9zQ29tcGlsYWRvc0xpbmhhQgSwtRgCSABSCWNvbXBpbG'
    'FkbyK4AQoLRXN0aWxvVHJhY28SKQoJVFJBQ0VKQURPEAAaGoq1GBZUcmFjZWphZG8gKFJvdGEg'
    'TGl2cmUpEisKBlNPTElETxABGh+KtRgbU8OzbGlkbyAoQ29yZGEgRml4YSAvIENhYm8pEisKCl'
    'BPTlRJTEhBRE8QAhobirUYF1BvbnRpbGhhZG8gKEFydGlmaWNpYWwpEiQKCUNBTUlOSEFEQRAD'
    'GhWKtRgRQ2FtaW5oYWRhIChTZXRhcyk6BJC1GAJCDwoNcmVwcmVzZW50YWNhbw==');

@$core.Deprecated('Use dadosConteudoLinhaDescriptor instead')
const DadosConteudoLinha$json = {
  '1': 'DadosConteudoLinha',
  '2': [
    {
      '1': 'nos',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.aresta.NoTrajeto',
      '8': {},
      '10': 'nos'
    },
  ],
  '7': {},
};

/// Descriptor for `DadosConteudoLinha`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dadosConteudoLinhaDescriptor = $convert.base64Decode(
    'ChJEYWRvc0NvbnRldWRvTGluaGESOAoDbm9zGAEgAygLMhEuYXJlc3RhLk5vVHJhamV0b0ITkr'
    'UYD07Ds3MgZG8gVHJhamV0b1IDbm9zOgSQtRgC');

@$core.Deprecated('Use noTrajetoDescriptor instead')
const NoTrajeto$json = {
  '1': 'NoTrajeto',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 5, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 5, '10': 'y'},
    {
      '1': 'tipo',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.aresta.NoTrajeto.TipoNo',
      '8': {},
      '10': 'tipo'
    },
    {'1': 'rotulo', '3': 4, '4': 1, '5': 9, '8': {}, '10': 'rotulo'},
    {'1': 'raio', '3': 5, '4': 1, '5': 5, '8': {}, '10': 'raio'},
    {
      '1': 'tamanho_fonte',
      '3': 6,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'tamanhoFonte'
    },
    {'1': 'cor', '3': 7, '4': 1, '5': 9, '8': {}, '10': 'cor'},
  ],
  '4': [NoTrajeto_TipoNo$json],
  '7': {},
};

@$core.Deprecated('Use noTrajetoDescriptor instead')
const NoTrajeto_TipoNo$json = {
  '1': 'TipoNo',
  '2': [
    {'1': 'PASSAGEM', '2': 0, '3': {}},
    {'1': 'CIRCULO_IDENTIFICADOR', '2': 1, '3': {}},
    {'1': 'INICIO_AGACHADO', '2': 2, '3': {}},
    {'1': 'PROTECAO_FIXA', '2': 3, '3': {}},
    {'1': 'PARADA_INTERMEDIARIA', '2': 4, '3': {}},
    {'1': 'TOP_PARADA', '2': 5, '3': {}},
    {'1': 'CRUX', '2': 6, '3': {}},
    {'1': 'PROTECAO_MOVEL', '2': 7, '3': {}},
    {'1': 'PROTECAO_PITON', '2': 8, '3': {}},
    {'1': 'PROTECAO_FITA', '2': 9, '3': {}},
    {'1': 'BURACO_CLIFF', '2': 10, '3': {}},
    {'1': 'FIM_TOP', '2': 11, '3': {}},
    {'1': 'SETA_DIRECIONAL', '2': 12, '3': {}},
  ],
};

/// Descriptor for `NoTrajeto`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List noTrajetoDescriptor = $convert.base64Decode(
    'CglOb1RyYWpldG8SDAoBeBgBIAEoBVIBeBIMCgF5GAIgASgFUgF5Ej0KBHRpcG8YAyABKA4yGC'
    '5hcmVzdGEuTm9UcmFqZXRvLlRpcG9Ob0IPkrUYC1RpcG8gZG8gTsOzUgR0aXBvEiMKBnJvdHVs'
    'bxgEIAEoCUILkrUYB1LDs3R1bG9SBnJvdHVsbxIoCgRyYWlvGAUgASgFQhSStRgQUmFpbyBkby'
    'BDw61yY3Vsb1IEcmFpbxI5Cg10YW1hbmhvX2ZvbnRlGAYgASgFQhSStRgQVGFtYW5obyBkYSBG'
    'b250ZVIMdGFtYW5ob0ZvbnRlEhkKA2NvchgHIAEoCUIHkrUYA0NvclIDY29yItsECgZUaXBvTm'
    '8SJAoIUEFTU0FHRU0QABoWirUYEkludmlzw612ZWwgKEN1cnZhKRI1ChVDSVJDVUxPX0lERU5U'
    'SUZJQ0FET1IQARoairUYFkPDrXJjdWxvIElkZW50aWZpY2Fkb3ISOwoPSU5JQ0lPX0FHQUNIQU'
    'RPEAIaJoq1GCJDw61yY3VsbyBJZGVudGlmaWNhZG9yIChTaXQgU3RhcnQpEioKDVBST1RFQ0FP'
    'X0ZJWEEQAxoXirUYE1Byb3Rlw6fDo28gRml4YSAoWCkSOAoUUEFSQURBX0lOVEVSTUVESUFSSU'
    'EQBBoeirUYGlBhcmFkYSBJbnRlcm1lZGnDoXJpYSAoWFgpEisKClRPUF9QQVJBREEQBRobirUY'
    'F1RvcCAvIFBhcmFkYSBGaW5hbCAoWFgpEhoKBENSVVgQBhoQirUYDENydXggKENoYXZlKRIvCg'
    '5QUk9URUNBT19NT1ZFTBAHGhuKtRgXUHJvdGXDp8OjbyBNw7N2ZWwgKOKWsykSHgoOUFJPVEVD'
    'QU9fUElUT04QCBoKirUYBlDDrXRvbhIbCg1QUk9URUNBT19GSVRBEAkaCIq1GARGaXRhEiUKDE'
    'JVUkFDT19DTElGRhAKGhOKtRgPQnVyYWNvIGRlIENsaWZmEjEKB0ZJTV9UT1AQCxokirUYIEPD'
    'rXJjdWxvIElkZW50aWZpY2Fkb3IgKEZpbS9Ub3ApEkAKD1NFVEFfRElSRUNJT05BTBAMGiuKtR'
    'gnU2V0YSBEaXJlY2lvbmFsIChNb3ZpbWVudG8gLyBEaW7Dom1pY28pOgSQtRgC');

@$core.Deprecated('Use dadosCompiladosLinhaDescriptor instead')
const DadosCompiladosLinha$json = {
  '1': 'DadosCompiladosLinha',
  '2': [
    {'1': 'caminho_svg', '3': 1, '4': 1, '5': 9, '10': 'caminhoSvg'},
    {
      '1': 'caixa_delimitadora',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.BoundingRetangulo',
      '10': 'caixaDelimitadora'
    },
    {
      '1': 'marcadores',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.aresta.MarcadorCompilado',
      '10': 'marcadores'
    },
  ],
  '7': {},
};

/// Descriptor for `DadosCompiladosLinha`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dadosCompiladosLinhaDescriptor = $convert.base64Decode(
    'ChREYWRvc0NvbXBpbGFkb3NMaW5oYRIfCgtjYW1pbmhvX3N2ZxgBIAEoCVIKY2FtaW5ob1N2Zx'
    'JIChJjYWl4YV9kZWxpbWl0YWRvcmEYAiABKAsyGS5hcmVzdGEuQm91bmRpbmdSZXRhbmd1bG9S'
    'EWNhaXhhRGVsaW1pdGFkb3JhEjkKCm1hcmNhZG9yZXMYAyADKAsyGS5hcmVzdGEuTWFyY2Fkb3'
    'JDb21waWxhZG9SCm1hcmNhZG9yZXM6BJC1GAQ=');

@$core.Deprecated('Use marcadorCompiladoDescriptor instead')
const MarcadorCompilado$json = {
  '1': 'MarcadorCompilado',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 5, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 5, '10': 'y'},
    {
      '1': 'angulo_graus_x100',
      '3': 3,
      '4': 1,
      '5': 17,
      '10': 'anguloGrausX100'
    },
    {
      '1': 'tipo',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.aresta.NoTrajeto.TipoNo',
      '10': 'tipo'
    },
    {'1': 'rotulo', '3': 5, '4': 1, '5': 9, '10': 'rotulo'},
    {'1': 'raio', '3': 6, '4': 1, '5': 5, '10': 'raio'},
    {'1': 'tamanho_fonte', '3': 7, '4': 1, '5': 5, '10': 'tamanhoFonte'},
    {'1': 'cor', '3': 8, '4': 1, '5': 9, '10': 'cor'},
  ],
  '7': {},
};

/// Descriptor for `MarcadorCompilado`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marcadorCompiladoDescriptor = $convert.base64Decode(
    'ChFNYXJjYWRvckNvbXBpbGFkbxIMCgF4GAEgASgFUgF4EgwKAXkYAiABKAVSAXkSKgoRYW5ndW'
    'xvX2dyYXVzX3gxMDAYAyABKBFSD2FuZ3Vsb0dyYXVzWDEwMBIsCgR0aXBvGAQgASgOMhguYXJl'
    'c3RhLk5vVHJhamV0by5UaXBvTm9SBHRpcG8SFgoGcm90dWxvGAUgASgJUgZyb3R1bG8SEgoEcm'
    'FpbxgGIAEoBVIEcmFpbxIjCg10YW1hbmhvX2ZvbnRlGAcgASgFUgx0YW1hbmhvRm9udGUSEAoD'
    'Y29yGAggASgJUgNjb3I6BJC1GAQ=');

@$core.Deprecated('Use escaladaDescriptor instead')
const Escalada$json = {
  '1': 'Escalada',
  '2': [
    {'1': 'uid', '3': 8, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {
      '1': 'via_esportiva',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.aresta.ViaEsportiva',
      '9': 0,
      '10': 'viaEsportiva'
    },
    {
      '1': 'via_movel',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.ViaMovel',
      '8': {},
      '9': 0,
      '10': 'viaMovel'
    },
    {
      '1': 'boulder',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.aresta.Boulder',
      '9': 0,
      '10': 'boulder'
    },
    {
      '1': 'via_multiplas_enfiadas',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.aresta.ViaMultiplasEnfiadas',
      '8': {},
      '9': 0,
      '10': 'viaMultiplasEnfiadas'
    },
    {
      '1': 'highline',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.aresta.Highline',
      '9': 0,
      '10': 'highline'
    },
    {
      '1': 'betas',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.aresta.MidiaBeta',
      '8': {},
      '10': 'betas'
    },
    {
      '1': 'mapas',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.aresta.Mapa',
      '8': {},
      '10': 'mapas'
    },
  ],
  '7': {},
  '8': [
    {'1': 'tipo'},
  ],
};

/// Descriptor for `Escalada`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List escaladaDescriptor = $convert.base64Decode(
    'CghFc2NhbGFkYRIWCgN1aWQYCCABKAlCBLC1GAJSA3VpZBI7Cg12aWFfZXNwb3J0aXZhGAEgAS'
    'gLMhQuYXJlc3RhLlZpYUVzcG9ydGl2YUgAUgx2aWFFc3BvcnRpdmESPwoJdmlhX21vdmVsGAIg'
    'ASgLMhAuYXJlc3RhLlZpYU1vdmVsQg6StRgKVmlhIE3Ds3ZlbEgAUgh2aWFNb3ZlbBIrCgdib3'
    'VsZGVyGAMgASgLMg8uYXJlc3RhLkJvdWxkZXJIAFIHYm91bGRlchJxChZ2aWFfbXVsdGlwbGFz'
    'X2VuZmlhZGFzGAQgASgLMhwuYXJlc3RhLlZpYU11bHRpcGxhc0VuZmlhZGFzQhuStRgXVmlhIE'
    '3Dumx0aXBsYXMgRW5maWFkYXNIAFIUdmlhTXVsdGlwbGFzRW5maWFkYXMSLgoIaGlnaGxpbmUY'
    'BSABKAsyEC5hcmVzdGEuSGlnaGxpbmVIAFIIaGlnaGxpbmUSPgoFYmV0YXMYBiADKAsyES5hcm'
    'VzdGEuTWlkaWFCZXRhQhWStRgRQmV0YXMgZGEgRXNjYWxhZGFSBWJldGFzEi0KBW1hcGFzGAcg'
    'AygLMgwuYXJlc3RhLk1hcGFCCZK1GAVNYXBhc1IFbWFwYXM6BJC1GAFCBgoEdGlwbw==');

@$core.Deprecated('Use viaEsportivaDescriptor instead')
const ViaEsportiva$json = {
  '1': 'ViaEsportiva',
  '2': [
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'destaque', '3': 18, '4': 1, '5': 8, '8': {}, '10': 'destaque'},
    {
      '1': 'dificuldade',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauVia.GrauVia',
      '10': 'dificuldade'
    },
    {
      '1': 'dificuldade_artificial',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauArtificial.GrauArtificial',
      '8': {},
      '10': 'dificuldadeArtificial'
    },
    {
      '1': 'exposicao',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauExposicao.GrauExposicao',
      '8': {},
      '10': 'exposicao'
    },
    {
      '1': 'tipo_parede',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.aresta.TipoParede.TipoParede',
      '8': {},
      '10': 'tipoParede'
    },
    {'1': 'extensao', '3': 6, '4': 1, '5': 5, '8': {}, '10': 'extensao'},
    {
      '1': 'quantidade_protecoes_intermediarias',
      '3': 7,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'quantidadeProtecoesIntermediarias'
    },
    {
      '1': 'quantidade_protecoes_parada',
      '3': 8,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'quantidadeProtecoesParada'
    },
    {
      '1': 'tipo_ancoragem',
      '3': 9,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'tipoAncoragem'
    },
    {'1': 'conquistadores', '3': 10, '4': 3, '5': 9, '10': 'conquistadores'},
    {
      '1': 'data_abertura',
      '3': 11,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dataAbertura'
    },
    {
      '1': 'data_manutencao',
      '3': 12,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dataManutencao'
    },
    {'1': 'descricao', '3': 13, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {
      '1': 'url_video_beta',
      '3': 14,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlVideoBeta'
    },
    {
      '1': 'chave_pix_manutencao',
      '3': 15,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'chavePixManutencao'
    },
  ],
  '9': [
    {'1': 16, '2': 17},
  ],
};

/// Descriptor for `ViaEsportiva`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List viaEsportivaDescriptor = $convert.base64Decode(
    'CgxWaWFFc3BvcnRpdmESEgoEbm9tZRgBIAEoCVIEbm9tZRJXCghkZXN0YXF1ZRgSIAEoCEI7kr'
    'UYC8OJIERlc3RhcXVlyrUYDk7Do28gaW5mb3JtYWRv0rUYDlNpbSAoRGVzdGFxdWUp2rUYBE7D'
    'o29SCGRlc3RhcXVlEjkKC2RpZmljdWxkYWRlGAIgASgOMhcuYXJlc3RhLkdyYXVWaWEuR3JhdV'
    'ZpYVILZGlmaWN1bGRhZGUSYgoWZGlmaWN1bGRhZGVfYXJ0aWZpY2lhbBgDIAEoDjIlLmFyZXN0'
    'YS5HcmF1QXJ0aWZpY2lhbC5HcmF1QXJ0aWZpY2lhbEIE6LUYAVIVZGlmaWN1bGRhZGVBcnRpZm'
    'ljaWFsEl4KCWV4cG9zaWNhbxgEIAEoDjIjLmFyZXN0YS5HcmF1RXhwb3NpY2FvLkdyYXVFeHBv'
    'c2ljYW9CG5K1GBNHcmF1IGRlIEV4cG9zacOnw6Nv6LUYAVIJZXhwb3NpY2FvElYKC3RpcG9fcG'
    'FyZWRlGAUgASgOMh0uYXJlc3RhLlRpcG9QYXJlZGUuVGlwb1BhcmVkZUIWkrUYDlRpcG8gZGUg'
    'UGFyZWRl6LUYAVIKdGlwb1BhcmVkZRIpCghleHRlbnNhbxgGIAEoBUINkrUYCUV4dGVuc8Ojb1'
    'IIZXh0ZW5zYW8SfQojcXVhbnRpZGFkZV9wcm90ZWNvZXNfaW50ZXJtZWRpYXJpYXMYByABKAVC'
    'LZK1GClRdWFudGlkYWRlIGRlIFByb3Rlw6fDtWVzIEludGVybWVkacOhcmlhc1IhcXVhbnRpZG'
    'FkZVByb3RlY29lc0ludGVybWVkaWFyaWFzEmcKG3F1YW50aWRhZGVfcHJvdGVjb2VzX3BhcmFk'
    'YRgIIAEoBUInkrUYI1F1YW50aWRhZGUgZGUgUHJvdGXDp8O1ZXMgbmEgUGFyYWRhUhlxdWFudG'
    'lkYWRlUHJvdGVjb2VzUGFyYWRhEkAKDnRpcG9fYW5jb3JhZ2VtGAkgASgJQhmStRgRVGlwbyBk'
    'ZSBBbmNvcmFnZW3otRgBUg10aXBvQW5jb3JhZ2VtEiYKDmNvbnF1aXN0YWRvcmVzGAogAygJUg'
    '5jb25xdWlzdGFkb3JlcxI5Cg1kYXRhX2FiZXJ0dXJhGAsgASgJQhSStRgQRGF0YSBkZSBBYmVy'
    'dHVyYVIMZGF0YUFiZXJ0dXJhEk0KD2RhdGFfbWFudXRlbmNhbxgMIAEoCUIkkrUYHERhdGEgZG'
    'Egw5psdGltYSBNYW51dGVuw6fDo2/otRgBUg5kYXRhTWFudXRlbmNhbxIxCglkZXNjcmljYW8Y'
    'DSABKAlCE5K1GAtEZXNjcmnDp8Ojb6i1GAFSCWRlc2NyaWNhbxJHCg51cmxfdmlkZW9fYmV0YR'
    'gOIAEoCUIhkrUYFVVSTCBkbyBWw61kZW8gZG8gQmV0YZi1GALotRgBUgx1cmxWaWRlb0JldGES'
    'VQoUY2hhdmVfcGl4X21hbnV0ZW5jYW8YDyABKAlCI5K1GBtDaGF2ZSBQaXggcGFyYSBNYW51dG'
    'Vuw6fDo2/otRgBUhJjaGF2ZVBpeE1hbnV0ZW5jYW9KBAgQEBE=');

@$core.Deprecated('Use viaMovelDescriptor instead')
const ViaMovel$json = {
  '1': 'ViaMovel',
  '2': [
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'destaque', '3': 20, '4': 1, '5': 8, '8': {}, '10': 'destaque'},
    {
      '1': 'dificuldade',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauVia.GrauVia',
      '10': 'dificuldade'
    },
    {
      '1': 'dificuldade_artificial',
      '3': 17,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauArtificial.GrauArtificial',
      '8': {},
      '10': 'dificuldadeArtificial'
    },
    {
      '1': 'dificuldade_artificial_em_livre',
      '3': 18,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauVia.GrauVia',
      '8': {},
      '10': 'dificuldadeArtificialEmLivre'
    },
    {
      '1': 'exposicao',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauExposicao.GrauExposicao',
      '8': {},
      '10': 'exposicao'
    },
    {
      '1': 'tipo_parede',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.aresta.TipoParede.TipoParede',
      '8': {},
      '10': 'tipoParede'
    },
    {'1': 'extensao', '3': 5, '4': 1, '5': 5, '8': {}, '10': 'extensao'},
    {
      '1': 'quantidade_protecoes_intermediarias',
      '3': 6,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'quantidadeProtecoesIntermediarias'
    },
    {
      '1': 'quantidade_protecoes_parada',
      '3': 7,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'quantidadeProtecoesParada'
    },
    {
      '1': 'protecoes_moveis',
      '3': 8,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'protecoesMoveis'
    },
    {
      '1': 'tipo_ancoragem',
      '3': 9,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'tipoAncoragem'
    },
    {'1': 'conquistadores', '3': 10, '4': 3, '5': 9, '10': 'conquistadores'},
    {
      '1': 'data_abertura',
      '3': 11,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dataAbertura'
    },
    {
      '1': 'data_manutencao',
      '3': 12,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dataManutencao'
    },
    {'1': 'descricao', '3': 13, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {
      '1': 'url_video_beta',
      '3': 14,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlVideoBeta'
    },
    {
      '1': 'chave_pix_manutencao',
      '3': 15,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'chavePixManutencao'
    },
  ],
  '9': [
    {'1': 21, '2': 22},
  ],
};

/// Descriptor for `ViaMovel`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List viaMovelDescriptor = $convert.base64Decode(
    'CghWaWFNb3ZlbBISCgRub21lGAEgASgJUgRub21lElcKCGRlc3RhcXVlGBQgASgIQjuStRgLw4'
    'kgRGVzdGFxdWXKtRgOTsOjbyBpbmZvcm1hZG/StRgOU2ltIChEZXN0YXF1ZSnatRgETsOjb1II'
    'ZGVzdGFxdWUSOQoLZGlmaWN1bGRhZGUYAiABKA4yFy5hcmVzdGEuR3JhdVZpYS5HcmF1VmlhUg'
    'tkaWZpY3VsZGFkZRJiChZkaWZpY3VsZGFkZV9hcnRpZmljaWFsGBEgASgOMiUuYXJlc3RhLkdy'
    'YXVBcnRpZmljaWFsLkdyYXVBcnRpZmljaWFsQgTotRgBUhVkaWZpY3VsZGFkZUFydGlmaWNpYW'
    'wSkAEKH2RpZmljdWxkYWRlX2FydGlmaWNpYWxfZW1fbGl2cmUYEiABKA4yFy5hcmVzdGEuR3Jh'
    'dVZpYS5HcmF1VmlhQjCStRgoRGlmaWN1bGRhZGUgZG8gbGFuY2UgYXJ0aWZpY2lhbCBlbSBsaX'
    'ZyZei1GAFSHGRpZmljdWxkYWRlQXJ0aWZpY2lhbEVtTGl2cmUSXgoJZXhwb3NpY2FvGAMgASgO'
    'MiMuYXJlc3RhLkdyYXVFeHBvc2ljYW8uR3JhdUV4cG9zaWNhb0IbkrUYE0dyYXUgZGUgRXhwb3'
    'Npw6fDo2/otRgBUglleHBvc2ljYW8SVgoLdGlwb19wYXJlZGUYBCABKA4yHS5hcmVzdGEuVGlw'
    'b1BhcmVkZS5UaXBvUGFyZWRlQhaStRgOVGlwbyBkZSBQYXJlZGXotRgBUgp0aXBvUGFyZWRlEi'
    'kKCGV4dGVuc2FvGAUgASgFQg2StRgJRXh0ZW5zw6NvUghleHRlbnNhbxKBAQojcXVhbnRpZGFk'
    'ZV9wcm90ZWNvZXNfaW50ZXJtZWRpYXJpYXMYBiABKAVCMZK1GClRdWFudGlkYWRlIGRlIFByb3'
    'Rlw6fDtWVzIEludGVybWVkacOhcmlhc+i1GAFSIXF1YW50aWRhZGVQcm90ZWNvZXNJbnRlcm1l'
    'ZGlhcmlhcxJrChtxdWFudGlkYWRlX3Byb3RlY29lc19wYXJhZGEYByABKAVCK5K1GCNRdWFudG'
    'lkYWRlIGRlIFByb3Rlw6fDtWVzIG5hIFBhcmFkYei1GAFSGXF1YW50aWRhZGVQcm90ZWNvZXNQ'
    'YXJhZGESSgoQcHJvdGVjb2VzX21vdmVpcxgIIAEoCUIfkrUYG1RpcG8gZGUgUHJvdGXDp8O1ZX'
    'MgTcOzdmVpc1IPcHJvdGVjb2VzTW92ZWlzEkAKDnRpcG9fYW5jb3JhZ2VtGAkgASgJQhmStRgR'
    'VGlwbyBkZSBBbmNvcmFnZW3otRgBUg10aXBvQW5jb3JhZ2VtEiYKDmNvbnF1aXN0YWRvcmVzGA'
    'ogAygJUg5jb25xdWlzdGFkb3JlcxI5Cg1kYXRhX2FiZXJ0dXJhGAsgASgJQhSStRgQRGF0YSBk'
    'ZSBBYmVydHVyYVIMZGF0YUFiZXJ0dXJhEk0KD2RhdGFfbWFudXRlbmNhbxgMIAEoCUIkkrUYHE'
    'RhdGEgZGEgw5psdGltYSBNYW51dGVuw6fDo2/otRgBUg5kYXRhTWFudXRlbmNhbxIxCglkZXNj'
    'cmljYW8YDSABKAlCE5K1GAtEZXNjcmnDp8Ojb6i1GAFSCWRlc2NyaWNhbxJHCg51cmxfdmlkZW'
    '9fYmV0YRgOIAEoCUIhkrUYFVVSTCBkbyBWw61kZW8gZG8gQmV0YZi1GALotRgBUgx1cmxWaWRl'
    'b0JldGESVQoUY2hhdmVfcGl4X21hbnV0ZW5jYW8YDyABKAlCI5K1GBtDaGF2ZSBQaXggcGFyYS'
    'BNYW51dGVuw6fDo2/otRgBUhJjaGF2ZVBpeE1hbnV0ZW5jYW9KBAgVEBY=');

@$core.Deprecated('Use boulderDescriptor instead')
const Boulder$json = {
  '1': 'Boulder',
  '2': [
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'destaque', '3': 11, '4': 1, '5': 8, '8': {}, '10': 'destaque'},
    {
      '1': 'dificuldade',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauBoulder.GrauBoulder',
      '10': 'dificuldade'
    },
    {
      '1': 'tipo_parede',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.aresta.TipoParede.TipoParede',
      '8': {},
      '10': 'tipoParede'
    },
    {'1': 'conquistadores', '3': 4, '4': 3, '5': 9, '10': 'conquistadores'},
    {
      '1': 'data_abertura',
      '3': 5,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dataAbertura'
    },
    {'1': 'descricao', '3': 6, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {
      '1': 'url_video_beta',
      '3': 7,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlVideoBeta'
    },
    {
      '1': 'chave_pix_manutencao',
      '3': 8,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'chavePixManutencao'
    },
  ],
  '9': [
    {'1': 12, '2': 13},
  ],
};

/// Descriptor for `Boulder`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List boulderDescriptor = $convert.base64Decode(
    'CgdCb3VsZGVyEhIKBG5vbWUYASABKAlSBG5vbWUSVwoIZGVzdGFxdWUYCyABKAhCO5K1GAvDiS'
    'BEZXN0YXF1Zcq1GA5Ow6NvIGluZm9ybWFkb9K1GA5TaW0gKERlc3RhcXVlKdq1GAROw6NvUghk'
    'ZXN0YXF1ZRJBCgtkaWZpY3VsZGFkZRgCIAEoDjIfLmFyZXN0YS5HcmF1Qm91bGRlci5HcmF1Qm'
    '91bGRlclILZGlmaWN1bGRhZGUSUgoLdGlwb19wYXJlZGUYAyABKA4yHS5hcmVzdGEuVGlwb1Bh'
    'cmVkZS5UaXBvUGFyZWRlQhKStRgOVGlwbyBkZSBQYXJlZGVSCnRpcG9QYXJlZGUSJgoOY29ucX'
    'Vpc3RhZG9yZXMYBCADKAlSDmNvbnF1aXN0YWRvcmVzEjkKDWRhdGFfYWJlcnR1cmEYBSABKAlC'
    'FJK1GBBEYXRhIGRlIEFiZXJ0dXJhUgxkYXRhQWJlcnR1cmESMQoJZGVzY3JpY2FvGAYgASgJQh'
    'OStRgLRGVzY3Jpw6fDo2+otRgBUglkZXNjcmljYW8SRwoOdXJsX3ZpZGVvX2JldGEYByABKAlC'
    'IZK1GBVVUkwgZG8gVsOtZGVvIGRvIEJldGGYtRgC6LUYAVIMdXJsVmlkZW9CZXRhElUKFGNoYX'
    'ZlX3BpeF9tYW51dGVuY2FvGAggASgJQiOStRgbQ2hhdmUgUGl4IHBhcmEgTWFudXRlbsOnw6Nv'
    '6LUYAVISY2hhdmVQaXhNYW51dGVuY2FvSgQIDBAN');

@$core.Deprecated('Use viaMultiplasEnfiadasDescriptor instead')
const ViaMultiplasEnfiadas$json = {
  '1': 'ViaMultiplasEnfiadas',
  '2': [
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'destaque', '3': 25, '4': 1, '5': 8, '8': {}, '10': 'destaque'},
    {
      '1': 'dificuldade_media',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauVia.GrauVia',
      '8': {},
      '10': 'dificuldadeMedia'
    },
    {
      '1': 'dificuldade_maxima',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauVia.GrauVia',
      '8': {},
      '10': 'dificuldadeMaxima'
    },
    {
      '1': 'dificuldade_artificial',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauArtificial.GrauArtificial',
      '8': {},
      '10': 'dificuldadeArtificial'
    },
    {
      '1': 'dificuldade_artificial_em_livre',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauVia.GrauVia',
      '8': {},
      '10': 'dificuldadeArtificialEmLivre'
    },
    {
      '1': 'exposicao',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauExposicao.GrauExposicao',
      '8': {},
      '10': 'exposicao'
    },
    {
      '1': 'duracao',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.aresta.GrauDuracao.GrauDuracao',
      '8': {},
      '10': 'duracao'
    },
    {
      '1': 'numero_enfiadas',
      '3': 8,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'numeroEnfiadas'
    },
    {
      '1': 'comprimento_total',
      '3': 9,
      '4': 1,
      '5': 5,
      '10': 'comprimentoTotal'
    },
    {
      '1': 'comprimento_maior_enfiada',
      '3': 10,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'comprimentoMaiorEnfiada'
    },
    {
      '1': 'quantidade_costuras_intermediarias',
      '3': 22,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'quantidadeCosturasIntermediarias'
    },
    {
      '1': 'quantidade_equipamentos_parada',
      '3': 23,
      '4': 1,
      '5': 5,
      '8': {},
      '10': 'quantidadeEquipamentosParada'
    },
    {
      '1': 'tipo_via_multiplas_enfiadas',
      '3': 11,
      '4': 1,
      '5': 14,
      '6': '.aresta.ViaMultiplasEnfiadas.TipoViaMultiplasEnfiadas',
      '10': 'tipoViaMultiplasEnfiadas'
    },
    {
      '1': 'equipamento_recomendado',
      '3': 12,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'equipamentoRecomendado'
    },
    {
      '1': 'enfiadas',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.aresta.Escalada',
      '10': 'enfiadas'
    },
    {'1': 'descricao', '3': 14, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {'1': 'conquistadores', '3': 15, '4': 3, '5': 9, '10': 'conquistadores'},
    {
      '1': 'data_abertura',
      '3': 16,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dataAbertura'
    },
    {
      '1': 'data_manutencao',
      '3': 17,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dataManutencao'
    },
    {
      '1': 'url_video_beta',
      '3': 18,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlVideoBeta'
    },
    {
      '1': 'chave_pix_manutencao',
      '3': 19,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'chavePixManutencao'
    },
  ],
  '4': [ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas$json],
  '9': [
    {'1': 21, '2': 22},
    {'1': 26, '2': 27},
  ],
};

@$core.Deprecated('Use viaMultiplasEnfiadasDescriptor instead')
const ViaMultiplasEnfiadas_TipoViaMultiplasEnfiadas$json = {
  '1': 'TipoViaMultiplasEnfiadas',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'TODA_FIXA', '2': 1},
    {'1': 'MISTA', '2': 2},
    {'1': 'TODA_MOVEL', '2': 3},
  ],
};

/// Descriptor for `ViaMultiplasEnfiadas`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List viaMultiplasEnfiadasDescriptor = $convert.base64Decode(
    'ChRWaWFNdWx0aXBsYXNFbmZpYWRhcxISCgRub21lGAEgASgJUgRub21lElcKCGRlc3RhcXVlGB'
    'kgASgIQjuStRgLw4kgRGVzdGFxdWXKtRgOTsOjbyBpbmZvcm1hZG/StRgOU2ltIChEZXN0YXF1'
    'ZSnatRgETsOjb1IIZGVzdGFxdWUSXAoRZGlmaWN1bGRhZGVfbWVkaWEYAiABKA4yFy5hcmVzdG'
    'EuR3JhdVZpYS5HcmF1VmlhQhaStRgSRGlmaWN1bGRhZGUgTcOpZGlhUhBkaWZpY3VsZGFkZU1l'
    'ZGlhEl8KEmRpZmljdWxkYWRlX21heGltYRgDIAEoDjIXLmFyZXN0YS5HcmF1VmlhLkdyYXVWaW'
    'FCF5K1GBNEaWZpY3VsZGFkZSBNw6F4aW1hUhFkaWZpY3VsZGFkZU1heGltYRJ4ChZkaWZpY3Vs'
    'ZGFkZV9hcnRpZmljaWFsGAQgASgOMiUuYXJlc3RhLkdyYXVBcnRpZmljaWFsLkdyYXVBcnRpZm'
    'ljaWFsQhqStRgWRGlmaWN1bGRhZGUgQXJ0aWZpY2lhbFIVZGlmaWN1bGRhZGVBcnRpZmljaWFs'
    'EoMBCh9kaWZpY3VsZGFkZV9hcnRpZmljaWFsX2VtX2xpdnJlGAUgASgOMhcuYXJlc3RhLkdyYX'
    'VWaWEuR3JhdVZpYUIjkrUYH0RpZmljdWxkYWRlIEFydGlmaWNpYWwgZW0gTGl2cmVSHGRpZmlj'
    'dWxkYWRlQXJ0aWZpY2lhbEVtTGl2cmUSWgoJZXhwb3NpY2FvGAYgASgOMiMuYXJlc3RhLkdyYX'
    'VFeHBvc2ljYW8uR3JhdUV4cG9zaWNhb0IXkrUYE0dyYXUgZGUgRXhwb3Npw6fDo29SCWV4cG9z'
    'aWNhbxJICgdkdXJhY2FvGAcgASgOMh8uYXJlc3RhLkdyYXVEdXJhY2FvLkdyYXVEdXJhY2FvQg'
    '2StRgJRHVyYcOnw6NvUgdkdXJhY2FvEkAKD251bWVyb19lbmZpYWRhcxgIIAEoBUIXkrUYE07D'
    'um1lcm8gZGUgRW5maWFkYXNSDm51bWVyb0VuZmlhZGFzEisKEWNvbXByaW1lbnRvX3RvdGFsGA'
    'kgASgFUhBjb21wcmltZW50b1RvdGFsEkAKGWNvbXByaW1lbnRvX21haW9yX2VuZmlhZGEYCiAB'
    'KAVCBOi1GAFSF2NvbXByaW1lbnRvTWFpb3JFbmZpYWRhEnwKInF1YW50aWRhZGVfY29zdHVyYX'
    'NfaW50ZXJtZWRpYXJpYXMYFiABKAVCLpK1GCZRdWFudGlkYWRlIGRlIENvc3R1cmFzIEludGVy'
    'bWVkacOhcmlhc+i1GAFSIHF1YW50aWRhZGVDb3N0dXJhc0ludGVybWVkaWFyaWFzEnQKHnF1YW'
    '50aWRhZGVfZXF1aXBhbWVudG9zX3BhcmFkYRgXIAEoBUIukrUYJlF1YW50aWRhZGUgZGUgRXF1'
    'aXBhbWVudG9zIHBhcmEgUGFyYWRh6LUYAVIccXVhbnRpZGFkZUVxdWlwYW1lbnRvc1BhcmFkYR'
    'J0Cht0aXBvX3ZpYV9tdWx0aXBsYXNfZW5maWFkYXMYCyABKA4yNS5hcmVzdGEuVmlhTXVsdGlw'
    'bGFzRW5maWFkYXMuVGlwb1ZpYU11bHRpcGxhc0VuZmlhZGFzUhh0aXBvVmlhTXVsdGlwbGFzRW'
    '5maWFkYXMSPQoXZXF1aXBhbWVudG9fcmVjb21lbmRhZG8YDCABKAlCBOi1GAFSFmVxdWlwYW1l'
    'bnRvUmVjb21lbmRhZG8SLAoIZW5maWFkYXMYDSADKAsyEC5hcmVzdGEuRXNjYWxhZGFSCGVuZm'
    'lhZGFzEjEKCWRlc2NyaWNhbxgOIAEoCUITkrUYC0Rlc2NyacOnw6NvqLUYAVIJZGVzY3JpY2Fv'
    'EiYKDmNvbnF1aXN0YWRvcmVzGA8gAygJUg5jb25xdWlzdGFkb3JlcxI5Cg1kYXRhX2FiZXJ0dX'
    'JhGBAgASgJQhSStRgQRGF0YSBkZSBBYmVydHVyYVIMZGF0YUFiZXJ0dXJhEk0KD2RhdGFfbWFu'
    'dXRlbmNhbxgRIAEoCUIkkrUYHERhdGEgZGEgw5psdGltYSBNYW51dGVuw6fDo2/otRgBUg5kYX'
    'RhTWFudXRlbmNhbxJHCg51cmxfdmlkZW9fYmV0YRgSIAEoCUIhkrUYFVVSTCBkbyBWw61kZW8g'
    'ZG8gQmV0YZi1GALotRgBUgx1cmxWaWRlb0JldGESVQoUY2hhdmVfcGl4X21hbnV0ZW5jYW8YEy'
    'ABKAlCI5K1GBtDaGF2ZSBQaXggcGFyYSBNYW51dGVuw6fDo2/otRgBUhJjaGF2ZVBpeE1hbnV0'
    'ZW5jYW8iVAoYVGlwb1ZpYU11bHRpcGxhc0VuZmlhZGFzEg4KCklOREVGSU5JRE8QABINCglUT0'
    'RBX0ZJWEEQARIJCgVNSVNUQRACEg4KClRPREFfTU9WRUwQA0oECBUQFkoECBoQGw==');

@$core.Deprecated('Use highlineDescriptor instead')
const Highline$json = {
  '1': 'Highline',
  '2': [
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'destaque', '3': 15, '4': 1, '5': 8, '8': {}, '10': 'destaque'},
    {'1': 'distancia', '3': 2, '4': 1, '5': 5, '8': {}, '10': 'distancia'},
    {'1': 'altura', '3': 3, '4': 1, '5': 5, '10': 'altura'},
    {'1': 'exposicao', '3': 4, '4': 1, '5': 5, '8': {}, '10': 'exposicao'},
    {'1': 'conquistadores', '3': 5, '4': 3, '5': 9, '10': 'conquistadores'},
    {
      '1': 'data_abertura',
      '3': 6,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dataAbertura'
    },
    {
      '1': 'data_manutencao',
      '3': 7,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'dataManutencao'
    },
    {
      '1': 'descricao_acesso',
      '3': 8,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'descricaoAcesso'
    },
    {
      '1': 'descricao_ancoragem',
      '3': 9,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'descricaoAncoragem'
    },
    {'1': 'descricao', '3': 10, '4': 1, '5': 9, '8': {}, '10': 'descricao'},
    {
      '1': 'url_video_beta',
      '3': 11,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'urlVideoBeta'
    },
    {
      '1': 'chave_pix_manutencao',
      '3': 12,
      '4': 1,
      '5': 9,
      '8': {},
      '10': 'chavePixManutencao'
    },
  ],
  '9': [
    {'1': 16, '2': 17},
  ],
};

/// Descriptor for `Highline`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List highlineDescriptor = $convert.base64Decode(
    'CghIaWdobGluZRISCgRub21lGAEgASgJUgRub21lElcKCGRlc3RhcXVlGA8gASgIQjuStRgLw4'
    'kgRGVzdGFxdWXKtRgOTsOjbyBpbmZvcm1hZG/StRgOU2ltIChEZXN0YXF1ZSnatRgETsOjb1II'
    'ZGVzdGFxdWUSLAoJZGlzdGFuY2lhGAIgASgFQg6StRgKRGlzdMOibmNpYVIJZGlzdGFuY2lhEh'
    'YKBmFsdHVyYRgDIAEoBVIGYWx0dXJhEjEKCWV4cG9zaWNhbxgEIAEoBUITkrUYC0V4cG9zacOn'
    'w6Nv6LUYAVIJZXhwb3NpY2FvEiYKDmNvbnF1aXN0YWRvcmVzGAUgAygJUg5jb25xdWlzdGFkb3'
    'JlcxI5Cg1kYXRhX2FiZXJ0dXJhGAYgASgJQhSStRgQRGF0YSBkZSBBYmVydHVyYVIMZGF0YUFi'
    'ZXJ0dXJhEk0KD2RhdGFfbWFudXRlbmNhbxgHIAEoCUIkkrUYHERhdGEgZGEgw5psdGltYSBNYW'
    '51dGVuw6fDo2/otRgBUg5kYXRhTWFudXRlbmNhbxJIChBkZXNjcmljYW9fYWNlc3NvGAggASgJ'
    'Qh2StRgVRGVzY3Jpw6fDo28gZG8gQWNlc3Nv6LUYAVIPZGVzY3JpY2FvQWNlc3NvElEKE2Rlc2'
    'NyaWNhb19hbmNvcmFnZW0YCSABKAlCIJK1GBhEZXNjcmnDp8OjbyBkYSBBbmNvcmFnZW3otRgB'
    'UhJkZXNjcmljYW9BbmNvcmFnZW0SMQoJZGVzY3JpY2FvGAogASgJQhOStRgLRGVzY3Jpw6fDo2'
    '+otRgBUglkZXNjcmljYW8SRwoOdXJsX3ZpZGVvX2JldGEYCyABKAlCIZK1GBVVUkwgZG8gVsOt'
    'ZGVvIGRvIEJldGGYtRgC6LUYAVIMdXJsVmlkZW9CZXRhElUKFGNoYXZlX3BpeF9tYW51dGVuY2'
    'FvGAwgASgJQiOStRgbQ2hhdmUgUGl4IHBhcmEgTWFudXRlbsOnw6Nv6LUYAVISY2hhdmVQaXhN'
    'YW51dGVuY2FvSgQIEBAR');

@$core.Deprecated('Use patrocinadorDescriptor instead')
const Patrocinador$json = {
  '1': 'Patrocinador',
  '2': [
    {'1': 'uid', '3': 5, '4': 1, '5': 9, '8': {}, '10': 'uid'},
    {'1': 'nome', '3': 1, '4': 1, '5': 9, '10': 'nome'},
    {'1': 'mensagem', '3': 2, '4': 1, '5': 9, '10': 'mensagem'},
    {'1': 'url_logo', '3': 3, '4': 1, '5': 9, '8': {}, '10': 'urlLogo'},
    {'1': 'url_link', '3': 4, '4': 1, '5': 9, '8': {}, '10': 'urlLink'},
  ],
  '7': {},
};

/// Descriptor for `Patrocinador`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List patrocinadorDescriptor = $convert.base64Decode(
    'CgxQYXRyb2NpbmFkb3ISFgoDdWlkGAUgASgJQgSwtRgCUgN1aWQSEgoEbm9tZRgBIAEoCVIEbm'
    '9tZRIaCghtZW5zYWdlbRgCIAEoCVIIbWVuc2FnZW0SKgoIdXJsX2xvZ28YAyABKAlCD5K1GAtV'
    'UkwgZGEgTG9nb1IHdXJsTG9nbxIqCgh1cmxfbGluaxgEIAEoCUIPkrUYC1VSTCBkbyBMaW5rUg'
    'd1cmxMaW5rOgSQtRgC');

@$core.Deprecated('Use coordenadaDescriptor instead')
const Coordenada$json = {
  '1': 'Coordenada',
  '2': [
    {'1': 'latitude', '3': 1, '4': 1, '5': 17, '8': {}, '10': 'latitude'},
    {'1': 'longitude', '3': 2, '4': 1, '5': 17, '8': {}, '10': 'longitude'},
  ],
  '7': {},
};

/// Descriptor for `Coordenada`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List coordenadaDescriptor = $convert.base64Decode(
    'CgpDb29yZGVuYWRhEiwKCGxhdGl0dWRlGAEgASgRQhCStRgITGF0aXR1ZGWwtRgGUghsYXRpdH'
    'VkZRIvCglsb25naXR1ZGUYAiABKBFCEZK1GAlMb25naXR1ZGWwtRgHUglsb25naXR1ZGU6BJC1'
    'GAc=');

@$core.Deprecated('Use tipoParedeDescriptor instead')
const TipoParede$json = {
  '1': 'TipoParede',
  '4': [TipoParede_TipoParede$json],
  '7': {},
};

@$core.Deprecated('Use tipoParedeDescriptor instead')
const TipoParede_TipoParede$json = {
  '1': 'TipoParede',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'POSITIVO', '2': 1},
    {'1': 'VERTICAL', '2': 2},
    {'1': 'NEGATIVO', '2': 3},
  ],
};

/// Descriptor for `TipoParede`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tipoParedeDescriptor = $convert.base64Decode(
    'CgpUaXBvUGFyZWRlIkYKClRpcG9QYXJlZGUSDgoKSU5ERUZJTklETxAAEgwKCFBPU0lUSVZPEA'
    'ESDAoIVkVSVElDQUwQAhIMCghORUdBVElWTxADOgSQtRgC');

@$core.Deprecated('Use grauViaDescriptor instead')
const GrauVia$json = {
  '1': 'GrauVia',
  '4': [GrauVia_GrauVia$json],
  '7': {},
};

@$core.Deprecated('Use grauViaDescriptor instead')
const GrauVia_GrauVia$json = {
  '1': 'GrauVia',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'PROJETO', '2': 1},
    {'1': 'BR_1', '2': 2},
    {'1': 'BR_1_BARRA_1SUP', '2': 35},
    {'1': 'BR_1SUP', '2': 3},
    {'1': 'FR_1', '2': 3},
    {'1': 'US_5_0', '2': 3},
    {'1': 'BR_1SUP_BARRA_2', '2': 36},
    {'1': 'BR_2', '2': 4},
    {'1': 'FR_2A', '2': 4},
    {'1': 'US_5_2', '2': 4},
    {'1': 'BR_2_BARRA_2SUP', '2': 37},
    {'1': 'BR_2SUP', '2': 5},
    {'1': 'FR_2C', '2': 5},
    {'1': 'US_5_3', '2': 5},
    {'1': 'BR_2SUP_BARRA_3', '2': 38},
    {'1': 'BR_3', '2': 6},
    {'1': 'FR_3B', '2': 6},
    {'1': 'US_5_5', '2': 6},
    {'1': 'BR_3_BARRA_3SUP', '2': 39},
    {'1': 'BR_3SUP', '2': 7},
    {'1': 'FR_4A', '2': 7},
    {'1': 'US_5_6', '2': 7},
    {'1': 'BR_3SUP_BARRA_4', '2': 40},
    {'1': 'BR_4', '2': 8},
    {'1': 'FR_4B_MAIS', '2': 8},
    {'1': 'US_5_7', '2': 8},
    {'1': 'BR_4_BARRA_4SUP', '2': 41},
    {'1': 'BR_4SUP', '2': 9},
    {'1': 'FR_5A_MAIS', '2': 9},
    {'1': 'US_5_9', '2': 9},
    {'1': 'BR_4SUP_BARRA_5', '2': 42},
    {'1': 'BR_5', '2': 10},
    {'1': 'FR_5C', '2': 10},
    {'1': 'US_5_10A', '2': 10},
    {'1': 'BR_5_BARRA_5SUP', '2': 43},
    {'1': 'BR_5SUP', '2': 11},
    {'1': 'FR_6A_MAIS', '2': 11},
    {'1': 'US_5_10B', '2': 11},
    {'1': 'BR_5SUP_BARRA_6', '2': 44},
    {'1': 'BR_6', '2': 12},
    {'1': 'FR_6B', '2': 12},
    {'1': 'US_5_10C', '2': 12},
    {'1': 'BR_6_BARRA_6SUP', '2': 45},
    {'1': 'BR_6SUP', '2': 13},
    {'1': 'FR_6B_MAIS', '2': 13},
    {'1': 'US_5_10D', '2': 13},
    {'1': 'BR_6SUP_BARRA_7A', '2': 46},
    {'1': 'BR_7A', '2': 14},
    {'1': 'FR_6C', '2': 14},
    {'1': 'US_5_11A', '2': 14},
    {'1': 'BR_7A_BARRA_7B', '2': 47},
    {'1': 'BR_7B', '2': 17},
    {'1': 'FR_6C_MAIS', '2': 17},
    {'1': 'US_5_11c', '2': 17},
    {'1': 'BR_7B_BARRA_7C', '2': 48},
    {'1': 'BR_7C', '2': 18},
    {'1': 'FR_7A', '2': 18},
    {'1': 'US_5_11D', '2': 18},
    {'1': 'BR_7C_BARRA_8A', '2': 49},
    {'1': 'BR_8A', '2': 19},
    {'1': 'FR_7A_MAIS', '2': 19},
    {'1': 'US_5_12A', '2': 19},
    {'1': 'BR_8A_BARRA_8B', '2': 50},
    {'1': 'BR_8B', '2': 20},
    {'1': 'FR_7B', '2': 20},
    {'1': 'US_5_12B', '2': 20},
    {'1': 'BR_8B_BARRA_8C', '2': 51},
    {'1': 'BR_8C', '2': 21},
    {'1': 'FR_7B_MAIS', '2': 21},
    {'1': 'US_5_12C', '2': 21},
    {'1': 'BR_8C_BARRA_9A', '2': 52},
    {'1': 'BR_9A', '2': 22},
    {'1': 'FR_7C', '2': 22},
    {'1': 'US_5_12D', '2': 22},
    {'1': 'BR_9A_BARRA_9B', '2': 53},
    {'1': 'BR_9B', '2': 23},
    {'1': 'FR_7C_MAIS', '2': 23},
    {'1': 'US_5_13A', '2': 23},
    {'1': 'BR_9B_BARRA_9C', '2': 54},
    {'1': 'BR_9C', '2': 24},
    {'1': 'FR_8A', '2': 24},
    {'1': 'US_5_13B', '2': 24},
    {'1': 'BR_9C_BARRA_10A', '2': 55},
    {'1': 'BR_10A', '2': 25},
    {'1': 'FR_8A_MAIS', '2': 25},
    {'1': 'US_5_13C', '2': 25},
    {'1': 'BR_10A_BARRA_10B', '2': 56},
    {'1': 'BR_10B', '2': 26},
    {'1': 'FR_8B', '2': 26},
    {'1': 'US_5_13D', '2': 26},
    {'1': 'BR_10B_BARRA_10C', '2': 57},
    {'1': 'BR_10C', '2': 27},
    {'1': 'FR_8B_MAIS', '2': 27},
    {'1': 'US_5_14A', '2': 27},
    {'1': 'BR_10C_BARRA_11A', '2': 58},
    {'1': 'BR_11A', '2': 28},
    {'1': 'FR_8C', '2': 28},
    {'1': 'US_5_14B', '2': 28},
    {'1': 'BR_11A_BARRA_11B', '2': 59},
    {'1': 'BR_11B', '2': 29},
    {'1': 'FR_8C_MAIS', '2': 29},
    {'1': 'US_5_14C', '2': 29},
    {'1': 'BR_11B_BARRA_11C', '2': 60},
    {'1': 'BR_11C', '2': 30},
    {'1': 'FR_9A', '2': 30},
    {'1': 'US_5_14D', '2': 30},
    {'1': 'BR_11C_BARRA_12A', '2': 61},
    {'1': 'BR_12A', '2': 31},
    {'1': 'FR_9A_MAIS', '2': 31},
    {'1': 'US_5_15A', '2': 31},
    {'1': 'BR_12A_BARRA_12B', '2': 62},
    {'1': 'BR_12B', '2': 32},
    {'1': 'FR_9B', '2': 32},
    {'1': 'US_5_15B', '2': 32},
    {'1': 'BR_12B_BARRA_12C', '2': 63},
    {'1': 'BR_12C', '2': 33},
    {'1': 'FR_9B_MAIS', '2': 33},
    {'1': 'US_5_15C', '2': 33},
    {'1': 'BR_12C_BARRA_13A', '2': 64},
    {'1': 'BR_13A', '2': 34},
    {'1': 'FR_9C', '2': 34},
    {'1': 'US_5_15D', '2': 34},
  ],
  '3': {'2': true},
};

/// Descriptor for `GrauVia`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List grauViaDescriptor = $convert.base64Decode(
    'CgdHcmF1VmlhIqcOCgdHcmF1VmlhEg4KCklOREVGSU5JRE8QABILCgdQUk9KRVRPEAESCAoEQl'
    'JfMRACEhMKD0JSXzFfQkFSUkFfMVNVUBAjEgsKB0JSXzFTVVAQAxIICgRGUl8xEAMSCgoGVVNf'
    'NV8wEAMSEwoPQlJfMVNVUF9CQVJSQV8yECQSCAoEQlJfMhAEEgkKBUZSXzJBEAQSCgoGVVNfNV'
    '8yEAQSEwoPQlJfMl9CQVJSQV8yU1VQECUSCwoHQlJfMlNVUBAFEgkKBUZSXzJDEAUSCgoGVVNf'
    'NV8zEAUSEwoPQlJfMlNVUF9CQVJSQV8zECYSCAoEQlJfMxAGEgkKBUZSXzNCEAYSCgoGVVNfNV'
    '81EAYSEwoPQlJfM19CQVJSQV8zU1VQECcSCwoHQlJfM1NVUBAHEgkKBUZSXzRBEAcSCgoGVVNf'
    'NV82EAcSEwoPQlJfM1NVUF9CQVJSQV80ECgSCAoEQlJfNBAIEg4KCkZSXzRCX01BSVMQCBIKCg'
    'ZVU181XzcQCBITCg9CUl80X0JBUlJBXzRTVVAQKRILCgdCUl80U1VQEAkSDgoKRlJfNUFfTUFJ'
    'UxAJEgoKBlVTXzVfORAJEhMKD0JSXzRTVVBfQkFSUkFfNRAqEggKBEJSXzUQChIJCgVGUl81Qx'
    'AKEgwKCFVTXzVfMTBBEAoSEwoPQlJfNV9CQVJSQV81U1VQECsSCwoHQlJfNVNVUBALEg4KCkZS'
    'XzZBX01BSVMQCxIMCghVU181XzEwQhALEhMKD0JSXzVTVVBfQkFSUkFfNhAsEggKBEJSXzYQDB'
    'IJCgVGUl82QhAMEgwKCFVTXzVfMTBDEAwSEwoPQlJfNl9CQVJSQV82U1VQEC0SCwoHQlJfNlNV'
    'UBANEg4KCkZSXzZCX01BSVMQDRIMCghVU181XzEwRBANEhQKEEJSXzZTVVBfQkFSUkFfN0EQLh'
    'IJCgVCUl83QRAOEgkKBUZSXzZDEA4SDAoIVVNfNV8xMUEQDhISCg5CUl83QV9CQVJSQV83QhAv'
    'EgkKBUJSXzdCEBESDgoKRlJfNkNfTUFJUxAREgwKCFVTXzVfMTFjEBESEgoOQlJfN0JfQkFSUk'
    'FfN0MQMBIJCgVCUl83QxASEgkKBUZSXzdBEBISDAoIVVNfNV8xMUQQEhISCg5CUl83Q19CQVJS'
    'QV84QRAxEgkKBUJSXzhBEBMSDgoKRlJfN0FfTUFJUxATEgwKCFVTXzVfMTJBEBMSEgoOQlJfOE'
    'FfQkFSUkFfOEIQMhIJCgVCUl84QhAUEgkKBUZSXzdCEBQSDAoIVVNfNV8xMkIQFBISCg5CUl84'
    'Ql9CQVJSQV84QxAzEgkKBUJSXzhDEBUSDgoKRlJfN0JfTUFJUxAVEgwKCFVTXzVfMTJDEBUSEg'
    'oOQlJfOENfQkFSUkFfOUEQNBIJCgVCUl85QRAWEgkKBUZSXzdDEBYSDAoIVVNfNV8xMkQQFhIS'
    'Cg5CUl85QV9CQVJSQV85QhA1EgkKBUJSXzlCEBcSDgoKRlJfN0NfTUFJUxAXEgwKCFVTXzVfMT'
    'NBEBcSEgoOQlJfOUJfQkFSUkFfOUMQNhIJCgVCUl85QxAYEgkKBUZSXzhBEBgSDAoIVVNfNV8x'
    'M0IQGBITCg9CUl85Q19CQVJSQV8xMEEQNxIKCgZCUl8xMEEQGRIOCgpGUl84QV9NQUlTEBkSDA'
    'oIVVNfNV8xM0MQGRIUChBCUl8xMEFfQkFSUkFfMTBCEDgSCgoGQlJfMTBCEBoSCQoFRlJfOEIQ'
    'GhIMCghVU181XzEzRBAaEhQKEEJSXzEwQl9CQVJSQV8xMEMQORIKCgZCUl8xMEMQGxIOCgpGUl'
    '84Ql9NQUlTEBsSDAoIVVNfNV8xNEEQGxIUChBCUl8xMENfQkFSUkFfMTFBEDoSCgoGQlJfMTFB'
    'EBwSCQoFRlJfOEMQHBIMCghVU181XzE0QhAcEhQKEEJSXzExQV9CQVJSQV8xMUIQOxIKCgZCUl'
    '8xMUIQHRIOCgpGUl84Q19NQUlTEB0SDAoIVVNfNV8xNEMQHRIUChBCUl8xMUJfQkFSUkFfMTFD'
    'EDwSCgoGQlJfMTFDEB4SCQoFRlJfOUEQHhIMCghVU181XzE0RBAeEhQKEEJSXzExQ19CQVJSQV'
    '8xMkEQPRIKCgZCUl8xMkEQHxIOCgpGUl85QV9NQUlTEB8SDAoIVVNfNV8xNUEQHxIUChBCUl8x'
    'MkFfQkFSUkFfMTJCED4SCgoGQlJfMTJCECASCQoFRlJfOUIQIBIMCghVU181XzE1QhAgEhQKEE'
    'JSXzEyQl9CQVJSQV8xMkMQPxIKCgZCUl8xMkMQIRIOCgpGUl85Ql9NQUlTECESDAoIVVNfNV8x'
    'NUMQIRIUChBCUl8xMkNfQkFSUkFfMTNBEEASCgoGQlJfMTNBECISCQoFRlJfOUMQIhIMCghVU1'
    '81XzE1RBAiGgIQAToEkLUYAg==');

@$core.Deprecated('Use grauBoulderDescriptor instead')
const GrauBoulder$json = {
  '1': 'GrauBoulder',
  '4': [GrauBoulder_GrauBoulder$json],
  '7': {},
};

@$core.Deprecated('Use grauBoulderDescriptor instead')
const GrauBoulder_GrauBoulder$json = {
  '1': 'GrauBoulder',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'PROJETO', '2': 38},
    {'1': 'VB', '2': 1},
    {'1': 'VB_BARRA_V0', '2': 20},
    {'1': 'V0', '2': 2},
    {'1': 'V0_BARRA_V1', '2': 21},
    {'1': 'V1', '2': 3},
    {'1': 'V1_BARRA_V2', '2': 22},
    {'1': 'V2', '2': 4},
    {'1': 'V2_BARRA_V3', '2': 23},
    {'1': 'V3', '2': 5},
    {'1': 'V3_BARRA_V4', '2': 24},
    {'1': 'V4', '2': 6},
    {'1': 'V4_BARRA_V5', '2': 25},
    {'1': 'V5', '2': 7},
    {'1': 'V5_BARRA_V6', '2': 26},
    {'1': 'V6', '2': 8},
    {'1': 'V6_BARRA_V7', '2': 27},
    {'1': 'V7', '2': 9},
    {'1': 'V7_BARRA_V8', '2': 28},
    {'1': 'V8', '2': 10},
    {'1': 'V8_BARRA_V9', '2': 29},
    {'1': 'V9', '2': 11},
    {'1': 'V9_BARRA_V10', '2': 30},
    {'1': 'V10', '2': 12},
    {'1': 'V10_BARRA_V11', '2': 31},
    {'1': 'V11', '2': 13},
    {'1': 'V11_BARRA_V12', '2': 32},
    {'1': 'V12', '2': 14},
    {'1': 'V12_BARRA_V13', '2': 33},
    {'1': 'V13', '2': 15},
    {'1': 'V13_BARRA_V14', '2': 34},
    {'1': 'V14', '2': 16},
    {'1': 'V14_BARRA_V15', '2': 35},
    {'1': 'V15', '2': 17},
    {'1': 'V15_BARRA_V16', '2': 36},
    {'1': 'V16', '2': 18},
    {'1': 'V16_BARRA_V17', '2': 37},
    {'1': 'V17', '2': 19},
  ],
};

/// Descriptor for `GrauBoulder`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List grauBoulderDescriptor = $convert.base64Decode(
    'CgtHcmF1Qm91bGRlciKLBAoLR3JhdUJvdWxkZXISDgoKSU5ERUZJTklETxAAEgsKB1BST0pFVE'
    '8QJhIGCgJWQhABEg8KC1ZCX0JBUlJBX1YwEBQSBgoCVjAQAhIPCgtWMF9CQVJSQV9WMRAVEgYK'
    'AlYxEAMSDwoLVjFfQkFSUkFfVjIQFhIGCgJWMhAEEg8KC1YyX0JBUlJBX1YzEBcSBgoCVjMQBR'
    'IPCgtWM19CQVJSQV9WNBAYEgYKAlY0EAYSDwoLVjRfQkFSUkFfVjUQGRIGCgJWNRAHEg8KC1Y1'
    'X0JBUlJBX1Y2EBoSBgoCVjYQCBIPCgtWNl9CQVJSQV9WNxAbEgYKAlY3EAkSDwoLVjdfQkFSUk'
    'FfVjgQHBIGCgJWOBAKEg8KC1Y4X0JBUlJBX1Y5EB0SBgoCVjkQCxIQCgxWOV9CQVJSQV9WMTAQ'
    'HhIHCgNWMTAQDBIRCg1WMTBfQkFSUkFfVjExEB8SBwoDVjExEA0SEQoNVjExX0JBUlJBX1YxMh'
    'AgEgcKA1YxMhAOEhEKDVYxMl9CQVJSQV9WMTMQIRIHCgNWMTMQDxIRCg1WMTNfQkFSUkFfVjE0'
    'ECISBwoDVjE0EBASEQoNVjE0X0JBUlJBX1YxNRAjEgcKA1YxNRAREhEKDVYxNV9CQVJSQV9WMT'
    'YQJBIHCgNWMTYQEhIRCg1WMTZfQkFSUkFfVjE3ECUSBwoDVjE3EBM6BJC1GAI=');

@$core.Deprecated('Use grauArtificialDescriptor instead')
const GrauArtificial$json = {
  '1': 'GrauArtificial',
  '4': [GrauArtificial_GrauArtificial$json],
  '7': {},
};

@$core.Deprecated('Use grauArtificialDescriptor instead')
const GrauArtificial_GrauArtificial$json = {
  '1': 'GrauArtificial',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'A0', '2': 1},
    {'1': 'A0_MAIS', '2': 2},
    {'1': 'A1', '2': 3},
    {'1': 'A1_MAIS', '2': 4},
    {'1': 'A2', '2': 5},
    {'1': 'A2_MAIS', '2': 6},
    {'1': 'A3', '2': 7},
    {'1': 'A3_MAIS', '2': 8},
    {'1': 'A4', '2': 9},
    {'1': 'A4_MAIS', '2': 10},
    {'1': 'A5', '2': 11},
    {'1': 'A5_MAIS', '2': 12},
  ],
};

/// Descriptor for `GrauArtificial`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List grauArtificialDescriptor = $convert.base64Decode(
    'Cg5HcmF1QXJ0aWZpY2lhbCKeAQoOR3JhdUFydGlmaWNpYWwSDgoKSU5ERUZJTklETxAAEgYKAk'
    'EwEAESCwoHQTBfTUFJUxACEgYKAkExEAMSCwoHQTFfTUFJUxAEEgYKAkEyEAUSCwoHQTJfTUFJ'
    'UxAGEgYKAkEzEAcSCwoHQTNfTUFJUxAIEgYKAkE0EAkSCwoHQTRfTUFJUxAKEgYKAkE1EAsSCw'
    'oHQTVfTUFJUxAMOgSQtRgC');

@$core.Deprecated('Use grauDuracaoDescriptor instead')
const GrauDuracao$json = {
  '1': 'GrauDuracao',
  '4': [GrauDuracao_GrauDuracao$json],
  '7': {},
};

@$core.Deprecated('Use grauDuracaoDescriptor instead')
const GrauDuracao_GrauDuracao$json = {
  '1': 'GrauDuracao',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'D1', '2': 1},
    {'1': 'D2', '2': 2},
    {'1': 'D3', '2': 3},
    {'1': 'D4', '2': 4},
    {'1': 'D5', '2': 5},
    {'1': 'D6', '2': 6},
    {'1': 'D7', '2': 7},
  ],
};

/// Descriptor for `GrauDuracao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List grauDuracaoDescriptor = $convert.base64Decode(
    'CgtHcmF1RHVyYWNhbyJVCgtHcmF1RHVyYWNhbxIOCgpJTkRFRklOSURPEAASBgoCRDEQARIGCg'
    'JEMhACEgYKAkQzEAMSBgoCRDQQBBIGCgJENRAFEgYKAkQ2EAYSBgoCRDcQBzoEkLUYAg==');

@$core.Deprecated('Use grauExposicaoDescriptor instead')
const GrauExposicao$json = {
  '1': 'GrauExposicao',
  '4': [GrauExposicao_GrauExposicao$json],
  '7': {},
};

@$core.Deprecated('Use grauExposicaoDescriptor instead')
const GrauExposicao_GrauExposicao$json = {
  '1': 'GrauExposicao',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'E1', '2': 1},
    {'1': 'E2', '2': 2},
    {'1': 'E3', '2': 3},
    {'1': 'E4', '2': 4},
    {'1': 'E5', '2': 5},
  ],
};

/// Descriptor for `GrauExposicao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List grauExposicaoDescriptor = $convert.base64Decode(
    'Cg1HcmF1RXhwb3NpY2FvIkcKDUdyYXVFeHBvc2ljYW8SDgoKSU5ERUZJTklETxAAEgYKAkUxEA'
    'ESBgoCRTIQAhIGCgJFMxADEgYKAkU0EAQSBgoCRTUQBToEkLUYAg==');

@$core.Deprecated('Use origemTraducaoDescriptor instead')
const OrigemTraducao$json = {
  '1': 'OrigemTraducao',
  '4': [OrigemTraducao_Enum$json],
  '7': {},
};

@$core.Deprecated('Use origemTraducaoDescriptor instead')
const OrigemTraducao_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'IA', '2': 1},
    {'1': 'HUMANO', '2': 2},
  ],
};

/// Descriptor for `OrigemTraducao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List origemTraducaoDescriptor = $convert.base64Decode(
    'Cg5PcmlnZW1UcmFkdWNhbyIqCgRFbnVtEg4KCklOREVGSU5JRE8QABIGCgJJQRABEgoKBkhVTU'
    'FOTxACOgSQtRgE');

@$core.Deprecated('Use campoTraduzidoDescriptor instead')
const CampoTraduzido$json = {
  '1': 'CampoTraduzido',
  '2': [
    {
      '1': 'texto',
      '3': 1,
      '4': 1,
      '5': 9,
      '8': {
        '21': {'1': 2},
      },
      '10': 'texto',
    },
    {
      '1': 'origem',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.OrigemTraducao.Enum',
      '8': {
        '21': {'1': 2},
      },
      '10': 'origem',
    },
    {
      '1': 'desatualizada',
      '3': 3,
      '4': 1,
      '5': 8,
      '8': {
        '21': {'1': 2},
      },
      '10': 'desatualizada',
    },
  ],
  '7': {},
};

/// Descriptor for `CampoTraduzido`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List campoTraduzidoDescriptor = $convert.base64Decode(
    'Cg5DYW1wb1RyYWR1emlkbxIbCgV0ZXh0bxgBIAEoCUIFqgECCAJSBXRleHRvEjoKBm9yaWdlbR'
    'gCIAEoDjIbLmFyZXN0YS5PcmlnZW1UcmFkdWNhby5FbnVtQgWqAQIIAlIGb3JpZ2VtEisKDWRl'
    'c2F0dWFsaXphZGEYAyABKAhCBaoBAggCUg1kZXNhdHVhbGl6YWRhOgSQtRgE');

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
  '7': {},
};

@$core.Deprecated('Use traducaoEntidadeDescriptor instead')
const TraducaoEntidade_CamposEntry$json = {
  '1': 'CamposEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'value',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.aresta.CampoTraduzido',
      '10': 'value'
    },
  ],
  '7': {'7': true},
};

/// Descriptor for `TraducaoEntidade`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List traducaoEntidadeDescriptor = $convert.base64Decode(
    'ChBUcmFkdWNhb0VudGlkYWRlEjwKBmNhbXBvcxgBIAMoCzIkLmFyZXN0YS5UcmFkdWNhb0VudG'
    'lkYWRlLkNhbXBvc0VudHJ5UgZjYW1wb3MaUQoLQ2FtcG9zRW50cnkSEAoDa2V5GAEgASgJUgNr'
    'ZXkSLAoFdmFsdWUYAiABKAsyFi5hcmVzdGEuQ2FtcG9UcmFkdXppZG9SBXZhbHVlOgI4AToEkL'
    'UYBA==');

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
      '1': 'entidades',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.PacoteTraducaoCroqui.EntidadesEntry',
      '10': 'entidades'
    },
  ],
  '3': [PacoteTraducaoCroqui_EntidadesEntry$json],
  '7': {},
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
    'AyABKAlCBaoBAggCUg5pZGlvbWFPcmlnaW5hbBJJCgllbnRpZGFkZXMYBCADKAsyKy5hcmVzdG'
    'EuUGFjb3RlVHJhZHVjYW9Dcm9xdWkuRW50aWRhZGVzRW50cnlSCWVudGlkYWRlcxpWCg5FbnRp'
    'ZGFkZXNFbnRyeRIQCgNrZXkYASABKAlSA2tleRIuCgV2YWx1ZRgCIAEoCzIYLmFyZXN0YS5Ucm'
    'FkdWNhb0VudGlkYWRlUgV2YWx1ZToCOAE6BJC1GAQ=');
