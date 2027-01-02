# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/identidade_perfil.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

import re
from dataclasses import dataclass
from urllib.parse import parse_qs, urlparse

URL_CDN_SERVING_PERFIL: str = "https://serving.arestaclimb.com"
PREFIXO_PASTA_MIDIA_PERFIL: str = "perfil"
NOME_ARQUIVO_AVATAR_PADRAO: str = "avatar.webp"
TAMANHO_AVATAR_PX: int = 512
QUALIDADE_AVATAR_WEBP: int = 80
LIMITE_BYTES_AVATAR_WEBP: int = 524288
LIMITE_CARACTERES_NOME_PUBLICO: int = 50
LIMITE_CARACTERES_CLUBE_ASSOCIACAO: int = 160
OPCAO_NAO_ASSOCIADO: str = "Não sou associado"
OPCAO_OUTRO_CLUBE: str = "Outro"
CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA: str = "CONTA_EXCLUSAO_AGENDADA"
AUTOR_ID_SISTEMA_DESVINCULADO: str = "00000000000000"
AUTOR_NOME_SISTEMA_DESVINCULADO: str = "Sistema"
URL_REDIRECT_OTP_APP: str = "aresta://app.arestaclimb.com/auth-callback"
URL_REDIRECT_OTP_EDITOR: str = "http://127.0.0.1:54321/callback"
ORIGEM_EMAIL_AUTH_APP: str = "app"
ORIGEM_EMAIL_AUTH_EDITOR: str = "editor"
ORIGEM_EMAIL_AUTH_GENERICO: str = "generico"

CATALOGO_CLUBES_ASSOCIACOES_BRASIL: tuple[str, ...] = (
    "CBME — Confederação Brasileira de Montanhismo e Escalada",
    "ABEE — Associação Brasileira de Escalada Esportiva",
    "FEMERJ — Federação de Esportes de Montanha do Estado do Rio de Janeiro",
    "FEMESP — Federação de Montanhismo do Estado de São Paulo",
    "FEMEMG — Federação de Montanhismo e Escalada de Minas Gerais",
    "FEPAM — Federação Paranaense de Montanhismo",
    "FGM — Federação Gaúcha de Montanhismo",
    "FECAM — Federação Catarinense de Montanhismo",
    "FEMEES — Federação de Montanhismo e Escalada do Espírito Santo",
    "FEMEC — Federação de Montanhismo e Escalada do Ceará",
    "ACM — Associação Catarinense de Montanhismo",
    "ABEC — Associação Brasiliense de Escalada Esportiva",
    "ACEP — Associação Capixaba de Escalada",
    "AME — Associação Mineira de Escalada",
    "ASBE — Associação Sergipana de Bloco e Escalada",
    "AEP — Associação de Escalada do Planalto",
    "AEERJ — Associação de Escalada Esportiva do Rio de Janeiro",
    "CEB — Centro Excursionista Brasileiro",
    "CERJ — Centro Excursionista Rio de Janeiro",
    "CEG — Centro Excursionista Guanabara",
    "CEP — Centro Excursionista Petropolitano",
    "CET — Centro Excursionista Teresopolitano",
    "CEF — Centro Excursionista Friburguense",
    "CEM — Centro Excursionista Mineiro",
    "CEMONTA — Centro Excursionista Montanhense",
    "CEU — Centro Excursionista Universitário",
    "CAP — Clube Alpino Paulista",
    "CPM — Clube Paranaense de Montanhismo",
    "CEC — Clube Excursionista Carioca",
    "CEL — Clube Excursionista Light",
    "CNM — Clube Niteroiense de Montanhismo",
    "CUME — Clube Universitário de Montanhismo e Excursionismo",
    "GEAN — Grupo Excursionista Agulhas Negras",
    "GPM — Grupo Paulista de Montanhismo",
)

_REGEX_AUTOR_ID_PUBLICO = re.compile(r"^[0-9A-Za-z]{14}$")
_REGEX_NOME_ARQUIVO_WEBP = re.compile(r"^[a-z0-9][a-z0-9._-]*\.webp$")
_REGEX_SHA256_HEX = re.compile(r"^[0-9a-fA-F]{64}$")
_REGEX_IDIOMA_PREFERIDO = re.compile(r"^[a-z]{2}(-[A-Za-z0-9]{2,8})?$")
_REGEX_REGIAO_DUAS_LETRAS = re.compile(r"^[A-Za-z]{2}$")


@dataclass(frozen=True)
class EnderecoMidiaPerfil:
    """Componentes validados extraídos de uma URL pública de mídia de perfil."""

    autor_id_publico: str
    arquivo: str
    sha256: str | None = None


def validar_autor_id_publico(valor: str) -> bool:
    return bool(_REGEX_AUTOR_ID_PUBLICO.fullmatch(valor))


def validar_nome_arquivo_midia_perfil(nome_arquivo: str) -> bool:
    return (
        1 <= len(nome_arquivo) <= 64
        and ".." not in nome_arquivo
        and bool(_REGEX_NOME_ARQUIVO_WEBP.fullmatch(nome_arquivo))
    )


def validar_sha256_hex(valor: str) -> bool:
    return bool(_REGEX_SHA256_HEX.fullmatch(valor))


def validar_assinatura_webp(dados: bytes | bytearray | memoryview) -> bool:
    mv = memoryview(dados)
    return len(mv) >= 12 and bytes(mv[0:4]) == b"RIFF" and bytes(mv[8:12]) == b"WEBP"


