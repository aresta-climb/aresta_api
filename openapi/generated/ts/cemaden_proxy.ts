// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

export const URL_SERVIDOR_PADRAO = "https://cemaden-proxy.arestaclimb.com";
export const ROTA_VERIFICAR_SAUDE_CEMADEN_PROXY = "/health";
export const ROTA_COLETAR_LOTE_UFS_CEMADEN = "/v1/cemaden/lote";
export const ROTA_OBTER_CADASTRO_CEMADEN = "/v1/cemaden/cadastro";

export interface RespostaSaudeCemadenProxy {
  status: string;
  servico: string;
}

export interface RespostaLoteUfsCemaden {
  ok: Record<string, Record<string, unknown>[]>;
  erros: Record<string, string>;
}

export interface ErroCemadenProxy {
  erro: string;
}
