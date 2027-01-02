# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Fonte única canônica da versão vigente do serving estático (`VERSAO_SERVING_ATUAL`),
com emissão determinística para Python, Dart e TypeScript em `openapi/generated/`.

Mantida em sincronia Fail-Fast com `get_db_version()` do `aresta_db`: qualquer migração
que avance a versão do serving (`AFETA_VERSAO_SERVING = True`) exige atualização prévia
deste módulo no `aresta_api` antes de ser integrada, impedindo deriva silenciosa entre
`aresta_db`, `aresta_pipelines` e `aresta_app`.
"""

from __future__ import annotations

from pathlib import Path

NUMERO_VERSAO_SERVING_ATUAL: int = 4
VERSAO_SERVING_ATUAL: str = f"v{NUMERO_VERSAO_SERVING_ATUAL}"


def _gerar_python_versao_serving() -> str:
    return f"""# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/versao_serving.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

NUMERO_VERSAO_SERVING_ATUAL: int = {NUMERO_VERSAO_SERVING_ATUAL}
VERSAO_SERVING_ATUAL: str = "{VERSAO_SERVING_ATUAL}"
"""


def _gerar_dart_versao_serving() -> str:
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/versao_serving.py — NÃO EDITE MANUALMENTE.

const int numeroVersaoServingAtual = {NUMERO_VERSAO_SERVING_ATUAL};
const String versaoServingAtual = '{VERSAO_SERVING_ATUAL}';
"""


def _gerar_ts_versao_serving() -> str:
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/versao_serving.py — NÃO EDITE MANUALMENTE.

export const NUMERO_VERSAO_SERVING_ATUAL = {NUMERO_VERSAO_SERVING_ATUAL} as const;
export const VERSAO_SERVING_ATUAL = "{VERSAO_SERVING_ATUAL}" as const;
"""


def emitir_modulos_versao_serving(diretorio_saida: Path) -> list[Path]:
    """Emite `versao_serving.{py,dart,ts}` dentro de `diretorio_saida/{python,dart,ts}/`."""
    dir_py = diretorio_saida / "python"
    dir_dart = diretorio_saida / "dart"
    dir_ts = diretorio_saida / "ts"
    dir_py.mkdir(parents=True, exist_ok=True)
    dir_dart.mkdir(parents=True, exist_ok=True)
    dir_ts.mkdir(parents=True, exist_ok=True)

    arq_py = dir_py / "versao_serving.py"
    arq_dart = dir_dart / "versao_serving.dart"
    arq_ts = dir_ts / "versao_serving.ts"

    arq_py.write_text(_gerar_python_versao_serving(), encoding="utf-8")
    arq_dart.write_text(_gerar_dart_versao_serving(), encoding="utf-8")
    arq_ts.write_text(_gerar_ts_versao_serving(), encoding="utf-8")
    return [arq_py, arq_dart, arq_ts]
