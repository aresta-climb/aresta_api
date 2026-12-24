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
    IDIOMAS_OFICIAIS_ARESTA,
    emitir_modulos_idiomas_oficiais,
)


def test_lista_idiomas_oficiais_contem_exatamente_os_9_idiomas_da_pea_0023() -> None:
    assert IDIOMAS_OFICIAIS_ARESTA == ("pt", "en", "es", "fr", "de", "it", "nl", "ja", "ar")
    assert len(set(IDIOMAS_OFICIAIS_ARESTA)) == 9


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

    # 1. Python
    ns_py: dict[str, object] = {}
    exec(compile(arq_py.read_text(encoding="utf-8"), str(arq_py), "exec"), ns_py)
    assert ns_py["IDIOMAS_OFICIAIS_ARESTA"] == IDIOMAS_OFICIAIS_ARESTA

    # 2. Dart
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Binário 'dart' obrigatório no PATH para validar stubs Dart."
    arq_main_dart = tmp_path / "dart" / "verificar_idiomas.dart"
    arq_main_dart.write_text(
        """
import 'idiomas_oficiais.dart';

void main() {
  const esperado = <String>['pt', 'en', 'es', 'fr', 'de', 'it', 'nl', 'ja', 'ar'];
  if (idiomasOficiaisAresta.length != esperado.length) {
    throw StateError('Quantidade divergente de idiomas');
  }
  for (var i = 0; i < esperado.length; i++) {
    if (idiomasOficiaisAresta[i] != esperado[i]) {
      throw StateError('Idioma divergente na posição $i');
    }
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
import { IDIOMAS_OFICIAIS_ARESTA, type IdiomaOficialAresta } from "./idiomas_oficiais.ts";

const esperado = ["pt", "en", "es", "fr", "de", "it", "nl", "ja", "ar"] as const;
if (IDIOMAS_OFICIAIS_ARESTA.length !== esperado.length) {
  throw new Error("Quantidade divergente de idiomas");
}
const amostra: IdiomaOficialAresta = IDIOMAS_OFICIAIS_ARESTA[0];
if (amostra !== "pt") {
  throw new Error("Idioma inicial inesperado");
}
for (let i = 0; i < esperado.length; i++) {
  if (IDIOMAS_OFICIAIS_ARESTA[i] !== esperado[i]) {
    throw new Error(`Idioma divergente na posição ${i}`);
  }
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
