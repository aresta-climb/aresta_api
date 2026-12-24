// This is a generated file - do not edit.
//
// Generated from dinamico.proto.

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

@$core.Deprecated('Use fonteDeslocamentoChuvaDescriptor instead')
const FonteDeslocamentoChuva$json = {
  '1': 'FonteDeslocamentoChuva',
  '4': [FonteDeslocamentoChuva_Enum$json],
};

@$core.Deprecated('Use fonteDeslocamentoChuvaDescriptor instead')
const FonteDeslocamentoChuva_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'RADAR', '2': 1},
    {'1': 'INDISPONIVEL', '2': 2},
  ],
};

/// Descriptor for `FonteDeslocamentoChuva`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fonteDeslocamentoChuvaDescriptor =
    $convert.base64Decode(
        'ChZGb250ZURlc2xvY2FtZW50b0NodXZhIjMKBEVudW0SDgoKSU5ERUZJTklETxAAEgkKBVJBRE'
        'FSEAESEAoMSU5ESVNQT05JVkVMEAI=');

@$core.Deprecated('Use statusMedicaoChuvaDinamicoDescriptor instead')
const StatusMedicaoChuvaDinamico$json = {
  '1': 'StatusMedicaoChuvaDinamico',
  '4': [StatusMedicaoChuvaDinamico_Enum$json],
};

@$core.Deprecated('Use statusMedicaoChuvaDinamicoDescriptor instead')
const StatusMedicaoChuvaDinamico_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'MEDIDO', '2': 1},
    {'1': 'SEM_MEDICAO', '2': 2},
    {'1': 'SEM_PLUVIOMETRO', '2': 3},
  ],
};

/// Descriptor for `StatusMedicaoChuvaDinamico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List statusMedicaoChuvaDinamicoDescriptor =
    $convert.base64Decode(
        'ChpTdGF0dXNNZWRpY2FvQ2h1dmFEaW5hbWljbyJICgRFbnVtEg4KCklOREVGSU5JRE8QABIKCg'
        'ZNRURJRE8QARIPCgtTRU1fTUVESUNBTxACEhMKD1NFTV9QTFVWSU9NRVRSTxAD');

@$core.Deprecated('Use statusSaudeFonteDinamicaDescriptor instead')
const StatusSaudeFonteDinamica$json = {
  '1': 'StatusSaudeFonteDinamica',
  '4': [StatusSaudeFonteDinamica_Enum$json],
};

@$core.Deprecated('Use statusSaudeFonteDinamicaDescriptor instead')
const StatusSaudeFonteDinamica_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'OK', '2': 1},
    {'1': 'PARCIAL', '2': 2},
    {'1': 'DEGRADADA', '2': 3},
    {'1': 'INDISPONIVEL', '2': 4},
  ],
};

/// Descriptor for `StatusSaudeFonteDinamica`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List statusSaudeFonteDinamicaDescriptor =
    $convert.base64Decode(
        'ChhTdGF0dXNTYXVkZUZvbnRlRGluYW1pY2EiTAoERW51bRIOCgpJTkRFRklOSURPEAASBgoCT0'
        'sQARILCgdQQVJDSUFMEAISDQoJREVHUkFEQURBEAMSEAoMSU5ESVNQT05JVkVMEAQ=');

@$core.Deprecated('Use nivelAlertaInmetDescriptor instead')
const NivelAlertaInmet$json = {
  '1': 'NivelAlertaInmet',
  '4': [NivelAlertaInmet_Enum$json],
};

@$core.Deprecated('Use nivelAlertaInmetDescriptor instead')
const NivelAlertaInmet_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'NENHUM', '2': 1},
    {'1': 'PERIGO_POTENCIAL', '2': 2},
    {'1': 'PERIGO', '2': 3},
    {'1': 'GRANDE_PERIGO', '2': 4},
  ],
};

/// Descriptor for `NivelAlertaInmet`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List nivelAlertaInmetDescriptor = $convert.base64Decode(
    'ChBOaXZlbEFsZXJ0YUlubWV0IlcKBEVudW0SDgoKSU5ERUZJTklETxAAEgoKBk5FTkhVTRABEh'
    'QKEFBFUklHT19QT1RFTkNJQUwQAhIKCgZQRVJJR08QAxIRCg1HUkFOREVfUEVSSUdPEAQ=');

@$core.Deprecated('Use anelGeoDinamicoDescriptor instead')
const AnelGeoDinamico$json = {
  '1': 'AnelGeoDinamico',
  '2': [
    {'1': 'lon_lat_graus', '3': 1, '4': 3, '5': 2, '10': 'lonLatGraus'},
  ],
};

/// Descriptor for `AnelGeoDinamico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List anelGeoDinamicoDescriptor = $convert.base64Decode(
    'Cg9BbmVsR2VvRGluYW1pY28SIgoNbG9uX2xhdF9ncmF1cxgBIAMoAlILbG9uTGF0R3JhdXM=');

@$core.Deprecated('Use rastroPassadoDinamicoDescriptor instead')
const RastroPassadoDinamico$json = {
  '1': 'RastroPassadoDinamico',
  '2': [
    {'1': 'horas_atras', '3': 1, '4': 1, '5': 5, '10': 'horasAtras'},
    {
      '1': 'contorno_lon_lat_graus',
      '3': 2,
      '4': 3,
      '5': 2,
      '10': 'contornoLonLatGraus'
    },
  ],
};

