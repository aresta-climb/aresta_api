// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/idiomas_oficiais.py — NÃO EDITE MANUALMENTE.

export const IDIOMAS_OFICIAIS_ARESTA = ["pt", "en", "es", "fr", "de", "it", "nl", "ja", "ar"] as const;
export type IdiomaOficialAresta = (typeof IDIOMAS_OFICIAIS_ARESTA)[number];

export interface MetadadosIdiomaAresta {
  readonly codigo_base: IdiomaOficialAresta;
  readonly codigo_bcp47: string;
  readonly nome_autonimo: string;
  readonly eh_rtl: boolean;
  readonly og_locale: string;
  readonly locale_google_play: string;
  readonly locale_app_store: string;
  readonly prefixo_web: string;
}

export const CATALOGO_IDIOMAS_OFICIAIS_ARESTA: readonly MetadadosIdiomaAresta[] = [
  {
    codigo_base: "pt",
    codigo_bcp47: "pt-BR",
    nome_autonimo: "Português",
    eh_rtl: false,
    og_locale: "pt_BR",
    locale_google_play: "pt-BR",
    locale_app_store: "pt-BR",
    prefixo_web: "",
  },
  {
    codigo_base: "en",
    codigo_bcp47: "en",
    nome_autonimo: "English",
    eh_rtl: false,
    og_locale: "en_US",
    locale_google_play: "en-US",
    locale_app_store: "en-US",
    prefixo_web: "/en",
  },
  {
    codigo_base: "es",
    codigo_bcp47: "es",
    nome_autonimo: "Español",
    eh_rtl: false,
    og_locale: "es_ES",
    locale_google_play: "es-ES",
    locale_app_store: "es-ES",
    prefixo_web: "/es",
  },
  {
    codigo_base: "fr",
    codigo_bcp47: "fr",
    nome_autonimo: "Français",
    eh_rtl: false,
    og_locale: "fr_FR",
    locale_google_play: "fr-FR",
    locale_app_store: "fr-FR",
    prefixo_web: "/fr",
  },
  {
    codigo_base: "de",
    codigo_bcp47: "de",
    nome_autonimo: "Deutsch",
    eh_rtl: false,
    og_locale: "de_DE",
    locale_google_play: "de-DE",
    locale_app_store: "de-DE",
    prefixo_web: "/de",
  },
  {
    codigo_base: "it",
    codigo_bcp47: "it",
    nome_autonimo: "Italiano",
    eh_rtl: false,
    og_locale: "it_IT",
    locale_google_play: "it-IT",
    locale_app_store: "it",
    prefixo_web: "/it",
  },
  {
    codigo_base: "nl",
    codigo_bcp47: "nl",
    nome_autonimo: "Nederlands",
    eh_rtl: false,
    og_locale: "nl_NL",
    locale_google_play: "nl-NL",
    locale_app_store: "nl-NL",
    prefixo_web: "/nl",
  },
  {
    codigo_base: "ja",
    codigo_bcp47: "ja",
    nome_autonimo: "日本語",
    eh_rtl: false,
    og_locale: "ja_JP",
    locale_google_play: "ja-JP",
    locale_app_store: "ja",
    prefixo_web: "/ja",
  },
  {
    codigo_base: "ar",
    codigo_bcp47: "ar",
    nome_autonimo: "العربية",
    eh_rtl: true,
    og_locale: "ar_AR",
    locale_google_play: "ar",
    locale_app_store: "ar-SA",
    prefixo_web: "/ar",
  },
] as const;
