// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/identidade_perfil.py — NÃO EDITE MANUALMENTE.

import 'dart:typed_data';

const String urlCdnServingPerfil = 'https://serving.arestaclimb.com';
const String prefixoPastaMidiaPerfil = 'perfil';
const String nomeArquivoAvatarPadrao = 'avatar.webp';
const int tamanhoAvatarPx = 512;
const int qualidadeAvatarWebp = 80;
const int limiteBytesAvatarWebp = 524288;
const int limiteCaracteresNomePublico = 50;
const int limiteCaracteresClubeAssociacao = 160;
const String opcaoNaoAssociado = 'Não sou associado';
const String opcaoOutroClube = 'Outro';
const String codigoErroContaExclusaoAgendada = 'CONTA_EXCLUSAO_AGENDADA';
const String autorIdSistemaDesvinculado = '00000000000000';
const String autorNomeSistemaDesvinculado = 'Sistema';
const String urlRedirectOtpApp = 'aresta://app.arestaclimb.com/auth-callback';
const String urlRedirectOtpEditor = 'http://127.0.0.1:54321/callback';
const String origemEmailAuthApp = 'app';
const String origemEmailAuthEditor = 'editor';
const String origemEmailAuthGenerico = 'generico';

const List<String> catalogoClubesAssociacoesBrasil = <String>[
  'CBME — Confederação Brasileira de Montanhismo e Escalada',
  'ABEE — Associação Brasileira de Escalada Esportiva',
  'FEMERJ — Federação de Esportes de Montanha do Estado do Rio de Janeiro',
  'FEMESP — Federação de Montanhismo do Estado de São Paulo',
  'FEMEMG — Federação de Montanhismo e Escalada de Minas Gerais',
  'FEPAM — Federação Paranaense de Montanhismo',
  'FGM — Federação Gaúcha de Montanhismo',
  'FECAM — Federação Catarinense de Montanhismo',
  'FEMEES — Federação de Montanhismo e Escalada do Espírito Santo',
  'FEMEC — Federação de Montanhismo e Escalada do Ceará',
  'ACM — Associação Catarinense de Montanhismo',
  'ABEC — Associação Brasiliense de Escalada Esportiva',
  'ACEP — Associação Capixaba de Escalada',
  'AME — Associação Mineira de Escalada',
  'ASBE — Associação Sergipana de Bloco e Escalada',
  'AEP — Associação de Escalada do Planalto',
  'AEERJ — Associação de Escalada Esportiva do Rio de Janeiro',
  'CEB — Centro Excursionista Brasileiro',
  'CERJ — Centro Excursionista Rio de Janeiro',
  'CEG — Centro Excursionista Guanabara',
  'CEP — Centro Excursionista Petropolitano',
  'CET — Centro Excursionista Teresopolitano',
  'CEF — Centro Excursionista Friburguense',
  'CEM — Centro Excursionista Mineiro',
  'CEMONTA — Centro Excursionista Montanhense',
  'CEU — Centro Excursionista Universitário',
  'CAP — Clube Alpino Paulista',
  'CPM — Clube Paranaense de Montanhismo',
  'CEC — Clube Excursionista Carioca',
  'CEL — Clube Excursionista Light',
  'CNM — Clube Niteroiense de Montanhismo',
  'CUME — Clube Universitário de Montanhismo e Excursionismo',
  'GEAN — Grupo Excursionista Agulhas Negras',
  'GPM — Grupo Paulista de Montanhismo',
];

final RegExp _regexAutorIdPublico = RegExp(r'^[0-9A-Za-z]{14}$');
final RegExp _regexNomeArquivoWebp = RegExp(r'^[a-z0-9][a-z0-9._-]*\.webp$');
final RegExp _regexSha256Hex = RegExp(r'^[0-9a-fA-F]{64}$');
final RegExp _regexIdiomaPreferido = RegExp(r'^[a-z]{2}(-[A-Za-z0-9]{2,8})?$');
final RegExp _regexRegiaoDuasLetras = RegExp(r'^[A-Za-z]{2}$');
final RegExp _regexEspacosAsciiBordas = RegExp(r'^[ \t\r\n]+|[ \t\r\n]+$');

class EnderecoMidiaPerfil {
  final String autorIdPublico;
  final String arquivo;
  final String? sha256;

  const EnderecoMidiaPerfil({
    required this.autorIdPublico,
    required this.arquivo,
    this.sha256,
  });
}

bool validarAutorIdPublico(String valor) => _regexAutorIdPublico.hasMatch(valor);

bool validarNomeArquivoMidiaPerfil(String nomeArquivo) =>
    nomeArquivo.isNotEmpty &&
    nomeArquivo.length <= 64 &&
    !nomeArquivo.contains('..') &&
    _regexNomeArquivoWebp.hasMatch(nomeArquivo);

bool validarSha256Hex(String valor) => _regexSha256Hex.hasMatch(valor);

bool validarAssinaturaWebp(Uint8List dados) =>
    dados.length >= 12 &&
    dados[0] == 0x52 &&
    dados[1] == 0x49 &&
    dados[2] == 0x46 &&
    dados[3] == 0x46 &&
    dados[8] == 0x57 &&
    dados[9] == 0x45 &&
    dados[10] == 0x42 &&
    dados[11] == 0x50;