/// Descriptor for `RastroPassadoDinamico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rastroPassadoDinamicoDescriptor = $convert.base64Decode(
    'ChVSYXN0cm9QYXNzYWRvRGluYW1pY28SHwoLaG9yYXNfYXRyYXMYASABKAVSCmhvcmFzQXRyYX'
    'MSMwoWY29udG9ybm9fbG9uX2xhdF9ncmF1cxgCIAMoAlITY29udG9ybm9Mb25MYXRHcmF1cw==');

@$core.Deprecated('Use bolhaChuvaDinamicaDescriptor instead')
const BolhaChuvaDinamica$json = {
  '1': 'BolhaChuvaDinamica',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'lat', '3': 2, '4': 1, '5': 2, '10': 'lat'},
    {'1': 'lon', '3': 3, '4': 1, '5': 2, '10': 'lon'},
    {'1': 'intensidade_mm_h', '3': 4, '4': 1, '5': 2, '10': 'intensidadeMmH'},
    {
      '1': 'deslocamento_rumo_graus',
      '3': 5,
      '4': 1,
      '5': 2,
      '10': 'deslocamentoRumoGraus'
    },
    {'1': 'deslocamento_kmh', '3': 6, '4': 1, '5': 2, '10': 'deslocamentoKmh'},
    {
      '1': 'fonte_deslocamento',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.aresta.FonteDeslocamentoChuva.Enum',
      '10': 'fonteDeslocamento'
    },
    {
      '1': 'contorno_externo_lon_lat_graus',
      '3': 8,
      '4': 3,
      '5': 2,
      '10': 'contornoExternoLonLatGraus'
    },
    {
      '1': 'nucleos_intensos',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.aresta.AnelGeoDinamico',
      '10': 'nucleosIntensos'
    },
    {
      '1': 'rastros_passados',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.aresta.RastroPassadoDinamico',
      '10': 'rastrosPassados'
    },
  ],
};

/// Descriptor for `BolhaChuvaDinamica`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bolhaChuvaDinamicaDescriptor = $convert.base64Decode(
    'ChJCb2xoYUNodXZhRGluYW1pY2ESDgoCaWQYASABKAlSAmlkEhAKA2xhdBgCIAEoAlIDbGF0Eh'
    'AKA2xvbhgDIAEoAlIDbG9uEigKEGludGVuc2lkYWRlX21tX2gYBCABKAJSDmludGVuc2lkYWRl'
    'TW1IEjYKF2Rlc2xvY2FtZW50b19ydW1vX2dyYXVzGAUgASgCUhVkZXNsb2NhbWVudG9SdW1vR3'
    'JhdXMSKQoQZGVzbG9jYW1lbnRvX2ttaBgGIAEoAlIPZGVzbG9jYW1lbnRvS21oElIKEmZvbnRl'
    'X2Rlc2xvY2FtZW50bxgHIAEoDjIjLmFyZXN0YS5Gb250ZURlc2xvY2FtZW50b0NodXZhLkVudW'
    '1SEWZvbnRlRGVzbG9jYW1lbnRvEkIKHmNvbnRvcm5vX2V4dGVybm9fbG9uX2xhdF9ncmF1cxgI'
    'IAMoAlIaY29udG9ybm9FeHRlcm5vTG9uTGF0R3JhdXMSQgoQbnVjbGVvc19pbnRlbnNvcxgJIA'
    'MoCzIXLmFyZXN0YS5BbmVsR2VvRGluYW1pY29SD251Y2xlb3NJbnRlbnNvcxJIChByYXN0cm9z'
    'X3Bhc3NhZG9zGAogAygLMh0uYXJlc3RhLlJhc3Ryb1Bhc3NhZG9EaW5hbWljb1IPcmFzdHJvc1'
    'Bhc3NhZG9z');

@$core.Deprecated('Use bolhaIncendioDinamicaDescriptor instead')
const BolhaIncendioDinamica$json = {
  '1': 'BolhaIncendioDinamica',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'lat', '3': 2, '4': 1, '5': 2, '10': 'lat'},
    {'1': 'lon', '3': 3, '4': 1, '5': 2, '10': 'lon'},
    {'1': 'potencia_frp_mw', '3': 4, '4': 1, '5': 2, '10': 'potenciaFrpMw'},
    {'1': 'total_focos', '3': 5, '4': 1, '5': 5, '10': 'totalFocos'},
    {'1': 'fonte_satelite', '3': 6, '4': 1, '5': 9, '10': 'fonteSatelite'},
    {
      '1': 'contorno_externo_lon_lat_graus',
      '3': 7,
      '4': 3,
      '5': 2,
      '10': 'contornoExternoLonLatGraus'
    },
    {
      '1': 'nucleos_intensos',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.aresta.AnelGeoDinamico',
      '10': 'nucleosIntensos'
    },
  ],
};

/// Descriptor for `BolhaIncendioDinamica`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bolhaIncendioDinamicaDescriptor = $convert.base64Decode(
    'ChVCb2xoYUluY2VuZGlvRGluYW1pY2ESDgoCaWQYASABKAlSAmlkEhAKA2xhdBgCIAEoAlIDbG'
    'F0EhAKA2xvbhgDIAEoAlIDbG9uEiYKD3BvdGVuY2lhX2ZycF9tdxgEIAEoAlINcG90ZW5jaWFG'
    'cnBNdxIfCgt0b3RhbF9mb2NvcxgFIAEoBVIKdG90YWxGb2NvcxIlCg5mb250ZV9zYXRlbGl0ZR'
    'gGIAEoCVINZm9udGVTYXRlbGl0ZRJCCh5jb250b3Jub19leHRlcm5vX2xvbl9sYXRfZ3JhdXMY'
    'ByADKAJSGmNvbnRvcm5vRXh0ZXJub0xvbkxhdEdyYXVzEkIKEG51Y2xlb3NfaW50ZW5zb3MYCC'
    'ADKAsyFy5hcmVzdGEuQW5lbEdlb0RpbmFtaWNvUg9udWNsZW9zSW50ZW5zb3M=');

