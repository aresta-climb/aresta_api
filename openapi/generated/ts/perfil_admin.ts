// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co";
export const ROTA_OBTER_USUARIO_ADMIN_AUTH = "/auth/v1/admin/users/{user_id}";
export const ROTA_OBTER_SCHEMA_OPENAPI_POSTGREST = "/rest/v1/";
export const ROTA_PURGAR_CONTA_AGENDADA = "/rest/v1/rpc/purgar_conta_agendada";
export const ROTA_PROCESSAR_EXCLUSOES_AGENDADAS = "/functions/v1/processar-exclusoes-agendadas";
export const ROTA_VERIFICAR_SAUDE_ENVIAR_EMAIL_AUTH = "/functions/v1/enviar-email-auth";
export const ROTA_ENVIAR_EMAIL_AUTH_HOOK = "/functions/v1/enviar-email-auth";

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

export interface MetadadosUsuarioHookAuth {
  idioma_preferido?: string | null;
}

export interface UsuarioHookEnviarEmailAuth {
  id: string;
  email?: string | null;
  new_email?: string | null;
  user_metadata?: MetadadosUsuarioHookAuth | null;
}

export interface DadosEmailHookEnviarEmailAuth {
  email_action_type: string;
  token?: string | null;
  token_hash?: string | null;
  token_new?: string | null;
  token_hash_new?: string | null;
  redirect_to?: string | null;
  site_url?: string | null;
  old_email?: string | null;
}

export interface EventoHookEnviarEmailAuth {
  user: UsuarioHookEnviarEmailAuth;
  email_data: DadosEmailHookEnviarEmailAuth;
}

export interface RespostaHookEnviarEmailAuth {
  enviado?: boolean;
}

export interface RespostaSaudeEnviarEmailAuth {
  modo: "saude";
  verificado_em: string;
  resend_configurado: boolean;
  hook_secret_configurado: boolean;
}

export interface ErroEnviarEmailAuth {
  erro: string;
  codigo?: string | null;
}
