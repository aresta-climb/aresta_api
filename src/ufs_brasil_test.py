# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Testes orientados a comportamento para `aresta_api/src/ufs_brasil.py` e
seus artefatos multi-linguagem gerados (`ufs_brasil.{py,dart,ts}`).
"""

from __future__ import annotations

import shutil
import subprocess
from pathlib import Path

from .ufs_brasil import (
    UFS_BRASIL,
    emitir_modulos_ufs_brasil,
)

UFS_ESPERADAS: tuple[str, ...] = (
    "AC",
    "AL",
    "AM",
    "AP",
    "BA",
    "CE",
    "DF",
    "ES",
    "GO",
    "MA",
    "MG",
    "MS",
    "MT",
    "PA",
    "PB",
    "PE",
    "PI",
    "PR",
    "RJ",
    "RN",
    "RO",
    "RR",
    "RS",
    "SC",
    "SE",
    "SP",
    "TO",
)


def test_lista_ufs_brasil_contem_exatamente_as_27_ufs_ordenadas_sem_duplicatas() -> None:
    assert UFS_BRASIL == UFS_ESPERADAS
    assert len(UFS_BRASIL) == 27
    assert len(set(UFS_BRASIL)) == 27
    assert list(UFS_BRASIL) == sorted(UFS_BRASIL)
    assert all(len(uf) == 2 and uf.isascii() and uf.isupper() for uf in UFS_BRASIL)


def test_emissao_e_execucao_real_python_dart_e_typescript_ufs_brasil(
    tmp_path: Path,
) -> None:
    arquivos = emitir_modulos_ufs_brasil(tmp_path)
    assert len(arquivos) == 3

    arq_py = tmp_path / "python" / "ufs_brasil.py"
    arq_dart = tmp_path / "dart" / "ufs_brasil.dart"
    arq_ts = tmp_path / "ts" / "ufs_brasil.ts"
    assert arq_py.exists()
    assert arq_dart.exists()
    assert arq_ts.exists()

    # 1. Python
    ns_py: dict[str, object] = {}
    exec(compile(arq_py.read_text(encoding="utf-8"), str(arq_py), "exec"), ns_py)
    assert ns_py["UFS_BRASIL"] == UFS_BRASIL

    # 2. Dart
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Binário 'dart' obrigatório no PATH para validar stubs Dart."
    arq_main_dart = tmp_path / "dart" / "verificar_ufs.dart"
    arq_main_dart.write_text(
        """
import 'ufs_brasil.dart';

void main() {
  const esperado = <String>[
    'AC', 'AL', 'AM', 'AP', 'BA', 'CE', 'DF', 'ES', 'GO',
    'MA', 'MG', 'MS', 'MT', 'PA', 'PB', 'PE', 'PI', 'PR',
    'RJ', 'RN', 'RO', 'RR', 'RS', 'SC', 'SE', 'SP', 'TO',
  ];
  if (ufsBrasil.length != esperado.length) {
    throw StateError('Quantidade divergente de UFs');
  }
  for (var i = 0; i < esperado.length; i++) {
    if (ufsBrasil[i] != esperado[i]) {
      throw StateError('UF divergente na posição $i');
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
    arq_main_ts = tmp_path / "ts" / "verificar_ufs.ts"
    arq_main_ts.write_text(
        """
import { UFS_BRASIL, type UfBrasil } from "./ufs_brasil.ts";

const esperado = [
  "AC", "AL", "AM", "AP", "BA", "CE", "DF", "ES", "GO",
  "MA", "MG", "MS", "MT", "PA", "PB", "PE", "PI", "PR",
  "RJ", "RN", "RO", "RR", "RS", "SC", "SE", "SP", "TO",
] as const;
if (UFS_BRASIL.length !== esperado.length) {
  throw new Error("Quantidade divergente de UFs");
}
const amostra: UfBrasil = UFS_BRASIL[0];
if (amostra !== "AC") {
  throw new Error("UF inicial inesperada");
}
for (let i = 0; i < esperado.length; i++) {
  if (UFS_BRASIL[i] !== esperado[i]) {
    throw new Error(`UF divergente na posição ${i}`);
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


def test_artefatos_versionados_ufs_brasil_sincronizados_com_gerador(tmp_path: Path) -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    dir_versionado = raiz_api / "openapi" / "generated"
    emitir_modulos_ufs_brasil(tmp_path)

    for caminho_rel in (
        Path("python") / "ufs_brasil.py",
        Path("dart") / "ufs_brasil.dart",
        Path("ts") / "ufs_brasil.ts",
    ):
        esperado = (tmp_path / caminho_rel).read_text(encoding="utf-8")
        atual = (dir_versionado / caminho_rel).read_text(encoding="utf-8")
        assert atual == esperado, f"Artefato desatualizado em openapi/generated/{caminho_rel}"