@$core.Deprecated('Use chuva24hPicoDinamicoDescriptor instead')
const Chuva24hPicoDinamico$json = {
  '1': 'Chuva24hPicoDinamico',
  '2': [
    {'1': 'pico_id', '3': 1, '4': 1, '5': 9, '10': 'picoId'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.StatusMedicaoChuvaDinamico.Enum',
      '10': 'status'
    },
    {'1': 'mm', '3': 3, '4': 1, '5': 2, '10': 'mm'},
    {'1': 'estacao_nome', '3': 4, '4': 1, '5': 9, '10': 'estacaoNome'},
    {'1': 'distancia_km', '3': 5, '4': 1, '5': 2, '10': 'distanciaKm'},
    {'1': 'leitura_em', '3': 6, '4': 1, '5': 9, '10': 'leituraEm'},
  ],
};

/// Descriptor for `Chuva24hPicoDinamico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List chuva24hPicoDinamicoDescriptor = $convert.base64Decode(
    'ChRDaHV2YTI0aFBpY29EaW5hbWljbxIXCgdwaWNvX2lkGAEgASgJUgZwaWNvSWQSPwoGc3RhdH'
    'VzGAIgASgOMicuYXJlc3RhLlN0YXR1c01lZGljYW9DaHV2YURpbmFtaWNvLkVudW1SBnN0YXR1'
    'cxIOCgJtbRgDIAEoAlICbW0SIQoMZXN0YWNhb19ub21lGAQgASgJUgtlc3RhY2FvTm9tZRIhCg'
    'xkaXN0YW5jaWFfa20YBSABKAJSC2Rpc3RhbmNpYUttEh0KCmxlaXR1cmFfZW0YBiABKAlSCWxl'
    'aXR1cmFFbQ==');

@$core.Deprecated('Use saudeFonteDinamicaDescriptor instead')
const SaudeFonteDinamica$json = {
  '1': 'SaudeFonteDinamica',
  '2': [
    {'1': 'fonte_id', '3': 1, '4': 1, '5': 9, '10': 'fonteId'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.StatusSaudeFonteDinamica.Enum',
      '10': 'status'
    },
    {'1': 'verificado_em', '3': 3, '4': 1, '5': 9, '10': 'verificadoEm'},
    {
      '1': 'ultima_coleta_valida_em',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'ultimaColetaValidaEm'
    },
    {'1': 'detalhe', '3': 5, '4': 1, '5': 9, '10': 'detalhe'},
  ],
};

/// Descriptor for `SaudeFonteDinamica`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List saudeFonteDinamicaDescriptor = $convert.base64Decode(
    'ChJTYXVkZUZvbnRlRGluYW1pY2ESGQoIZm9udGVfaWQYASABKAlSB2ZvbnRlSWQSPQoGc3RhdH'
    'VzGAIgASgOMiUuYXJlc3RhLlN0YXR1c1NhdWRlRm9udGVEaW5hbWljYS5FbnVtUgZzdGF0dXMS'
    'IwoNdmVyaWZpY2Fkb19lbRgDIAEoCVIMdmVyaWZpY2Fkb0VtEjUKF3VsdGltYV9jb2xldGFfdm'
    'FsaWRhX2VtGAQgASgJUhR1bHRpbWFDb2xldGFWYWxpZGFFbRIYCgdkZXRhbGhlGAUgASgJUgdk'
    'ZXRhbGhl');

@$core.Deprecated('Use resumoDiaPrevisaoDescriptor instead')
const ResumoDiaPrevisao$json = {
  '1': 'ResumoDiaPrevisao',
  '2': [
    {'1': 'data_local', '3': 1, '4': 1, '5': 9, '10': 'dataLocal'},
    {'1': 'modelos_com_chuva', '3': 2, '4': 1, '5': 5, '10': 'modelosComChuva'},
    {'1': 'total_modelos', '3': 3, '4': 1, '5': 5, '10': 'totalModelos'},
    {'1': 'chuva_min_mm', '3': 4, '4': 1, '5': 2, '10': 'chuvaMinMm'},
    {'1': 'chuva_mediana_mm', '3': 5, '4': 1, '5': 2, '10': 'chuvaMedianaMm'},
    {'1': 'chuva_max_mm', '3': 6, '4': 1, '5': 2, '10': 'chuvaMaxMm'},
    {'1': 'temp_min_c', '3': 7, '4': 1, '5': 2, '10': 'tempMinC'},
    {'1': 'temp_max_c', '3': 8, '4': 1, '5': 2, '10': 'tempMaxC'},
  ],
};

