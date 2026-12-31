# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Testes orientados a comportamento para `aresta_api/src/idiomas_oficiais.py` e
seus artefatos multi-linguagem gerados (`idiomas_oficiais.{py,dart,ts}`).
"""

from __future__ import annotations

import shutil
import subprocess
from pathlib import Path

from .idiomas_oficiais import (
    CATALOGO_IDIOMAS_OFICIAIS_ARESTA,
    IDIOMAS_OFICIAIS_ARESTA,
    MetadadosIdiomaAresta,
    emitir_modulos_idiomas_oficiais,
)


def test_lista_e_catalogo_idiomas_oficiais_cobrem_9_idiomas_e_metadados_pma_0055() -> None:
    assert IDIOMAS_OFICIAIS_ARESTA == ("pt", "en", "es", "fr", "de", "it", "nl", "ja", "ar")
    assert len(CATALOGO_IDIOMAS_OFICIAIS_ARESTA) == 9
    assert tuple(i.codigo_base for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA) == IDIOMAS_OFICIAIS_ARESTA

    # Unicidade de todos os identificadores canônicos
    assert len({i.codigo_base for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA}) == 9
    assert len({i.codigo_bcp47 for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA}) == 9
    assert len({i.nome_autonimo for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA}) == 9
    assert len({i.og_locale for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA}) == 9
    assert len({i.locale_google_play for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA}) == 9
    assert len({i.locale_app_store for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA}) == 9
    assert len({i.prefixo_web for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA}) == 9

    # Exatamente 1 idioma RTL (ar) e exatamente 1 raiz web vazia (pt)
    assert [i.codigo_base for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA if i.eh_rtl] == ["ar"]
    assert [i.codigo_base for i in CATALOGO_IDIOMAS_OFICIAIS_ARESTA if i.prefixo_web == ""] == [
        "pt"
    ]

    esperado = (
        MetadadosIdiomaAresta("pt", "pt-BR", "Português", False, "pt_BR", "pt-BR", "pt-BR", ""),
        MetadadosIdiomaAresta("en", "en", "English", False, "en_US", "en-US", "en-US", "/en"),
        MetadadosIdiomaAresta("es", "es", "Español", False, "es_ES", "es-ES", "es-ES", "/es"),
        MetadadosIdiomaAresta("fr", "fr", "Français", False, "fr_FR", "fr-FR", "fr-FR", "/fr"),
        MetadadosIdiomaAresta("de", "de", "Deutsch", False, "de_DE", "de-DE", "de-DE", "/de"),
        MetadadosIdiomaAresta("it", "it", "Italiano", False, "it_IT", "it-IT", "it", "/it"),
        MetadadosIdiomaAresta("nl", "nl", "Nederlands", False, "nl_NL", "nl-NL", "nl-NL", "/nl"),
        MetadadosIdiomaAresta("ja", "ja", "日本語", False, "ja_JP", "ja-JP", "ja", "/ja"),
        MetadadosIdiomaAresta("ar", "ar", "العربية", True, "ar_AR", "ar", "ar-SA", "/ar"),
    )
    assert CATALOGO_IDIOMAS_OFICIAIS_ARESTA == esperado


def test_emissao_e_execucao_real_python_dart_e_typescript_idiomas_oficiais(
    tmp_path: Path,
) -> None:
    arquivos = emitir_modulos_idiomas_oficiais(tmp_path)
    assert len(arquivos) == 3

    arq_py = tmp_path / "python" / "idiomas_oficiais.py"
    arq_dart = tmp_path / "dart" / "idiomas_oficiais.dart"
    arq_ts = tmp_path / "ts" / "idiomas_oficiais.ts"
    assert arq_py.exists()
    assert arq_dart.exists()
    assert arq_ts.exists()

    # UTF-8 legível nos artefatos gerados (sem escapes \uXXXX para CJK/Árabe)
    for arq in (arq_py, arq_dart, arq_ts):
        conteudo = arq.read_text(encoding="utf-8")
        assert "日本語" in conteudo, f"UTF-8 legível ausente para ja em {arq.name}"
        assert "العربية" in conteudo, f"UTF-8 legível ausente para ar em {arq.name}"

    # 1. Python
    ns_py: dict[str, object] = {}
    exec(compile(arq_py.read_text(encoding="utf-8"), str(arq_py), "exec"), ns_py)
    assert ns_py["IDIOMAS_OFICIAIS_ARESTA"] == IDIOMAS_OFICIAIS_ARESTA
    catalogo_py = ns_py["CATALOGO_IDIOMAS_OFICIAIS_ARESTA"]
    assert isinstance(catalogo_py, tuple)
    assert len(catalogo_py) == 9
    assert catalogo_py[0].codigo_bcp47 == "pt-BR"
    assert catalogo_py[0].prefixo_web == ""
    assert catalogo_py[5].locale_google_play == "it-IT"
    assert catalogo_py[5].locale_app_store == "it"
    assert catalogo_py[7].locale_google_play == "ja-JP"
    assert catalogo_py[7].locale_app_store == "ja"
    assert catalogo_py[8].eh_rtl is True
    assert catalogo_py[8].locale_google_play == "ar"
    assert catalogo_py[8].locale_app_store == "ar-SA"
    assert catalogo_py[8].og_locale == "ar_AR"

    # 2. Dart
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Binário 'dart' obrigatório no PATH para validar stubs Dart."
    arq_main_dart = tmp_path / "dart" / "verificar_idiomas.dart"
    arq_main_dart.write_text(
        """
