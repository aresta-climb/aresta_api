# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Fonte única canônica de endereçamento de mídia de perfil no Cloudflare R2
(`endereco_midia_perfil`), validação de nome público/associação e catálogo
nacional de clubes, federações e associações de escalada (`catalogo_clubes_associacoes`),
com emissão determinística para Python, Dart e TypeScript em `openapi/generated/`.
"""

from __future__ import annotations

import json
import re
from dataclasses import dataclass
from pathlib import Path

URL_CDN_MIDIA_PERFIL: str = "https://perfil.arestaclimb.com"
NOME_ARQUIVO_AVATAR_PADRAO: str = "avatar.webp"
TAMANHO_AVATAR_PX: int = 512
QUALIDADE_AVATAR_WEBP: int = 80
LIMITE_BYTES_AVATAR_WEBP: int = 524288
LIMITE_CARACTERES_NOME_PUBLICO: int = 50
LIMITE_CARACTERES_CLUBE_ASSOCIACAO: int = 160
OPCAO_NAO_ASSOCIADO: str = "Não sou associado"
OPCAO_OUTRO_CLUBE: str = "Outro"
# Código de erro HTTP 403 devolvido pelo Worker R2 quando a conta está em carência de exclusão (PMA-0036).
CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA: str = "CONTA_EXCLUSAO_AGENDADA"
# Marcador neutro usado exclusivamente ao desvincular eventos técnicos alerta_ativo=false após purga (PMA-0036).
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
    """Valida se `valor` é um NanoID Base62 de exatamente 14 caracteres (sem `\\n` final)."""
    return bool(_REGEX_AUTOR_ID_PUBLICO.fullmatch(valor))


def validar_nome_arquivo_midia_perfil(nome_arquivo: str) -> bool:
    """Valida nome simples `.webp` (`<= 64` caracteres) sem travessia de diretório."""
    return (
        1 <= len(nome_arquivo) <= 64
        and ".." not in nome_arquivo
        and bool(_REGEX_NOME_ARQUIVO_WEBP.fullmatch(nome_arquivo))
    )


def validar_sha256_hex(valor: str) -> bool:
    """Valida digest SHA-256 hexadecimal completo de 64 caracteres."""
    return bool(_REGEX_SHA256_HEX.fullmatch(valor))


def validar_assinatura_webp(dados: bytes | bytearray | memoryview) -> bool:
    """Verifica os magic bytes `RIFF....WEBP` de um container WebP válido."""
    mv = memoryview(dados)
    return len(mv) >= 12 and bytes(mv[0:4]) == b"RIFF" and bytes(mv[8:12]) == b"WEBP"


def _normalizar_origem_base_url(base_url: str) -> tuple[str, str, int]:
    """Valida e normaliza `(scheme, host, porta_efetiva)` da `base_url` (*Fail-Fast*)."""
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
    """Constrói `{autor_id_publico}/{arquivo}` no bucket `aresta-perfil` (*Fail-Fast*)."""
    if not validar_autor_id_publico(autor_id_publico):
        raise ValueError(f"autor_id_publico inválido (esperado NanoID 14c): {autor_id_publico!r}")
    if not validar_nome_arquivo_midia_perfil(arquivo):
        raise ValueError(f"Nome de arquivo de mídia de perfil inválido: {arquivo!r}")
    return f"{autor_id_publico}/{arquivo}"


def construir_prefixo_r2_midia_perfil(autor_id_publico: str) -> str:
    """Constrói o prefixo `{autor_id_publico}/` para limpeza da pasta no bucket `aresta-perfil`."""
    if not validar_autor_id_publico(autor_id_publico):
        raise ValueError(f"autor_id_publico inválido (esperado NanoID 14c): {autor_id_publico!r}")
    return f"{autor_id_publico}/"


def construir_url_publica_midia_perfil(
    autor_id_publico: str,
    sha256_hex: str,
    arquivo: str = NOME_ARQUIVO_AVATAR_PADRAO,
    base_url: str = URL_CDN_MIDIA_PERFIL,
) -> str:
    """Constrói a URL pública imutável `https://perfil.arestaclimb.com/{autor_id_publico}/{arquivo}?v={sha256}`."""
    chave = construir_chave_r2_midia_perfil(autor_id_publico, arquivo)
    if not validar_sha256_hex(sha256_hex):
        raise ValueError(f"Digest sha256 inválido (esperado 64 hex): {sha256_hex!r}")
    base_limpa = base_url.strip().rstrip("/")
    return f"{base_limpa}/{chave}?v={sha256_hex.lower()}"


def extrair_endereco_midia_perfil_de_url(
    url: str,
    base_url: str = URL_CDN_MIDIA_PERFIL,
) -> EnderecoMidiaPerfil | None:
    """Extrai `(autor_id_publico, arquivo, sha256)` exigindo origem exata de `base_url` e cauda bruta."""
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
    """Normaliza e valida o nome público de exibição (`1..50` caracteres, livre)."""
    limpo = valor.strip()
    if not limpo:
        raise ValueError("O nome público de exibição não pode estar vazio.")
    if len(limpo) > LIMITE_CARACTERES_NOME_PUBLICO:
        raise ValueError(
            f"O nome público deve ter no máximo {LIMITE_CARACTERES_NOME_PUBLICO} caracteres."
        )
    return limpo


def normalizar_clube_associacao(valor: str | None) -> str | None:
    """Normaliza o clube/associação opcional (`None` para não associado, `<= 160` chars)."""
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
    """Valida código BCP-47 curto (`^[a-z]{2}(-[A-Za-z0-9]{2,8})?$`, sem underscore nem `\\n`)."""
    return bool(_REGEX_IDIOMA_PREFERIDO.fullmatch(valor))


def normalizar_idioma_preferido(valor: str | None) -> str | None:
    """
    Normaliza `idioma_preferido` em formato BCP-47 curto (`pt`, `pt-BR`, `pt-Latn`):
    - `None` permanece `None`;
    - strings vazias/em branco ou fora do padrão lançam `ValueError` (*Fail-Fast*);
    - subtag primária de 2 letras vai para minúsculas e região de 2 letras para maiúsculas.
    """
    if valor is None:
        return None
    limpo = valor.strip(" \t\r\n")
    partes = limpo.split("-")
    if len(partes) == 1:
        candidato = partes[0].lower()
    elif len(partes) == 2:
        lingua = partes[0].lower()
        subtag = partes[1].upper() if _REGEX_REGIAO_DUAS_LETRAS.fullmatch(partes[1]) else partes[1]
        candidato = f"{lingua}-{subtag}"
    else:
        candidato = ""

    if not validar_idioma_preferido(candidato):
        raise ValueError(
            f"idioma_preferido inválido (esperado BCP-47 curto ex. 'pt' ou 'pt-BR'): {valor!r}"
        )
    return candidato


def _gerar_python_identidade_perfil() -> str:
    itens_py = ",\n".join(
        f"    {json.dumps(item, ensure_ascii=False)}" for item in CATALOGO_CLUBES_ASSOCIACOES_BRASIL
    )
    return f'''# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0
# ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/identidade_perfil.py — NÃO EDITE MANUALMENTE.

from __future__ import annotations

import re
from dataclasses import dataclass

URL_CDN_MIDIA_PERFIL: str = {json.dumps(URL_CDN_MIDIA_PERFIL)}
NOME_ARQUIVO_AVATAR_PADRAO: str = {json.dumps(NOME_ARQUIVO_AVATAR_PADRAO)}
TAMANHO_AVATAR_PX: int = {TAMANHO_AVATAR_PX}
QUALIDADE_AVATAR_WEBP: int = {QUALIDADE_AVATAR_WEBP}
LIMITE_BYTES_AVATAR_WEBP: int = {LIMITE_BYTES_AVATAR_WEBP}
LIMITE_CARACTERES_NOME_PUBLICO: int = {LIMITE_CARACTERES_NOME_PUBLICO}
LIMITE_CARACTERES_CLUBE_ASSOCIACAO: int = {LIMITE_CARACTERES_CLUBE_ASSOCIACAO}
OPCAO_NAO_ASSOCIADO: str = {json.dumps(OPCAO_NAO_ASSOCIADO, ensure_ascii=False)}
OPCAO_OUTRO_CLUBE: str = {json.dumps(OPCAO_OUTRO_CLUBE, ensure_ascii=False)}
CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA: str = {json.dumps(CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA)}
AUTOR_ID_SISTEMA_DESVINCULADO: str = {json.dumps(AUTOR_ID_SISTEMA_DESVINCULADO)}
AUTOR_NOME_SISTEMA_DESVINCULADO: str = {json.dumps(AUTOR_NOME_SISTEMA_DESVINCULADO)}

CATALOGO_CLUBES_ASSOCIACOES_BRASIL: tuple[str, ...] = (
{itens_py},
)

_REGEX_AUTOR_ID_PUBLICO = re.compile(r"^[0-9A-Za-z]{{14}}$")
_REGEX_NOME_ARQUIVO_WEBP = re.compile(r"^[a-z0-9][a-z0-9._-]*\\.webp$")
_REGEX_SHA256_HEX = re.compile(r"^[0-9a-fA-F]{{64}}$")
_REGEX_IDIOMA_PREFERIDO = re.compile(r"^[a-z]{{2}}(-[A-Za-z0-9]{{2,8}})?$")
_REGEX_REGIAO_DUAS_LETRAS = re.compile(r"^[A-Za-z]{{2}}$")
_REGEX_BASE_URL_ORIGEM = re.compile(
    r"^(https?)://([^/?#@\\\\\\s:]+)(?::(\\d{{1,5}}))?/?$",
    re.IGNORECASE,
)
_REGEX_URL_MIDIA_ABSOLUTA = re.compile(
    r"^(https?)://([^/?#@\\\\\\s:]+)(?::(\\d{{1,5}}))?(/[^\\s\\\\#]*)$",
    re.IGNORECASE,
)
_REGEX_CAUDA_MIDIA_PERFIL = re.compile(r"^/([^/?#]+)/([^/?#]+)(?:\\?v=([^&#]+))?$")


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
    limpa = base_url.strip(" \\t")
    match = _REGEX_BASE_URL_ORIGEM.fullmatch(limpa)
    if match is None:
        raise ValueError(
            f"base_url inválida (esperado http(s)://host[:porta] sem userinfo/path): {{base_url!r}}"
        )
    esquema = match.group(1).lower()
    host = match.group(2).lower()
    porta_str = match.group(3)
    porta = int(porta_str) if porta_str is not None else (443 if esquema == "https" else 80)
    if porta < 1 or porta > 65535:
        raise ValueError(f"base_url com porta fora do intervalo 1..65535: {{base_url!r}}")
    return (esquema, host, porta)


def construir_chave_r2_midia_perfil(
    autor_id_publico: str,
    arquivo: str = NOME_ARQUIVO_AVATAR_PADRAO,
) -> str:
    if not validar_autor_id_publico(autor_id_publico):
        raise ValueError(f"autor_id_publico inválido (esperado NanoID 14c): {{autor_id_publico!r}}")
    if not validar_nome_arquivo_midia_perfil(arquivo):
        raise ValueError(f"Nome de arquivo de mídia de perfil inválido: {{arquivo!r}}")
    return f"{{autor_id_publico}}/{{arquivo}}"


def construir_prefixo_r2_midia_perfil(autor_id_publico: str) -> str:
    if not validar_autor_id_publico(autor_id_publico):
        raise ValueError(f"autor_id_publico inválido (esperado NanoID 14c): {{autor_id_publico!r}}")
    return f"{{autor_id_publico}}/"


def construir_url_publica_midia_perfil(
    autor_id_publico: str,
    sha256_hex: str,
    arquivo: str = NOME_ARQUIVO_AVATAR_PADRAO,
    base_url: str = URL_CDN_MIDIA_PERFIL,
) -> str:
    chave = construir_chave_r2_midia_perfil(autor_id_publico, arquivo)
    if not validar_sha256_hex(sha256_hex):
        raise ValueError(f"Digest sha256 inválido (esperado 64 hex): {{sha256_hex!r}}")
    base_limpa = base_url.strip().rstrip("/")
    return f"{{base_limpa}}/{{chave}}?v={{sha256_hex.lower()}}"


def extrair_endereco_midia_perfil_de_url(
    url: str,
    base_url: str = URL_CDN_MIDIA_PERFIL,
) -> EnderecoMidiaPerfil | None:
    origem_esperada = _normalizar_origem_base_url(base_url)
    texto = url.strip(" \\t")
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
            f"O nome público deve ter no máximo {{LIMITE_CARACTERES_NOME_PUBLICO}} caracteres."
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
            f"O clube/associação deve ter no máximo {{LIMITE_CARACTERES_CLUBE_ASSOCIACAO}} caracteres."
        )
    return limpo


def validar_idioma_preferido(valor: str) -> bool:
    return bool(_REGEX_IDIOMA_PREFERIDO.fullmatch(valor))


def normalizar_idioma_preferido(valor: str | None) -> str | None:
    if valor is None:
        return None
    limpo = valor.strip(" \\t\\r\\n")
    partes = limpo.split("-")
    if len(partes) == 1:
        candidato = partes[0].lower()
    elif len(partes) == 2:
        lingua = partes[0].lower()
        subtag = (
            partes[1].upper() if _REGEX_REGIAO_DUAS_LETRAS.fullmatch(partes[1]) else partes[1]
        )
        candidato = f"{{lingua}}-{{subtag}}"
    else:
        candidato = ""
    if not validar_idioma_preferido(candidato):
        raise ValueError(
            f"idioma_preferido inválido (esperado BCP-47 curto ex. 'pt' ou 'pt-BR'): {{valor!r}}"
        )
    return candidato
'''


def _gerar_dart_identidade_perfil() -> str:
    itens_dart = ",\n".join(f"  '{item}'" for item in CATALOGO_CLUBES_ASSOCIACOES_BRASIL)
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/identidade_perfil.py — NÃO EDITE MANUALMENTE.

import 'dart:typed_data';

const String urlCdnMidiaPerfil = '{URL_CDN_MIDIA_PERFIL}';
const String nomeArquivoAvatarPadrao = '{NOME_ARQUIVO_AVATAR_PADRAO}';
const int tamanhoAvatarPx = {TAMANHO_AVATAR_PX};
const int qualidadeAvatarWebp = {QUALIDADE_AVATAR_WEBP};
const int limiteBytesAvatarWebp = {LIMITE_BYTES_AVATAR_WEBP};
const int limiteCaracteresNomePublico = {LIMITE_CARACTERES_NOME_PUBLICO};
const int limiteCaracteresClubeAssociacao = {LIMITE_CARACTERES_CLUBE_ASSOCIACAO};
const String opcaoNaoAssociado = '{OPCAO_NAO_ASSOCIADO}';
const String opcaoOutroClube = '{OPCAO_OUTRO_CLUBE}';
const String codigoErroContaExclusaoAgendada = '{CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA}';
const String autorIdSistemaDesvinculado = '{AUTOR_ID_SISTEMA_DESVINCULADO}';
const String autorNomeSistemaDesvinculado = '{AUTOR_NOME_SISTEMA_DESVINCULADO}';

const List<String> catalogoClubesAssociacoesBrasil = <String>[
{itens_dart},
];

final RegExp _regexAutorIdPublico = RegExp(r'^[0-9A-Za-z]{{14}}$');
final RegExp _regexNomeArquivoWebp = RegExp(r'^[a-z0-9][a-z0-9._-]*\\.webp$');
final RegExp _regexSha256Hex = RegExp(r'^[0-9a-fA-F]{{64}}$');
final RegExp _regexIdiomaPreferido = RegExp(r'^[a-z]{{2}}(-[A-Za-z0-9]{{2,8}})?$');
final RegExp _regexRegiaoDuasLetras = RegExp(r'^[A-Za-z]{{2}}$');
final RegExp _regexEspacosAsciiBordas = RegExp(r'^[ \\t\\r\\n]+|[ \\t\\r\\n]+$');
final RegExp _regexEspacosHorizontaisBordas = RegExp(r'^[ \\t]+|[ \\t]+$');
final RegExp _regexBaseUrlOrigem = RegExp(
  r'^(https?)://([^/?#@\\\\\\s:]+)(?::(\\d{{1,5}}))?/?$',
  caseSensitive: false,
);
final RegExp _regexUrlMidiaAbsoluta = RegExp(
  r'^(https?)://([^/?#@\\\\\\s:]+)(?::(\\d{{1,5}}))?(/[^\\s\\\\#]*)$',
  caseSensitive: false,
);
final RegExp _regexCaudaMidiaPerfil = RegExp(r'^/([^/?#]+)/([^/?#]+)(?:\\?v=([^&#]+))?$');

class EnderecoMidiaPerfil {{
  final String autorIdPublico;
  final String arquivo;
  final String? sha256;

  const EnderecoMidiaPerfil({{
    required this.autorIdPublico,
    required this.arquivo,
    this.sha256,
  }});
}}

bool validarAutorIdPublico(String valor) => _regexAutorIdPublico.hasMatch(valor);

bool validarNomeArquivoMidiaPerfil(String nomeArquivo) =>
    nomeArquivo.isNotEmpty &&
    nomeArquivo.length <= 64 &&
    !nomeArquivo.contains('..') &&
    _regexNomeArquivoWebp.hasMatch(nomeArquivo);

bool validarSha256Hex(String valor) => _regexSha256Hex.hasMatch(valor);

bool validarAssinaturaWebp(Uint8List dados) =>
    dados.length >= 12 &&
    dados[0] == 0x52 &&
    dados[1] == 0x49 &&
    dados[2] == 0x46 &&
    dados[3] == 0x46 &&
    dados[8] == 0x57 &&
    dados[9] == 0x45 &&
    dados[10] == 0x42 &&
    dados[11] == 0x50;

(String, String, int) _normalizarOrigemBaseUrl(String baseUrl) {{
  final limpa = baseUrl.replaceAll(_regexEspacosHorizontaisBordas, '');
  final match = _regexBaseUrlOrigem.firstMatch(limpa);
  if (match == null) {{
    throw ArgumentError.value(
      baseUrl,
      'baseUrl',
      'base_url inválida (esperado http(s)://host[:porta] sem userinfo/path).',
    );
  }}
  final esquema = match.group(1)!.toLowerCase();
  final host = match.group(2)!.toLowerCase();
  final portaStr = match.group(3);
  final porta = portaStr != null ? int.parse(portaStr) : (esquema == 'https' ? 443 : 80);
  if (porta < 1 || porta > 65535) {{
    throw ArgumentError.value(
      baseUrl,
      'baseUrl',
      'base_url com porta fora do intervalo 1..65535.',
    );
  }}
  return (esquema, host, porta);
}}

String construirChaveR2MidiaPerfil(
  String autorIdPublico, [
  String arquivo = nomeArquivoAvatarPadrao,
]) {{
  if (!validarAutorIdPublico(autorIdPublico)) {{
    throw ArgumentError.value(autorIdPublico, 'autorIdPublico', 'Esperado NanoID Base62 de 14 caracteres.');
  }}
  if (!validarNomeArquivoMidiaPerfil(arquivo)) {{
    throw ArgumentError.value(arquivo, 'arquivo', 'Nome de arquivo WebP inválido.');
  }}
  return '$autorIdPublico/$arquivo';
}}

String construirPrefixoR2MidiaPerfil(String autorIdPublico) {{
  if (!validarAutorIdPublico(autorIdPublico)) {{
    throw ArgumentError.value(autorIdPublico, 'autorIdPublico', 'Esperado NanoID Base62 de 14 caracteres.');
  }}
  return '$autorIdPublico/';
}}

String construirUrlPublicaMidiaPerfil(
  String autorIdPublico,
  String sha256Hex, {{
  String arquivo = nomeArquivoAvatarPadrao,
  String baseUrl = urlCdnMidiaPerfil,
}}) {{
  final chave = construirChaveR2MidiaPerfil(autorIdPublico, arquivo);
  if (!validarSha256Hex(sha256Hex)) {{
    throw ArgumentError.value(sha256Hex, 'sha256Hex', 'Esperado digest SHA-256 hex de 64 caracteres.');
  }}
  final baseLimpa = baseUrl.trim().replaceAll(RegExp(r'/+$'), '');
  return '$baseLimpa/$chave?v=${{sha256Hex.toLowerCase()}}';
}}

EnderecoMidiaPerfil? extrairEnderecoMidiaPerfilDeUrl(
  String url, {{
  String baseUrl = urlCdnMidiaPerfil,
}}) {{
  final origemEsperada = _normalizarOrigemBaseUrl(baseUrl);
  final texto = url.replaceAll(_regexEspacosHorizontaisBordas, '');
  final matchUrl = _regexUrlMidiaAbsoluta.firstMatch(texto);
  if (matchUrl == null) return null;
  final esquema = matchUrl.group(1)!.toLowerCase();
  final host = matchUrl.group(2)!.toLowerCase();
  final portaStr = matchUrl.group(3);
  final porta = portaStr != null ? int.parse(portaStr) : (esquema == 'https' ? 443 : 80);
  if (porta < 1 || porta > 65535 || (esquema, host, porta) != origemEsperada) {{
    return null;
  }}
  final cauda = matchUrl.group(4)!;
  final matchCauda = _regexCaudaMidiaPerfil.firstMatch(cauda);
  if (matchCauda == null) return null;
  final autorId = matchCauda.group(1)!;
  final arquivo = matchCauda.group(2)!;
  final versao = matchCauda.group(3);
  if (!validarAutorIdPublico(autorId) || !validarNomeArquivoMidiaPerfil(arquivo)) {{
    return null;
  }}
  if (versao == null) {{
    return EnderecoMidiaPerfil(autorIdPublico: autorId, arquivo: arquivo);
  }}
  if (!validarSha256Hex(versao)) return null;
  return EnderecoMidiaPerfil(
    autorIdPublico: autorId,
    arquivo: arquivo,
    sha256: versao.toLowerCase(),
  );
}}

String validarNomePublicoExibicao(String valor) {{
  final limpo = valor.trim();
  if (limpo.isEmpty) {{
    throw ArgumentError.value(valor, 'valor', 'O nome público de exibição não pode estar vazio.');
  }}
  if (limpo.length > limiteCaracteresNomePublico) {{
    throw ArgumentError.value(
      valor,
      'valor',
      'O nome público deve ter no máximo $limiteCaracteresNomePublico caracteres.',
    );
  }}
  return limpo;
}}

String? normalizarClubeAssociacao(String? valor) {{
  if (valor == null) return null;
  final limpo = valor.trim();
  if (limpo.isEmpty || limpo == opcaoNaoAssociado) return null;
  if (limpo == opcaoOutroClube) {{
    throw ArgumentError.value(valor, 'valor', "Informe o nome do clube ou associação ao selecionar 'Outro'.");
  }}
  if (limpo.length > limiteCaracteresClubeAssociacao) {{
    throw ArgumentError.value(
      valor,
      'valor',
      'O clube/associação deve ter no máximo $limiteCaracteresClubeAssociacao caracteres.',
    );
  }}
  return limpo;
}}

bool validarIdiomaPreferido(String valor) => _regexIdiomaPreferido.hasMatch(valor);

String? normalizarIdiomaPreferido(String? valor) {{
  if (valor == null) return null;
  final limpo = valor.replaceAll(_regexEspacosAsciiBordas, '');
  final partes = limpo.split('-');
  late final String candidato;
  if (partes.length == 1) {{
    candidato = partes[0].toLowerCase();
  }} else if (partes.length == 2) {{
    final lingua = partes[0].toLowerCase();
    final subtag = _regexRegiaoDuasLetras.hasMatch(partes[1])
        ? partes[1].toUpperCase()
        : partes[1];
    candidato = '$lingua-$subtag';
  }} else {{
    candidato = '';
  }}
  if (!validarIdiomaPreferido(candidato)) {{
    throw ArgumentError.value(
      valor,
      'valor',
      'idioma_preferido inválido (esperado BCP-47 curto ex. pt ou pt-BR).',
    );
  }}
  return candidato;
}}
"""