/// Descriptor for `ResumoDiaPrevisao`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resumoDiaPrevisaoDescriptor = $convert.base64Decode(
    'ChFSZXN1bW9EaWFQcmV2aXNhbxIdCgpkYXRhX2xvY2FsGAEgASgJUglkYXRhTG9jYWwSKgoRbW'
    '9kZWxvc19jb21fY2h1dmEYAiABKAVSD21vZGVsb3NDb21DaHV2YRIjCg10b3RhbF9tb2RlbG9z'
    'GAMgASgFUgx0b3RhbE1vZGVsb3MSIAoMY2h1dmFfbWluX21tGAQgASgCUgpjaHV2YU1pbk1tEi'
    'gKEGNodXZhX21lZGlhbmFfbW0YBSABKAJSDmNodXZhTWVkaWFuYU1tEiAKDGNodXZhX21heF9t'
    'bRgGIAEoAlIKY2h1dmFNYXhNbRIcCgp0ZW1wX21pbl9jGAcgASgCUgh0ZW1wTWluQxIcCgp0ZW'
    '1wX21heF9jGAggASgCUgh0ZW1wTWF4Qw==');

@$core.Deprecated('Use tipoArtefatoDinamicoDescriptor instead')
const TipoArtefatoDinamico$json = {
  '1': 'TipoArtefatoDinamico',
  '4': [TipoArtefatoDinamico_Enum$json],
};

@$core.Deprecated('Use tipoArtefatoDinamicoDescriptor instead')
const TipoArtefatoDinamico_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'PREVISAO', '2': 1},
    {'1': 'COMUNIDADE', '2': 2},
  ],
};

/// Descriptor for `TipoArtefatoDinamico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tipoArtefatoDinamicoDescriptor = $convert.base64Decode(
    'ChRUaXBvQXJ0ZWZhdG9EaW5hbWljbyI0CgRFbnVtEg4KCklOREVGSU5JRE8QABIMCghQUkVWSV'
    'NBTxABEg4KCkNPTVVOSURBREUQAg==');

@$core.Deprecated('Use tipoAscensaoComunidadeDescriptor instead')
const TipoAscensaoComunidade$json = {
  '1': 'TipoAscensaoComunidade',
  '4': [TipoAscensaoComunidade_Enum$json],
};

@$core.Deprecated('Use tipoAscensaoComunidadeDescriptor instead')
const TipoAscensaoComunidade_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'A_VISTA', '2': 1},
    {'1': 'FLASH', '2': 2},
    {'1': 'TRABALHADO', '2': 3},
    {'1': 'TENTATIVA', '2': 4},
  ],
};

/// Descriptor for `TipoAscensaoComunidade`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tipoAscensaoComunidadeDescriptor =
    $convert.base64Decode(
        'ChZUaXBvQXNjZW5zYW9Db211bmlkYWRlIk0KBEVudW0SDgoKSU5ERUZJTklETxAAEgsKB0FfVk'
        'lTVEEQARIJCgVGTEFTSBACEg4KClRSQUJBTEhBRE8QAxINCglURU5UQVRJVkEQBA==');

@$core.Deprecated('Use categoriaAlertaComunidadeDescriptor instead')
const CategoriaAlertaComunidade$json = {
  '1': 'CategoriaAlertaComunidade',
  '4': [CategoriaAlertaComunidade_Enum$json],
};

@$core.Deprecated('Use categoriaAlertaComunidadeDescriptor instead')
const CategoriaAlertaComunidade_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'FAUNA', '2': 1},
    {'1': 'ROCHA_AGARRA_INSTAVEL', '2': 2},
    {'1': 'PROTECAO_PRECARIA', '2': 3},
    {'1': 'EXPOSICAO_E4_MAIS', '2': 4},
  ],
};

/// Descriptor for `CategoriaAlertaComunidade`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List categoriaAlertaComunidadeDescriptor = $convert.base64Decode(
    'ChlDYXRlZ29yaWFBbGVydGFDb211bmlkYWRlImoKBEVudW0SDgoKSU5ERUZJTklETxAAEgkKBU'
    'ZBVU5BEAESGQoVUk9DSEFfQUdBUlJBX0lOU1RBVkVMEAISFQoRUFJPVEVDQU9fUFJFQ0FSSUEQ'
    'AxIVChFFWFBPU0lDQU9fRTRfTUFJUxAE');

@$core.Deprecated('Use artefatoDinamicoPicoDescriptor instead')
const ArtefatoDinamicoPico$json = {
  '1': 'ArtefatoDinamicoPico',
  '2': [
    {
      '1': 'tipo',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.aresta.TipoArtefatoDinamico.Enum',
      '10': 'tipo'
    },
    {'1': 'caminho_relativo', '3': 2, '4': 1, '5': 9, '10': 'caminhoRelativo'},
    {'1': 'checksum_sha256', '3': 3, '4': 1, '5': 9, '10': 'checksumSha256'},
  ],
};

/// Descriptor for `ArtefatoDinamicoPico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List artefatoDinamicoPicoDescriptor = $convert.base64Decode(
    'ChRBcnRlZmF0b0RpbmFtaWNvUGljbxI1CgR0aXBvGAEgASgOMiEuYXJlc3RhLlRpcG9BcnRlZm'
    'F0b0RpbmFtaWNvLkVudW1SBHRpcG8SKQoQY2FtaW5ob19yZWxhdGl2bxgCIAEoCVIPY2FtaW5o'
    'b1JlbGF0aXZvEicKD2NoZWNrc3VtX3NoYTI1NhgDIAEoCVIOY2hlY2tzdW1TaGEyNTY=');

