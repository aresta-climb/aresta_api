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

@$core.Deprecated('Use seloProvenienciaChuvaPassadaDescriptor instead')
const SeloProvenienciaChuvaPassada$json = {
  '1': 'SeloProvenienciaChuvaPassada',
  '4': [SeloProvenienciaChuvaPassada_Enum$json],
};

@$core.Deprecated('Use seloProvenienciaChuvaPassadaDescriptor instead')
const SeloProvenienciaChuvaPassada_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'INDEFINIDO', '2': 0},
    {'1': 'HIBRIDO_CEMADEN', '2': 1},
    {'1': 'SATELITE_COMPLETO', '2': 2},
    {'1': 'SATELITE_MERGE_PARDIG', '2': 3},
    {'1': 'SATELITE_MERGE_RECENTE', '2': 4},
    {'1': 'INDISPONIVEL', '2': 5},
  ],
};

/// Descriptor for `SeloProvenienciaChuvaPassada`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List seloProvenienciaChuvaPassadaDescriptor = $convert.base64Decode(
    'ChxTZWxvUHJvdmVuaWVuY2lhQ2h1dmFQYXNzYWRhIosBCgRFbnVtEg4KCklOREVGSU5JRE8QAB'
    'ITCg9ISUJSSURPX0NFTUFERU4QARIVChFTQVRFTElURV9DT01QTEVUTxACEhkKFVNBVEVMSVRF'
    'X01FUkdFX1BBUkRJRxADEhoKFlNBVEVMSVRFX01FUkdFX1JFQ0VOVEUQBBIQCgxJTkRJU1BPTk'
    'lWRUwQBQ==');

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
    {'1': 'COMUNIDADE', '2': 2},
  ],
  '4': [
    {'1': 1, '2': 1},
  ],
  '5': ['PREVISAO'],
};

/// Descriptor for `TipoArtefatoDinamico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tipoArtefatoDinamicoDescriptor = $convert.base64Decode(
    'ChRUaXBvQXJ0ZWZhdG9EaW5hbWljbyI2CgRFbnVtEg4KCklOREVGSU5JRE8QABIOCgpDT01VTk'
    'lEQURFEAIiBAgBEAEqCFBSRVZJU0FP');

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
      '1': 'arquivos',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.aresta.ArtefatoDinamicoPico',
      '10': 'arquivos'
    },
    {
      '1': 'alertas_inmet',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.aresta.AlertaOficialInmet',
      '10': 'alertasInmet'
    },
  ],
  '9': [
    {'1': 2, '2': 3},
    {'1': 5, '2': 6},
  ],
  '10': ['checksum_sha256_previsao', 'dias_previsao'],
};

/// Descriptor for `ResumoDinamicoPico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resumoDinamicoPicoDescriptor = $convert.base64Decode(
    'ChJSZXN1bW9EaW5hbWljb1BpY28SFwoHcGljb19pZBgBIAEoCVIGcGljb0lkEiMKDWF0dWFsaX'
    'phZG9fZW0YAyABKAlSDGF0dWFsaXphZG9FbRJNChNhbGVydGFfaW5tZXRfbWF4aW1vGAQgASgO'
    'Mh0uYXJlc3RhLk5pdmVsQWxlcnRhSW5tZXQuRW51bVIRYWxlcnRhSW5tZXRNYXhpbW8SOAoIYX'
    'JxdWl2b3MYBiADKAsyHC5hcmVzdGEuQXJ0ZWZhdG9EaW5hbWljb1BpY29SCGFycXVpdm9zEj8K'
    'DWFsZXJ0YXNfaW5tZXQYByADKAsyGi5hcmVzdGEuQWxlcnRhT2ZpY2lhbElubWV0UgxhbGVydG'
    'FzSW5tZXRKBAgCEANKBAgFEAZSGGNoZWNrc3VtX3NoYTI1Nl9wcmV2aXNhb1INZGlhc19wcmV2'
    'aXNhbw==');

