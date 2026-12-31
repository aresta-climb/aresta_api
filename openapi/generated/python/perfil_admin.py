# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from typing import Literal, NotRequired, TypedDict

URL_SERVIDOR_PADRAO: str = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co"
ROTA_OBTER_USUARIO_ADMIN_AUTH: str = "/auth/v1/admin/users/{user_id}"
ROTA_OBTER_SCHEMA_OPENAPI_POSTGREST: str = "/rest/v1/"
ROTA_PURGAR_CONTA_AGENDADA: str = "/rest/v1/rpc/purgar_conta_agendada"
ROTA_PROCESSAR_EXCLUSOES_AGENDADAS: str = "/functions/v1/processar-exclusoes-agendadas"
ROTA_VERIFICAR_SAUDE_ENVIAR_EMAIL_AUTH: str = "/functions/v1/enviar-email-auth"
ROTA_ENVIAR_EMAIL_AUTH_HOOK: str = "/functions/v1/enviar-email-auth"


class UsuarioAdminAuth(TypedDict):
    """Schema OpenAPI `UsuarioAdminAuth`."""

    id: str
    email: NotRequired[str]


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


class MetadadosUsuarioHookAuth(TypedDict):
    """Schema OpenAPI `MetadadosUsuarioHookAuth`."""

    idioma_preferido: NotRequired[str | None]


class UsuarioHookEnviarEmailAuth(TypedDict):
    """Schema OpenAPI `UsuarioHookEnviarEmailAuth`."""

    id: str
    email: NotRequired[str | None]
    new_email: NotRequired[str | None]
    user_metadata: NotRequired[MetadadosUsuarioHookAuth | None]


class DadosEmailHookEnviarEmailAuth(TypedDict):
    """Schema OpenAPI `DadosEmailHookEnviarEmailAuth`."""

    email_action_type: str
    token: NotRequired[str | None]
    token_hash: NotRequired[str | None]
    token_new: NotRequired[str | None]
    token_hash_new: NotRequired[str | None]
    redirect_to: NotRequired[str | None]
    site_url: NotRequired[str | None]
    old_email: NotRequired[str | None]


class EventoHookEnviarEmailAuth(TypedDict):
    """Schema OpenAPI `EventoHookEnviarEmailAuth`."""

    user: UsuarioHookEnviarEmailAuth
    email_data: DadosEmailHookEnviarEmailAuth


class RespostaHookEnviarEmailAuth(TypedDict):
    """Schema OpenAPI `RespostaHookEnviarEmailAuth`."""

    enviado: NotRequired[bool]


class RespostaSaudeEnviarEmailAuth(TypedDict):
    """Schema OpenAPI `RespostaSaudeEnviarEmailAuth`."""

    modo: Literal["saude"]
    verificado_em: str
    resend_configurado: bool
    hook_secret_configurado: bool


class ErroEnviarEmailAuth(TypedDict):
    """Schema OpenAPI `ErroEnviarEmailAuth`."""

    erro: str
    codigo: NotRequired[str | None]
