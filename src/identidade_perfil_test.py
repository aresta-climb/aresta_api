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

from . import identidade_perfil as modulo_identidade
from .identidade_perfil import (
    AUTOR_ID_SISTEMA_DESVINCULADO,
    AUTOR_NOME_SISTEMA_DESVINCULADO,
    CATALOGO_CLUBES_ASSOCIACOES_BRASIL,
    CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA,
    LIMITE_BYTES_AVATAR_WEBP,
    LIMITE_CARACTERES_CLUBE_ASSOCIACAO,
    LIMITE_CARACTERES_NOME_PUBLICO,
    NOME_ARQUIVO_AVATAR_PADRAO,
    OPCAO_NAO_ASSOCIADO,
    OPCAO_OUTRO_CLUBE,
    QUALIDADE_AVATAR_WEBP,
    TAMANHO_AVATAR_PX,
    URL_CDN_MIDIA_PERFIL,
    EnderecoMidiaPerfil,
    construir_chave_r2_midia_perfil,
    construir_prefixo_r2_midia_perfil,
    construir_url_publica_midia_perfil,
    emitir_modulos_identidade_perfil,
    extrair_endereco_midia_perfil_de_url,
    normalizar_clube_associacao,
    normalizar_idioma_preferido,
    validar_assinatura_webp,
    validar_autor_id_publico,
    validar_idioma_preferido,
    validar_nome_arquivo_midia_perfil,
    validar_nome_publico_exibicao,
    validar_sha256_hex,
)

UID_VALIDO = "hv7YWgTBQGyWOX"
SHA256_VALIDO = "A1B2C3D4" * 8
BYTES_WEBP_MINIMO = b"RIFF\x24\x00\x00\x00WEBPVP8 "


def test_constantes_canonicas_midia_e_catalogo_clubes_brasil() -> None:
    assert URL_CDN_MIDIA_PERFIL == "https://perfil.arestaclimb.com"
    assert not hasattr(modulo_identidade, "URL_CDN_SERVING_PERFIL")
    assert not hasattr(modulo_identidade, "PREFIXO_PASTA_MIDIA_PERFIL")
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
    assert CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA == "CONTA_EXCLUSAO_AGENDADA"
    assert AUTOR_ID_SISTEMA_DESVINCULADO == "00000000000000"
    assert AUTOR_NOME_SISTEMA_DESVINCULADO == "Sistema"
    assert validar_autor_id_publico(AUTOR_ID_SISTEMA_DESVINCULADO) is True


def test_validacao_autor_id_publico_arquivo_sha256_e_magic_bytes_webp() -> None:
    assert validar_autor_id_publico(UID_VALIDO) is True
    assert validar_autor_id_publico(f"{UID_VALIDO}\n") is False
    assert validar_autor_id_publico("curto") is False
    assert validar_autor_id_publico("hv7YWgTBQGyWO_") is False

    assert validar_nome_arquivo_midia_perfil("avatar.webp") is True
    assert validar_nome_arquivo_midia_perfil("avatar.webp\n") is False
    assert validar_nome_arquivo_midia_perfil("capa_perfil-1.webp") is True
    assert validar_nome_arquivo_midia_perfil("../avatar.webp") is False
    assert validar_nome_arquivo_midia_perfil("a..b.webp") is False
    assert validar_nome_arquivo_midia_perfil("avatar.png") is False
    assert validar_nome_arquivo_midia_perfil("a" * 65 + ".webp") is False

    assert validar_sha256_hex(SHA256_VALIDO) is True
    assert validar_sha256_hex(SHA256_VALIDO.lower()) is True
    assert validar_sha256_hex(f"{SHA256_VALIDO}\n") is False
    assert validar_sha256_hex("abc123") is False
    assert validar_sha256_hex("z" * 64) is False

    assert validar_assinatura_webp(BYTES_WEBP_MINIMO) is True
    assert validar_assinatura_webp(b"RIFF\x00\x00") is False
    assert validar_assinatura_webp(b"\x89PNG\r\n\x1a\n\x00\x00\x00\r") is False


