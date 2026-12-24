# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Fonte única canônica dos idiomas oficiais do ecossistema Aresta Climb (PEA-0023),
com emissão determinística para Python, Dart e TypeScript em `openapi/generated/`.
"""

from __future__ import annotations

import json
from pathlib import Path

# 9 idiomas oficiais da PEA-0023 sincronizados entre aplicativo, site jurídico e e-mails transacionais.
IDIOMAS_OFICIAIS_ARESTA: tuple[str, ...] = (
    "pt",
    "en",
    "es",
    "fr",
    "de",
    "it",
    "nl",
    "ja",
    "ar",
)


def _gerar_python_idiomas_oficiais() -> str:
    itens = ", ".join(json.dumps(i) for i in IDIOMAS_OFICIAIS_ARESTA)
    return f"""# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/idiomas_oficiais.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

IDIOMAS_OFICIAIS_ARESTA: tuple[str, ...] = ({itens})
"""


def _gerar_dart_idiomas_oficiais() -> str:
    itens = ", ".join(f"'{i}'" for i in IDIOMAS_OFICIAIS_ARESTA)
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/idiomas_oficiais.py — NÃO EDITE MANUALMENTE.

const List<String> idiomasOficiaisAresta = <String>[{itens}];
"""


def _gerar_ts_idiomas_oficiais() -> str:
    itens = ", ".join(json.dumps(i) for i in IDIOMAS_OFICIAIS_ARESTA)
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/idiomas_oficiais.py — NÃO EDITE MANUALMENTE.

export const IDIOMAS_OFICIAIS_ARESTA = [{itens}] as const;
export type IdiomaOficialAresta = (typeof IDIOMAS_OFICIAIS_ARESTA)[number];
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