@$core.Deprecated('Use resumoDinamicoPicoDescriptor instead')
const ResumoDinamicoPico$json = {
  '1': 'ResumoDinamicoPico',
  '2': [
    {'1': 'pico_id', '3': 1, '4': 1, '5': 9, '10': 'picoId'},
    {'1': 'atualizado_em', '3': 3, '4': 1, '5': 9, '10': 'atualizadoEm'},
    {
      '1': 'alerta_inmet_maximo',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.aresta.NivelAlertaInmet.Enum',
      '10': 'alertaInmetMaximo'
    },
    {
      '1': 'dias_previsao',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.aresta.ResumoDiaPrevisao',
      '10': 'diasPrevisao'
    },
    {
      '1': 'arquivos',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.aresta.ArtefatoDinamicoPico',
      '10': 'arquivos'
    },
  ],
  '9': [
    {'1': 2, '2': 3},
  ],
  '10': ['checksum_sha256_previsao'],
};

/// Descriptor for `ResumoDinamicoPico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resumoDinamicoPicoDescriptor = $convert.base64Decode(
    'ChJSZXN1bW9EaW5hbWljb1BpY28SFwoHcGljb19pZBgBIAEoCVIGcGljb0lkEiMKDWF0dWFsaX'
    'phZG9fZW0YAyABKAlSDGF0dWFsaXphZG9FbRJNChNhbGVydGFfaW5tZXRfbWF4aW1vGAQgASgO'
    'Mh0uYXJlc3RhLk5pdmVsQWxlcnRhSW5tZXQuRW51bVIRYWxlcnRhSW5tZXRNYXhpbW8SPgoNZG'
    'lhc19wcmV2aXNhbxgFIAMoCzIZLmFyZXN0YS5SZXN1bW9EaWFQcmV2aXNhb1IMZGlhc1ByZXZp'
    'c2FvEjgKCGFycXVpdm9zGAYgAygLMhwuYXJlc3RhLkFydGVmYXRvRGluYW1pY29QaWNvUghhcn'
    'F1aXZvc0oECAIQA1IYY2hlY2tzdW1fc2hhMjU2X3ByZXZpc2Fv');

@$core.Deprecated('Use indiceDinamicoDescriptor instead')
const IndiceDinamico$json = {
  '1': 'IndiceDinamico',
  '2': [
    {'1': 'gerado_em', '3': 1, '4': 1, '5': 9, '10': 'geradoEm'},
    {
      '1': 'bolhas_chuva',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.aresta.BolhaChuvaDinamica',
      '10': 'bolhasChuva'
    },
    {
      '1': 'bolhas_incendio',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.aresta.BolhaIncendioDinamica',
      '10': 'bolhasIncendio'
    },
    {
      '1': 'chuva_24h_por_pico',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.Chuva24hPicoDinamico',
      '10': 'chuva24hPorPico'
    },
    {'1': 'picos_sob_radar', '3': 5, '4': 3, '5': 9, '10': 'picosSobRadar'},
    {
      '1': 'saude_fontes',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.aresta.SaudeFonteDinamica',
      '10': 'saudeFontes'
    },
    {
      '1': 'resumos_picos',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.aresta.ResumoDinamicoPico',
      '10': 'resumosPicos'
    },
  ],
};

/// Descriptor for `IndiceDinamico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List indiceDinamicoDescriptor = $convert.base64Decode(
    'Cg5JbmRpY2VEaW5hbWljbxIbCglnZXJhZG9fZW0YASABKAlSCGdlcmFkb0VtEj0KDGJvbGhhc1'
    '9jaHV2YRgCIAMoCzIaLmFyZXN0YS5Cb2xoYUNodXZhRGluYW1pY2FSC2JvbGhhc0NodXZhEkYK'
    'D2JvbGhhc19pbmNlbmRpbxgDIAMoCzIdLmFyZXN0YS5Cb2xoYUluY2VuZGlvRGluYW1pY2FSDm'
    'JvbGhhc0luY2VuZGlvEkkKEmNodXZhXzI0aF9wb3JfcGljbxgEIAMoCzIcLmFyZXN0YS5DaHV2'
    'YTI0aFBpY29EaW5hbWljb1IPY2h1dmEyNGhQb3JQaWNvEiYKD3BpY29zX3NvYl9yYWRhchgFIA'
    'MoCVINcGljb3NTb2JSYWRhchI9CgxzYXVkZV9mb250ZXMYBiADKAsyGi5hcmVzdGEuU2F1ZGVG'
    'b250ZURpbmFtaWNhUgtzYXVkZUZvbnRlcxI/Cg1yZXN1bW9zX3BpY29zGAcgAygLMhouYXJlc3'
    'RhLlJlc3Vtb0RpbmFtaWNvUGljb1IMcmVzdW1vc1BpY29z');

@$core.Deprecated('Use alertaOficialInmetDescriptor instead')
const AlertaOficialInmet$json = {
  '1': 'AlertaOficialInmet',
  '2': [
    {'1': 'id_aviso', '3': 1, '4': 1, '5': 9, '10': 'idAviso'},
    {
      '1': 'nivel',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.NivelAlertaInmet.Enum',
      '10': 'nivel'
    },
    {'1': 'evento', '3': 3, '4': 1, '5': 9, '10': 'evento'},
    {'1': 'inicio_utc', '3': 4, '4': 1, '5': 9, '10': 'inicioUtc'},
    {'1': 'fim_utc', '3': 5, '4': 1, '5': 9, '10': 'fimUtc'},
    {'1': 'descricao', '3': 6, '4': 1, '5': 9, '10': 'descricao'},
    {'1': 'riscos', '3': 7, '4': 3, '5': 9, '10': 'riscos'},
  ],
};

