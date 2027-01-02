# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""Testes comportamentais da fonte única canônica `versao_serving` (Python, Dart e TS)."""

from __future__ import annotations

import importlib.util
import shutil
import subprocess
from pathlib import Path

from aresta_api.src.versao_serving import (
    NUMERO_VERSAO_SERVING_ATUAL,
    VERSAO_SERVING_ATUAL,
    emitir_modulos_versao_serving,
)


def test_versao_serving_emite_constantes_canonicas_em_python_dart_e_ts(tmp_path: Path) -> None:
    assert NUMERO_VERSAO_SERVING_ATUAL >= 1
    assert VERSAO_SERVING_ATUAL == f"v{NUMERO_VERSAO_SERVING_ATUAL}"

    gerados = emitir_modulos_versao_serving(tmp_path)
    assert len(gerados) == 3

    arq_py = tmp_path / "python" / "versao_serving.py"
    arq_dart = tmp_path / "dart" / "versao_serving.dart"
    arq_ts = tmp_path / "ts" / "versao_serving.ts"
    assert arq_py.is_file()
    assert arq_dart.is_file()
    assert arq_ts.is_file()

    # Execução real do módulo Python gerado
    spec = importlib.util.spec_from_file_location("versao_serving_gerado", arq_py)
    assert spec is not None
    assert spec.loader is not None
    modulo_py = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(modulo_py)
    assert modulo_py.VERSAO_SERVING_ATUAL == VERSAO_SERVING_ATUAL
    assert modulo_py.NUMERO_VERSAO_SERVING_ATUAL == NUMERO_VERSAO_SERVING_ATUAL

    # Execução real do módulo TypeScript gerado via Deno
    binario_deno = shutil.which("deno")
    assert binario_deno is not None, "Executável 'deno' não encontrado no PATH"
    script_ts = tmp_path / "validar_versao_serving.ts"
    script_ts.write_text(
        f"""
import {{
  NUMERO_VERSAO_SERVING_ATUAL,
  VERSAO_SERVING_ATUAL,
}} from "./ts/versao_serving.ts";

if (
  VERSAO_SERVING_ATUAL !== "{VERSAO_SERVING_ATUAL}" ||
  NUMERO_VERSAO_SERVING_ATUAL !== {NUMERO_VERSAO_SERVING_ATUAL}
) {{
  throw new Error("Constantes TS versao_serving divergentes");
}}
""",
        encoding="utf-8",
    )
    res_ts = subprocess.run(
        [binario_deno, "run", "--check", str(script_ts)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_ts.returncode == 0, f"Erro Deno: {res_ts.stderr}\n{res_ts.stdout}"

    # Execução real do módulo Dart gerado
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Executável 'dart' não encontrado no PATH"
    script_dart = tmp_path / "validar_versao_serving.dart"
    script_dart.write_text(
        f"""
import 'dart/versao_serving.dart';

void main() {{
  if (versaoServingAtual != '{VERSAO_SERVING_ATUAL}' ||
      numeroVersaoServingAtual != {NUMERO_VERSAO_SERVING_ATUAL}) {{
    throw StateError('Constantes Dart versao_serving divergentes');
  }}
}}
""",
        encoding="utf-8",
    )
    res_dart = subprocess.run(
        [binario_dart, "run", str(script_dart)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_dart.returncode == 0, f"Erro Dart: {res_dart.stderr}\n{res_dart.stdout}"