def test_construir_chaves_prefixo_e_url_publica_midia_perfil_com_fail_fast() -> None:
    assert construir_chave_r2_midia_perfil(UID_VALIDO) == f"{UID_VALIDO}/avatar.webp"
    assert construir_prefixo_r2_midia_perfil(UID_VALIDO) == f"{UID_VALIDO}/"

    url = construir_url_publica_midia_perfil(
        UID_VALIDO,
        SHA256_VALIDO,
        base_url="https://perfil.arestaclimb.com/",
    )
    assert (
        url == f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO.lower()}"
    )

    with pytest.raises(ValueError, match="autor_id_publico"):
        construir_chave_r2_midia_perfil("invalido")

    with pytest.raises(ValueError, match="autor_id_publico"):
        construir_prefixo_r2_midia_perfil("invalido")

    with pytest.raises(ValueError, match="arquivo"):
        construir_chave_r2_midia_perfil(UID_VALIDO, "../escape.webp")

    with pytest.raises(ValueError, match="sha256"):
        construir_url_publica_midia_perfil(UID_VALIDO, "invalido")


def test_extrair_endereco_midia_perfil_de_url_valida_origem_e_cauda_bruta() -> None:
    url = f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}"
    assert extrair_endereco_midia_perfil_de_url(url) == EnderecoMidiaPerfil(
        autor_id_publico=UID_VALIDO,
        arquivo="avatar.webp",
        sha256=SHA256_VALIDO.lower(),
    )

    assert extrair_endereco_midia_perfil_de_url(
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp"
    ) == EnderecoMidiaPerfil(
        autor_id_publico=UID_VALIDO,
        arquivo="avatar.webp",
        sha256=None,
    )

    # Host em maiúsculas e porta padrão implícita/explícita são equivalentes
    assert extrair_endereco_midia_perfil_de_url(
        f"HTTPS://PERFIL.ARESTACLIMB.COM:443/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}"
    ) == EnderecoMidiaPerfil(
        autor_id_publico=UID_VALIDO,
        arquivo="avatar.webp",
        sha256=SHA256_VALIDO.lower(),
    )

    # Base customizada local (ex.: servidor de Smoke CI)
    assert extrair_endereco_midia_perfil_de_url(
        f"http://127.0.0.1:8080/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}",
        base_url="http://127.0.0.1:8080/",
    ) == EnderecoMidiaPerfil(
        autor_id_publico=UID_VALIDO,
        arquivo="avatar.webp",
        sha256=SHA256_VALIDO.lower(),
    )
    assert extrair_endereco_midia_perfil_de_url(
        f"http://127.0.0.1:80/{UID_VALIDO}/avatar.webp",
        base_url="http://127.0.0.1",
    ) == EnderecoMidiaPerfil(
        autor_id_publico=UID_VALIDO,
        arquivo="avatar.webp",
        sha256=None,
    )

    # Casos inválidos de origem, esquema, userinfo, porta, path bruto, query e fragment
    urls_invalidas = [
        "",
        "   ",
        f"{UID_VALIDO}/avatar.webp",
        f"/{UID_VALIDO}/avatar.webp",
        f"https://serving.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp",
        f"https://serving.arestaclimb.com/{UID_VALIDO}/avatar.webp",
        f"https://perfil.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp",
        f"https://lh3.googleusercontent.com/{UID_VALIDO}/avatar.webp",
        f"https://evil.tracker.com/{UID_VALIDO}/avatar.webp",
        f"http://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp",
        f"ftp://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp",
        f"file:///{UID_VALIDO}/avatar.webp",
        f"https://user@perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp",
        f"https://user:pass@perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp",
        f"https://perfil.arestaclimb.com:8443/{UID_VALIDO}/avatar.webp",
        f"https://perfil.arestaclimb.com:99999/{UID_VALIDO}/avatar.webp",
        f"https://perfil.arestaclimb.com//{UID_VALIDO}/avatar.webp",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}//avatar.webp",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp/",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/a%76atar.webp",
        f"https://perfil.arestaclimb.com\\{UID_VALIDO}/avatar.webp",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}\\avatar.webp",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v=",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v=curto",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}&v=lixo",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v=lixo&v={SHA256_VALIDO}",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}&extra=1",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?extra=1",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp#",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp#frag",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}#frag",
        "https://perfil.arestaclimb.com/curto/avatar.webp",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.png",
        "https://perfil.arestaclimb.com/v4/indice.binarypb",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp\n",
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/ava tar.webp",
    ]
    for invalida in urls_invalidas:
        assert extrair_endereco_midia_perfil_de_url(invalida) is None, (
            f"Deveria rejeitar: {invalida!r}"
        )

    # Fail-Fast para base_url inválida
    for base_invalida in (
        "",
        "   ",
        "perfil.arestaclimb.com",
        "ftp://perfil.arestaclimb.com",
        "https://user@perfil.arestaclimb.com",
        "https://perfil.arestaclimb.com/sub",
        "https://perfil.arestaclimb.com?q=1",
        "https://perfil.arestaclimb.com#frag",
        "https://perfil.arestaclimb.com\\x",
        "https://perfil.arestaclimb.com:99999",
    ):
        with pytest.raises(ValueError, match="base_url"):
            extrair_endereco_midia_perfil_de_url(url, base_url=base_invalida)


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


