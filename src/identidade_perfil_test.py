# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Testes orientados a comportamento para `aresta_api/src/identidade_perfil.py` e
seus artefatos multi-linguagem gerados (`identidade_perfil.{py,dart,ts}`).
"""

from __future__ import annotations

import shutil
import subprocess
from pathlib import Path

import pytest

from .identidade_perfil import (
    CATALOGO_CLUBES_ASSOCIACOES_BRASIL,
    LIMITE_BYTES_AVATAR_WEBP,
    LIMITE_CARACTERES_CLUBE_ASSOCIACAO,
    LIMITE_CARACTERES_NOME_PUBLICO,
    NOME_ARQUIVO_AVATAR_PADRAO,
    OPCAO_NAO_ASSOCIADO,
    OPCAO_OUTRO_CLUBE,
    QUALIDADE_AVATAR_WEBP,
    TAMANHO_AVATAR_PX,
    URL_CDN_SERVING_PERFIL,
    EnderecoMidiaPerfil,
    construir_chave_r2_midia_perfil,
    construir_prefixo_r2_midia_perfil,
    construir_url_publica_midia_perfil,
    emitir_modulos_identidade_perfil,
    extrair_endereco_midia_perfil_de_url,
    normalizar_clube_associacao,
    validar_assinatura_webp,
    validar_autor_id_publico,
    validar_nome_arquivo_midia_perfil,
    validar_nome_publico_exibicao,
    validar_sha256_hex,
)

UID_VALIDO = "hv7YWgTBQGyWOX"
SHA256_VALIDO = "A1B2C3D4" * 8
BYTES_WEBP_MINIMO = b"RIFF\x24\x00\x00\x00WEBPVP8 "


def test_constantes_canonicas_midia_e_catalogo_clubes_brasil() -> None:
    assert URL_CDN_SERVING_PERFIL == "https://serving.arestaclimb.com"
    assert NOME_ARQUIVO_AVATAR_PADRAO == "avatar.webp"
    assert TAMANHO_AVATAR_PX == 512
    assert QUALIDADE_AVATAR_WEBP == 80
    assert LIMITE_BYTES_AVATAR_WEBP == 524288
    assert LIMITE_CARACTERES_NOME_PUBLICO == 50
    assert LIMITE_CARACTERES_CLUBE_ASSOCIACAO == 160
    assert OPCAO_NAO_ASSOCIADO == "Não sou associado"
    assert OPCAO_OUTRO_CLUBE == "Outro"
    assert any(c.startswith("CBME ") for c in CATALOGO_CLUBES_ASSOCIACOES_BRASIL)
    assert any(c.startswith("FEMEMG ") for c in CATALOGO_CLUBES_ASSOCIACOES_BRASIL)
    assert any(c.startswith("FEMERJ ") for c in CATALOGO_CLUBES_ASSOCIACOES_BRASIL)
    assert all(
        len(c) <= LIMITE_CARACTERES_CLUBE_ASSOCIACAO for c in CATALOGO_CLUBES_ASSOCIACOES_BRASIL
    )


def test_validacao_autor_id_publico_arquivo_sha256_e_magic_bytes_webp() -> None:
    assert validar_autor_id_publico(UID_VALIDO) is True
    assert validar_autor_id_publico("curto") is False
    assert validar_autor_id_publico("hv7YWgTBQGyWO_") is False

    assert validar_nome_arquivo_midia_perfil("avatar.webp") is True
    assert validar_nome_arquivo_midia_perfil("capa_perfil-1.webp") is True
    assert validar_nome_arquivo_midia_perfil("../avatar.webp") is False
    assert validar_nome_arquivo_midia_perfil("a..b.webp") is False
    assert validar_nome_arquivo_midia_perfil("avatar.png") is False
    assert validar_nome_arquivo_midia_perfil("a" * 65 + ".webp") is False

    assert validar_sha256_hex(SHA256_VALIDO) is True
    assert validar_sha256_hex(SHA256_VALIDO.lower()) is True
    assert validar_sha256_hex("abc123") is False
    assert validar_sha256_hex("z" * 64) is False

    assert validar_assinatura_webp(BYTES_WEBP_MINIMO) is True
    assert validar_assinatura_webp(b"RIFF\x00\x00") is False
    assert validar_assinatura_webp(b"\x89PNG\r\n\x1a\n\x00\x00\x00\r") is False


def test_construir_chaves_prefixo_e_url_publica_midia_perfil_com_fail_fast() -> None:
    assert construir_chave_r2_midia_perfil(UID_VALIDO) == f"perfil/{UID_VALIDO}/avatar.webp"
    assert construir_prefixo_r2_midia_perfil(UID_VALIDO) == f"perfil/{UID_VALIDO}/"

    url = construir_url_publica_midia_perfil(
        UID_VALIDO,
        SHA256_VALIDO,
        base_url="https://serving.arestaclimb.com/",
    )
    assert (
        url
        == f"https://serving.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO.lower()}"
    )

    with pytest.raises(ValueError, match="autor_id_publico"):
        construir_chave_r2_midia_perfil("invalido")

    with pytest.raises(ValueError, match="autor_id_publico"):
        construir_prefixo_r2_midia_perfil("invalido")

    with pytest.raises(ValueError, match="arquivo"):
        construir_chave_r2_midia_perfil(UID_VALIDO, "../escape.webp")

    with pytest.raises(ValueError, match="sha256"):
        construir_url_publica_midia_perfil(UID_VALIDO, "invalido")


def test_extrair_endereco_midia_perfil_de_url() -> None:
    url = f"https://serving.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}"
    extraido = extrair_endereco_midia_perfil_de_url(url)
    assert extraido == EnderecoMidiaPerfil(
        autor_id_publico=UID_VALIDO,
        arquivo="avatar.webp",
        sha256=SHA256_VALIDO.lower(),
    )

    sem_v = extrair_endereco_midia_perfil_de_url(
        f"https://serving.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp"
    )
    assert sem_v == EnderecoMidiaPerfil(
        autor_id_publico=UID_VALIDO,
        arquivo="avatar.webp",
        sha256=None,
    )

    assert extrair_endereco_midia_perfil_de_url("") is None
    assert (
        extrair_endereco_midia_perfil_de_url("https://serving.arestaclimb.com/v4/indice.binarypb")
        is None
    )
    assert (
        extrair_endereco_midia_perfil_de_url(
            "https://serving.arestaclimb.com/perfil/curto/avatar.webp"
        )
        is None
    )
    assert (
        extrair_endereco_midia_perfil_de_url(
            f"https://serving.arestaclimb.com/perfil/{UID_VALIDO}/avatar.png"
        )
        is None
    )
    assert (
        extrair_endereco_midia_perfil_de_url(
            f"https://serving.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp?v=curto"
        )
        is None
    )


def test_validacao_nome_publico_e_normalizacao_clube_associacao() -> None:
    assert validar_nome_publico_exibicao("  Tonico  ") == "Tonico"
    assert validar_nome_publico_exibicao("Renato Utsch") == "Renato Utsch"

    with pytest.raises(ValueError, match="vazio"):
        validar_nome_publico_exibicao("   ")

    with pytest.raises(ValueError, match="50"):
        validar_nome_publico_exibicao("A" * 51)

    assert normalizar_clube_associacao(None) is None
    assert normalizar_clube_associacao("   ") is None
    assert normalizar_clube_associacao(OPCAO_NAO_ASSOCIADO) is None
    assert normalizar_clube_associacao(
        "  FEMEMG — Federação de Montanhismo e Escalada de Minas Gerais  "
    ) == ("FEMEMG — Federação de Montanhismo e Escalada de Minas Gerais")

    with pytest.raises(ValueError, match="Outro"):
        normalizar_clube_associacao(OPCAO_OUTRO_CLUBE)

    with pytest.raises(ValueError, match="160"):
        normalizar_clube_associacao("C" * 161)


def test_emissao_e_execucao_real_python_dart_e_typescript(tmp_path: Path) -> None:
    arquivos = emitir_modulos_identidade_perfil(tmp_path)
    assert len(arquivos) == 3
    arq_py = tmp_path / "python" / "identidade_perfil.py"
    arq_dart = tmp_path / "dart" / "identidade_perfil.dart"
    arq_ts = tmp_path / "ts" / "identidade_perfil.ts"
    assert arq_py.exists()
    assert arq_dart.exists()
    assert arq_ts.exists()

    # 1. Executa o módulo Python gerado isoladamente
    ns_py: dict[str, object] = {}
    exec(compile(arq_py.read_text(encoding="utf-8"), str(arq_py), "exec"), ns_py)
    fn_url_py = ns_py["construir_url_publica_midia_perfil"]
    assert callable(fn_url_py)
    assert fn_url_py(UID_VALIDO, SHA256_VALIDO) == (
        f"https://serving.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO.lower()}"
    )

    # 2. Executa o módulo Dart gerado na VM do Dart
    binario_dart = shutil.which("dart")
    if binario_dart:
        arq_main_dart = tmp_path / "dart" / "verificar_identidade.dart"
        arq_main_dart.write_text(
            f"""