@$core.Deprecated('Use metadadoShardConsensoDescriptor instead')
const MetadadoShardConsenso$json = {
  '1': 'MetadadoShardConsenso',
  '2': [
    {'1': 'shard_id', '3': 1, '4': 1, '5': 13, '10': 'shardId'},
    {
      '1': 'caminho_relativo_versionado',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'caminhoRelativoVersionado'
    },
  ],
};

/// Descriptor for `MetadadoShardConsenso`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List metadadoShardConsensoDescriptor = $convert.base64Decode(
    'ChVNZXRhZGFkb1NoYXJkQ29uc2Vuc28SGQoIc2hhcmRfaWQYASABKA1SB3NoYXJkSWQSPgobY2'
    'FtaW5ob19yZWxhdGl2b192ZXJzaW9uYWRvGAIgASgJUhljYW1pbmhvUmVsYXRpdm9WZXJzaW9u'
    'YWRv');

@$core.Deprecated('Use blocoChuvaObservada6hDescriptor instead')
const BlocoChuvaObservada6h$json = {
  '1': 'BlocoChuvaObservada6h',
  '2': [
    {'1': 'inicio_utc_s', '3': 1, '4': 1, '5': 3, '10': 'inicioUtcS'},
    {'1': 'mm', '3': 2, '4': 1, '5': 2, '10': 'mm'},
    {'1': 'prob_0p2mm', '3': 3, '4': 1, '5': 2, '10': 'prob0p2mm'},
    {'1': 'prob_2mm', '3': 4, '4': 1, '5': 2, '10': 'prob2mm'},
    {'1': 'prob_10mm', '3': 5, '4': 1, '5': 2, '10': 'prob10mm'},
    {
      '1': 'proveniencia',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.aresta.SeloProvenienciaChuvaPassada.Enum',
      '10': 'proveniencia'
    },
  ],
};

/// Descriptor for `BlocoChuvaObservada6h`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List blocoChuvaObservada6hDescriptor = $convert.base64Decode(
    'ChVCbG9jb0NodXZhT2JzZXJ2YWRhNmgSIAoMaW5pY2lvX3V0Y19zGAEgASgDUgppbmljaW9VdG'
    'NTEg4KAm1tGAIgASgCUgJtbRIdCgpwcm9iXzBwMm1tGAMgASgCUglwcm9iMHAybW0SGQoIcHJv'
    'Yl8ybW0YBCABKAJSB3Byb2IybW0SGwoJcHJvYl8xMG1tGAUgASgCUghwcm9iMTBtbRJNCgxwcm'
    '92ZW5pZW5jaWEYBiABKA4yKS5hcmVzdGEuU2Vsb1Byb3ZlbmllbmNpYUNodXZhUGFzc2FkYS5F'
    'bnVtUgxwcm92ZW5pZW5jaWE=');

@$core.Deprecated('Use blocoChuvaConsenso6hDescriptor instead')
const BlocoChuvaConsenso6h$json = {
  '1': 'BlocoChuvaConsenso6h',
  '2': [
    {'1': 'inicio_utc_s', '3': 1, '4': 1, '5': 3, '10': 'inicioUtcS'},
    {'1': 'mm_esperado', '3': 2, '4': 1, '5': 2, '10': 'mmEsperado'},
    {'1': 'mm_p90', '3': 3, '4': 1, '5': 2, '10': 'mmP90'},
    {'1': 'prob_0p2mm', '3': 4, '4': 1, '5': 2, '10': 'prob0p2mm'},
    {'1': 'prob_2mm', '3': 5, '4': 1, '5': 2, '10': 'prob2mm'},
    {'1': 'prob_10mm', '3': 6, '4': 1, '5': 2, '10': 'prob10mm'},
  ],
};