import 'idiomas_oficiais.dart';

void main() {
  const esperado = <String>['pt', 'en', 'es', 'fr', 'de', 'it', 'nl', 'ja', 'ar'];
  const listaConst = idiomasOficiaisAresta;
  const catalogoConst = catalogoIdiomasOficiaisAresta;

  if (listaConst.length != esperado.length || catalogoConst.length != esperado.length) {
    throw StateError('Quantidade divergente de idiomas');
  }
  for (var i = 0; i < esperado.length; i++) {
    if (listaConst[i] != esperado[i] || catalogoConst[i].codigoBase != esperado[i]) {
      throw StateError('Idioma divergente na posição $i');
    }
  }
  final pt = catalogoConst.first;
  if (pt.codigoBcp47 != 'pt-BR' || pt.prefixoWeb != '' || pt.ogLocale != 'pt_BR') {
    throw StateError('Metadados de pt-BR inválidos');
  }
  final it = catalogoConst[5];
  if (it.localeGooglePlay != 'it-IT' || it.localeAppStore != 'it') {
    throw StateError('Locales de loja de it inválidos');
  }
  final ar = catalogoConst.last;
  if (!ar.ehRtl || ar.nomeAutonimo != 'العربية' || ar.localeGooglePlay != 'ar' || ar.localeAppStore != 'ar-SA' || ar.prefixoWeb != '/ar') {
    throw StateError('Metadados de ar inválidos');
  }
}
""",
        encoding="utf-8",
    )
    res_dart = subprocess.run(
        [binario_dart, "run", str(arq_main_dart)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_dart.returncode == 0, f"Erro no Dart: {res_dart.stderr}\n{res_dart.stdout}"

    # 3. TypeScript / Deno
    binario_deno = shutil.which("deno")
    assert binario_deno is not None, "Binário 'deno' obrigatório no PATH para validar stubs TS."
    arq_main_ts = tmp_path / "ts" / "verificar_idiomas.ts"
    arq_main_ts.write_text(
        """
import {
  CATALOGO_IDIOMAS_OFICIAIS_ARESTA,
  IDIOMAS_OFICIAIS_ARESTA,
  type IdiomaOficialAresta,
  type MetadadosIdiomaAresta,
} from "./idiomas_oficiais.ts";

const esperado = ["pt", "en", "es", "fr", "de", "it", "nl", "ja", "ar"] as const;
if (
  IDIOMAS_OFICIAIS_ARESTA.length !== esperado.length ||
  CATALOGO_IDIOMAS_OFICIAIS_ARESTA.length !== esperado.length
) {
  throw new Error("Quantidade divergente de idiomas");
}

const mapaPorCodigo = {} as Record<IdiomaOficialAresta, MetadadosIdiomaAresta>;
for (let i = 0; i < esperado.length; i++) {
  const item = CATALOGO_IDIOMAS_OFICIAIS_ARESTA[i];
  if (IDIOMAS_OFICIAIS_ARESTA[i] !== esperado[i] || item.codigo_base !== esperado[i]) {
    throw new Error(`Idioma divergente na posição ${i}`);
  }
  mapaPorCodigo[item.codigo_base] = item;
}

if (mapaPorCodigo.pt.prefixo_web !== "" || mapaPorCodigo.pt.codigo_bcp47 !== "pt-BR") {
  throw new Error("Metadados pt inválidos");
}
if (mapaPorCodigo.ja.locale_google_play !== "ja-JP" || mapaPorCodigo.ja.locale_app_store !== "ja" || mapaPorCodigo.ja.nome_autonimo !== "日本語") {
  throw new Error("Metadados ja inválidos");
}
if (!mapaPorCodigo.ar.eh_rtl || mapaPorCodigo.ar.locale_app_store !== "ar-SA" || mapaPorCodigo.ar.og_locale !== "ar_AR") {
  throw new Error("Metadados ar inválidos");
}
""",
        encoding="utf-8",
    )
    res_deno = subprocess.run(
        [binario_deno, "run", "--check", str(arq_main_ts)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_deno.returncode == 0, f"Erro no Deno: {res_deno.stderr}\n{res_deno.stdout}"


def test_artefatos_versionados_idiomas_oficiais_sincronizados_com_gerador(tmp_path: Path) -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    dir_versionado = raiz_api / "openapi" / "generated"
    emitir_modulos_idiomas_oficiais(tmp_path)

    for caminho_rel in (
        Path("python") / "idiomas_oficiais.py",
        Path("dart") / "idiomas_oficiais.dart",
        Path("ts") / "idiomas_oficiais.ts",
    ):
        esperado = (tmp_path / caminho_rel).read_text(encoding="utf-8")
        atual = (dir_versionado / caminho_rel).read_text(encoding="utf-8")
        assert atual == esperado, f"Artefato desatualizado em openapi/generated/{caminho_rel}"
