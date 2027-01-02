# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Fonte única canônica dos 9 idiomas oficiais do ecossistema Aresta Climb
(PMA-0023 e PMA-0055), incluindo tags BCP 47, nomes autônimos, direção RTL,
códigos OpenGraph, locales oficiais das lojas (Google Play e App Store Connect)
e prefixos web, com emissão determinística para Python, Dart e TypeScript em
`openapi/generated/`.
"""

from __future__ import annotations

import json
from dataclasses import dataclass
from pathlib import Path


@dataclass(frozen=True)
class MetadadosIdiomaAresta:
    """Metadados canônicos de um idioma oficial suportado pelo ecossistema Aresta Climb."""

    codigo_base: str
    codigo_bcp47: str
    nome_autonimo: str
    eh_rtl: bool
    og_locale: str
    locale_google_play: str
    locale_app_store: str
    prefixo_web: str


# Catálogo canônico dos 9 idiomas oficiais (PMA-0023 e PMA-0055) sincronizado entre
# aplicativos móveis, base de croquis, portal web, e-mails transacionais e lojas.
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

# Tupla canônica dos 9 códigos base ISO 639-1 derivada diretamente do catálogo oficial.
IDIOMAS_OFICIAIS_ARESTA: tuple[str, ...] = tuple(
    item.codigo_base for item in CATALOGO_IDIOMAS_OFICIAIS_ARESTA
)


def _literal_json(valor: str) -> str:
    return json.dumps(valor, ensure_ascii=False)


def _gerar_python_idiomas_oficiais() -> str:
    itens_codigos = ", ".join(_literal_json(i) for i in IDIOMAS_OFICIAIS_ARESTA)
    blocos_catalogo = "\n".join(
        "    MetadadosIdiomaAresta(\n"
        f"        codigo_base={_literal_json(item.codigo_base)},\n"
        f"        codigo_bcp47={_literal_json(item.codigo_bcp47)},\n"
        f"        nome_autonimo={_literal_json(item.nome_autonimo)},\n"
        f"        eh_rtl={item.eh_rtl!r},\n"
        f"        og_locale={_literal_json(item.og_locale)},\n"
        f"        locale_google_play={_literal_json(item.locale_google_play)},\n"
        f"        locale_app_store={_literal_json(item.locale_app_store)},\n"
        f"        prefixo_web={_literal_json(item.prefixo_web)},\n"
        "    ),"
        for item in CATALOGO_IDIOMAS_OFICIAIS_ARESTA
    )
    return f"""# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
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


IDIOMAS_OFICIAIS_ARESTA: tuple[str, ...] = ({itens_codigos})

CATALOGO_IDIOMAS_OFICIAIS_ARESTA: tuple[MetadadosIdiomaAresta, ...] = (
{blocos_catalogo}
)
"""


def _gerar_dart_idiomas_oficiais() -> str:
    itens_codigos = ", ".join(f"'{i}'" for i in IDIOMAS_OFICIAIS_ARESTA)
    blocos_catalogo = "\n".join(
        "  MetadadosIdiomaAresta(\n"
        f"    codigoBase: '{item.codigo_base}',\n"
        f"    codigoBcp47: '{item.codigo_bcp47}',\n"
        f"    nomeAutonimo: '{item.nome_autonimo}',\n"
        f"    ehRtl: {'true' if item.eh_rtl else 'false'},\n"
        f"    ogLocale: '{item.og_locale}',\n"
        f"    localeGooglePlay: '{item.locale_google_play}',\n"
        f"    localeAppStore: '{item.locale_app_store}',\n"
        f"    prefixoWeb: '{item.prefixo_web}',\n"
        "  ),"
        for item in CATALOGO_IDIOMAS_OFICIAIS_ARESTA
    )
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/idiomas_oficiais.py — NÃO EDITE MANUALMENTE.

class MetadadosIdiomaAresta {{
  final String codigoBase;
  final String codigoBcp47;
  final String nomeAutonimo;
  final bool ehRtl;
  final String ogLocale;
  final String localeGooglePlay;
  final String localeAppStore;
  final String prefixoWeb;

  const MetadadosIdiomaAresta({{
    required this.codigoBase,
    required this.codigoBcp47,
    required this.nomeAutonimo,
    required this.ehRtl,
    required this.ogLocale,
    required this.localeGooglePlay,
    required this.localeAppStore,
    required this.prefixoWeb,
  }});
}}

const List<String> idiomasOficiaisAresta = <String>[{itens_codigos}];

const List<MetadadosIdiomaAresta> catalogoIdiomasOficiaisAresta = <MetadadosIdiomaAresta>[
{blocos_catalogo}
];
"""


def _gerar_ts_idiomas_oficiais() -> str:
    itens_codigos = ", ".join(_literal_json(i) for i in IDIOMAS_OFICIAIS_ARESTA)
    blocos_catalogo = "\n".join(
        "  {\n"
        f"    codigo_base: {_literal_json(item.codigo_base)},\n"
        f"    codigo_bcp47: {_literal_json(item.codigo_bcp47)},\n"
        f"    nome_autonimo: {_literal_json(item.nome_autonimo)},\n"
        f"    eh_rtl: {'true' if item.eh_rtl else 'false'},\n"
        f"    og_locale: {_literal_json(item.og_locale)},\n"
        f"    locale_google_play: {_literal_json(item.locale_google_play)},\n"
        f"    locale_app_store: {_literal_json(item.locale_app_store)},\n"
        f"    prefixo_web: {_literal_json(item.prefixo_web)},\n"
        "  },"
        for item in CATALOGO_IDIOMAS_OFICIAIS_ARESTA
    )
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/idiomas_oficiais.py — NÃO EDITE MANUALMENTE.

export const IDIOMAS_OFICIAIS_ARESTA = [{itens_codigos}] as const;
export type IdiomaOficialAresta = (typeof IDIOMAS_OFICIAIS_ARESTA)[number];

export interface MetadadosIdiomaAresta {{
  readonly codigo_base: IdiomaOficialAresta;
  readonly codigo_bcp47: string;
  readonly nome_autonimo: string;
  readonly eh_rtl: boolean;
  readonly og_locale: string;
  readonly locale_google_play: string;
  readonly locale_app_store: string;
  readonly prefixo_web: string;
}}

export const CATALOGO_IDIOMAS_OFICIAIS_ARESTA: readonly MetadadosIdiomaAresta[] = [
{blocos_catalogo}
] as const;
"""


def emitir_modulos_idiomas_oficiais(diretorio_saida: Path) -> list[Path]:
    """Emite `idiomas_oficiais.{py,dart,ts}` dentro de `diretorio_saida/{python,dart,ts}/`."""
    dir_py = diretorio_saida / "python"
    dir_dart = diretorio_saida / "dart"
    dir_ts = diretorio_saida / "ts"
    dir_py.mkdir(parents=True, exist_ok=True)
    dir_dart.mkdir(parents=True, exist_ok=True)
    dir_ts.mkdir(parents=True, exist_ok=True)

    arq_py = dir_py / "idiomas_oficiais.py"
    arq_dart = dir_dart / "idiomas_oficiais.dart"
    arq_ts = dir_ts / "idiomas_oficiais.ts"

    arq_py.write_text(_gerar_python_idiomas_oficiais(), encoding="utf-8")
    arq_dart.write_text(_gerar_dart_idiomas_oficiais(), encoding="utf-8")
    arq_ts.write_text(_gerar_ts_idiomas_oficiais(), encoding="utf-8")
    return [arq_py, arq_dart, arq_ts]