def test_validar_idioma_preferido_aceita_bcp47_e_rejeita_formatos_invalidos_ou_quebra_linha() -> (
    None
):
    assert validar_idioma_preferido("pt") is True
    assert validar_idioma_preferido("pt-BR") is True
    assert validar_idioma_preferido("pt-Latn") is True
    assert validar_idioma_preferido("ar") is True
    assert validar_idioma_preferido("pt\n") is False
    assert validar_idioma_preferido("PT") is False
    assert validar_idioma_preferido("pt_BR") is False
    assert validar_idioma_preferido("") is False
    assert validar_idioma_preferido("p") is False
    assert validar_idioma_preferido("por") is False
    assert validar_idioma_preferido("pt-1") is False
    assert validar_idioma_preferido("pt-123456789") is False


def test_normalizar_idioma_preferido_padroniza_caixa_e_rejeita_invalidos_ou_caracteres_controle() -> (
    None
):
    assert normalizar_idioma_preferido(None) is None
    assert normalizar_idioma_preferido("PT") == "pt"
    assert normalizar_idioma_preferido("  pt-br  ") == "pt-BR"
    assert normalizar_idioma_preferido("pt-BR") == "pt-BR"
    assert normalizar_idioma_preferido("PT-Latn") == "pt-Latn"
    assert normalizar_idioma_preferido("AR") == "ar"

    for invalido in (
        "",
        "   ",
        "pt_BR",
        "\x1cpt",
        "\u00a0pt",
        "p",
        "pt-1",
        "pt-BR-extra",
        "portugues",
    ):
        with pytest.raises(ValueError, match="idioma_preferido"):
            normalizar_idioma_preferido(invalido)