String construirChaveR2MidiaPerfil(
  String autorIdPublico, [
  String arquivo = nomeArquivoAvatarPadrao,
]) {
  if (!validarAutorIdPublico(autorIdPublico)) {
    throw ArgumentError.value(autorIdPublico, 'autorIdPublico', 'Esperado NanoID Base62 de 14 caracteres.');
  }
  if (!validarNomeArquivoMidiaPerfil(arquivo)) {
    throw ArgumentError.value(arquivo, 'arquivo', 'Nome de arquivo WebP inválido.');
  }
  return '$prefixoPastaMidiaPerfil/$autorIdPublico/$arquivo';
}

String construirPrefixoR2MidiaPerfil(String autorIdPublico) {
  if (!validarAutorIdPublico(autorIdPublico)) {
    throw ArgumentError.value(autorIdPublico, 'autorIdPublico', 'Esperado NanoID Base62 de 14 caracteres.');
  }
  return '$prefixoPastaMidiaPerfil/$autorIdPublico/';
}

String construirUrlPublicaMidiaPerfil(
  String autorIdPublico,
  String sha256Hex, {
  String arquivo = nomeArquivoAvatarPadrao,
  String baseUrl = urlCdnServingPerfil,
}) {
  final chave = construirChaveR2MidiaPerfil(autorIdPublico, arquivo);
  if (!validarSha256Hex(sha256Hex)) {
    throw ArgumentError.value(sha256Hex, 'sha256Hex', 'Esperado digest SHA-256 hex de 64 caracteres.');
  }
  final baseLimpa = baseUrl.trim().replaceAll(RegExp(r'/+$'), '');
  return '$baseLimpa/$chave?v=${sha256Hex.toLowerCase()}';
}

EnderecoMidiaPerfil? extrairEnderecoMidiaPerfilDeUrl(String url) {
  final texto = url.trim();
  if (texto.isEmpty) return null;
  final uri = Uri.tryParse(texto);
  if (uri == null) return null;
  final partes = uri.pathSegments.where((p) => p.isNotEmpty).toList();
  if (partes.length != 3 || partes[0] != prefixoPastaMidiaPerfil) return null;
  final autorId = partes[1];
  final arquivo = partes[2];
  if (!validarAutorIdPublico(autorId) || !validarNomeArquivoMidiaPerfil(arquivo)) {
    return null;
  }
  final versao = uri.queryParameters['v'];
  if (versao == null) {
    return EnderecoMidiaPerfil(autorIdPublico: autorId, arquivo: arquivo);
  }
  if (!validarSha256Hex(versao)) return null;
  return EnderecoMidiaPerfil(
    autorIdPublico: autorId,
    arquivo: arquivo,
    sha256: versao.toLowerCase(),
  );
}

String validarNomePublicoExibicao(String valor) {
  final limpo = valor.trim();
  if (limpo.isEmpty) {
    throw ArgumentError.value(valor, 'valor', 'O nome público de exibição não pode estar vazio.');
  }
  if (limpo.length > limiteCaracteresNomePublico) {
    throw ArgumentError.value(
      valor,
      'valor',
      'O nome público deve ter no máximo $limiteCaracteresNomePublico caracteres.',
    );
  }
  return limpo;
}

String? normalizarClubeAssociacao(String? valor) {
  if (valor == null) return null;
  final limpo = valor.trim();
  if (limpo.isEmpty || limpo == opcaoNaoAssociado) return null;
  if (limpo == opcaoOutroClube) {
    throw ArgumentError.value(valor, 'valor', "Informe o nome do clube ou associação ao selecionar 'Outro'.");
  }
  if (limpo.length > limiteCaracteresClubeAssociacao) {
    throw ArgumentError.value(
      valor,
      'valor',
      'O clube/associação deve ter no máximo $limiteCaracteresClubeAssociacao caracteres.',
    );
  }
  return limpo;
}

bool validarIdiomaPreferido(String valor) => _regexIdiomaPreferido.hasMatch(valor);

String? normalizarIdiomaPreferido(String? valor) {
  if (valor == null) return null;
  final limpo = valor.replaceAll(_regexEspacosAsciiBordas, '');
  final partes = limpo.split('-');
  late final String candidato;
  if (partes.length == 1) {
    candidato = partes[0].toLowerCase();
  } else if (partes.length == 2) {
    final lingua = partes[0].toLowerCase();
    final subtag = _regexRegiaoDuasLetras.hasMatch(partes[1])
        ? partes[1].toUpperCase()
        : partes[1];
    candidato = '$lingua-$subtag';
  } else {
    candidato = '';
  }
  if (!validarIdiomaPreferido(candidato)) {
    throw ArgumentError.value(
      valor,
      'valor',
      'idioma_preferido inválido (esperado BCP-47 curto ex. pt ou pt-BR).',
    );
  }
  return candidato;
}

String classificarOrigemEmailAuth(String? redirectTo) {
  final limpo = (redirectTo ?? '').trim();
  if (limpo.isEmpty) return origemEmailAuthGenerico;
  final analisada = Uri.tryParse(limpo);
  if (analisada == null) return origemEmailAuthGenerico;
  final esquema = analisada.scheme.toLowerCase();
  final host = analisada.host.toLowerCase();
  final caminho = analisada.path.replaceAll(RegExp(r'/+$'), '');
  if (esquema == 'aresta' &&
      host == 'app.arestaclimb.com' &&
      caminho == '/auth-callback') {
    return origemEmailAuthApp;
  }
  if (esquema == 'http' &&
      (host == '127.0.0.1' || host == 'localhost') &&
      caminho == '/callback') {
    return origemEmailAuthEditor;
  }
  return origemEmailAuthGenerico;
}
