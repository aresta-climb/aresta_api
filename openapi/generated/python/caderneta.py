# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from typing import NotRequired, TypedDict

URL_SERVIDOR_PADRAO: str = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co"
ROTA_LISTAR_CADENAS: str = "/rest/v1/cadenas"
ROTA_UPSERT_CADENAS: str = "/rest/v1/cadenas"
ROTA_EXCLUIR_CADENA: str = "/rest/v1/cadenas"


class ErroPostgrestCaderneta(TypedDict):
    """Schema OpenAPI `ErroPostgrestCaderneta`."""

    code: NotRequired[str]
    message: str
    details: NotRequired[str | None]
    hint: NotRequired[str | None]


class LinhaCadenaPostgrest(TypedDict):
    """Schema OpenAPI `LinhaCadenaPostgrest`."""

    id: str
    user_id: str | None
    escalada_uid: str
    data_ascensao: str
    tipo_ascensao: int
    tipo_escalada: int
    tentativas: int
    grau_sugerido: int | None
    notas_privadas: str
    criado_em: str