import 'dart:typed_data';
import 'identidade_perfil.dart';

void main() {{
  if (!validarAutorIdPublico('{UID_VALIDO}') || validarAutorIdPublico('curto')) {{
    throw StateError('Falha validarAutorIdPublico');
  }}
  if (!validarNomeArquivoMidiaPerfil('avatar.webp') || validarNomeArquivoMidiaPerfil('../a.webp')) {{
    throw StateError('Falha validarNomeArquivoMidiaPerfil');
  }}
  final webp = Uint8List.fromList(<int>[0x52,0x49,0x46,0x46,0,0,0,0,0x57,0x45,0x42,0x50]);
  if (!validarAssinaturaWebp(webp) || validarAssinaturaWebp(Uint8List(4))) {{
    throw StateError('Falha validarAssinaturaWebp');
  }}
  final chave = construirChaveR2MidiaPerfil('{UID_VALIDO}');
  if (chave != 'perfil/{UID_VALIDO}/avatar.webp') throw StateError('Chave incorreta');
  final prefixo = construirPrefixoR2MidiaPerfil('{UID_VALIDO}');
  if (prefixo != 'perfil/{UID_VALIDO}/') throw StateError('Prefixo incorreto');
  final url = construirUrlPublicaMidiaPerfil('{UID_VALIDO}', '{SHA256_VALIDO}');
  final extraido = extrairEnderecoMidiaPerfilDeUrl(url);
  if (extraido == null || extraido.autorIdPublico != '{UID_VALIDO}' || extraido.sha256 != '{SHA256_VALIDO.lower()}') {{
    throw StateError('Extração incorreta');
  }}
  if (validarNomePublicoExibicao('  Tonico ') != 'Tonico') throw StateError('Nome incorreto');
  if (normalizarClubeAssociacao(opcaoNaoAssociado) != null) throw StateError('Clube nulo esperado');
  if (catalogoClubesAssociacoesBrasil.isEmpty) throw StateError('Catálogo vazio');
}}
""",
            encoding="utf-8",
        )
        res_dart = subprocess.run(
            [binario_dart, "run", str(arq_main_dart)],
            capture_output=True,
            text=True,
            check=False,
        )
        assert res_dart.returncode == 0, f"Erro no Dart: {res_dart.stderr}\n{res_dart.stdout}"

    # 3. Executa o módulo TypeScript gerado no Deno
    binario_deno = shutil.which("deno")
    if binario_deno:
        arq_main_ts = tmp_path / "ts" / "verificar_identidade.ts"
        arq_main_ts.write_text(
            f"""
