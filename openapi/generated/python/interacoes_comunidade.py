# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

from typing import Literal, NotRequired, TypedDict

URL_SERVIDOR_PADRAO: str = "https://yzkhiaoqtxvvcyyuwmqg.supabase.co"
ROTA_LISTAR_INTERACOES_COMUNIDADE: str = "/rest/v1/interacoes_comunidade"
ROTA_INSERIR_INTERACAO_COMUNIDADE: str = "/rest/v1/interacoes_comunidade"
ROTA_ATUALIZAR_INTERACAO_COMUNIDADE: str = "/rest/v1/interacoes_comunidade"
ROTA_EXCLUIR_INTERACAO_COMUNIDADE: str = "/rest/v1/interacoes_comunidade"


class LinhaInteracaoComunidadePostgrest(TypedDict):
    """Schema OpenAPI `LinhaInteracaoComunidadePostgrest`."""

    id: NotRequired[str]
    autor_id_publico: str
    autor_nome_publico: NotRequired[str]
    autor_avatar_url: NotRequired[str | None]
    pico_id: str
    escalada_uid: str
    tipo: Literal["VOTO_GRAU", "COMENTARIO", "ALERTA_SEGURANCA", "CONFIRMACAO_ALERTA"]
    categoria_alerta: NotRequired[Literal["FAUNA", "ROCHA_AGARRA_INSTAVEL", "PROTECAO_PRECARIA", "EXPOSICAO_E4_MAIS"] | None]
    alerta_alvo_uid: NotRequired[str | None]
    alerta_ativo: NotRequired[bool | None]
    grau_sugerido: NotRequired[int | None]
    delta_grau: NotRequired[int | None]
    tipo_ascensao: NotRequired[int | None]
    texto_comentario: NotRequired[str | None]
    criado_em: NotRequired[str]


class AtualizacaoComentarioComunidadePostgrest(TypedDict):
    """Schema OpenAPI `AtualizacaoComentarioComunidadePostgrest`."""

    texto_comentario: str


class AtualizacaoAlertaComunidadePostgrest(TypedDict):
    """Schema OpenAPI `AtualizacaoAlertaComunidadePostgrest`."""

    categoria_alerta: Literal["FAUNA", "ROCHA_AGARRA_INSTAVEL", "PROTECAO_PRECARIA", "EXPOSICAO_E4_MAIS"]
    texto_comentario: str | None