def _gerar_ts_identidade_perfil() -> str:
    itens_ts = ",\n".join(
        f"  {json.dumps(item, ensure_ascii=False)}" for item in CATALOGO_CLUBES_ASSOCIACOES_BRASIL
    )
    return f"""// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/identidade_perfil.py — NÃO EDITE MANUALMENTE.

export const URL_CDN_MIDIA_PERFIL = {json.dumps(URL_CDN_MIDIA_PERFIL)};
export const NOME_ARQUIVO_AVATAR_PADRAO = {json.dumps(NOME_ARQUIVO_AVATAR_PADRAO)};
export const TAMANHO_AVATAR_PX = {TAMANHO_AVATAR_PX};
export const QUALIDADE_AVATAR_WEBP = {QUALIDADE_AVATAR_WEBP};
export const LIMITE_BYTES_AVATAR_WEBP = {LIMITE_BYTES_AVATAR_WEBP};
export const LIMITE_CARACTERES_NOME_PUBLICO = {LIMITE_CARACTERES_NOME_PUBLICO};
export const LIMITE_CARACTERES_CLUBE_ASSOCIACAO = {LIMITE_CARACTERES_CLUBE_ASSOCIACAO};
export const OPCAO_NAO_ASSOCIADO = {json.dumps(OPCAO_NAO_ASSOCIADO, ensure_ascii=False)};
export const OPCAO_OUTRO_CLUBE = {json.dumps(OPCAO_OUTRO_CLUBE, ensure_ascii=False)};
export const CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA = {json.dumps(CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA)};
export const AUTOR_ID_SISTEMA_DESVINCULADO = {json.dumps(AUTOR_ID_SISTEMA_DESVINCULADO)};
export const AUTOR_NOME_SISTEMA_DESVINCULADO = {json.dumps(AUTOR_NOME_SISTEMA_DESVINCULADO)};

export const CATALOGO_CLUBES_ASSOCIACOES_BRASIL: readonly string[] = [
{itens_ts},
] as const;

const REGEX_AUTOR_ID_PUBLICO = /^[0-9A-Za-z]{{14}}$/;
const REGEX_NOME_ARQUIVO_WEBP = /^[a-z0-9][a-z0-9._-]*\\.webp$/;
const REGEX_SHA256_HEX = /^[0-9a-fA-F]{{64}}$/;
const REGEX_IDIOMA_PREFERIDO = /^[a-z]{{2}}(-[A-Za-z0-9]{{2,8}})?$/;
const REGEX_REGIAO_DUAS_LETRAS = /^[A-Za-z]{{2}}$/;
const REGEX_ESPACOS_ASCII_BORDAS = /^[ \\t\\r\\n]+|[ \\t\\r\\n]+$/g;
const REGEX_ESPACOS_HORIZONTAIS_BORDAS = /^[ \\t]+|[ \\t]+$/g;
const REGEX_BASE_URL_ORIGEM = /^(https?):\\/\\/([^/?#@\\\\\\s:]+)(?::(\\d{{1,5}}))?\\/?$/i;
const REGEX_URL_MIDIA_ABSOLUTA = /^(https?):\\/\\/([^/?#@\\\\\\s:]+)(?::(\\d{{1,5}}))?(\\/[^\\s\\\\#]*)$/i;
const REGEX_CAUDA_MIDIA_PERFIL = /^\\/([^/?#]+)\\/([^/?#]+)(?:\\?v=([^&#]+))?$/;

export interface EnderecoMidiaPerfil {{
  autor_id_publico: string;
  arquivo: string;
  sha256: string | null;
}}

export function validarAutorIdPublico(valor: string): boolean {{
  return REGEX_AUTOR_ID_PUBLICO.test(valor);
}}

export function validarNomeArquivoMidiaPerfil(nomeArquivo: string): boolean {{
  return (
    nomeArquivo.length >= 1 &&
    nomeArquivo.length <= 64 &&
    !nomeArquivo.includes("..") &&
    REGEX_NOME_ARQUIVO_WEBP.test(nomeArquivo)
  );
}}

export function validarSha256Hex(valor: string): boolean {{
  return REGEX_SHA256_HEX.test(valor);
}}

export function validarAssinaturaWebp(dados: Uint8Array): boolean {{
  return (
    dados.byteLength >= 12 &&
    dados[0] === 0x52 &&
    dados[1] === 0x49 &&
    dados[2] === 0x46 &&
    dados[3] === 0x46 &&
    dados[8] === 0x57 &&
    dados[9] === 0x45 &&
    dados[10] === 0x42 &&
    dados[11] === 0x50
  );
}}

function normalizarOrigemBaseUrl(baseUrl: string): [string, string, number] {{
  const limpa = baseUrl.replace(REGEX_ESPACOS_HORIZONTAIS_BORDAS, "");
  const match = REGEX_BASE_URL_ORIGEM.exec(limpa);
  if (!match) {{
    throw new Error(
      `base_url inválida (esperado http(s)://host[:porta] sem userinfo/path): ${{baseUrl}}`,
    );
  }}
  const esquema = match[1].toLowerCase();
  const host = match[2].toLowerCase();
  const portaStr = match[3];
  const porta = portaStr !== undefined ? Number(portaStr) : (esquema === "https" ? 443 : 80);
  if (porta < 1 || porta > 65535) {{
    throw new Error(`base_url com porta fora do intervalo 1..65535: ${{baseUrl}}`);
  }}
  return [esquema, host, porta];
}}

export function construirChaveR2MidiaPerfil(
  autorIdPublico: string,
  arquivo: string = NOME_ARQUIVO_AVATAR_PADRAO,
): string {{
  if (!validarAutorIdPublico(autorIdPublico)) {{
    throw new Error(`autor_id_publico inválido (esperado NanoID 14c): ${{autorIdPublico}}`);
  }}
  if (!validarNomeArquivoMidiaPerfil(arquivo)) {{
    throw new Error(`Nome de arquivo de mídia de perfil inválido: ${{arquivo}}`);
  }}
  return `${{autorIdPublico}}/${{arquivo}}`;
}}

export function construirPrefixoR2MidiaPerfil(autorIdPublico: string): string {{
  if (!validarAutorIdPublico(autorIdPublico)) {{
    throw new Error(`autor_id_publico inválido (esperado NanoID 14c): ${{autorIdPublico}}`);
  }}
  return `${{autorIdPublico}}/`;
}}

export function construirUrlPublicaMidiaPerfil(
  autorIdPublico: string,
  sha256Hex: string,
  arquivo: string = NOME_ARQUIVO_AVATAR_PADRAO,
  baseUrl: string = URL_CDN_MIDIA_PERFIL,
): string {{
  const chave = construirChaveR2MidiaPerfil(autorIdPublico, arquivo);
  if (!validarSha256Hex(sha256Hex)) {{
    throw new Error(`Digest sha256 inválido (esperado 64 hex): ${{sha256Hex}}`);
  }}
  const baseLimpa = baseUrl.trim().replace(/\\/+$/, "");
  return `${{baseLimpa}}/${{chave}}?v=${{sha256Hex.toLowerCase()}}`;
}}

export function extrairEnderecoMidiaPerfilDeUrl(
  url: string,
  baseUrl: string = URL_CDN_MIDIA_PERFIL,
): EnderecoMidiaPerfil | null {{
  const [esquemaEsperado, hostEsperado, portaEsperada] = normalizarOrigemBaseUrl(baseUrl);
  const texto = url.replace(REGEX_ESPACOS_HORIZONTAIS_BORDAS, "");
  const matchUrl = REGEX_URL_MIDIA_ABSOLUTA.exec(texto);
  if (!matchUrl) return null;
  const esquema = matchUrl[1].toLowerCase();
  const host = matchUrl[2].toLowerCase();
  const portaStr = matchUrl[3];
  const porta = portaStr !== undefined ? Number(portaStr) : (esquema === "https" ? 443 : 80);
  if (
    porta < 1 ||
    porta > 65535 ||
    esquema !== esquemaEsperado ||
    host !== hostEsperado ||
    porta !== portaEsperada
  ) {{
    return null;
  }}
  const matchCauda = REGEX_CAUDA_MIDIA_PERFIL.exec(matchUrl[4]);
  if (!matchCauda) return null;
  const [, autorId, arquivo, versao] = matchCauda;
  if (!validarAutorIdPublico(autorId) || !validarNomeArquivoMidiaPerfil(arquivo)) {{
    return null;
  }}
  if (versao === undefined) {{
    return {{ autor_id_publico: autorId, arquivo, sha256: null }};
  }}
  if (!validarSha256Hex(versao)) return null;
  return {{
    autor_id_publico: autorId,
    arquivo,
    sha256: versao.toLowerCase(),
  }};
}}

export function validarNomePublicoExibicao(valor: string): string {{
  const limpo = valor.trim();
  if (!limpo) {{
    throw new Error("O nome público de exibição não pode estar vazio.");
  }}
  if (limpo.length > LIMITE_CARACTERES_NOME_PUBLICO) {{
    throw new Error(
      `O nome público deve ter no máximo ${{LIMITE_CARACTERES_NOME_PUBLICO}} caracteres.`,
    );
  }}
  return limpo;
}}

export function normalizarClubeAssociacao(valor: string | null | undefined): string | null {{
  if (valor === null || valor === undefined) return null;
  const limpo = valor.trim();
  if (!limpo || limpo === OPCAO_NAO_ASSOCIADO) return null;
  if (limpo === OPCAO_OUTRO_CLUBE) {{
    throw new Error("Informe o nome do clube ou associação ao selecionar 'Outro'.");
  }}
  if (limpo.length > LIMITE_CARACTERES_CLUBE_ASSOCIACAO) {{
    throw new Error(
      `O clube/associação deve ter no máximo ${{LIMITE_CARACTERES_CLUBE_ASSOCIACAO}} caracteres.`,
    );
  }}
  return limpo;
}}

export function validarIdiomaPreferido(valor: string): boolean {{
  return REGEX_IDIOMA_PREFERIDO.test(valor);
}}

export function normalizarIdiomaPreferido(valor: string | null | undefined): string | null {{
  if (valor === null || valor === undefined) return null;
  const limpo = valor.replace(REGEX_ESPACOS_ASCII_BORDAS, "");
  const partes = limpo.split("-");
  let candidato: string;
  if (partes.length === 1) {{
    candidato = partes[0].toLowerCase();
  }} else if (partes.length === 2) {{
    const lingua = partes[0].toLowerCase();
    const subtag = REGEX_REGIAO_DUAS_LETRAS.test(partes[1])
      ? partes[1].toUpperCase()
      : partes[1];
    candidato = `${{lingua}}-${{subtag}}`;
  }} else {{
    candidato = "";
  }}
  if (!validarIdiomaPreferido(candidato)) {{
    throw new Error(
      `idioma_preferido inválido (esperado BCP-47 curto ex. 'pt' ou 'pt-BR'): ${{valor}}`,
    );
  }}
  return candidato;
}}
"""


def emitir_modulos_identidade_perfil(diretorio_saida: Path) -> list[Path]:
    """Emite `identidade_perfil.{py,dart,ts}` dentro de `diretorio_saida/{python,dart,ts}/`."""
    dir_py = diretorio_saida / "python"
    dir_dart = diretorio_saida / "dart"
    dir_ts = diretorio_saida / "ts"
    dir_py.mkdir(parents=True, exist_ok=True)
    dir_dart.mkdir(parents=True, exist_ok=True)
    dir_ts.mkdir(parents=True, exist_ok=True)

    arq_py = dir_py / "identidade_perfil.py"
    arq_dart = dir_dart / "identidade_perfil.dart"
    arq_ts = dir_ts / "identidade_perfil.ts"

    arq_py.write_text(_gerar_python_identidade_perfil(), encoding="utf-8")
    arq_dart.write_text(_gerar_dart_identidade_perfil(), encoding="utf-8")
    arq_ts.write_text(_gerar_ts_identidade_perfil(), encoding="utf-8")
    return [arq_py, arq_dart, arq_ts]
