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
ROTA_ENCERRAR_SESSAO_AUTH: str = "/auth/v1/logout"
ROTA_OBTER_USUARIO_AUTH: str = "/auth/v1/user"
ROTA_ATUALIZAR_USUARIO_AUTH: str = "/auth/v1/user"
ROTA_CRIAR_USUARIO_ADMIN_AUTH: str = "/auth/v1/admin/users"
ROTA_OBTER_USUARIO_ADMIN_AUTH: str = "/auth/v1/admin/users/{user_id}"
ROTA_OBTER_SCHEMA_OPENAPI_POSTGREST: str = "/rest/v1/"
ROTA_CONSULTAR_PERFIS: str = "/rest/v1/perfis"
ROTA_UPSERT_PERFIL: str = "/rest/v1/perfis"
ROTA_AGENDAR_EXCLUSAO_MINHA_CONTA: str = "/rest/v1/rpc/agendar_exclusao_minha_conta"
ROTA_CANCELAR_EXCLUSAO_MINHA_CONTA: str = "/rest/v1/rpc/cancelar_exclusao_minha_conta"
ROTA_PURGAR_CONTA_AGENDADA: str = "/rest/v1/rpc/purgar_conta_agendada"
ROTA_PROCESSAR_EXCLUSOES_AGENDADAS: str = "/functions/v1/processar-exclusoes-agendadas"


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
    clube_associacao: NotRequired[str | None]
    full_name: NotRequired[str]
    name: NotRequired[str]
    avatar_url: NotRequired[str | None]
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
    avatar_url: str | None
    clube_associacao: str | None
    exclusao_agendada_em: NotRequired[str | None]
    idioma_preferido: NotRequired[str | None]


class RespostaAgendamentoExclusaoConta(TypedDict):
    """Schema OpenAPI `RespostaAgendamentoExclusaoConta`."""

    exclusao_agendada_em: str


class ParametrosPurgarContaAgendada(TypedDict):
    """Schema OpenAPI `ParametrosPurgarContaAgendada`."""

    p_user_id: str


class RequisicaoProcessarExclusoesAgendadas(TypedDict):
    """Schema OpenAPI `RequisicaoProcessarExclusoesAgendadas`."""

    dry_run: NotRequired[bool]


class RespostaProcessarExclusoesAgendadas(TypedDict):
    """Schema OpenAPI `RespostaProcessarExclusoesAgendadas`."""

    modo: Literal["execucao", "saude"]
    verificado_em: str
    total_vencidas: int
    purgadas: int
    canceladas_antes_purga: int
    adiadas_erro_r2: int
    emails_enviados: int
    emails_com_falha: int


class ErroProcessarExclusoesAgendadas(TypedDict):
    """Schema OpenAPI `ErroProcessarExclusoesAgendadas`."""

    erro: str
    mensagem: str