import {{
  CATALOGO_CLUBES_ASSOCIACOES_BRASIL,
  OPCAO_NAO_ASSOCIADO,
  construirChaveR2MidiaPerfil,
  construirPrefixoR2MidiaPerfil,
  construirUrlPublicaMidiaPerfil,
  extrairEnderecoMidiaPerfilDeUrl,
  normalizarClubeAssociacao,
  validarAssinaturaWebp,
  validarAutorIdPublico,
  validarNomeArquivoMidiaPerfil,
  validarNomePublicoExibicao,
}} from "./identidade_perfil.ts";

if (!validarAutorIdPublico("{UID_VALIDO}") || validarAutorIdPublico("curto")) {{
  throw new Error("Falha validarAutorIdPublico");
}}
if (!validarNomeArquivoMidiaPerfil("avatar.webp") || validarNomeArquivoMidiaPerfil("../a.webp")) {{
  throw new Error("Falha validarNomeArquivoMidiaPerfil");
}}
const webp = new Uint8Array([0x52,0x49,0x46,0x46,0,0,0,0,0x57,0x45,0x42,0x50]);
if (!validarAssinaturaWebp(webp) || validarAssinaturaWebp(new Uint8Array(4))) {{
  throw new Error("Falha validarAssinaturaWebp");
}}
if (construirChaveR2MidiaPerfil("{UID_VALIDO}") !== "perfil/{UID_VALIDO}/avatar.webp") {{
  throw new Error("Chave incorreta");
}}
if (construirPrefixoR2MidiaPerfil("{UID_VALIDO}") !== "perfil/{UID_VALIDO}/") {{
  throw new Error("Prefixo incorreto");
}}
const url = construirUrlPublicaMidiaPerfil("{UID_VALIDO}", "{SHA256_VALIDO}");
const extraido = extrairEnderecoMidiaPerfilDeUrl(url);
if (!extraido || extraido.autor_id_publico !== "{UID_VALIDO}" || extraido.sha256 !== "{SHA256_VALIDO.lower()}") {{
  throw new Error("Extração incorreta");
}}
if (validarNomePublicoExibicao("  Tonico ") !== "Tonico") throw new Error("Nome incorreto");
if (normalizarClubeAssociacao(OPCAO_NAO_ASSOCIADO) !== null) throw new Error("Clube nulo esperado");
if (CATALOGO_CLUBES_ASSOCIACOES_BRASIL.length === 0) throw new Error("Catálogo vazio");
""",
            encoding="utf-8",
        )
        res_deno = subprocess.run(
            [binario_deno, "run", str(arq_main_ts)],
            capture_output=True,
            text=True,
            check=False,
        )
        assert res_deno.returncode == 0, f"Erro no Deno: {res_deno.stderr}\n{res_deno.stdout}"