def construir_chave_r2_midia_perfil(
    autor_id_publico: str,
    arquivo: str = NOME_ARQUIVO_AVATAR_PADRAO,
) -> str:
    if not validar_autor_id_publico(autor_id_publico):
        raise ValueError(f"autor_id_publico inválido (esperado NanoID 14c): {autor_id_publico!r}")
    if not validar_nome_arquivo_midia_perfil(arquivo):
        raise ValueError(f"Nome de arquivo de mídia de perfil inválido: {arquivo!r}")
    return f"{PREFIXO_PASTA_MIDIA_PERFIL}/{autor_id_publico}/{arquivo}"


def construir_prefixo_r2_midia_perfil(autor_id_publico: str) -> str:
    if not validar_autor_id_publico(autor_id_publico):
        raise ValueError(f"autor_id_publico inválido (esperado NanoID 14c): {autor_id_publico!r}")
    return f"{PREFIXO_PASTA_MIDIA_PERFIL}/{autor_id_publico}/"


def construir_url_publica_midia_perfil(
    autor_id_publico: str,
    sha256_hex: str,
    arquivo: str = NOME_ARQUIVO_AVATAR_PADRAO,
    base_url: str = URL_CDN_SERVING_PERFIL,
) -> str:
    chave = construir_chave_r2_midia_perfil(autor_id_publico, arquivo)
    if not validar_sha256_hex(sha256_hex):
        raise ValueError(f"Digest sha256 inválido (esperado 64 hex): {sha256_hex!r}")
    base_limpa = base_url.strip().rstrip("/")
    return f"{base_limpa}/{chave}?v={sha256_hex.lower()}"


def extrair_endereco_midia_perfil_de_url(url: str) -> EnderecoMidiaPerfil | None:
    texto = url.strip()
    if not texto:
        return None
    analisada = urlparse(texto)
    partes = [p for p in analisada.path.split("/") if p]
    if len(partes) != 3 or partes[0] != PREFIXO_PASTA_MIDIA_PERFIL:
        return None
    autor_id, arquivo = partes[1], partes[2]
    if not validar_autor_id_publico(autor_id) or not validar_nome_arquivo_midia_perfil(arquivo):
        return None
    valores_v = parse_qs(analisada.query).get("v")
    if not valores_v:
        return EnderecoMidiaPerfil(autor_id_publico=autor_id, arquivo=arquivo, sha256=None)
    versao = valores_v[0]
    if not validar_sha256_hex(versao):
        return None
    return EnderecoMidiaPerfil(
        autor_id_publico=autor_id,
        arquivo=arquivo,
        sha256=versao.lower(),
    )


def validar_nome_publico_exibicao(valor: str) -> str:
    limpo = valor.strip()
    if not limpo:
        raise ValueError("O nome público de exibição não pode estar vazio.")
    if len(limpo) > LIMITE_CARACTERES_NOME_PUBLICO:
        raise ValueError(
            f"O nome público deve ter no máximo {LIMITE_CARACTERES_NOME_PUBLICO} caracteres."
        )
    return limpo


def normalizar_clube_associacao(valor: str | None) -> str | None:
    if valor is None:
        return None
    limpo = valor.strip()
    if not limpo or limpo == OPCAO_NAO_ASSOCIADO:
        return None
    if limpo == OPCAO_OUTRO_CLUBE:
        raise ValueError("Informe o nome do clube ou associação ao selecionar 'Outro'.")
    if len(limpo) > LIMITE_CARACTERES_CLUBE_ASSOCIACAO:
        raise ValueError(
            f"O clube/associação deve ter no máximo {LIMITE_CARACTERES_CLUBE_ASSOCIACAO} caracteres."
        )
    return limpo


def validar_idioma_preferido(valor: str) -> bool:
    return bool(_REGEX_IDIOMA_PREFERIDO.fullmatch(valor))


def normalizar_idioma_preferido(valor: str | None) -> str | None:
    if valor is None:
        return None
    limpo = valor.strip(" \t\r\n")
    partes = limpo.split("-")
    if len(partes) == 1:
        candidato = partes[0].lower()
    elif len(partes) == 2:
        lingua = partes[0].lower()
        subtag = (
            partes[1].upper() if _REGEX_REGIAO_DUAS_LETRAS.fullmatch(partes[1]) else partes[1]
        )
        candidato = f"{lingua}-{subtag}"
    else:
        candidato = ""
    if not validar_idioma_preferido(candidato):
        raise ValueError(
            f"idioma_preferido inválido (esperado BCP-47 curto ex. 'pt' ou 'pt-BR'): {valor!r}"
        )
    return candidato


def classificar_origem_email_auth(redirect_to: str | None) -> str:
    limpo = (redirect_to or "").strip()
    if not limpo:
        return ORIGEM_EMAIL_AUTH_GENERICO
    try:
        analisada = urlparse(limpo)
        esquema = (analisada.scheme or "").lower()
        host = (analisada.hostname or "").lower()
        caminho = analisada.path.rstrip("/")
    except ValueError:
        return ORIGEM_EMAIL_AUTH_GENERICO
    if esquema == "aresta" and host == "app.arestaclimb.com" and caminho == "/auth-callback":
        return ORIGEM_EMAIL_AUTH_APP
    if esquema == "http" and host in ("127.0.0.1", "localhost") and caminho == "/callback":
        return ORIGEM_EMAIL_AUTH_EDITOR
    return ORIGEM_EMAIL_AUTH_GENERICO
