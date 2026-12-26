# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from typing import Any, TypedDict

URL_SERVIDOR_PADRAO: str = "https://cemaden-proxy.arestaclimb.com"
ROTA_VERIFICAR_SAUDE_CEMADEN_PROXY: str = "/health"
ROTA_COLETAR_LOTE_UFS_CEMADEN: str = "/v1/cemaden/lote"
ROTA_OBTER_CADASTRO_CEMADEN: str = "/v1/cemaden/cadastro"


class RespostaSaudeCemadenProxy(TypedDict):
    """Schema OpenAPI `RespostaSaudeCemadenProxy`."""

    status: str
    servico: str


class RespostaLoteUfsCemaden(TypedDict):
    """Schema OpenAPI `RespostaLoteUfsCemaden`."""

    ok: dict[str, list[dict[str, Any]]]
    erros: dict[str, str]


class ErroCemadenProxy(TypedDict):
    """Schema OpenAPI `ErroCemadenProxy`."""

    erro: str