/// Descriptor for `AlertaOficialInmet`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List alertaOficialInmetDescriptor = $convert.base64Decode(
    'ChJBbGVydGFPZmljaWFsSW5tZXQSGQoIaWRfYXZpc28YASABKAlSB2lkQXZpc28SMwoFbml2ZW'
    'wYAiABKA4yHS5hcmVzdGEuTml2ZWxBbGVydGFJbm1ldC5FbnVtUgVuaXZlbBIWCgZldmVudG8Y'
    'AyABKAlSBmV2ZW50bxIdCgppbmljaW9fdXRjGAQgASgJUglpbmljaW9VdGMSFwoHZmltX3V0Yx'
    'gFIAEoCVIGZmltVXRjEhwKCWRlc2NyaWNhbxgGIAEoCVIJZGVzY3JpY2FvEhYKBnJpc2NvcxgH'
    'IAMoCVIGcmlzY29z');

@$core.Deprecated('Use seriePrevisaoFonteDescriptor instead')
const SeriePrevisaoFonte$json = {
  '1': 'SeriePrevisaoFonte',
  '2': [
    {'1': 'fonte_id', '3': 1, '4': 1, '5': 9, '10': 'fonteId'},
    {'1': 'nome_fonte', '3': 2, '4': 1, '5': 9, '10': 'nomeFonte'},
    {'1': 'coletado_em', '3': 3, '4': 1, '5': 9, '10': 'coletadoEm'},
    {'1': 'rodada_modelo_utc', '3': 4, '4': 1, '5': 9, '10': 'rodadaModeloUtc'},
    {'1': 'inicio_utc', '3': 5, '4': 1, '5': 9, '10': 'inicioUtc'},
    {'1': 'passo_horas', '3': 6, '4': 1, '5': 5, '10': 'passoHoras'},
    {'1': 'horizonte_horas', '3': 7, '4': 1, '5': 5, '10': 'horizonteHoras'},
    {
      '1': 'resolucao_nativa_horas',
      '3': 8,
      '4': 1,
      '5': 5,
      '10': 'resolucaoNativaHoras'
    },
    {'1': 'temp_c', '3': 9, '4': 3, '5': 2, '10': 'tempC'},
    {'1': 'ponto_orvalho_c', '3': 10, '4': 3, '5': 2, '10': 'pontoOrvalhoC'},
    {'1': 'umidade_pct', '3': 11, '4': 3, '5': 2, '10': 'umidadePct'},
    {'1': 'chuva_mm', '3': 12, '4': 3, '5': 2, '10': 'chuvaMm'},
    {'1': 'prob_chuva_pct', '3': 13, '4': 3, '5': 2, '10': 'probChuvaPct'},
    {'1': 'vento_kmh', '3': 14, '4': 3, '5': 2, '10': 'ventoKmh'},
    {'1': 'rajada_kmh', '3': 15, '4': 3, '5': 2, '10': 'rajadaKmh'},
    {'1': 'vento_dir_graus', '3': 16, '4': 3, '5': 2, '10': 'ventoDirGraus'},
    {
      '1': 'radiacao_solar_wm2',
      '3': 17,
      '4': 3,
      '5': 2,
      '10': 'radiacaoSolarWm2'
    },
    {'1': 'codigo_wmo', '3': 18, '4': 3, '5': 17, '10': 'codigoWmo'},
    {'1': 'indice_uv', '3': 19, '4': 3, '5': 2, '10': 'indiceUv'},
    {
      '1': 'indice_uv_ceu_limpo',
      '3': 20,
      '4': 3,
      '5': 2,
      '10': 'indiceUvCeuLimpo'
    },
    {'1': 'neblina_pct', '3': 21, '4': 3, '5': 2, '10': 'neblinaPct'},
  ],
};

/// Descriptor for `SeriePrevisaoFonte`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List seriePrevisaoFonteDescriptor = $convert.base64Decode(
    'ChJTZXJpZVByZXZpc2FvRm9udGUSGQoIZm9udGVfaWQYASABKAlSB2ZvbnRlSWQSHQoKbm9tZV'
    '9mb250ZRgCIAEoCVIJbm9tZUZvbnRlEh8KC2NvbGV0YWRvX2VtGAMgASgJUgpjb2xldGFkb0Vt'
    'EioKEXJvZGFkYV9tb2RlbG9fdXRjGAQgASgJUg9yb2RhZGFNb2RlbG9VdGMSHQoKaW5pY2lvX3'
    'V0YxgFIAEoCVIJaW5pY2lvVXRjEh8KC3Bhc3NvX2hvcmFzGAYgASgFUgpwYXNzb0hvcmFzEicK'
    'D2hvcml6b250ZV9ob3JhcxgHIAEoBVIOaG9yaXpvbnRlSG9yYXMSNAoWcmVzb2x1Y2FvX25hdG'
    'l2YV9ob3JhcxgIIAEoBVIUcmVzb2x1Y2FvTmF0aXZhSG9yYXMSFQoGdGVtcF9jGAkgAygCUgV0'
    'ZW1wQxImCg9wb250b19vcnZhbGhvX2MYCiADKAJSDXBvbnRvT3J2YWxob0MSHwoLdW1pZGFkZV'
    '9wY3QYCyADKAJSCnVtaWRhZGVQY3QSGQoIY2h1dmFfbW0YDCADKAJSB2NodXZhTW0SJAoOcHJv'
    'Yl9jaHV2YV9wY3QYDSADKAJSDHByb2JDaHV2YVBjdBIbCgl2ZW50b19rbWgYDiADKAJSCHZlbn'
    'RvS21oEh0KCnJhamFkYV9rbWgYDyADKAJSCXJhamFkYUttaBImCg92ZW50b19kaXJfZ3JhdXMY'
    'ECADKAJSDXZlbnRvRGlyR3JhdXMSLAoScmFkaWFjYW9fc29sYXJfd20yGBEgAygCUhByYWRpYW'
    'Nhb1NvbGFyV20yEh0KCmNvZGlnb193bW8YEiADKBFSCWNvZGlnb1dtbxIbCglpbmRpY2VfdXYY'
    'EyADKAJSCGluZGljZVV2Ei0KE2luZGljZV91dl9jZXVfbGltcG8YFCADKAJSEGluZGljZVV2Q2'
    'V1TGltcG8SHwoLbmVibGluYV9wY3QYFSADKAJSCm5lYmxpbmFQY3Q=');