/// Descriptor for `BlocoChuvaConsenso6h`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List blocoChuvaConsenso6hDescriptor = $convert.base64Decode(
    'ChRCbG9jb0NodXZhQ29uc2Vuc282aBIgCgxpbmljaW9fdXRjX3MYASABKANSCmluaWNpb1V0Y1'
    'MSHwoLbW1fZXNwZXJhZG8YAiABKAJSCm1tRXNwZXJhZG8SFQoGbW1fcDkwGAMgASgCUgVtbVA5'
    'MBIdCgpwcm9iXzBwMm1tGAQgASgCUglwcm9iMHAybW0SGQoIcHJvYl8ybW0YBSABKAJSB3Byb2'
    'IybW0SGwoJcHJvYl8xMG1tGAYgASgCUghwcm9iMTBtbQ==');

@$core.Deprecated('Use diaChuvaConsenso24hDescriptor instead')
const DiaChuvaConsenso24h$json = {
  '1': 'DiaChuvaConsenso24h',
  '2': [
    {'1': 'data_local', '3': 1, '4': 1, '5': 9, '10': 'dataLocal'},
    {'1': 'mm_esperado', '3': 2, '4': 1, '5': 2, '10': 'mmEsperado'},
    {'1': 'mm_p90', '3': 3, '4': 1, '5': 2, '10': 'mmP90'},
    {'1': 'prob_0p2mm', '3': 4, '4': 1, '5': 2, '10': 'prob0p2mm'},
    {'1': 'prob_2mm', '3': 5, '4': 1, '5': 2, '10': 'prob2mm'},
    {'1': 'prob_10mm', '3': 6, '4': 1, '5': 2, '10': 'prob10mm'},
  ],
};

/// Descriptor for `DiaChuvaConsenso24h`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List diaChuvaConsenso24hDescriptor = $convert.base64Decode(
    'ChNEaWFDaHV2YUNvbnNlbnNvMjRoEh0KCmRhdGFfbG9jYWwYASABKAlSCWRhdGFMb2NhbBIfCg'
    'ttbV9lc3BlcmFkbxgCIAEoAlIKbW1Fc3BlcmFkbxIVCgZtbV9wOTAYAyABKAJSBW1tUDkwEh0K'
    'CnByb2JfMHAybW0YBCABKAJSCXByb2IwcDJtbRIZCghwcm9iXzJtbRgFIAEoAlIHcHJvYjJtbR'
    'IbCglwcm9iXzEwbW0YBiABKAJSCHByb2IxMG1t');

@$core.Deprecated('Use serieAtmosferaSecagemDescriptor instead')
const SerieAtmosferaSecagem$json = {
  '1': 'SerieAtmosferaSecagem',
  '2': [
    {'1': 'timestamp_utc_s', '3': 1, '4': 3, '5': 3, '10': 'timestampUtcS'},
    {'1': 'temp_c', '3': 2, '4': 3, '5': 2, '10': 'tempC'},
    {'1': 'ponto_orvalho_c', '3': 3, '4': 3, '5': 2, '10': 'pontoOrvalhoC'},
    {'1': 'umidade_pct', '3': 4, '4': 3, '5': 2, '10': 'umidadePct'},
    {'1': 'vpd_kpa', '3': 5, '4': 3, '5': 2, '10': 'vpdKpa'},
    {'1': 'vento_kmh', '3': 6, '4': 3, '5': 2, '10': 'ventoKmh'},
    {
      '1': 'direcao_vento_graus',
      '3': 7,
      '4': 3,
      '5': 2,
      '10': 'direcaoVentoGraus'
    },
    {
      '1': 'radiacao_solar_wm2',
      '3': 8,
      '4': 3,
      '5': 2,
      '10': 'radiacaoSolarWm2'
    },
    {
      '1': 'transmissividade_solar',
      '3': 9,
      '4': 3,
      '5': 2,
      '10': 'transmissividadeSolar'
    },
    {
      '1': 'evaporacao_potencial_mm_h',
      '3': 10,
      '4': 3,
      '5': 2,
      '10': 'evaporacaoPotencialMmH'
    },
  ],
};

