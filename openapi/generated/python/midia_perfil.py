# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from typing import TypedDict

URL_SERVIDOR_PADRAO: str = "https://serving.arestaclimb.com"
ROTA_ENVIAR_AVATAR_MIDIA_PERFIL: str = "/api/v1/perfil/midia/avatar.webp"
ROTA_REMOVER_MIDIA_PERFIL: str = "/api/v1/perfil/midia"
ROTA_OBTER_ARQUIVO_MIDIA_PERFIL: str = "/perfil/{autor_id_publico}/{arquivo}"


class RespostaUploadMidiaPerfil(TypedDict):
    """Schema OpenAPI `RespostaUploadMidiaPerfil`."""

    autor_id_publico: str
    avatar_url: str
    sha256: str
    tamanho_bytes: int


class RespostaRemocaoMidiaPerfil(TypedDict):
    """Schema OpenAPI `RespostaRemocaoMidiaPerfil`."""

    autor_id_publico: str
    arquivos_removidos: int


class ErroMidiaPerfil(TypedDict):
    """Schema OpenAPI `ErroMidiaPerfil`."""

    erro: str
    mensagem: str