def test_emissao_e_execucao_real_python_dart_e_typescript(tmp_path: Path) -> None:
    arquivos = emitir_modulos_identidade_perfil(tmp_path)
    assert len(arquivos) == 3
    arq_py = tmp_path / "python" / "identidade_perfil.py"
    arq_dart = tmp_path / "dart" / "identidade_perfil.dart"
    arq_ts = tmp_path / "ts" / "identidade_perfil.ts"
    assert arq_py.exists()
    assert arq_dart.exists()
    assert arq_ts.exists()

    # Garante corte limpo sem qualquer resquício dos símbolos/domínio legados nos 3 emitidos
    simbolos_legados = (
        "URL_CDN_SERVING_PERFIL",
        "urlCdnServingPerfil",
        "PREFIXO_PASTA_MIDIA_PERFIL",
        "prefixoPastaMidiaPerfil",
        "serving.arestaclimb.com",
    )
    for arq in (arq_py, arq_dart, arq_ts):
        texto = arq.read_text(encoding="utf-8")
        for legado in simbolos_legados:
            assert legado not in texto, f"Símbolo legado '{legado}' encontrado em {arq.name}"

    # 1. Executa o módulo Python gerado isoladamente
    ns_py: dict[str, object] = {}
    exec(compile(arq_py.read_text(encoding="utf-8"), str(arq_py), "exec"), ns_py)
    assert ns_py["URL_CDN_MIDIA_PERFIL"] == "https://perfil.arestaclimb.com"
    fn_url_py = ns_py["construir_url_publica_midia_perfil"]
    fn_extrair_py = ns_py["extrair_endereco_midia_perfil_de_url"]
    assert callable(fn_url_py)
    assert callable(fn_extrair_py)
    url_gerada_py = fn_url_py(UID_VALIDO, SHA256_VALIDO)
    assert url_gerada_py == (
        f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO.lower()}"
    )
    assert fn_extrair_py(url_gerada_py) is not None
    assert fn_extrair_py(f"https://serving.arestaclimb.com/{UID_VALIDO}/avatar.webp") is None
    assert fn_extrair_py(f"https://perfil.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp") is None
    assert fn_extrair_py(f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v=") is None
    assert fn_extrair_py(f"https://perfil.arestaclimb.com/{UID_VALIDO}/a%76atar.webp") is None
    assert fn_extrair_py(f"https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp#") is None
    assert fn_extrair_py(f"https://perfil.arestaclimb.com\\{UID_VALIDO}/avatar.webp") is None
    assert (
        fn_extrair_py(
            f"http://127.0.0.1:9000/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}",
            base_url="http://127.0.0.1:9000",
        )
        is not None
    )
    with pytest.raises(ValueError, match="base_url"):
        fn_extrair_py(url_gerada_py, base_url="ftp://perfil.arestaclimb.com")
    assert "construir_rota_admin_midia_perfil" not in ns_py
    assert "IDIOMAS_OFICIAIS_ARESTA" not in ns_py
    fn_norm_idioma_py = ns_py["normalizar_idioma_preferido"]
    assert callable(fn_norm_idioma_py)
    assert fn_norm_idioma_py(None) is None
    assert fn_norm_idioma_py("PT") == "pt"
    assert fn_norm_idioma_py("pt-br") == "pt-BR"
    assert fn_norm_idioma_py("pt-BR") == "pt-BR"
    assert fn_norm_idioma_py("PT-Latn") == "pt-Latn"
    fn_val_idioma_py = ns_py["validar_idioma_preferido"]
    fn_val_autor_py = ns_py["validar_autor_id_publico"]
    assert callable(fn_val_idioma_py)
    assert callable(fn_val_autor_py)
    assert fn_val_idioma_py("pt\n") is False
    assert fn_val_autor_py(f"{UID_VALIDO}\n") is False
    with pytest.raises(ValueError, match="idioma_preferido"):
        fn_norm_idioma_py("\x1cpt")
    with pytest.raises(ValueError, match="idioma_preferido"):
        fn_norm_idioma_py("pt_BR")
    with pytest.raises(ValueError, match="idioma_preferido"):
        fn_norm_idioma_py("")
    with pytest.raises(ValueError, match="idioma_preferido"):
        fn_norm_idioma_py("   ")
    assert ns_py["CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA"] == "CONTA_EXCLUSAO_AGENDADA"
    assert ns_py["AUTOR_ID_SISTEMA_DESVINCULADO"] == "00000000000000"
    assert ns_py["AUTOR_NOME_SISTEMA_DESVINCULADO"] == "Sistema"

    # 2. Executa o módulo Dart gerado na VM do Dart (Fail-Fast se Dart ausente)
    binario_dart = shutil.which("dart")
    assert binario_dart is not None, "Binário 'dart' obrigatório no PATH para validar stubs Dart."
    arq_main_dart = tmp_path / "dart" / "verificar_identidade.dart"
    arq_main_dart.write_text(
        f"""
import 'dart:typed_data';
import 'identidade_perfil.dart';

void exigirErro(void Function() acao, String rotulo) {{
  var falhou = false;
  try {{
    acao();
  }} on ArgumentError {{
    falhou = true;
  }}
  if (!falhou) throw StateError('Esperado ArgumentError em: $rotulo');
}}

void main() {{
  if (urlCdnMidiaPerfil != 'https://perfil.arestaclimb.com') {{
    throw StateError('urlCdnMidiaPerfil incorreto');
  }}
  if (!validarAutorIdPublico('{UID_VALIDO}') || validarAutorIdPublico('{UID_VALIDO}\\n') || validarAutorIdPublico('curto')) {{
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
  if (chave != '{UID_VALIDO}/avatar.webp') throw StateError('Chave incorreta: $chave');
  final prefixo = construirPrefixoR2MidiaPerfil('{UID_VALIDO}');
  if (prefixo != '{UID_VALIDO}/') throw StateError('Prefixo incorreto: $prefixo');
  final url = construirUrlPublicaMidiaPerfil('{UID_VALIDO}', '{SHA256_VALIDO}');
  if (url != 'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO.lower()}') {{
    throw StateError('URL incorreta: $url');
  }}
  final extraido = extrairEnderecoMidiaPerfilDeUrl(url);
  if (extraido == null || extraido.autorIdPublico != '{UID_VALIDO}' || extraido.sha256 != '{SHA256_VALIDO.lower()}') {{
    throw StateError('Extração incorreta');
  }}
  final extraidoPorta = extrairEnderecoMidiaPerfilDeUrl(
    'HTTPS://PERFIL.ARESTACLIMB.COM:443/{UID_VALIDO}/avatar.webp',
  );
  if (extraidoPorta == null || extraidoPorta.sha256 != null) {{
    throw StateError('Extração porta padrão falhou');
  }}
  final extraidoLocal = extrairEnderecoMidiaPerfilDeUrl(
    'http://127.0.0.1:8080/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}',
    baseUrl: 'http://127.0.0.1:8080/',
  );
  if (extraidoLocal == null || extraidoLocal.autorIdPublico != '{UID_VALIDO}') {{
    throw StateError('Extração baseUrl local falhou');
  }}
  final invalidas = <String>[
    '',
    '{UID_VALIDO}/avatar.webp',
    '/{UID_VALIDO}/avatar.webp',
    'https://serving.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp',
    'https://serving.arestaclimb.com/{UID_VALIDO}/avatar.webp',
    'https://perfil.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp',
    'https://lh3.googleusercontent.com/{UID_VALIDO}/avatar.webp',
    'http://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp',
    'ftp://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp',
    'file:///{UID_VALIDO}/avatar.webp',
    'https://user@perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp',
    'https://perfil.arestaclimb.com:8443/{UID_VALIDO}/avatar.webp',
    'https://perfil.arestaclimb.com//{UID_VALIDO}/avatar.webp',
    'https://perfil.arestaclimb.com/{UID_VALIDO}//avatar.webp',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp/',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/a%76atar.webp',
    r'https://perfil.arestaclimb.com\\{UID_VALIDO}/avatar.webp',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v=',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}&v=lixo',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v=lixo&v={SHA256_VALIDO}',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}&extra=1',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?extra=1',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp#',
    'https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp#frag',
  ];
  for (final inv in invalidas) {{
    if (extrairEnderecoMidiaPerfilDeUrl(inv) != null) {{
      throw StateError('Dart aceitou URL inválida: $inv');
    }}
  }}
  exigirErro(() => extrairEnderecoMidiaPerfilDeUrl(url, baseUrl: 'ftp://perfil.arestaclimb.com'), 'base_ftp');
  exigirErro(() => extrairEnderecoMidiaPerfilDeUrl(url, baseUrl: 'https://perfil.arestaclimb.com/sub'), 'base_sub');
  exigirErro(() => extrairEnderecoMidiaPerfilDeUrl(url, baseUrl: 'https://u@perfil.arestaclimb.com'), 'base_user');
  if (validarNomePublicoExibicao('  Tonico ') != 'Tonico') throw StateError('Nome incorreto');
  if (normalizarClubeAssociacao(opcaoNaoAssociado) != null) throw StateError('Clube nulo esperado');
  if (catalogoClubesAssociacoesBrasil.isEmpty) throw StateError('Catálogo vazio');
  if (codigoErroContaExclusaoAgendada != 'CONTA_EXCLUSAO_AGENDADA') throw StateError('Codigo erro');
  if (autorIdSistemaDesvinculado != '00000000000000' || autorNomeSistemaDesvinculado != 'Sistema') {{
    throw StateError('Constantes sistema');
  }}
  if (!validarIdiomaPreferido('pt-BR') || validarIdiomaPreferido('pt\\n') || validarIdiomaPreferido('pt_BR') || validarIdiomaPreferido('')) {{
    throw StateError('validarIdiomaPreferido incorreto');
  }}
  if (normalizarIdiomaPreferido(null) != null) throw StateError('null');
  if (normalizarIdiomaPreferido('PT') != 'pt') throw StateError('PT');
  if (normalizarIdiomaPreferido('  pt-br ') != 'pt-BR') throw StateError('pt-br');
  if (normalizarIdiomaPreferido('pt-BR') != 'pt-BR') throw StateError('pt-BR');
  if (normalizarIdiomaPreferido('PT-Latn') != 'pt-Latn') throw StateError('PT-Latn');
  exigirErro(() => normalizarIdiomaPreferido('pt_BR'), 'pt_BR');
  exigirErro(() => normalizarIdiomaPreferido('\\u00a0pt'), 'nbsp');
  exigirErro(() => normalizarIdiomaPreferido('\\x1cpt'), 'ctrl');
  exigirErro(() => normalizarIdiomaPreferido(''), 'vazio');
  exigirErro(() => normalizarIdiomaPreferido('   '), 'espacos');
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

    # 3. Executa o módulo TypeScript gerado no Deno (Fail-Fast se Deno ausente)
    binario_deno = shutil.which("deno")
    assert binario_deno is not None, "Binário 'deno' obrigatório no PATH para validar stubs TS."
    arq_main_ts = tmp_path / "ts" / "verificar_identidade.ts"
    arq_main_ts.write_text(
        f"""
import {{
  AUTOR_ID_SISTEMA_DESVINCULADO,
  AUTOR_NOME_SISTEMA_DESVINCULADO,
  CATALOGO_CLUBES_ASSOCIACOES_BRASIL,
  CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA,
  OPCAO_NAO_ASSOCIADO,
  URL_CDN_MIDIA_PERFIL,
  construirChaveR2MidiaPerfil,
  construirPrefixoR2MidiaPerfil,
  construirUrlPublicaMidiaPerfil,
  extrairEnderecoMidiaPerfilDeUrl,
  normalizarClubeAssociacao,
  normalizarIdiomaPreferido,
  validarAssinaturaWebp,
  validarAutorIdPublico,
  validarIdiomaPreferido,
  validarNomeArquivoMidiaPerfil,
  validarNomePublicoExibicao,
}} from "./identidade_perfil.ts";

function exigirErro(acao: () => void, rotulo: string): void {{
  let falhou = false;
  try {{
    acao();
  }} catch {{
    falhou = true;
  }}
  if (!falhou) throw new Error(`Esperado erro em: ${{rotulo}}`);
}}

if (URL_CDN_MIDIA_PERFIL !== "https://perfil.arestaclimb.com") {{
  throw new Error("URL_CDN_MIDIA_PERFIL incorreto");
}}
if (!validarAutorIdPublico("{UID_VALIDO}") || validarAutorIdPublico("{UID_VALIDO}\\n") || validarAutorIdPublico("curto")) {{
  throw new Error("Falha validarAutorIdPublico");
}}
if (!validarNomeArquivoMidiaPerfil("avatar.webp") || validarNomeArquivoMidiaPerfil("../a.webp")) {{
  throw new Error("Falha validarNomeArquivoMidiaPerfil");
}}
const webp = new Uint8Array([0x52,0x49,0x46,0x46,0,0,0,0,0x57,0x45,0x42,0x50]);
if (!validarAssinaturaWebp(webp) || validarAssinaturaWebp(new Uint8Array(4))) {{
  throw new Error("Falha validarAssinaturaWebp");
}}
if (construirChaveR2MidiaPerfil("{UID_VALIDO}") !== "{UID_VALIDO}/avatar.webp") {{
  throw new Error("Chave incorreta");
}}
if (construirPrefixoR2MidiaPerfil("{UID_VALIDO}") !== "{UID_VALIDO}/") {{
  throw new Error("Prefixo incorreto");
}}
const url = construirUrlPublicaMidiaPerfil("{UID_VALIDO}", "{SHA256_VALIDO}");
if (url !== "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO.lower()}") {{
  throw new Error(`URL incorreta: ${{url}}`);
}}
const extraido = extrairEnderecoMidiaPerfilDeUrl(url);
if (!extraido || extraido.autor_id_publico !== "{UID_VALIDO}" || extraido.sha256 !== "{SHA256_VALIDO.lower()}") {{
  throw new Error("Extração incorreta");
}}
const extraidoPorta = extrairEnderecoMidiaPerfilDeUrl(
  "HTTPS://PERFIL.ARESTACLIMB.COM:443/{UID_VALIDO}/avatar.webp",
);
if (!extraidoPorta || extraidoPorta.sha256 !== null) {{
  throw new Error("Extração porta padrão falhou");
}}
const extraidoLocal = extrairEnderecoMidiaPerfilDeUrl(
  "http://127.0.0.1:8080/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}",
  "http://127.0.0.1:8080/",
);
if (!extraidoLocal || extraidoLocal.autor_id_publico !== "{UID_VALIDO}") {{
  throw new Error("Extração baseUrl local falhou");
}}
const invalidas = [
  "",
  "{UID_VALIDO}/avatar.webp",
  "/{UID_VALIDO}/avatar.webp",
  "https://serving.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp",
  "https://serving.arestaclimb.com/{UID_VALIDO}/avatar.webp",
  "https://perfil.arestaclimb.com/perfil/{UID_VALIDO}/avatar.webp",
  "https://lh3.googleusercontent.com/{UID_VALIDO}/avatar.webp",
  "http://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp",
  "ftp://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp",
  "file:///{UID_VALIDO}/avatar.webp",
  "https://user@perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp",
  "https://perfil.arestaclimb.com:8443/{UID_VALIDO}/avatar.webp",
  "https://perfil.arestaclimb.com//{UID_VALIDO}/avatar.webp",
  "https://perfil.arestaclimb.com/{UID_VALIDO}//avatar.webp",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp/",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/a%76atar.webp",
  "https://perfil.arestaclimb.com\\\\{UID_VALIDO}/avatar.webp",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v=",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}&v=lixo",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v=lixo&v={SHA256_VALIDO}",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?v={SHA256_VALIDO}&extra=1",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp?extra=1",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp#",
  "https://perfil.arestaclimb.com/{UID_VALIDO}/avatar.webp#frag",
];
for (const inv of invalidas) {{
  if (extrairEnderecoMidiaPerfilDeUrl(inv) !== null) {{
    throw new Error(`TS aceitou URL inválida: ${{inv}}`);
  }}
}}
exigirErro(() => extrairEnderecoMidiaPerfilDeUrl(url, "ftp://perfil.arestaclimb.com"), "base_ftp");
exigirErro(() => extrairEnderecoMidiaPerfilDeUrl(url, "https://perfil.arestaclimb.com/sub"), "base_sub");
exigirErro(() => extrairEnderecoMidiaPerfilDeUrl(url, "https://u@perfil.arestaclimb.com"), "base_user");
if (validarNomePublicoExibicao("  Tonico ") !== "Tonico") throw new Error("Nome incorreto");
if (normalizarClubeAssociacao(OPCAO_NAO_ASSOCIADO) !== null) throw new Error("Clube nulo esperado");
if (CATALOGO_CLUBES_ASSOCIACOES_BRASIL.length === 0) throw new Error("Catálogo vazio");
if (CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA !== "CONTA_EXCLUSAO_AGENDADA") throw new Error("Codigo erro");
if (AUTOR_ID_SISTEMA_DESVINCULADO !== "00000000000000" || AUTOR_NOME_SISTEMA_DESVINCULADO !== "Sistema") {{
  throw new Error("Constantes sistema");
}}
if (!validarIdiomaPreferido("pt-BR") || validarIdiomaPreferido("pt\\n") || validarIdiomaPreferido("pt_BR") || validarIdiomaPreferido("")) {{
  throw new Error("validarIdiomaPreferido incorreto");
}}
if (normalizarIdiomaPreferido(null) !== null) throw new Error("null");
if (normalizarIdiomaPreferido(undefined) !== null) throw new Error("undefined");
if (normalizarIdiomaPreferido("PT") !== "pt") throw new Error("PT");
if (normalizarIdiomaPreferido("  pt-br ") !== "pt-BR") throw new Error("pt-br");
if (normalizarIdiomaPreferido("pt-BR") !== "pt-BR") throw new Error("pt-BR");
if (normalizarIdiomaPreferido("PT-Latn") !== "pt-Latn") throw new Error("PT-Latn");
exigirErro(() => normalizarIdiomaPreferido("pt_BR"), "pt_BR");
exigirErro(() => normalizarIdiomaPreferido("\\u00a0pt"), "nbsp");
exigirErro(() => normalizarIdiomaPreferido("\\x1cpt"), "ctrl");
exigirErro(() => normalizarIdiomaPreferido(""), "vazio");
exigirErro(() => normalizarIdiomaPreferido("   "), "espacos");
""",
        encoding="utf-8",
    )
    res_deno = subprocess.run(
        [binario_deno, "run", "--check", str(arq_main_ts)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res_deno.returncode == 0, f"Erro no Deno: {res_deno.stderr}\n{res_deno.stdout}"


def test_artefatos_versionados_identidade_perfil_sincronizados_com_gerador(tmp_path: Path) -> None:
    raiz_api = Path(__file__).resolve().parent.parent
    dir_versionado = raiz_api / "openapi" / "generated"
    emitir_modulos_identidade_perfil(tmp_path)

    for caminho_rel in (
        Path("python") / "identidade_perfil.py",
        Path("dart") / "identidade_perfil.dart",
        Path("ts") / "identidade_perfil.ts",
    ):
        esperado = (tmp_path / caminho_rel).read_text(encoding="utf-8")
        atual = (dir_versionado / caminho_rel).read_text(encoding="utf-8")
        assert atual == esperado, f"Artefato desatualizado em openapi/generated/{caminho_rel}"
