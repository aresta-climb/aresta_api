# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from typing import Literal, NotRequired, TypedDict

URL_SERVIDOR_PADRAO: str = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co"
ROTA_AUTORIZAR_OAUTH_AUTH: str = "/auth/v1/authorize"
ROTA_SOLICITAR_OTP_AUTH: str = "/auth/v1/otp"
ROTA_VERIFICAR_OTP_AUTH: str = "/auth/v1/verify"
ROTA_TROCAR_TOKEN_AUTH: str = "/auth/v1/token"
ROTA_OBTER_USUARIO_AUTH: str = "/auth/v1/user"
ROTA_ATUALIZAR_USUARIO_AUTH: str = "/auth/v1/user"
ROTA_CONSULTAR_PERFIS: str = "/rest/v1/perfis"
ROTA_UPSERT_PERFIL: str = "/rest/v1/perfis"
ROTA_ENVIAR_AVATAR_STORAGE: str = "/storage/v1/object/avatars/{caminho}"
ROTA_OBTER_AVATAR_PUBLICO_STORAGE: str = "/storage/v1/object/public/avatars/{caminho}"
ROTA_EXCLUIR_MINHA_CONTA: str = "/rest/v1/rpc/excluir_minha_conta"


class RequisicaoOtpEmailAuth(TypedDict):
    """Schema OpenAPI `RequisicaoOtpEmailAuth`."""

    email: str
    create_user: bool


class RequisicaoVerificarOtpEmailAuth(TypedDict):
    """Schema OpenAPI `RequisicaoVerificarOtpEmailAuth`."""

    type: Literal["email"]
    email: str
    token: str


class RequisicaoIdTokenOidcAuth(TypedDict):
    """Schema OpenAPI `RequisicaoIdTokenOidcAuth`."""

    provider: str
    id_token: str
    nonce: NotRequired[str]


class RequisicaoRefreshTokenAuth(TypedDict):
    """Schema OpenAPI `RequisicaoRefreshTokenAuth`."""

    refresh_token: str


class MetadadosUsuarioAuth(TypedDict):
    """Schema OpenAPI `MetadadosUsuarioAuth`."""

    autor_id_publico: NotRequired[str]
    autor_nome_publico: NotRequired[str]
    nome_completo: NotRequired[str]
    full_name: NotRequired[str]
    name: NotRequired[str]
    avatar_url: NotRequired[str]
    foto_url: NotRequired[str]
    picture: NotRequired[str]


class RequisicaoAtualizarUsuarioAuth(TypedDict):
    """Schema OpenAPI `RequisicaoAtualizarUsuarioAuth`."""

    data: MetadadosUsuarioAuth


class UsuarioSessaoAuth(TypedDict):
    """Schema OpenAPI `UsuarioSessaoAuth`."""

    id: str
    email: NotRequired[str]
    user_metadata: NotRequired[MetadadosUsuarioAuth]


class RespostaSessaoAuth(TypedDict):
    """Schema OpenAPI `RespostaSessaoAuth`."""

    access_token: NotRequired[str]
    refresh_token: NotRequired[str]
    user: NotRequired[UsuarioSessaoAuth]


class LinhaPerfilPublico(TypedDict):
    """Schema OpenAPI `LinhaPerfilPublico`."""

    user_id: NotRequired[str]
    autor_id_publico: str
    autor_nome_publico: str
    avatar_url: NotRequired[str | None]