/// Descriptor for `SerieAtmosferaSecagem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List serieAtmosferaSecagemDescriptor = $convert.base64Decode(
    'ChVTZXJpZUF0bW9zZmVyYVNlY2FnZW0SJgoPdGltZXN0YW1wX3V0Y19zGAEgAygDUg10aW1lc3'
    'RhbXBVdGNTEhUKBnRlbXBfYxgCIAMoAlIFdGVtcEMSJgoPcG9udG9fb3J2YWxob19jGAMgAygC'
    'Ug1wb250b09ydmFsaG9DEh8KC3VtaWRhZGVfcGN0GAQgAygCUgp1bWlkYWRlUGN0EhcKB3ZwZF'
    '9rcGEYBSADKAJSBnZwZEtwYRIbCgl2ZW50b19rbWgYBiADKAJSCHZlbnRvS21oEi4KE2RpcmVj'
    'YW9fdmVudG9fZ3JhdXMYByADKAJSEWRpcmVjYW9WZW50b0dyYXVzEiwKEnJhZGlhY2FvX3NvbG'
    'FyX3dtMhgIIAMoAlIQcmFkaWFjYW9Tb2xhcldtMhI1ChZ0cmFuc21pc3NpdmlkYWRlX3NvbGFy'
    'GAkgAygCUhV0cmFuc21pc3NpdmlkYWRlU29sYXISOQoZZXZhcG9yYWNhb19wb3RlbmNpYWxfbW'
    '1faBgKIAMoAlIWZXZhcG9yYWNhb1BvdGVuY2lhbE1tSA==');

@$core.Deprecated('Use blocoRaiosConsenso6hDescriptor instead')
const BlocoRaiosConsenso6h$json = {
  '1': 'BlocoRaiosConsenso6h',
  '2': [
    {'1': 'inicio_utc_s', '3': 1, '4': 1, '5': 3, '10': 'inicioUtcS'},
    {'1': 'prob_raio_25km_n2', '3': 2, '4': 1, '5': 2, '10': 'probRaio25kmN2'},
    {'1': 'prob_raio_15km_n2', '3': 3, '4': 1, '5': 2, '10': 'probRaio15kmN2'},
    {
      '1': 'prob_tempestade_25km_n10',
      '3': 4,
      '4': 1,
      '5': 2,
      '10': 'probTempestade25kmN10'
    },
  ],
};

/// Descriptor for `BlocoRaiosConsenso6h`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List blocoRaiosConsenso6hDescriptor = $convert.base64Decode(
    'ChRCbG9jb1JhaW9zQ29uc2Vuc282aBIgCgxpbmljaW9fdXRjX3MYASABKANSCmluaWNpb1V0Y1'
    'MSKQoRcHJvYl9yYWlvXzI1a21fbjIYAiABKAJSDnByb2JSYWlvMjVrbU4yEikKEXByb2JfcmFp'
    'b18xNWttX24yGAMgASgCUg5wcm9iUmFpbzE1a21OMhI3Chhwcm9iX3RlbXBlc3RhZGVfMjVrbV'
    '9uMTAYBCABKAJSFXByb2JUZW1wZXN0YWRlMjVrbU4xMA==');

@$core.Deprecated('Use resumoRaiosDiurnoDescriptor instead')
const ResumoRaiosDiurno$json = {
  '1': 'ResumoRaiosDiurno',
  '2': [
    {'1': 'data_local', '3': 1, '4': 1, '5': 9, '10': 'dataLocal'},
    {'1': 'prob_raio_25km_n2', '3': 2, '4': 1, '5': 2, '10': 'probRaio25kmN2'},
    {'1': 'prob_raio_15km_n2', '3': 3, '4': 1, '5': 2, '10': 'probRaio15kmN2'},
    {
      '1': 'prob_tempestade_25km_n10',
      '3': 4,
      '4': 1,
      '5': 2,
      '10': 'probTempestade25kmN10'
    },
  ],
};

