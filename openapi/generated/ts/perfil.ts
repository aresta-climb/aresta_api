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
export const ROTA_CONSULTAR_PERFIS = "/rest/v1/perfis";
export const ROTA_UPSERT_PERFIL = "/rest/v1/perfis";
export const ROTA_AGENDAR_EXCLUSAO_MINHA_CONTA = "/rest/v1/rpc/agendar_exclusao_minha_conta";
export const ROTA_CANCELAR_EXCLUSAO_MINHA_CONTA = "/rest/v1/rpc/cancelar_exclusao_minha_conta";

export interface DadosOtpEmailAuth {
  idioma_preferido?: string;
}

export interface RequisicaoOtpEmailAuth {
  email: string;
  create_user: boolean;
  data?: DadosOtpEmailAuth;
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
  idioma_preferido?: string | null;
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
