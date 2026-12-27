# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Fonte única canônica das 27 Unidades Federativas do Brasil (`UFS_BRASIL`),
com emissão determinística para Python, Dart e TypeScript em `openapi/generated/`.
"""

from __future__ import annotations

import json
from pathlib import Path

# 27 Unidades Federativas oficiais do Brasil (IBGE) em ordem alfabética canônica.
UFS_BRASIL: tuple[str, ...] = (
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


def _gerar_python_ufs_brasil() -> str:
    itens = ", ".join(json.dumps(uf) for uf in UFS_BRASIL)
    return f"""# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/ufs_brasil.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

UFS_BRASIL: tuple[str, ...] = ({itens})
"""


def _gerar_dart_ufs_brasil() -> str:
    itens = ", ".join(f"'{uf}'" for uf in UFS_BRASIL)
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/ufs_brasil.py — NÃO EDITE MANUALMENTE.

const List<String> ufsBrasil = <String>[{itens}];
"""


def _gerar_ts_ufs_brasil() -> str:
    itens = ", ".join(json.dumps(uf) for uf in UFS_BRASIL)
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/ufs_brasil.py — NÃO EDITE MANUALMENTE.

export const UFS_BRASIL = [{itens}] as const;
export type UfBrasil = (typeof UFS_BRASIL)[number];
"""


def emitir_modulos_ufs_brasil(diretorio_saida: Path) -> list[Path]:
    """Emite `ufs_brasil.{py,dart,ts}` dentro de `diretorio_saida/{python,dart,ts}/`."""
    dir_py = diretorio_saida / "python"
    dir_dart = diretorio_saida / "dart"
    dir_ts = diretorio_saida / "ts"
    dir_py.mkdir(parents=True, exist_ok=True)
    dir_dart.mkdir(parents=True, exist_ok=True)
    dir_ts.mkdir(parents=True, exist_ok=True)

    arq_py = dir_py / "ufs_brasil.py"
    arq_dart = dir_dart / "ufs_brasil.dart"
    arq_ts = dir_ts / "ufs_brasil.ts"

    arq_py.write_text(_gerar_python_ufs_brasil(), encoding="utf-8")
    arq_dart.write_text(_gerar_dart_ufs_brasil(), encoding="utf-8")
    arq_ts.write_text(_gerar_ts_ufs_brasil(), encoding="utf-8")
    return [arq_py, arq_dart, arq_ts]