/// Descriptor for `ResumoRaiosDiurno`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resumoRaiosDiurnoDescriptor = $convert.base64Decode(
    'ChFSZXN1bW9SYWlvc0RpdXJubxIdCgpkYXRhX2xvY2FsGAEgASgJUglkYXRhTG9jYWwSKQoRcH'
    'JvYl9yYWlvXzI1a21fbjIYAiABKAJSDnByb2JSYWlvMjVrbU4yEikKEXByb2JfcmFpb18xNWtt'
    'X24yGAMgASgCUg5wcm9iUmFpbzE1a21OMhI3Chhwcm9iX3RlbXBlc3RhZGVfMjVrbV9uMTAYBC'
    'ABKAJSFXByb2JUZW1wZXN0YWRlMjVrbU4xMA==');

@$core.Deprecated('Use consensoClimaPicoDescriptor instead')
const ConsensoClimaPico$json = {
  '1': 'ConsensoClimaPico',
  '2': [
    {'1': 'croqui_uid', '3': 1, '4': 1, '5': 9, '10': 'croquiUid'},
    {'1': 'gerado_em', '3': 2, '4': 1, '5': 9, '10': 'geradoEm'},
    {'1': 'degradado', '3': 3, '4': 1, '5': 8, '10': 'degradado'},
    {
      '1': 'chuva_passada_24h_mm',
      '3': 4,
      '4': 1,
      '5': 2,
      '10': 'chuvaPassada24hMm'
    },
    {
      '1': 'chuva_passada_48h_mm',
      '3': 5,
      '4': 1,
      '5': 2,
      '10': 'chuvaPassada48hMm'
    },
    {
      '1': 'chuva_passada_72h_mm',
      '3': 6,
      '4': 1,
      '5': 2,
      '10': 'chuvaPassada72hMm'
    },
    {
      '1': 'chuva_passada_120h_mm',
      '3': 7,
      '4': 1,
      '5': 2,
      '10': 'chuvaPassada120hMm'
    },
    {
      '1': 'chuva_passada_6h',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.aresta.BlocoChuvaObservada6h',
      '10': 'chuvaPassada6h'
    },
    {
      '1': 'atmosfera_passada_3h',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.aresta.SerieAtmosferaSecagem',
      '10': 'atmosferaPassada3h'
    },
    {
      '1': 'chuva_futura_6h',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.aresta.BlocoChuvaConsenso6h',
      '10': 'chuvaFutura6h'
    },
    {
      '1': 'chuva_futura_24h',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.aresta.DiaChuvaConsenso24h',
      '10': 'chuvaFutura24h'
    },
    {
      '1': 'atmosfera_futura',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.aresta.SerieAtmosferaSecagem',
      '10': 'atmosferaFutura'
    },
    {
      '1': 'raios_futuros_6h',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.aresta.BlocoRaiosConsenso6h',
      '10': 'raiosFuturos6h'
    },
    {
      '1': 'raios_diurnos',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.aresta.ResumoRaiosDiurno',
      '10': 'raiosDiurnos'
    },
  ],
};

