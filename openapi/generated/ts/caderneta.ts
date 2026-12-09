// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co";
export const ROTA_LISTAR_CADENAS = "/rest/v1/cadenas";
export const ROTA_UPSERT_CADENAS = "/rest/v1/cadenas";
export const ROTA_EXCLUIR_CADENA = "/rest/v1/cadenas";

export interface ErroPostgrestCaderneta {
  code?: string;
  message: string;
  details?: string | null;
  hint?: string | null;
}

export interface LinhaCadenaPostgrest {
  id: string;
  user_id: string | null;
  escalada_uid: string;
  data_ascensao: string;
  tipo_ascensao: number;
  tipo_escalada: number;
  tentativas: number;
  grau_sugerido: number | null;
  notas_privadas: string;
  criado_em: string;
}
