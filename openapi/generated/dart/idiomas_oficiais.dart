// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/idiomas_oficiais.py — NÃO EDITE MANUALMENTE.

class MetadadosIdiomaAresta {
  final String codigoBase;
  final String codigoBcp47;
  final String nomeAutonimo;
  final bool ehRtl;
  final String ogLocale;
  final String localeGooglePlay;
  final String localeAppStore;
  final String prefixoWeb;

  const MetadadosIdiomaAresta({
    required this.codigoBase,
    required this.codigoBcp47,
    required this.nomeAutonimo,
    required this.ehRtl,
    required this.ogLocale,
    required this.localeGooglePlay,
    required this.localeAppStore,
    required this.prefixoWeb,
  });
}

const List<String> idiomasOficiaisAresta = <String>['pt', 'en', 'es', 'fr', 'de', 'it', 'nl', 'ja', 'ar'];

const List<MetadadosIdiomaAresta> catalogoIdiomasOficiaisAresta = <MetadadosIdiomaAresta>[
  MetadadosIdiomaAresta(
    codigoBase: 'pt',
    codigoBcp47: 'pt-BR',
    nomeAutonimo: 'Português',
    ehRtl: false,
    ogLocale: 'pt_BR',
    localeGooglePlay: 'pt-BR',
    localeAppStore: 'pt-BR',
    prefixoWeb: '',
  ),
  MetadadosIdiomaAresta(
    codigoBase: 'en',
    codigoBcp47: 'en',
    nomeAutonimo: 'English',
    ehRtl: false,
    ogLocale: 'en_US',
    localeGooglePlay: 'en-US',
    localeAppStore: 'en-US',
    prefixoWeb: '/en',
  ),
  MetadadosIdiomaAresta(
    codigoBase: 'es',
    codigoBcp47: 'es',
    nomeAutonimo: 'Español',
    ehRtl: false,
    ogLocale: 'es_ES',
    localeGooglePlay: 'es-ES',
    localeAppStore: 'es-ES',
    prefixoWeb: '/es',
  ),
  MetadadosIdiomaAresta(
    codigoBase: 'fr',
    codigoBcp47: 'fr',
    nomeAutonimo: 'Français',
    ehRtl: false,
    ogLocale: 'fr_FR',
    localeGooglePlay: 'fr-FR',
    localeAppStore: 'fr-FR',
    prefixoWeb: '/fr',
  ),
  MetadadosIdiomaAresta(
    codigoBase: 'de',
    codigoBcp47: 'de',
    nomeAutonimo: 'Deutsch',
    ehRtl: false,
    ogLocale: 'de_DE',
    localeGooglePlay: 'de-DE',
    localeAppStore: 'de-DE',
    prefixoWeb: '/de',
  ),
  MetadadosIdiomaAresta(
    codigoBase: 'it',
    codigoBcp47: 'it',
    nomeAutonimo: 'Italiano',
    ehRtl: false,
    ogLocale: 'it_IT',
    localeGooglePlay: 'it-IT',
    localeAppStore: 'it',
    prefixoWeb: '/it',
  ),
  MetadadosIdiomaAresta(
    codigoBase: 'nl',
    codigoBcp47: 'nl',
    nomeAutonimo: 'Nederlands',
    ehRtl: false,
    ogLocale: 'nl_NL',
    localeGooglePlay: 'nl-NL',
    localeAppStore: 'nl-NL',
    prefixoWeb: '/nl',
  ),
  MetadadosIdiomaAresta(
    codigoBase: 'ja',
    codigoBcp47: 'ja',
    nomeAutonimo: '日本語',
    ehRtl: false,
    ogLocale: 'ja_JP',
    localeGooglePlay: 'ja-JP',
    localeAppStore: 'ja',
    prefixoWeb: '/ja',
  ),
  MetadadosIdiomaAresta(
    codigoBase: 'ar',
    codigoBcp47: 'ar',
    nomeAutonimo: 'العربية',
    ehRtl: true,
    ogLocale: 'ar_AR',
    localeGooglePlay: 'ar',
    localeAppStore: 'ar-SA',
    prefixoWeb: '/ar',
  ),
];