/// Descriptor for `ConsensoClimaPico`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List consensoClimaPicoDescriptor = $convert.base64Decode(
    'ChFDb25zZW5zb0NsaW1hUGljbxIdCgpjcm9xdWlfdWlkGAEgASgJUgljcm9xdWlVaWQSGwoJZ2'
    'VyYWRvX2VtGAIgASgJUghnZXJhZG9FbRIcCglkZWdyYWRhZG8YAyABKAhSCWRlZ3JhZGFkbxIv'
    'ChRjaHV2YV9wYXNzYWRhXzI0aF9tbRgEIAEoAlIRY2h1dmFQYXNzYWRhMjRoTW0SLwoUY2h1dm'
    'FfcGFzc2FkYV80OGhfbW0YBSABKAJSEWNodXZhUGFzc2FkYTQ4aE1tEi8KFGNodXZhX3Bhc3Nh'
    'ZGFfNzJoX21tGAYgASgCUhFjaHV2YVBhc3NhZGE3MmhNbRIxChVjaHV2YV9wYXNzYWRhXzEyMG'
    'hfbW0YByABKAJSEmNodXZhUGFzc2FkYTEyMGhNbRJHChBjaHV2YV9wYXNzYWRhXzZoGAggAygL'
    'Mh0uYXJlc3RhLkJsb2NvQ2h1dmFPYnNlcnZhZGE2aFIOY2h1dmFQYXNzYWRhNmgSTwoUYXRtb3'
    'NmZXJhX3Bhc3NhZGFfM2gYCSABKAsyHS5hcmVzdGEuU2VyaWVBdG1vc2ZlcmFTZWNhZ2VtUhJh'
    'dG1vc2ZlcmFQYXNzYWRhM2gSRAoPY2h1dmFfZnV0dXJhXzZoGAogAygLMhwuYXJlc3RhLkJsb2'
    'NvQ2h1dmFDb25zZW5zbzZoUg1jaHV2YUZ1dHVyYTZoEkUKEGNodXZhX2Z1dHVyYV8yNGgYCyAD'
    'KAsyGy5hcmVzdGEuRGlhQ2h1dmFDb25zZW5zbzI0aFIOY2h1dmFGdXR1cmEyNGgSSAoQYXRtb3'
    'NmZXJhX2Z1dHVyYRgMIAEoCzIdLmFyZXN0YS5TZXJpZUF0bW9zZmVyYVNlY2FnZW1SD2F0bW9z'
    'ZmVyYUZ1dHVyYRJGChByYWlvc19mdXR1cm9zXzZoGA0gAygLMhwuYXJlc3RhLkJsb2NvUmFpb3'
    'NDb25zZW5zbzZoUg5yYWlvc0Z1dHVyb3M2aBI+Cg1yYWlvc19kaXVybm9zGA4gAygLMhkuYXJl'
    'c3RhLlJlc3Vtb1JhaW9zRGl1cm5vUgxyYWlvc0RpdXJub3M=');

@$core.Deprecated('Use shardConsensoClimaDescriptor instead')
const ShardConsensoClima$json = {
  '1': 'ShardConsensoClima',
  '2': [
    {'1': 'shard_id', '3': 1, '4': 1, '5': 13, '10': 'shardId'},
    {'1': 'gerado_em', '3': 2, '4': 1, '5': 9, '10': 'geradoEm'},
    {
      '1': 'inclui_weathernext_3',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'incluiWeathernext3'
    },
    {'1': 'versao_modelos', '3': 4, '4': 1, '5': 9, '10': 'versaoModelos'},
    {
      '1': 'picos',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.aresta.ConsensoClimaPico',
      '10': 'picos'
    },
  ],
};

/// Descriptor for `ShardConsensoClima`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shardConsensoClimaDescriptor = $convert.base64Decode(
    'ChJTaGFyZENvbnNlbnNvQ2xpbWESGQoIc2hhcmRfaWQYASABKA1SB3NoYXJkSWQSGwoJZ2VyYW'
    'RvX2VtGAIgASgJUghnZXJhZG9FbRIwChRpbmNsdWlfd2VhdGhlcm5leHRfMxgDIAEoCFISaW5j'
    'bHVpV2VhdGhlcm5leHQzEiUKDnZlcnNhb19tb2RlbG9zGAQgASgJUg12ZXJzYW9Nb2RlbG9zEi'
    '8KBXBpY29zGAUgAygLMhkuYXJlc3RhLkNvbnNlbnNvQ2xpbWFQaWNvUgVwaWNvcw==');

