// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co";
export const ROTA_AUTORIZAR_OAUTH_AUTH = "/auth/v1/authorize";
export const ROTA_SOLICITAR_OTP_AUTH = "/auth/v1/otp";
export const ROTA_VERIFICAR_OTP_AUTH = "/auth/v1/verify";
export const ROTA_TROCAR_TOKEN_AUTH = "/auth/v1/token";
export const ROTA_ENCERRAR_SESSAO_AUTH = "/auth/v1/logout";
export const ROTA_OBTER_USUARIO_AUTH = "/auth/v1/user";
export const ROTA_ATUALIZAR_USUARIO_AUTH = "/auth/v1/user";
export const ROTA_CRIAR_USUARIO_ADMIN_AUTH = "/auth/v1/admin/users";
export const ROTA_OBTER_USUARIO_ADMIN_AUTH = "/auth/v1/admin/users/{user_id}";
export const ROTA_OBTER_SCHEMA_OPENAPI_POSTGREST = "/rest/v1/";
export const ROTA_CONSULTAR_PERFIS = "/rest/v1/perfis";
export const ROTA_UPSERT_PERFIL = "/rest/v1/perfis";
export const ROTA_AGENDAR_EXCLUSAO_MINHA_CONTA = "/rest/v1/rpc/agendar_exclusao_minha_conta";
export const ROTA_CANCELAR_EXCLUSAO_MINHA_CONTA = "/rest/v1/rpc/cancelar_exclusao_minha_conta";
export const ROTA_PURGAR_CONTA_AGENDADA = "/rest/v1/rpc/purgar_conta_agendada";
export const ROTA_PROCESSAR_EXCLUSOES_AGENDADAS = "/functions/v1/processar-exclusoes-agendadas";

export interface RequisicaoOtpEmailAuth {
  email: string;
  create_user: boolean;
}

export interface RequisicaoVerificarOtpEmailAuth {
  type: "email";
  email: string;
  token: string;
}

export interface RequisicaoIdTokenOidcAuth {
  provider: string;
  id_token: string;
  nonce?: string;
}

export interface RequisicaoRefreshTokenAuth {
  refresh_token: string;
}

export interface MetadadosUsuarioAuth {
  autor_id_publico?: string;
  autor_nome_publico?: string;
  clube_associacao?: string | null;
  full_name?: string;
  name?: string;
  avatar_url?: string | null;
  foto_url?: string;
  picture?: string;
}

export interface RequisicaoAtualizarUsuarioAuth {
  data: MetadadosUsuarioAuth;
}

export interface UsuarioSessaoAuth {
  id: string;
  email?: string;
  user_metadata?: MetadadosUsuarioAuth;
}

export interface RespostaSessaoAuth {
  access_token?: string;
  refresh_token?: string;
  user?: UsuarioSessaoAuth;
}

export interface LinhaPerfilPublico {
  user_id?: string;
  autor_id_publico: string;
  autor_nome_publico: string;
  avatar_url: string | null;
  clube_associacao: string | null;
  exclusao_agendada_em?: string | null;
  idioma_preferido?: string | null;
}

export interface RespostaAgendamentoExclusaoConta {
  exclusao_agendada_em: string;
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