@$core.Deprecated('Use previsaoPicoDetalhadaDescriptor instead')
const PrevisaoPicoDetalhada$json = {
  '1': 'PrevisaoPicoDetalhada',
  '2': [
    {'1': 'pico_id', '3': 1, '4': 1, '5': 9, '10': 'picoId'},
    {'1': 'gerado_em', '3': 2, '4': 1, '5': 9, '10': 'geradoEm'},
    {
      '1': 'alertas_inmet',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.aresta.AlertaOficialInmet',
      '10': 'alertasInmet'
    },
    {
      '1': 'series',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.SeriePrevisaoFonte',
      '10': 'series'
    },
  ],
};

/// Descriptor for `PrevisaoPicoDetalhada`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List previsaoPicoDetalhadaDescriptor = $convert.base64Decode(
    'ChVQcmV2aXNhb1BpY29EZXRhbGhhZGESFwoHcGljb19pZBgBIAEoCVIGcGljb0lkEhsKCWdlcm'
    'Fkb19lbRgCIAEoCVIIZ2VyYWRvRW0SPwoNYWxlcnRhc19pbm1ldBgDIAMoCzIaLmFyZXN0YS5B'
    'bGVydGFPZmljaWFsSW5tZXRSDGFsZXJ0YXNJbm1ldBIyCgZzZXJpZXMYBCADKAsyGi5hcmVzdG'
    'EuU2VyaWVQcmV2aXNhb0ZvbnRlUgZzZXJpZXM=');

@$core.Deprecated('Use votoGrauComunidadeDescriptor instead')
const VotoGrauComunidade$json = {
  '1': 'VotoGrauComunidade',
  '2': [
    {'1': 'autor_id_publico', '3': 1, '4': 1, '5': 9, '10': 'autorIdPublico'},
    {
      '1': 'delta_grau',
      '3': 2,
      '4': 1,
      '5': 5,
      '8': {
        '21': {'1': 1},
      },
      '10': 'deltaGrau',
    },
    {
      '1': 'grau_sugerido',
      '3': 3,
      '4': 1,
      '5': 5,
      '8': {
        '21': {'1': 1},
      },
      '10': 'grauSugerido',
    },
    {
      '1': 'tipo_ascensao',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.aresta.TipoAscensaoComunidade.Enum',
      '10': 'tipoAscensao'
    },
    {'1': 'criado_em', '3': 5, '4': 1, '5': 9, '10': 'criadoEm'},
  ],
};

/// Descriptor for `VotoGrauComunidade`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List votoGrauComunidadeDescriptor = $convert.base64Decode(
    'ChJWb3RvR3JhdUNvbXVuaWRhZGUSKAoQYXV0b3JfaWRfcHVibGljbxgBIAEoCVIOYXV0b3JJZF'
    'B1YmxpY28SJAoKZGVsdGFfZ3JhdRgCIAEoBUIFqgECCAFSCWRlbHRhR3JhdRIqCg1ncmF1X3N1'
    'Z2VyaWRvGAMgASgFQgWqAQIIAVIMZ3JhdVN1Z2VyaWRvEkgKDXRpcG9fYXNjZW5zYW8YBCABKA'
    '4yIy5hcmVzdGEuVGlwb0FzY2Vuc2FvQ29tdW5pZGFkZS5FbnVtUgx0aXBvQXNjZW5zYW8SGwoJ'
    'Y3JpYWRvX2VtGAUgASgJUghjcmlhZG9FbQ==');

@$core.Deprecated('Use comentarioComunidadeDescriptor instead')
const ComentarioComunidade$json = {
  '1': 'ComentarioComunidade',
  '2': [
    {'1': 'uid', '3': 1, '4': 1, '5': 9, '10': 'uid'},
    {'1': 'autor_id_publico', '3': 2, '4': 1, '5': 9, '10': 'autorIdPublico'},
    {
      '1': 'autor_nome_publico',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'autorNomePublico'
    },
    {'1': 'autor_avatar_url', '3': 4, '4': 1, '5': 9, '10': 'autorAvatarUrl'},
    {
      '1': 'tipo_ascensao',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.aresta.TipoAscensaoComunidade.Enum',
      '10': 'tipoAscensao'
    },
    {'1': 'texto', '3': 6, '4': 1, '5': 9, '10': 'texto'},
    {'1': 'criado_em', '3': 7, '4': 1, '5': 9, '10': 'criadoEm'},
  ],
};

