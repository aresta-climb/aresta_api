// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co";
export const ROTA_LISTAR_FILA_INTERACOES = "/rest/v1/fila_interacoes";
export const ROTA_INSERIR_FILA_INTERACAO = "/rest/v1/fila_interacoes";
export const ROTA_ATUALIZAR_FILA_INTERACAO = "/rest/v1/fila_interacoes";
export const ROTA_EXCLUIR_FILA_INTERACAO = "/rest/v1/fila_interacoes";

export interface LinhaFilaInteracaoPostgrest {
  id?: string;
  autor_id_publico: string;
  autor_nome_publico?: string;
  autor_avatar_url?: string | null;
  escalada_uid: string;
  tipo: "VOTO_GRAU" | "COMENTARIO" | "ALERTA_SEGURANCA" | "CONFIRMACAO_ALERTA";
  categoria_alerta?: "FAUNA" | "ROCHA_AGARRA_INSTAVEL" | "PROTECAO_PRECARIA" | "EXPOSICAO_E4_MAIS" | null;
  alerta_alvo_uid?: string | null;
  alerta_ativo?: boolean | null;
  grau_sugerido?: number | null;
  delta_grau?: number | null;
  tipo_ascensao?: number | null;
  texto_comentario?: string | null;
  status?: "PENDENTE" | "PROCESSADO";
  criado_em?: string;
}

export interface AtualizacaoComentarioFilaPostgrest {
  texto_comentario: string;
}

export interface AtualizacaoAlertaFilaPostgrest {
  categoria_alerta: "FAUNA" | "ROCHA_AGARRA_INSTAVEL" | "PROTECAO_PRECARIA" | "EXPOSICAO_E4_MAIS";
  texto_comentario: string | null;
}