@$core.Deprecated('Use resumoDiaConsensoMapaDescriptor instead')
const ResumoDiaConsensoMapa$json = {
  '1': 'ResumoDiaConsensoMapa',
  '2': [
    {'1': 'prob_chuva_2mm', '3': 1, '4': 1, '5': 2, '10': 'probChuva2mm'},
    {'1': 'chuva_mm', '3': 2, '4': 1, '5': 2, '10': 'chuvaMm'},
    {'1': 'prob_raio_25km_n2', '3': 3, '4': 1, '5': 2, '10': 'probRaio25kmN2'},
    {'1': 'temp_min_c', '3': 4, '4': 1, '5': 2, '10': 'tempMinC'},
    {'1': 'temp_max_c', '3': 5, '4': 1, '5': 2, '10': 'tempMaxC'},
  ],
};

/// Descriptor for `ResumoDiaConsensoMapa`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resumoDiaConsensoMapaDescriptor = $convert.base64Decode(
    'ChVSZXN1bW9EaWFDb25zZW5zb01hcGESJAoOcHJvYl9jaHV2YV8ybW0YASABKAJSDHByb2JDaH'
    'V2YTJtbRIZCghjaHV2YV9tbRgCIAEoAlIHY2h1dmFNbRIpChFwcm9iX3JhaW9fMjVrbV9uMhgD'
    'IAEoAlIOcHJvYlJhaW8yNWttTjISHAoKdGVtcF9taW5fYxgEIAEoAlIIdGVtcE1pbkMSHAoKdG'
    'VtcF9tYXhfYxgFIAEoAlIIdGVtcE1heEM=');

@$core.Deprecated('Use resumoConsensoPicoMapaDescriptor instead')
const ResumoConsensoPicoMapa$json = {
  '1': 'ResumoConsensoPicoMapa',
  '2': [
    {'1': 'croqui_uid', '3': 1, '4': 1, '5': 9, '10': 'croquiUid'},
    {'1': 'shard_id', '3': 2, '4': 1, '5': 13, '10': 'shardId'},
    {
      '1': 'chuva_passada_24h_mm',
      '3': 3,
      '4': 1,
      '5': 2,
      '10': 'chuvaPassada24hMm'
    },
    {
      '1': 'chuva_passada_72h_mm',
      '3': 4,
      '4': 1,
      '5': 2,
      '10': 'chuvaPassada72hMm'
    },
    {
      '1': 'dias',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.aresta.ResumoDiaConsensoMapa',
      '10': 'dias'
    },
  ],
};

/// Descriptor for `ResumoConsensoPicoMapa`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resumoConsensoPicoMapaDescriptor = $convert.base64Decode(
    'ChZSZXN1bW9Db25zZW5zb1BpY29NYXBhEh0KCmNyb3F1aV91aWQYASABKAlSCWNyb3F1aVVpZB'
    'IZCghzaGFyZF9pZBgCIAEoDVIHc2hhcmRJZBIvChRjaHV2YV9wYXNzYWRhXzI0aF9tbRgDIAEo'
    'AlIRY2h1dmFQYXNzYWRhMjRoTW0SLwoUY2h1dmFfcGFzc2FkYV83MmhfbW0YBCABKAJSEWNodX'
    'ZhUGFzc2FkYTcyaE1tEjEKBGRpYXMYBSADKAsyHS5hcmVzdGEuUmVzdW1vRGlhQ29uc2Vuc29N'
    'YXBhUgRkaWFz');

@$core.Deprecated('Use estadoConsensoClimaDescriptor instead')
const EstadoConsensoClima$json = {
  '1': 'EstadoConsensoClima',
  '2': [
    {'1': 'gerado_em', '3': 1, '4': 1, '5': 9, '10': 'geradoEm'},
    {
      '1': 'data_inicial_local',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'dataInicialLocal'
    },
    {
      '1': 'inclui_weathernext_3',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'incluiWeathernext3'
    },
    {'1': 'degradado', '3': 4, '4': 1, '5': 8, '10': 'degradado'},
    {
      '1': 'total_pilares_ativos',
      '3': 5,
      '4': 1,
      '5': 5,
      '10': 'totalPilaresAtivos'
    },
    {'1': 'fontes_ausentes', '3': 6, '4': 3, '5': 9, '10': 'fontesAusentes'},
    {
      '1': 'saude_fontes',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.aresta.SaudeFonteDinamica',
      '10': 'saudeFontes'
    },
    {
      '1': 'shards',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.aresta.MetadadoShardConsenso',
      '10': 'shards'
    },
    {
      '1': 'resumos_picos',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.aresta.ResumoConsensoPicoMapa',
      '10': 'resumosPicos'
    },
  ],
};