/// Descriptor for `ComentarioComunidade`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List comentarioComunidadeDescriptor = $convert.base64Decode(
    'ChRDb21lbnRhcmlvQ29tdW5pZGFkZRIQCgN1aWQYASABKAlSA3VpZBIoChBhdXRvcl9pZF9wdW'
    'JsaWNvGAIgASgJUg5hdXRvcklkUHVibGljbxIsChJhdXRvcl9ub21lX3B1YmxpY28YAyABKAlS'
    'EGF1dG9yTm9tZVB1YmxpY28SKAoQYXV0b3JfYXZhdGFyX3VybBgEIAEoCVIOYXV0b3JBdmF0YX'
    'JVcmwSSAoNdGlwb19hc2NlbnNhbxgFIAEoDjIjLmFyZXN0YS5UaXBvQXNjZW5zYW9Db211bmlk'
    'YWRlLkVudW1SDHRpcG9Bc2NlbnNhbxIUCgV0ZXh0bxgGIAEoCVIFdGV4dG8SGwoJY3JpYWRvX2'
    'VtGAcgASgJUghjcmlhZG9FbQ==');

@$core.Deprecated('Use alertaAtivoComunidadeDescriptor instead')
const AlertaAtivoComunidade$json = {
  '1': 'AlertaAtivoComunidade',
  '2': [
    {'1': 'uid', '3': 1, '4': 1, '5': 9, '10': 'uid'},
    {
      '1': 'categoria',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.aresta.CategoriaAlertaComunidade.Enum',
      '10': 'categoria'
    },
    {'1': 'detalhe', '3': 3, '4': 1, '5': 9, '10': 'detalhe'},
    {'1': 'autor_id_publico', '3': 4, '4': 1, '5': 9, '10': 'autorIdPublico'},
    {
      '1': 'autor_nome_publico',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'autorNomePublico'
    },
    {'1': 'criado_em', '3': 6, '4': 1, '5': 9, '10': 'criadoEm'},
    {
      '1': 'confirmadores_uids',
      '3': 7,
      '4': 3,
      '5': 9,
      '10': 'confirmadoresUids'
    },
  ],
};

/// Descriptor for `AlertaAtivoComunidade`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List alertaAtivoComunidadeDescriptor = $convert.base64Decode(
    'ChVBbGVydGFBdGl2b0NvbXVuaWRhZGUSEAoDdWlkGAEgASgJUgN1aWQSRAoJY2F0ZWdvcmlhGA'
    'IgASgOMiYuYXJlc3RhLkNhdGVnb3JpYUFsZXJ0YUNvbXVuaWRhZGUuRW51bVIJY2F0ZWdvcmlh'
    'EhgKB2RldGFsaGUYAyABKAlSB2RldGFsaGUSKAoQYXV0b3JfaWRfcHVibGljbxgEIAEoCVIOYX'
    'V0b3JJZFB1YmxpY28SLAoSYXV0b3Jfbm9tZV9wdWJsaWNvGAUgASgJUhBhdXRvck5vbWVQdWJs'
    'aWNvEhsKCWNyaWFkb19lbRgGIAEoCVIIY3JpYWRvRW0SLQoSY29uZmlybWFkb3Jlc191aWRzGA'
    'cgAygJUhFjb25maXJtYWRvcmVzVWlkcw==');

@$core.Deprecated('Use comunidadeEscaladaDescriptor instead')
const ComunidadeEscalada$json = {
  '1': 'ComunidadeEscalada',
  '2': [
    {'1': 'escalada_uid', '3': 1, '4': 1, '5': 9, '10': 'escaladaUid'},
    {
      '1': 'votos_grau',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.aresta.VotoGrauComunidade',
      '10': 'votosGrau'
    },
    {
      '1': 'comentarios',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.aresta.ComentarioComunidade',
      '10': 'comentarios'
    },
    {
      '1': 'alertas_ativos',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.aresta.AlertaAtivoComunidade',
      '10': 'alertasAtivos'
    },
  ],
};

/// Descriptor for `ComunidadeEscalada`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List comunidadeEscaladaDescriptor = $convert.base64Decode(
    'ChJDb211bmlkYWRlRXNjYWxhZGESIQoMZXNjYWxhZGFfdWlkGAEgASgJUgtlc2NhbGFkYVVpZB'
    'I5Cgp2b3Rvc19ncmF1GAIgAygLMhouYXJlc3RhLlZvdG9HcmF1Q29tdW5pZGFkZVIJdm90b3NH'
    'cmF1Ej4KC2NvbWVudGFyaW9zGAMgAygLMhwuYXJlc3RhLkNvbWVudGFyaW9Db211bmlkYWRlUg'
    'tjb21lbnRhcmlvcxJECg5hbGVydGFzX2F0aXZvcxgEIAMoCzIdLmFyZXN0YS5BbGVydGFBdGl2'
    'b0NvbXVuaWRhZGVSDWFsZXJ0YXNBdGl2b3M=');

@$core.Deprecated('Use comunidadePicoDescriptor instead')
const ComunidadePico$json = {
  '1': 'ComunidadePico',
  '2': [
    {'1': 'pico_id', '3': 1, '4': 1, '5': 9, '10': 'picoId'},
    {'1': 'gerado_em', '3': 2, '4': 1, '5': 9, '10': 'geradoEm'},
    {
      '1': 'escaladas',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.aresta.ComunidadeEscalada',
      '10': 'escaladas'
    },
  ],
};

/// Descriptor for `ComunidadePico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List comunidadePicoDescriptor = $convert.base64Decode(
    'Cg5Db211bmlkYWRlUGljbxIXCgdwaWNvX2lkGAEgASgJUgZwaWNvSWQSGwoJZ2VyYWRvX2VtGA'
    'IgASgJUghnZXJhZG9FbRI4Cgllc2NhbGFkYXMYAyADKAsyGi5hcmVzdGEuQ29tdW5pZGFkZUVz'
    'Y2FsYWRhUgllc2NhbGFkYXM=');
