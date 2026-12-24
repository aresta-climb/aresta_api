// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co";
export const ROTA_OBTER_USUARIO_ADMIN_AUTH = "/auth/v1/admin/users/{user_id}";
export const ROTA_OBTER_SCHEMA_OPENAPI_POSTGREST = "/rest/v1/";
export const ROTA_PURGAR_CONTA_AGENDADA = "/rest/v1/rpc/purgar_conta_agendada";
export const ROTA_PROCESSAR_EXCLUSOES_AGENDADAS = "/functions/v1/processar-exclusoes-agendadas";

export interface UsuarioAdminAuth {
  id: string;
  email?: string;
}

export interface ParametrosPurgarContaAgendada {
  p_user_id: string;
}

export interface RequisicaoProcessarExclusoesAgendadas {
  dry_run?: boolean;
}

export interface RespostaProcessarExclusoesAgendadas {
  modo: "execucao" | "saude";
  verificado_em: string;
  total_vencidas: number;
  purgadas: number;
  canceladas_antes_purga: number;
  adiadas_erro_r2: number;
  emails_enviados: number;
  emails_com_falha: number;
}

export interface ErroProcessarExclusoesAgendadas {
  erro: string;
  mensagem: string;
}
