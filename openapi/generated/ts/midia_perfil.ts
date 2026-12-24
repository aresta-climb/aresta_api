// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://serving.arestaclimb.com";
export const ROTA_ENVIAR_AVATAR_MIDIA_PERFIL = "/api/v1/perfil/midia/avatar.webp";
export const ROTA_REMOVER_MIDIA_PERFIL = "/api/v1/perfil/midia";
export const ROTA_REMOVER_MIDIA_PERFIL_ADMIN = "/api/v1/admin/perfil/{autor_id_publico}/midia";
export const ROTA_VERIFICAR_SAUDE_ADMIN_MIDIA_PERFIL = "/api/v1/admin/perfil/saude";
export const ROTA_OBTER_ARQUIVO_MIDIA_PERFIL = "/perfil/{autor_id_publico}/{arquivo}";

export interface RespostaUploadMidiaPerfil {
  autor_id_publico: string;
  avatar_url: string;
  sha256: string;
  tamanho_bytes: number;
}

export interface RespostaRemocaoMidiaPerfil {
  autor_id_publico: string;
  arquivos_removidos: number;
}

export interface RespostaSaudeAdminMidiaPerfil {
  status: "ok";
  servico: string;
  verificado_em: string;
}

export interface ErroMidiaPerfil {
  erro: string;
  mensagem: string;
}
