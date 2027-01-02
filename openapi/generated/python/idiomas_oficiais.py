# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/idiomas_oficiais.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True)
class MetadadosIdiomaAresta:
    codigo_base: str
    codigo_bcp47: str
    nome_autonimo: str
    eh_rtl: bool
    og_locale: str
    locale_google_play: str
    locale_app_store: str
    prefixo_web: str


IDIOMAS_OFICIAIS_ARESTA: tuple[str, ...] = ("pt", "en", "es", "fr", "de", "it", "nl", "ja", "ar")

CATALOGO_IDIOMAS_OFICIAIS_ARESTA: tuple[MetadadosIdiomaAresta, ...] = (
    MetadadosIdiomaAresta(
        codigo_base="pt",
        codigo_bcp47="pt-BR",
        nome_autonimo="Português",
        eh_rtl=False,
        og_locale="pt_BR",
        locale_google_play="pt-BR",
        locale_app_store="pt-BR",
        prefixo_web="",
    ),
    MetadadosIdiomaAresta(
        codigo_base="en",
        codigo_bcp47="en",
        nome_autonimo="English",
        eh_rtl=False,
        og_locale="en_US",
        locale_google_play="en-US",
        locale_app_store="en-US",
        prefixo_web="/en",
    ),
    MetadadosIdiomaAresta(
        codigo_base="es",
        codigo_bcp47="es",
        nome_autonimo="Español",
        eh_rtl=False,
        og_locale="es_ES",
        locale_google_play="es-ES",
        locale_app_store="es-ES",
        prefixo_web="/es",
    ),
    MetadadosIdiomaAresta(
        codigo_base="fr",
        codigo_bcp47="fr",
        nome_autonimo="Français",
        eh_rtl=False,
        og_locale="fr_FR",
        locale_google_play="fr-FR",
        locale_app_store="fr-FR",
        prefixo_web="/fr",
    ),
    MetadadosIdiomaAresta(
        codigo_base="de",
        codigo_bcp47="de",
        nome_autonimo="Deutsch",
        eh_rtl=False,
        og_locale="de_DE",
        locale_google_play="de-DE",
        locale_app_store="de-DE",
        prefixo_web="/de",
    ),
    MetadadosIdiomaAresta(
        codigo_base="it",
        codigo_bcp47="it",
        nome_autonimo="Italiano",
        eh_rtl=False,
        og_locale="it_IT",
        locale_google_play="it-IT",
        locale_app_store="it",
        prefixo_web="/it",
    ),
    MetadadosIdiomaAresta(
        codigo_base="nl",
        codigo_bcp47="nl",
        nome_autonimo="Nederlands",
        eh_rtl=False,
        og_locale="nl_NL",
        locale_google_play="nl-NL",
        locale_app_store="nl-NL",
        prefixo_web="/nl",
    ),
    MetadadosIdiomaAresta(
        codigo_base="ja",
        codigo_bcp47="ja",
        nome_autonimo="日本語",
        eh_rtl=False,
        og_locale="ja_JP",
        locale_google_play="ja-JP",
        locale_app_store="ja",
        prefixo_web="/ja",
    ),
    MetadadosIdiomaAresta(
        codigo_base="ar",
        codigo_bcp47="ar",
        nome_autonimo="العربية",
        eh_rtl=True,
        og_locale="ar_AR",
        locale_google_play="ar",
        locale_app_store="ar-SA",
        prefixo_web="/ar",
    ),
)