/// Descriptor for `EstadoConsensoClima`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List estadoConsensoClimaDescriptor = $convert.base64Decode(
    'ChNFc3RhZG9Db25zZW5zb0NsaW1hEhsKCWdlcmFkb19lbRgBIAEoCVIIZ2VyYWRvRW0SLAoSZG'
    'F0YV9pbmljaWFsX2xvY2FsGAIgASgJUhBkYXRhSW5pY2lhbExvY2FsEjAKFGluY2x1aV93ZWF0'
    'aGVybmV4dF8zGAMgASgIUhJpbmNsdWlXZWF0aGVybmV4dDMSHAoJZGVncmFkYWRvGAQgASgIUg'
    'lkZWdyYWRhZG8SMAoUdG90YWxfcGlsYXJlc19hdGl2b3MYBSABKAVSEnRvdGFsUGlsYXJlc0F0'
    'aXZvcxInCg9mb250ZXNfYXVzZW50ZXMYBiADKAlSDmZvbnRlc0F1c2VudGVzEj0KDHNhdWRlX2'
    'ZvbnRlcxgHIAMoCzIaLmFyZXN0YS5TYXVkZUZvbnRlRGluYW1pY2FSC3NhdWRlRm9udGVzEjUK'
    'BnNoYXJkcxgIIAMoCzIdLmFyZXN0YS5NZXRhZGFkb1NoYXJkQ29uc2Vuc29SBnNoYXJkcxJDCg'
    '1yZXN1bW9zX3BpY29zGAkgAygLMh4uYXJlc3RhLlJlc3Vtb0NvbnNlbnNvUGljb01hcGFSDHJl'
    'c3Vtb3NQaWNvcw==');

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
    {
      '1': 'consenso_gerado_em',
      '3': 8,
      '4': 1,
      '5': 9,
      '10': 'consensoGeradoEm'
    },
    {
      '1': 'consenso_data_inicial_local',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'consensoDataInicialLocal'
    },
    {
      '1': 'consenso_degradado',
      '3': 10,
      '4': 1,
      '5': 8,
      '10': 'consensoDegradado'
    },
    {
      '1': 'shards_consenso',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.aresta.MetadadoShardConsenso',
      '10': 'shardsConsenso'
    },
    {
      '1': 'consensos_picos',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.aresta.ResumoConsensoPicoMapa',
      '10': 'consensosPicos'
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
    'RhLlJlc3Vtb0RpbmFtaWNvUGljb1IMcmVzdW1vc1BpY29zEiwKEmNvbnNlbnNvX2dlcmFkb19l'
    'bRgIIAEoCVIQY29uc2Vuc29HZXJhZG9FbRI9Chtjb25zZW5zb19kYXRhX2luaWNpYWxfbG9jYW'
    'wYCSABKAlSGGNvbnNlbnNvRGF0YUluaWNpYWxMb2NhbBItChJjb25zZW5zb19kZWdyYWRhZG8Y'
    'CiABKAhSEWNvbnNlbnNvRGVncmFkYWRvEkYKD3NoYXJkc19jb25zZW5zbxgLIAMoCzIdLmFyZX'
    'N0YS5NZXRhZGFkb1NoYXJkQ29uc2Vuc29SDnNoYXJkc0NvbnNlbnNvEkcKD2NvbnNlbnNvc19w'
    'aWNvcxgMIAMoCzIeLmFyZXN0YS5SZXN1bW9Db25zZW5zb1BpY29NYXBhUg5jb25zZW5zb3NQaW'
    'Nvcw==');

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
