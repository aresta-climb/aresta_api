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
