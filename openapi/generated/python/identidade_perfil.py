# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/identidade_perfil.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

import re
from dataclasses import dataclass

URL_CDN_MIDIA_PERFIL: str = "https://perfil.arestaclimb.com"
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
_REGEX_BASE_URL_ORIGEM = re.compile(
    r"^(https?)://([^/?#@\\\s:]+)(?::(\d{1,5}))?/?$",
    re.IGNORECASE,
)
_REGEX_URL_MIDIA_ABSOLUTA = re.compile(
    r"^(https?)://([^/?#@\\\s:]+)(?::(\d{1,5}))?(/[^\s\\#]*)$",
    re.IGNORECASE,
)
_REGEX_CAUDA_MIDIA_PERFIL = re.compile(r"^/([^/?#]+)/([^/?#]+)(?:\?v=([^&#]+))?$")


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


def _normalizar_origem_base_url(base_url: str) -> tuple[str, str, int]:
    limpa = base_url.strip(" \t")
    match = _REGEX_BASE_URL_ORIGEM.fullmatch(limpa)
    if match is None:
        raise ValueError(
            f"base_url inválida (esperado http(s)://host[:porta] sem userinfo/path): {base_url!r}"
        )
    esquema = match.group(1).lower()
    host = match.group(2).lower()
    porta_str = match.group(3)
    porta = int(porta_str) if porta_str is not None else (443 if esquema == "https" else 80)
    if porta < 1 or porta > 65535:
        raise ValueError(f"base_url com porta fora do intervalo 1..65535: {base_url!r}")
    return (esquema, host, porta)


def construir_chave_r2_midia_perfil(
    autor_id_publico: str,
    arquivo: str = NOME_ARQUIVO_AVATAR_PADRAO,
) -> str:
    if not validar_autor_id_publico(autor_id_publico):
        raise ValueError(f"autor_id_publico inválido (esperado NanoID 14c): {autor_id_publico!r}")
    if not validar_nome_arquivo_midia_perfil(arquivo):
        raise ValueError(f"Nome de arquivo de mídia de perfil inválido: {arquivo!r}")
    return f"{autor_id_publico}/{arquivo}"


def construir_prefixo_r2_midia_perfil(autor_id_publico: str) -> str:
    if not validar_autor_id_publico(autor_id_publico):
        raise ValueError(f"autor_id_publico inválido (esperado NanoID 14c): {autor_id_publico!r}")
    return f"{autor_id_publico}/"


def construir_url_publica_midia_perfil(
    autor_id_publico: str,
    sha256_hex: str,
    arquivo: str = NOME_ARQUIVO_AVATAR_PADRAO,
    base_url: str = URL_CDN_MIDIA_PERFIL,
) -> str:
    chave = construir_chave_r2_midia_perfil(autor_id_publico, arquivo)
    if not validar_sha256_hex(sha256_hex):
        raise ValueError(f"Digest sha256 inválido (esperado 64 hex): {sha256_hex!r}")
    base_limpa = base_url.strip().rstrip("/")
    return f"{base_limpa}/{chave}?v={sha256_hex.lower()}"


def extrair_endereco_midia_perfil_de_url(
    url: str,
    base_url: str = URL_CDN_MIDIA_PERFIL,
) -> EnderecoMidiaPerfil | None:
    origem_esperada = _normalizar_origem_base_url(base_url)
    texto = url.strip(" \t")
    match_url = _REGEX_URL_MIDIA_ABSOLUTA.fullmatch(texto)
    if match_url is None:
        return None
    esquema = match_url.group(1).lower()
    host = match_url.group(2).lower()
    porta_str = match_url.group(3)
    porta = int(porta_str) if porta_str is not None else (443 if esquema == "https" else 80)
    if porta < 1 or porta > 65535 or (esquema, host, porta) != origem_esperada:
        return None
    cauda = match_url.group(4)
    match_cauda = _REGEX_CAUDA_MIDIA_PERFIL.fullmatch(cauda)
    if match_cauda is None:
        return None
    autor_id, arquivo, versao = match_cauda.group(1), match_cauda.group(2), match_cauda.group(3)
    if not validar_autor_id_publico(autor_id) or not validar_nome_arquivo_midia_perfil(arquivo):
        return None
    if versao is None:
        return EnderecoMidiaPerfil(autor_id_publico=autor_id, arquivo=arquivo, sha256=None)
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
