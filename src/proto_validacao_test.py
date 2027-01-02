# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

from aresta_api.proto.generated import (
    beta_pb2,
    croqui_pb2,
    dinamico_pb2,
    indice_pb2,
    picos_parceiros_pb2,
    traducao_croqui_pb2,
)


def test_no_maximo_um_campo_conteudo_markdown_por_mensagem() -> None:
    """
    Garante que no máximo um campo em cada mensagem do croqui.proto
    possua a opção de campo conteudo_markdown definida como verdadeira.
    """
    # Varre todos os tipos de mensagens registrados no descriptor do croqui
    for nome_mensagem, desc_mensagem in croqui_pb2.DESCRIPTOR.message_types_by_name.items():
        campos_markdown = []
        for campo in desc_mensagem.fields:
            opcoes = campo.GetOptions()
            possui_markdown = bool(opcoes.Extensions[croqui_pb2.conteudo_markdown])

            if possui_markdown:
                campos_markdown.append(campo.name)

        # Garante que no máximo um campo foi marcado
        assert len(campos_markdown) <= 1, (
            f"A mensagem '{nome_mensagem}' possui múltiplos campos marcados como "
            f"conteudo_markdown: {campos_markdown}. Apenas um é permitido."
        )


def test_tipo_no_seta_direcional() -> None:
    """Valida que o enum SETA_DIRECIONAL existe em NoTrajeto e é serializável."""
    assert croqui_pb2.NoTrajeto.TipoNo.SETA_DIRECIONAL == 12
    no = croqui_pb2.NoTrajeto(x=100, y=200, tipo=croqui_pb2.NoTrajeto.TipoNo.SETA_DIRECIONAL)
    dados = no.SerializeToString()
    recuperado = croqui_pb2.NoTrajeto()
    recuperado.ParseFromString(dados)
    assert recuperado.tipo == croqui_pb2.NoTrajeto.TipoNo.SETA_DIRECIONAL
    assert recuperado.x == 100
    assert recuperado.y == 200


def test_escalada_aceita_e_serializa_mapas() -> None:
    """Valida que instâncias de Escalada aceitam e serializam mapas para diferentes tipos de escalada."""
    # Teste 1: Boulder com mapa de detalhe/saída
    escalada_boulder = croqui_pb2.Escalada()
    escalada_boulder.boulder.nome = "Sit Start do Bloco"
    mapa_boulder = escalada_boulder.mapas.add()
    mapa_boulder.caminho_imagem_mapa = "imagens/boulder_saida.webp"
    mapa_boulder.largura_mapa = 1150
    mapa_boulder.altura_mapa = 870
    ponto_boulder = mapa_boulder.pontos_de_interesse.add()
    ponto_boulder.id = "p1"
    ponto_boulder.label = "Saída"

    dados_boulder = escalada_boulder.SerializeToString()
    recuperado_boulder = croqui_pb2.Escalada()
    recuperado_boulder.ParseFromString(dados_boulder)

    assert recuperado_boulder.boulder.nome == "Sit Start do Bloco"
    assert len(recuperado_boulder.mapas) == 1
    assert recuperado_boulder.mapas[0].caminho_imagem_mapa == "imagens/boulder_saida.webp"
    assert recuperado_boulder.mapas[0].largura_mapa == 1150
    assert recuperado_boulder.mapas[0].altura_mapa == 870
    assert len(recuperado_boulder.mapas[0].pontos_de_interesse) == 1
    assert recuperado_boulder.mapas[0].pontos_de_interesse[0].label == "Saída"

    # Teste 2: Via esportiva com mapa
    escalada_esportiva = croqui_pb2.Escalada()
    escalada_esportiva.via_esportiva.nome = "Via Teste"
    mapa_esp = escalada_esportiva.mapas.add()
    mapa_esp.caminho_imagem_mapa = "imagens/via_teste_detalhe.webp"

    dados_esp = escalada_esportiva.SerializeToString()
    recuperado_esp = croqui_pb2.Escalada()
    recuperado_esp.ParseFromString(dados_esp)

    assert recuperado_esp.via_esportiva.nome == "Via Teste"
    assert len(recuperado_esp.mapas) == 1
    assert recuperado_esp.mapas[0].caminho_imagem_mapa == "imagens/via_teste_detalhe.webp"

    # Teste 3: Via móvel com mapa
    escalada_movel = croqui_pb2.Escalada()
    escalada_movel.via_movel.nome = "Fissura Teste"
    mapa_movel = escalada_movel.mapas.add()
    mapa_movel.caminho_imagem_mapa = "imagens/fissura_teste.webp"

    dados_movel = escalada_movel.SerializeToString()
    recuperado_movel = croqui_pb2.Escalada()
    recuperado_movel.ParseFromString(dados_movel)

    assert recuperado_movel.via_movel.nome == "Fissura Teste"
    assert len(recuperado_movel.mapas) == 1
    assert recuperado_movel.mapas[0].caminho_imagem_mapa == "imagens/fissura_teste.webp"

    # Teste 4: Via de múltiplas enfiadas encapsulada em Escalada com mapa
    escalada_multi = croqui_pb2.Escalada()
    escalada_multi.via_multiplas_enfiadas.nome = "Paredão Central"
    mapa_multi = escalada_multi.mapas.add()
    mapa_multi.caminho_imagem_mapa = "imagens/paredao_central_visao_geral.webp"

    dados_multi = escalada_multi.SerializeToString()
    recuperado_multi = croqui_pb2.Escalada()
    recuperado_multi.ParseFromString(dados_multi)

    assert recuperado_multi.via_multiplas_enfiadas.nome == "Paredão Central"
    assert len(recuperado_multi.mapas) == 1
    assert (
        recuperado_multi.mapas[0].caminho_imagem_mapa == "imagens/paredao_central_visao_geral.webp"
    )


def test_via_multiplas_enfiadas_nao_possui_campo_mapas_direto() -> None:
    """Garante que ViaMultiplasEnfiadas não possui campo 'mapas' diretamente nela."""
    via_multi = croqui_pb2.ViaMultiplasEnfiadas()
    assert not hasattr(via_multi, "mapas")
    nomes_campos = [campo.name for campo in via_multi.DESCRIPTOR.fields]
    assert "mapas" not in nomes_campos


def test_setor_e_grupo_possuem_campo_caminho_imagem_capa() -> None:
    """Valida que Setor e Grupo possuem o campo caminho_imagem_capa com opções de UI e serialização."""
    for desc_msg, nome in [
        (croqui_pb2.Setor.DESCRIPTOR, "Setor"),
        (croqui_pb2.Grupo.DESCRIPTOR, "Grupo"),
    ]:
        assert "caminho_imagem_capa" in desc_msg.fields_by_name, (
            f"O campo caminho_imagem_capa não existe em {nome}"
        )
        campo = desc_msg.fields_by_name["caminho_imagem_capa"]
        opcoes = campo.GetOptions()
        assert opcoes.Extensions[croqui_pb2.formato_na_ui] == croqui_pb2.CampoFormatoUi.IMAGEM
        assert opcoes.Extensions[croqui_pb2.tipo_conteudo] == croqui_pb2.TipoConteudo.CAMINHO
        assert opcoes.Extensions[croqui_pb2.mime_type] == "image/webp"
        assert opcoes.Extensions[croqui_pb2.texto_na_ui] == "Foto de Capa"

    setor = croqui_pb2.Setor(nome="Setor Teste", caminho_imagem_capa="imagens/capa_setor.webp")
    dados_setor = setor.SerializeToString()
    recuperado_setor = croqui_pb2.Setor()
    recuperado_setor.ParseFromString(dados_setor)
    assert recuperado_setor.caminho_imagem_capa == "imagens/capa_setor.webp"

    grupo = croqui_pb2.Grupo(nome="Grupo Teste", caminho_imagem_capa="imagens/capa_grupo.webp")
    dados_grupo = grupo.SerializeToString()
    recuperado_grupo = croqui_pb2.Grupo()
    recuperado_grupo.ParseFromString(dados_grupo)
    assert recuperado_grupo.caminho_imagem_capa == "imagens/capa_grupo.webp"


def test_croqui_possui_malha_estrada_invisivel_e_serializavel() -> None:
    """Valida que Croqui possui o campo malha_estrada (ArquivoMalhaEstrada -> MalhaEstrada) invisível na UI."""
    assert "malha_estrada" in croqui_pb2.Croqui.DESCRIPTOR.fields_by_name
    campo = croqui_pb2.Croqui.DESCRIPTOR.fields_by_name["malha_estrada"]
    assert campo.number == 32
    opcoes = campo.GetOptions()
    assert opcoes.Extensions[croqui_pb2.formato_na_ui] == croqui_pb2.CampoFormatoUi.INVISIVEL

    for msg_cls in (croqui_pb2.NoMalhaEstrada, croqui_pb2.MalhaEstrada):
        opts_msg = msg_cls.DESCRIPTOR.GetOptions()
        assert (
            opts_msg.Extensions[croqui_pb2.mensagem_formato_na_ui]
            == croqui_pb2.MensagemFormatoUi.INVISIVEL
        )

    opts_arq = croqui_pb2.ArquivoMalhaEstrada.DESCRIPTOR.GetOptions()
    assert (
        opts_arq.Extensions[croqui_pb2.mensagem_formato_na_ui]
        == croqui_pb2.MensagemFormatoUi.ONEOF_CONTEUDO
    )
    campo_caminho = croqui_pb2.ArquivoMalhaEstrada.DESCRIPTOR.fields_by_name["caminho"]
    assert campo_caminho.GetOptions().Extensions[croqui_pb2.mensagem] == "aresta.MalhaEstrada"

    croqui_ref = croqui_pb2.Croqui(nome="Gruta da Lapinha")
    croqui_ref.malha_estrada.caminho = "malha_estrada.yaml"
    assert croqui_ref.malha_estrada.WhichOneof("arquivo") == "caminho"

    croqui = croqui_pb2.Croqui(nome="Gruta da Lapinha")
    croqui.malha_estrada.conteudo.latitude_referencia_e7 = -195622616
    croqui.malha_estrada.conteudo.longitude_referencia_e7 = -439595684
    no = croqui.malha_estrada.conteudo.nos.add()
    no.no_osm_id = 9876543210
    no.latitude_e7 = -195600000
    no.longitude_e7 = -439600000
    no.distancia_metros = 15200
    no.na_borda = True
    no.duracao_minutos = 18

    dados = croqui.SerializeToString()
    recuperado = croqui_pb2.Croqui()
    recuperado.ParseFromString(dados)
    assert recuperado.malha_estrada.WhichOneof("arquivo") == "conteudo"
    assert recuperado.malha_estrada.conteudo.latitude_referencia_e7 == -195622616
    assert recuperado.malha_estrada.conteudo.longitude_referencia_e7 == -439595684
    assert len(recuperado.malha_estrada.conteudo.nos) == 1
    assert recuperado.malha_estrada.conteudo.nos[0].no_osm_id == 9876543210
    assert recuperado.malha_estrada.conteudo.nos[0].latitude_e7 == -195600000
    assert recuperado.malha_estrada.conteudo.nos[0].longitude_e7 == -439600000
    assert recuperado.malha_estrada.conteudo.nos[0].distancia_metros == 15200
    assert recuperado.malha_estrada.conteudo.nos[0].na_borda is True
    assert recuperado.malha_estrada.conteudo.nos[0].duracao_minutos == 18


def test_metadados_arquivo_no_editor_formato_nome_arquivo() -> None:
    """Valida que MetadadosArquivoNoEditor usa NOME_ARQUIVO em caminho_novo e oculta campos internos."""
    assert croqui_pb2.CampoFormatoUi.NOME_ARQUIVO == 9

    desc = croqui_pb2.MetadadosArquivoNoEditor.DESCRIPTOR
    campo_novo = desc.fields_by_name["caminho_novo"]
    opcoes_novo = campo_novo.GetOptions()
    assert (
        opcoes_novo.Extensions[croqui_pb2.formato_na_ui] == croqui_pb2.CampoFormatoUi.NOME_ARQUIVO
    )
    assert opcoes_novo.Extensions[croqui_pb2.texto_na_ui] == "Nome do arquivo"

    campo_original = desc.fields_by_name["caminho_original"]
    assert (
        campo_original.GetOptions().Extensions[croqui_pb2.formato_na_ui]
        == croqui_pb2.CampoFormatoUi.INVISIVEL
    )

    campo_json = desc.fields_by_name["dados_json_originais"]
    assert (
        campo_json.GetOptions().Extensions[croqui_pb2.formato_na_ui]
        == croqui_pb2.CampoFormatoUi.INVISIVEL
    )


def test_grau_boulder_projeto_e_nota_qualidade_precomputados_indice() -> None:
    """Valida a presença de GrauBoulder.PROJETO e PrecomputadosResumoCroqui.nota_qualidade."""
    assert croqui_pb2.GrauBoulder.GrauBoulder.PROJETO == 38
    boulder = croqui_pb2.Boulder(
        nome="Projeto Secreto",
        dificuldade=croqui_pb2.GrauBoulder.GrauBoulder.PROJETO,
    )
    recuperado_boulder = croqui_pb2.Boulder()
    recuperado_boulder.ParseFromString(boulder.SerializeToString())
    assert recuperado_boulder.dificuldade == croqui_pb2.GrauBoulder.GrauBoulder.PROJETO

    resumo = indice_pb2.ResumoCroqui(id="br_mg_teste")
    resumo.precomputados.total_escaladas = 10
    resumo.precomputados.nota_qualidade = 6450
    recuperado_resumo = indice_pb2.ResumoCroqui()
    recuperado_resumo.ParseFromString(resumo.SerializeToString())
    assert recuperado_resumo.precomputados.nota_qualidade == 6450


def test_contratos_beta_midia_limpa_e_arquivo_curadoria_betas() -> None:
    """
    Valida que MidiaBeta possui apenas campos de publicação (incluindo FonteMidia.BLOG = 3),
    CandidatoMidiaBeta e ColecaoCuradoriaBetas encapsulam a curadoria por escalada_uid,
    e Croqui possui curadoria_betas (ArquivoCuradoriaBetas com ONEOF_CONTEUDO).
    """
    assert beta_pb2.FonteMidia.BLOG == 3

    campos_midia = set(beta_pb2.MidiaBeta.DESCRIPTOR.fields_by_name.keys())
    assert campos_midia == {"url", "titulo", "fonte"}

    midia = beta_pb2.MidiaBeta(
        url="https://blog.exemplo.com/escalada-pedra-grande",
        titulo="Relato Pedra Grande",
        fonte=beta_pb2.FonteMidia.BLOG,
    )
    candidato = beta_pb2.CandidatoMidiaBeta(
        midia=midia,
        match_multiplas_fontes=True,
        match_nome_no_snippet=True,
        snippets=["Trecho do blog falando sobre a via..."],
    )
    candidato.resultado_llm.llm_confidence_score = 91
    candidato.resultado_llm.llm_reasoning = "Menciona a via e o setor com detalhes."

    curadoria_esc = beta_pb2.CuradoriaBetasEscalada(escalada_uid="JeenN3HpFf1fWM")
    curadoria_esc.betas_nao_scorados.append(candidato)
    curadoria_esc.betas_nao_revisados.append(candidato)
    curadoria_esc.betas_rejeitados.append(
        beta_pb2.MidiaBeta(
            url="https://www.youtube.com/watch?v=invalido",
            titulo="Vídeo irrelevante",
            fonte=beta_pb2.FonteMidia.YOUTUBE,
        )
    )

    croqui = croqui_pb2.Croqui(id="br_mg_teste", nome="Croqui Teste")
    croqui.curadoria_betas.conteudo.escaladas.append(curadoria_esc)

    dados = croqui.SerializeToString()
    recuperado = croqui_pb2.Croqui()
    recuperado.ParseFromString(dados)

    assert len(recuperado.curadoria_betas.conteudo.escaladas) == 1
    esc_rec = recuperado.curadoria_betas.conteudo.escaladas[0]
    assert esc_rec.escalada_uid == "JeenN3HpFf1fWM"
    assert len(esc_rec.betas_nao_scorados) == 1
    assert esc_rec.betas_nao_scorados[0].midia.fonte == beta_pb2.FonteMidia.BLOG
    assert len(esc_rec.betas_nao_revisados) == 1
    assert esc_rec.betas_nao_revisados[0].resultado_llm.llm_confidence_score == 91
    assert len(esc_rec.betas_rejeitados) == 1
    assert esc_rec.betas_rejeitados[0].url == "https://www.youtube.com/watch?v=invalido"

    campo_curadoria = croqui_pb2.Croqui.DESCRIPTOR.fields_by_name["curadoria_betas"]
    assert (
        campo_curadoria.GetOptions().Extensions[croqui_pb2.formato_na_ui]
        == croqui_pb2.CampoFormatoUi.INVISIVEL
    )
    opts_arq = croqui_pb2.ArquivoCuradoriaBetas.DESCRIPTOR.GetOptions()
    assert (
        opts_arq.Extensions[croqui_pb2.mensagem_formato_na_ui]
        == croqui_pb2.MensagemFormatoUi.ONEOF_CONTEUDO
    )


def test_ponto_de_interesse_possui_tamanho_fonte_serializavel() -> None:
    """Valida que Mapa.PontoDeInteresse possui o campo int32 tamanho_fonte com texto_na_ui."""
    desc_poi = croqui_pb2.Mapa.PontoDeInteresse.DESCRIPTOR
    assert "tamanho_fonte" in desc_poi.fields_by_name
    campo_tf = desc_poi.fields_by_name["tamanho_fonte"]
    assert campo_tf.number == 14
    assert campo_tf.GetOptions().Extensions[croqui_pb2.texto_na_ui] == "Tamanho da Fonte"

    poi = croqui_pb2.Mapa.PontoDeInteresse(
        uid="poi_teste_1234",
        texto_visivel="132",
        tamanho_fonte=20,
    )
    poi.retangulo.x = 100
    poi.retangulo.y = 200
    poi.retangulo.comprimento = 40
    poi.retangulo.largura = 30

    recuperado = croqui_pb2.Mapa.PontoDeInteresse()
    recuperado.ParseFromString(poi.SerializeToString())
    assert recuperado.texto_visivel == "132"
    assert recuperado.tamanho_fonte == 20


def test_ponto_de_interesse_possui_preenchido_serializavel() -> None:
    """Valida que Mapa.PontoDeInteresse possui o campo bool preenchido = 15 com texto_na_ui."""
    desc_poi = croqui_pb2.Mapa.PontoDeInteresse.DESCRIPTOR
    assert "preenchido" in desc_poi.fields_by_name
    campo_preenchido = desc_poi.fields_by_name["preenchido"]
    assert campo_preenchido.number == 15
    assert campo_preenchido.GetOptions().Extensions[croqui_pb2.texto_na_ui] == "Preenchido (Opaco)"

    poi = croqui_pb2.Mapa.PontoDeInteresse(
        uid="poi_opaco_1234",
        cor="#000000",
        preenchido=True,
    )
    poi.circulo.x = 50
    poi.circulo.y = 60
    poi.circulo.raio = 12

    recuperado = croqui_pb2.Mapa.PontoDeInteresse()
    recuperado.ParseFromString(poi.SerializeToString())
    assert recuperado.preenchido is True
    assert recuperado.cor == "#000000"
    assert recuperado.circulo.raio == 12


def test_escalada_serializa_betas_aprovados_e_fonte_midia_enum() -> None:
    """
    Valida que FonteMidia segue o encapsulamento Enum com INDEFINIDO = 0 e que
    Escalada.betas serializa e desserializa instâncias limpas de MidiaBeta.
    """
    assert hasattr(beta_pb2.FonteMidia, "Enum")
    assert beta_pb2.FonteMidia.INDEFINIDO == 0
    assert beta_pb2.FonteMidia.YOUTUBE == 1
    assert beta_pb2.FonteMidia.INSTAGRAM == 2
    assert beta_pb2.FonteMidia.BLOG == 3
    assert beta_pb2.FonteMidia.TIKTOK == 4
    assert beta_pb2.FonteMidia.FACEBOOK == 5
    assert beta_pb2.FonteMidia.TWITTER == 6
    assert beta_pb2.FonteMidia.REDDIT == 7
    assert beta_pb2.FonteMidia.OUTRO_UGC == 8

    escalada = croqui_pb2.Escalada()
    midia = escalada.betas.add()
    midia.url = "https://youtube.com/watch?v=123"
    midia.titulo = "Beta Teste"
    midia.fonte = beta_pb2.FonteMidia.YOUTUBE

    recuperada = croqui_pb2.Escalada()
    recuperada.ParseFromString(escalada.SerializeToString())
    assert len(recuperada.betas) == 1
    assert recuperada.betas[0].url == "https://youtube.com/watch?v=123"
    assert recuperada.betas[0].titulo == "Beta Teste"
    assert recuperada.betas[0].fonte == beta_pb2.FonteMidia.YOUTUBE


def test_malha_estrada_possui_versao_serializavel() -> None:
    """Valida que MalhaEstrada possui o campo int32 versao = 4."""
    desc_malha = croqui_pb2.MalhaEstrada.DESCRIPTOR
    assert "versao" in desc_malha.fields_by_name
    assert desc_malha.fields_by_name["versao"].number == 4

    malha = croqui_pb2.MalhaEstrada(
        latitude_referencia_e7=-195600000,
        longitude_referencia_e7=-439600000,
        versao=2,
    )
    recuperada = croqui_pb2.MalhaEstrada()
    recuperada.ParseFromString(malha.SerializeToString())
    assert recuperada.versao == 2


def test_croqui_mapa_navegacao_uids_traducao_e_precomputados_bidirecionais() -> None:
    """
    Valida o contrato completo de Croqui.mapa_navegacao (ArquivoMapaNavegacao ONEOF_CONTEUDO),
    garantindo uid invisível para tradução em TrechoNavegacao/Estacionamento/MarcoNavegacao,
    ausência de uid próprio em PontoDestinoEscalada (vínculo exclusivo por alvo_uid),
    suporte a RAPEL unidirecional, PrecomputadosTrecho bidirecionais invisíveis e variantes_conflito.
    """
    desc_croqui = croqui_pb2.Croqui.DESCRIPTOR
    assert "mapa_navegacao" in desc_croqui.fields_by_name
    campo_mapa_nav = desc_croqui.fields_by_name["mapa_navegacao"]
    assert campo_mapa_nav.number == 25

    opts_arq_nav = croqui_pb2.ArquivoMapaNavegacao.DESCRIPTOR.GetOptions()
    assert (
        opts_arq_nav.Extensions[croqui_pb2.mensagem_formato_na_ui]
        == croqui_pb2.MensagemFormatoUi.ONEOF_CONTEUDO
    )
    campo_caminho_nav = croqui_pb2.ArquivoMapaNavegacao.DESCRIPTOR.fields_by_name["caminho"]
    assert campo_caminho_nav.GetOptions().Extensions[croqui_pb2.mensagem] == "aresta.MapaNavegacao"

    # PontoDestinoEscalada continua sem uid próprio (vincula apenas via alvo_uid)
    assert "uid" not in croqui_pb2.PontoDestinoEscalada.DESCRIPTOR.fields_by_name
    assert "alvo_uid" in croqui_pb2.PontoDestinoEscalada.DESCRIPTOR.fields_by_name

    # Entidades traduzíveis de navegação possuem uid invisível na UI (PEA-0023)
    for cls_com_uid, tag_uid in (
        (croqui_pb2.TrechoNavegacao, 7),
        (croqui_pb2.Estacionamento, 6),
        (croqui_pb2.MarcoNavegacao, 7),
    ):
        assert "uid" in cls_com_uid.DESCRIPTOR.fields_by_name
        campo_uid = cls_com_uid.DESCRIPTOR.fields_by_name["uid"]
        assert campo_uid.number == tag_uid
        assert (
            campo_uid.GetOptions().Extensions[croqui_pb2.formato_na_ui]
            == croqui_pb2.CampoFormatoUi.INVISIVEL
        )

    # PrecomputadosTrecho deve ser INVISIVEL
    opts_pre = croqui_pb2.PrecomputadosTrecho.DESCRIPTOR.GetOptions()
    assert (
        opts_pre.Extensions[croqui_pb2.mensagem_formato_na_ui]
        == croqui_pb2.MensagemFormatoUi.INVISIVEL
    )
    campo_pre = croqui_pb2.TrechoNavegacao.DESCRIPTOR.fields_by_name["precomputados"]
    assert (
        campo_pre.GetOptions().Extensions[croqui_pb2.formato_na_ui]
        == croqui_pb2.CampoFormatoUi.INVISIVEL
    )

    # Referência por caminho YAML externo (ONEOF_CONTEUDO)
    croqui_ref = croqui_pb2.Croqui(nome="Pedra Grande")
    croqui_ref.mapa_navegacao.caminho = "mapa_navegacao.yaml"
    assert croqui_ref.mapa_navegacao.WhichOneof("arquivo") == "caminho"

    # Serialização inline completa do grafo de navegação
    croqui = croqui_pb2.Croqui(nome="Pedra Grande")
    mapa_nav = croqui.mapa_navegacao.conteudo

    est = mapa_nav.estacionamentos.add(
        nome="Estacionamento Principal",
        tipo_veiculo=croqui_pb2.TipoAcessoVeiculo.PASSEIO,
        url_google_maps="https://maps.google.com/?q=-20.068,-44.316",
        descricao="Vagas na beira da estrada de terra.",
    )
    est.localizacao.latitude = -200681234
    est.localizacao.longitude = -443165432

    trecho_rapel = mapa_nav.trechos.add(
        nome="Rapel do Cume",
        modalidade=croqui_pb2.ModalidadeTrecho.RAPEL,
        sentido=croqui_pb2.SentidoTrecho.APENAS_ORIGEM_DESTINO,
        ocultar_exportacao_osm=True,
    )
    p_origem = trecho_rapel.pontos.add(latitude=-200650000, longitude=-443150000)
    p_destino = trecho_rapel.pontos.add(latitude=-200655000, longitude=-443152000)
    assert p_origem.latitude == -200650000
    assert p_destino.longitude == -443152000

    trecho_rapel.precomputados.extensao_metros = 85
    trecho_rapel.precomputados.subida_ida_metros = 0
    trecho_rapel.precomputados.descida_ida_metros = 60
    trecho_rapel.precomputados.duracao_ida_segundos = 600
    trecho_rapel.precomputados.duracao_volta_segundos = 0
    trecho_rapel.precomputados.cotas_metros.extend([1410, 1350])

    dest = mapa_nav.destinos.add(alvo_uid="setor_totem_14")
    dest.localizacao.latitude = -200655000
    dest.localizacao.longitude = -443152000
    dest.poligono_area.add(latitude=-200654900, longitude=-443151900)

    marco = mapa_nav.marcos.add(
        tipo=croqui_pb2.TipoMarco.ORIENTACAO_BIFURCACAO,
        titulo="Bifurcação Totem",
        descricao="Pegar ramal à direita.",
        caminho_foto="imagens/bifurcacao_totem.webp",
    )
    marco.localizacao.latitude = -200660000
    marco.localizacao.longitude = -443158000
    var_conflito = marco.variantes_conflito.add(
        arquivo_origem="trilha_a.gpx",
        titulo="Bifurcação Direita",
        descricao="Entrar na mata fechada.",
    )
    var_conflito.localizacao_original.latitude = -200660015
    var_conflito.localizacao_original.longitude = -443158010

    dados = croqui.SerializeToString()
    rec = croqui_pb2.Croqui()
    rec.ParseFromString(dados)

    assert rec.mapa_navegacao.WhichOneof("arquivo") == "conteudo"
    nav_rec = rec.mapa_navegacao.conteudo
    assert len(nav_rec.estacionamentos) == 1
    assert nav_rec.estacionamentos[0].tipo_veiculo == croqui_pb2.TipoAcessoVeiculo.PASSEIO
    assert len(nav_rec.trechos) == 1
    assert nav_rec.trechos[0].modalidade == croqui_pb2.ModalidadeTrecho.RAPEL
    assert nav_rec.trechos[0].sentido == croqui_pb2.SentidoTrecho.APENAS_ORIGEM_DESTINO
    assert nav_rec.trechos[0].ocultar_exportacao_osm is True
    assert nav_rec.trechos[0].precomputados.descida_ida_metros == 60
    assert list(nav_rec.trechos[0].precomputados.cotas_metros) == [1410, 1350]
    assert len(nav_rec.destinos) == 1
    assert nav_rec.destinos[0].alvo_uid == "setor_totem_14"
    assert len(nav_rec.marcos) == 1
    assert len(nav_rec.marcos[0].variantes_conflito) == 1
    assert nav_rec.marcos[0].variantes_conflito[0].arquivo_origem == "trilha_a.gpx"


def test_base_contexto_vetorial_invisivel_e_deltas_packed_sint32() -> None:
    """
    Valida ArquivoBaseVetorial (ONEOF_CONTEUDO) e BaseContextoVetorial (INVISIVEL) com
    feições lineares, polígonos e curvas de nível codificados em deltas packed sint32.
    """
    campo_base = croqui_pb2.MapaNavegacao.DESCRIPTOR.fields_by_name["base_vetorial"]
    assert (
        campo_base.GetOptions().Extensions[croqui_pb2.formato_na_ui]
        == croqui_pb2.CampoFormatoUi.INVISIVEL
    )

    opts_arq_base = croqui_pb2.ArquivoBaseVetorial.DESCRIPTOR.GetOptions()
    assert (
        opts_arq_base.Extensions[croqui_pb2.mensagem_formato_na_ui]
        == croqui_pb2.MensagemFormatoUi.ONEOF_CONTEUDO
    )

    for cls_invisivel in (
        croqui_pb2.BaseContextoVetorial,
        croqui_pb2.CaixaGeografica,
        croqui_pb2.FeicaoLinearCompacta,
        croqui_pb2.PoligonoCompacto,
        croqui_pb2.CurvaNivelCompacta,
    ):
        opts = cls_invisivel.DESCRIPTOR.GetOptions()
        assert (
            opts.Extensions[croqui_pb2.mensagem_formato_na_ui]
            == croqui_pb2.MensagemFormatoUi.INVISIVEL
        )

    for cls_compacta in (
        croqui_pb2.FeicaoLinearCompacta,
        croqui_pb2.PoligonoCompacto,
        croqui_pb2.CurvaNivelCompacta,
    ):
        campo_deltas = cls_compacta.DESCRIPTOR.fields_by_name["deltas_lat_lon_e7"]
        assert campo_deltas.is_repeated is True
        assert campo_deltas.is_packed is True

    mapa_nav = croqui_pb2.MapaNavegacao()
    mapa_nav.base_vetorial.caminho = "base_navegacao.yaml"
    assert mapa_nav.base_vetorial.WhichOneof("arquivo") == "caminho"

    base = croqui_pb2.BaseContextoVetorial(versao=1)
    base.envelope.min_latitude_e7 = -200800000
    base.envelope.min_longitude_e7 = -443300000
    base.envelope.max_latitude_e7 = -200500000
    base.envelope.max_longitude_e7 = -443000000

    rio = base.feicoes_lineares.add(
        categoria=croqui_pb2.CategoriaFeicaoOsm.HIDROGRAFIA,
        nome="Córrego da Serra",
        lat_inicial_e7=-200700000,
        lon_inicial_e7=-443200000,
        deltas_lat_lon_e7=[120, -80, 240, -150],
    )
    mata = base.poligonos.add(
        categoria=croqui_pb2.CategoriaFeicaoOsm.MATA_VEGETACAO,
        lat_inicial_e7=-200710000,
        lon_inicial_e7=-443210000,
        deltas_lat_lon_e7=[500, 0, 0, 500, -500, -500],
    )
    curva = base.curvas_nivel.add(
        cota_metros=1250,
        mestra=True,
        lat_inicial_e7=-200650000,
        lon_inicial_e7=-443150000,
        deltas_lat_lon_e7=[45, 60, 50, 55],
    )
    assert rio.nome == "Córrego da Serra"
    assert mata.categoria == croqui_pb2.CategoriaFeicaoOsm.MATA_VEGETACAO
    assert curva.mestra is True

    mapa_inline = croqui_pb2.MapaNavegacao()
    mapa_inline.base_vetorial.conteudo.CopyFrom(base)
    rec = croqui_pb2.MapaNavegacao()
    rec.ParseFromString(mapa_inline.SerializeToString())

    assert rec.base_vetorial.conteudo.versao == 1
    assert list(rec.base_vetorial.conteudo.curvas_nivel[0].deltas_lat_lon_e7) == [45, 60, 50, 55]
    assert rec.base_vetorial.conteudo.curvas_nivel[0].cota_metros == 1250


def test_croqui_unificado_e_deprecacao_v4_pico_e_resumo_croqui() -> None:
    """
    Valida a unificação dos campos de Pico na raiz de Croqui, ordem ergonômica,
    PrecomputadosCroqui, ResumoCroqui auto-contido e ocultação/deprecação de Pico/picos/descricao.
    """
    desc_croqui = croqui_pb2.Croqui.DESCRIPTOR
    tags_esperadas = {
        "cidade": 19,
        "estado": 20,
        "resumo": 21,
        "localizacao": 22,
        "url_google_maps": 23,
        "mapas_gerais": 24,
        "mapa_navegacao": 25,
        "setores_ou_grupos": 26,
        "nome_associacao": 27,
        "url_filiacao_associacao": 28,
        "chave_pix_manutencao": 29,
        "patrocinadores": 30,
        "precomputados": 31,
        "malha_estrada": 32,
    }
    for nome_campo, tag_esperada in tags_esperadas.items():
        assert nome_campo in desc_croqui.fields_by_name, f"Campo {nome_campo} ausente em Croqui"
        assert desc_croqui.fields_by_name[nome_campo].number == tag_esperada

    # Ordem dos campos principais visíveis e não-avançados no topo
    visiveis_principais = [
        f.name
        for f in desc_croqui.fields
        if f.GetOptions().Extensions[croqui_pb2.formato_na_ui]
        != croqui_pb2.CampoFormatoUi.INVISIVEL
        and not f.GetOptions().Extensions[croqui_pb2.avancado]
    ]
    assert visiveis_principais[:6] == [
        "nome",
        "cidade",
        "estado",
        "resumo",
        "localizacao",
        "url_google_maps",
    ]

    # Campos deprecados e invisíveis para dual-write v4
    for campo_legado in ("descricao", "picos"):
        f_leg = desc_croqui.fields_by_name[campo_legado]
        assert f_leg.GetOptions().deprecated is True
        assert (
            f_leg.GetOptions().Extensions[croqui_pb2.formato_na_ui]
            == croqui_pb2.CampoFormatoUi.INVISIVEL
        )

    opts_pico = croqui_pb2.Pico.DESCRIPTOR.GetOptions()
    assert opts_pico.deprecated is True
    assert (
        opts_pico.Extensions[croqui_pb2.mensagem_formato_na_ui]
        == croqui_pb2.MensagemFormatoUi.INVISIVEL
    )

    # PrecomputadosCroqui e ResumoCroqui
    assert hasattr(croqui_pb2, "PrecomputadosCroqui")
    assert not hasattr(croqui_pb2, "PrecomputadosPico")
    assert not hasattr(croqui_pb2, "MapaNavegacaoPico")
    assert not hasattr(croqui_pb2, "EstacionamentoPico")
    assert not hasattr(croqui_pb2, "MalhaEstradaPico")

    desc_resumo = indice_pb2.ResumoCroqui.DESCRIPTOR
    assert desc_resumo.fields_by_name["cidade"].number == 14
    assert desc_resumo.fields_by_name["estado"].number == 15
    assert "resumo" not in desc_resumo.fields_by_name
    assert "descricao" not in desc_resumo.fields_by_name
    assert 3 not in desc_resumo.fields_by_number
    assert 13 not in desc_resumo.fields_by_number


def test_remocao_trilha_e_reserva_campos_legados_em_setor_e_grupo() -> None:
    """
    Garante corte limpo: mensagem Trilha removida e tags/nomes legados de localização
    e trilhas reservados em Setor (2, 3, 4) e Grupo (6, 7).
    """
    assert not hasattr(croqui_pb2, "Trilha")
    assert "Trilha" not in croqui_pb2.DESCRIPTOR.message_types_by_name

    desc_setor = croqui_pb2.Setor.DESCRIPTOR
    for nome_removido in ("localizacao_estacionamento", "localizacao_escalada", "trilhas"):
        assert nome_removido not in desc_setor.fields_by_name
    for tag_reservada in (2, 3, 4):
        assert tag_reservada not in desc_setor.fields_by_number

    desc_grupo = croqui_pb2.Grupo.DESCRIPTOR
    for nome_removido in ("localizacao_estacionamento", "localizacao_escalada"):
        assert nome_removido not in desc_grupo.fields_by_name
    for tag_reservada in (6, 7):
        assert tag_reservada not in desc_grupo.fields_by_number


def test_paginas_croqui_estruturadas_e_deprecacao_botoes_v4() -> None:
    """
    Valida MensagemFormatoUi.TRANSPARENTE, SecaoPaginas (conteudo + subpaginas) e PaginasCroqui
    transparente (regras=5, explorar=6, comunidade=7 com tags 1..4 e campo capa reservados),
    além da deprecação e invisibilidade de botoes/Botao/DestinoBotao.
    """
    assert croqui_pb2.MensagemFormatoUi.TRANSPARENTE == 8

    desc_croqui = croqui_pb2.Croqui.DESCRIPTOR
    assert "paginas" in desc_croqui.fields_by_name
    campo_paginas = desc_croqui.fields_by_name["paginas"]
    assert campo_paginas.number == 33
    assert campo_paginas.message_type.name == "PaginasCroqui"
    assert campo_paginas.GetOptions().Extensions[croqui_pb2.texto_na_ui] == "Páginas do Croqui"

    # Deprecação e invisibilidade de botoes, Botao e DestinoBotao
    campo_botoes = desc_croqui.fields_by_name["botoes"]
    assert campo_botoes.number == 14
    assert campo_botoes.GetOptions().deprecated is True
    assert (
        campo_botoes.GetOptions().Extensions[croqui_pb2.formato_na_ui]
        == croqui_pb2.CampoFormatoUi.INVISIVEL
    )

    for nome_legado in ("Botao", "DestinoBotao"):
        opts_leg = croqui_pb2.DESCRIPTOR.message_types_by_name[nome_legado].GetOptions()
        assert opts_leg.deprecated is True
        assert (
            opts_leg.Extensions[croqui_pb2.mensagem_formato_na_ui]
            == croqui_pb2.MensagemFormatoUi.INVISIVEL
        )

    # Estrutura de PaginasCroqui (TRANSPARENTE na UI)
    desc_paginas = croqui_pb2.PaginasCroqui.DESCRIPTOR
    assert (
        desc_paginas.GetOptions().Extensions[croqui_pb2.mensagem_formato_na_ui]
        == croqui_pb2.MensagemFormatoUi.TRANSPARENTE
    )
    assert "capa" not in desc_paginas.fields_by_name
    for tag_reservada in (1, 2, 3, 4):
        assert tag_reservada not in desc_paginas.fields_by_number

    for nome_secao, tag_esperada, rotulo_esperado in (
        ("regras", 5, "Regras"),
        ("explorar", 6, "Explorar"),
        ("comunidade", 7, "Comunidade"),
    ):
        f_sec = desc_paginas.fields_by_name[nome_secao]
        assert f_sec.number == tag_esperada
        assert f_sec.is_repeated is False
        assert f_sec.message_type.name == "SecaoPaginas"
        assert f_sec.GetOptions().Extensions[croqui_pb2.texto_na_ui] == rotulo_esperado

    # Estrutura de SecaoPaginas (SEPARADO na UI com conteudo base + subpaginas)
    desc_secao = croqui_pb2.SecaoPaginas.DESCRIPTOR
    assert (
        desc_secao.GetOptions().Extensions[croqui_pb2.mensagem_formato_na_ui]
        == croqui_pb2.MensagemFormatoUi.SEPARADO
    )
    assert desc_secao.GetOptions().Extensions[croqui_pb2.mensagem_texto_na_ui] == "Seção"
    f_conteudo = desc_secao.fields_by_name["conteudo"]
    assert f_conteudo.number == 1
    assert f_conteudo.message_type.name == "ArquivoMarkdown"
    assert f_conteudo.GetOptions().Extensions[croqui_pb2.texto_na_ui] == "Conteúdo da Seção"
    f_subpaginas = desc_secao.fields_by_name["subpaginas"]
    assert f_subpaginas.number == 2
    assert f_subpaginas.is_repeated is True
    assert f_subpaginas.message_type.name == "PaginaTexto"
    assert f_subpaginas.GetOptions().Extensions[croqui_pb2.texto_na_ui] == "Subpáginas"

    # Estrutura de PaginaTexto
    desc_pagina = croqui_pb2.PaginaTexto.DESCRIPTOR
    assert (
        desc_pagina.GetOptions().Extensions[croqui_pb2.mensagem_formato_na_ui]
        == croqui_pb2.MensagemFormatoUi.SEPARADO
    )
    assert desc_pagina.GetOptions().Extensions[croqui_pb2.mensagem_texto_na_ui] == "Página"
    assert desc_pagina.fields_by_name["uid"].number == 1
    assert (
        desc_pagina.fields_by_name["uid"].GetOptions().Extensions[croqui_pb2.formato_na_ui]
        == croqui_pb2.CampoFormatoUi.INVISIVEL
    )
    assert desc_pagina.fields_by_name["titulo"].number == 2
    assert (
        desc_pagina.fields_by_name["titulo"].GetOptions().Extensions[croqui_pb2.titulo_na_ui]
        is True
    )
    assert desc_pagina.fields_by_name["subtitulo"].number == 3
    assert desc_pagina.fields_by_name["conteudo"].number == 4
    assert desc_pagina.fields_by_name["conteudo"].message_type.name == "ArquivoMarkdown"

    # Serialização round-trip de conteúdo base e subpáginas nas três seções
    croqui = croqui_pb2.Croqui(nome="Pedra Teste")
    croqui.paginas.regras.conteudo.conteudo = "# Regras Gerais"
    p_regra = croqui.paginas.regras.subpaginas.add(
        uid="A1b2C3d4E5f6G7", titulo="Conduta", subtitulo="Mínimo impacto"
    )
    p_regra.conteudo.conteudo = "Leve seu lixo."
    croqui.paginas.explorar.conteudo.caminho = "capa.md"
    p_exp = croqui.paginas.explorar.subpaginas.add(uid="H8i9J0k1L2m3N4", titulo="Como Chegar")
    p_exp.conteudo.caminho = "como_chegar.md"
    croqui.paginas.comunidade.conteudo.conteudo = "Créditos da comunidade."
    p_com = croqui.paginas.comunidade.subpaginas.add(uid="P5q6R7s8T9u0V1", titulo="Apoiadores")
    p_com.conteudo.conteudo = "Equipe local."

    recuperado = croqui_pb2.Croqui()
    recuperado.ParseFromString(croqui.SerializeToString())
    assert recuperado.paginas.regras.conteudo.conteudo == "# Regras Gerais"
    assert recuperado.paginas.regras.subpaginas[0].uid == "A1b2C3d4E5f6G7"
    assert recuperado.paginas.regras.subpaginas[0].subtitulo == "Mínimo impacto"
    assert recuperado.paginas.explorar.conteudo.caminho == "capa.md"
    assert recuperado.paginas.explorar.subpaginas[0].conteudo.caminho == "como_chegar.md"
    assert recuperado.paginas.comunidade.conteudo.conteudo == "Créditos da comunidade."
    assert recuperado.paginas.comunidade.subpaginas[0].titulo == "Apoiadores"


def test_no_trajeto_e_marcador_compilado_possuem_cor_opcional_com_presenca_explicita() -> None:
    """Valida que NoTrajeto e MarcadorCompilado suportam campo cor opcional com presença explícita."""
    desc_no = croqui_pb2.NoTrajeto.DESCRIPTOR
    assert "cor" in desc_no.fields_by_name
    campo_cor_no = desc_no.fields_by_name["cor"]
    assert campo_cor_no.number == 7
    assert campo_cor_no.GetOptions().Extensions[croqui_pb2.texto_na_ui] == "Cor"

    desc_marc = croqui_pb2.MarcadorCompilado.DESCRIPTOR
    assert "cor" in desc_marc.fields_by_name
    assert desc_marc.fields_by_name["cor"].number == 8

    # Sem cor definida: HasField("cor") deve ser False
    no_sem_cor = croqui_pb2.NoTrajeto(x=10, y=20, tipo=croqui_pb2.NoTrajeto.TipoNo.TOP_PARADA)
    assert not no_sem_cor.HasField("cor")

    # Com cor definida: serialização round-trip preserva presença e valor
    no_com_cor = croqui_pb2.NoTrajeto(
        x=10,
        y=20,
        tipo=croqui_pb2.NoTrajeto.TipoNo.TOP_PARADA,
        cor="#00E5FF",
    )
    assert no_com_cor.HasField("cor")
    no_rec = croqui_pb2.NoTrajeto()
    no_rec.ParseFromString(no_com_cor.SerializeToString())
    assert no_rec.HasField("cor")
    assert no_rec.cor == "#00E5FF"

    marc_sem_cor = croqui_pb2.MarcadorCompilado(
        x=10, y=20, tipo=croqui_pb2.NoTrajeto.TipoNo.TOP_PARADA
    )
    assert not marc_sem_cor.HasField("cor")

    marc_com_cor = croqui_pb2.MarcadorCompilado(
        x=10,
        y=20,
        tipo=croqui_pb2.NoTrajeto.TipoNo.TOP_PARADA,
        cor="#FF1744",
    )
    marc_rec = croqui_pb2.MarcadorCompilado()
    marc_rec.ParseFromString(marc_com_cor.SerializeToString())
    assert marc_rec.HasField("cor")
    assert marc_rec.cor == "#FF1744"


def test_dinamico_proto_remove_mensagens_legadas_de_previsao_individual() -> None:
    """Valida o corte limpo de `PrevisaoPicoDetalhada`, `SeriePrevisaoFonte` e `ResumoDiaPrevisao`."""
    mensagens = dinamico_pb2.DESCRIPTOR.message_types_by_name
    assert "PrevisaoPicoDetalhada" not in mensagens
    assert "SeriePrevisaoFonte" not in mensagens
    assert "ResumoDiaPrevisao" not in mensagens


def test_dinamico_proto_encapsula_enums_consenso_com_indefinido_zero() -> None:
    """Valida Princípio IX nos enums de `dinamico.proto`, incluindo `SeloProvenienciaChuvaPassada`."""
    for cls_enum in (
        dinamico_pb2.FonteDeslocamentoChuva,
        dinamico_pb2.StatusMedicaoChuvaDinamico,
        dinamico_pb2.StatusSaudeFonteDinamica,
        dinamico_pb2.NivelAlertaInmet,
        dinamico_pb2.TipoArtefatoDinamico,
        dinamico_pb2.SeloProvenienciaChuvaPassada,
    ):
        assert hasattr(cls_enum, "Enum")
        assert cls_enum.INDEFINIDO == 0

    assert "PREVISAO" not in dinamico_pb2.TipoArtefatoDinamico.Enum.DESCRIPTOR.values_by_name
    assert dinamico_pb2.TipoArtefatoDinamico.COMUNIDADE == 2
    assert dinamico_pb2.SeloProvenienciaChuvaPassada.HIBRIDO_CEMADEN == 1
    assert dinamico_pb2.SeloProvenienciaChuvaPassada.SATELITE_COMPLETO == 2
    assert dinamico_pb2.SeloProvenienciaChuvaPassada.SATELITE_MERGE_PARDIG == 3
    assert dinamico_pb2.SeloProvenienciaChuvaPassada.SATELITE_MERGE_RECENTE == 4
    assert dinamico_pb2.SeloProvenienciaChuvaPassada.INDISPONIVEL == 5


def test_dinamico_proto_preserva_leitura_wire_de_tags_e_enum_legados_reservados() -> None:
    """
    Garante que payloads legados com as tags reservadas (2 e 5) de `ResumoDinamicoPico`
    caem em campos desconhecidos sem corromper os campos ativos, e que o enum aberto de
    Edition 2023 em `TipoArtefatoDinamico` preserva o valor numérico legado `1`.
    """

    def _campo_str(tag: int, texto: str) -> bytes:
        dados = texto.encode("utf-8")
        return bytes([(tag << 3) | 2, len(dados)]) + dados

    payload_resumo_legado = (
        _campo_str(1, "br_mg_lapinha")
        + _campo_str(2, "sha_legado")
        + _campo_str(3, "2026-12-31T12:00:00Z")
        + bytes([(4 << 3) | 0, 3])
        + _campo_str(5, "dias_previsao_legado")
    )
    resumo_legado = dinamico_pb2.ResumoDinamicoPico()
    resumo_legado.ParseFromString(payload_resumo_legado)
    tamanho_com_desconhecidos = len(resumo_legado.SerializeToString())
    resumo_legado.DiscardUnknownFields()
    assert len(resumo_legado.SerializeToString()) < tamanho_com_desconhecidos
    assert resumo_legado.pico_id == "br_mg_lapinha"
    assert resumo_legado.atualizado_em == "2026-12-31T12:00:00Z"
    assert resumo_legado.alerta_inmet_maximo == dinamico_pb2.NivelAlertaInmet.PERIGO

    # Enum aberto (Edition 2023): valor numérico legado `1` (antigo PREVISAO) sobrevive no wire
    payload_artefato_legado = bytes([(1 << 3) | 0, 1]) + _campo_str(
        2, "v1/picos/x/previsao.binarypb"
    )
    artefato_legado = dinamico_pb2.ArtefatoDinamicoPico()
    artefato_legado.ParseFromString(payload_artefato_legado)
    assert artefato_legado.tipo == 1
    assert artefato_legado.caminho_relativo == "v1/picos/x/previsao.binarypb"


def test_shard_consenso_clima_round_trip_preserva_nan_e_proveniencia() -> None:
    """Valida round-trip completo de `ShardConsensoClima` e `ConsensoClimaPico` com `math.nan`."""
    import math

    shard = dinamico_pb2.ShardConsensoClima(
        shard_id=0,
        gerado_em="2026-12-31T14:08:12Z",
        inclui_weathernext_3=True,
        versao_modelos="a1b2c3d4",
    )
    pico = shard.picos.add(
        croqui_uid="V1StGXR8_Z5jdH",
        gerado_em="2026-12-31T14:08:12Z",
        degradado=False,
        chuva_passada_24h_mm=1.4,
        chuva_passada_48h_mm=5.2,
        chuva_passada_72h_mm=12.8,
        chuva_passada_120h_mm=math.nan,
    )
    pico.chuva_passada_6h.add(
        inicio_utc_s=1798704000,
        mm=1.4,
        prob_0p2mm=0.82,
        prob_2mm=0.35,
        prob_10mm=0.04,
        proveniencia=dinamico_pb2.SeloProvenienciaChuvaPassada.HIBRIDO_CEMADEN,
    )
    pico.atmosfera_passada_3h.timestamp_utc_s.extend([1798704000, 1798714800])
    pico.atmosfera_passada_3h.temp_c.extend([21.5, math.nan])
    pico.atmosfera_passada_3h.ponto_orvalho_c.extend([15.2, math.nan])
    pico.atmosfera_passada_3h.umidade_pct.extend([67.0, math.nan])
    pico.atmosfera_passada_3h.vpd_kpa.extend([0.85, math.nan])
    pico.atmosfera_passada_3h.vento_kmh.extend([9.5, math.nan])
    pico.atmosfera_passada_3h.direcao_vento_graus.extend([135.0, math.nan])
    pico.atmosfera_passada_3h.radiacao_solar_wm2.extend([420.0, 0.0])
    pico.atmosfera_passada_3h.transmissividade_solar.extend([0.62, math.nan])
    pico.atmosfera_passada_3h.evaporacao_potencial_mm_h.extend([0.38, 0.04])

    pico.chuva_futura_6h.add(
        inicio_utc_s=1798725600,
        mm_esperado=0.3,
        mm_p90=2.1,
        prob_0p2mm=0.32,
        prob_2mm=0.12,
        prob_10mm=0.01,
    )
    pico.chuva_futura_24h.add(
        data_local="2026-12-31",
        mm_esperado=0.8,
        mm_p90=4.5,
        prob_0p2mm=0.41,
        prob_2mm=0.15,
        prob_10mm=0.02,
    )
    pico.atmosfera_futura.timestamp_utc_s.extend([1798725600, 1798729200])
    pico.atmosfera_futura.temp_c.extend([25.0, 26.2])
    pico.atmosfera_futura.ponto_orvalho_c.extend([14.0, 13.8])
    pico.atmosfera_futura.umidade_pct.extend([50.5, 46.2])
    pico.atmosfera_futura.vpd_kpa.extend([1.56, 1.82])
    pico.atmosfera_futura.vento_kmh.extend([12.0, 14.5])
    pico.atmosfera_futura.direcao_vento_graus.extend([90.0, 95.0])
    pico.atmosfera_futura.radiacao_solar_wm2.extend([710.0, 830.0])
    pico.atmosfera_futura.transmissividade_solar.extend([0.74, 0.79])
    pico.atmosfera_futura.evaporacao_potencial_mm_h.extend([0.55, 0.64])
    pico.raios_futuros_6h.add(
        inicio_utc_s=1798725600,
        prob_raio_25km_n2=0.18,
        prob_raio_15km_n2=0.09,
        prob_tempestade_25km_n10=0.05,
    )
    pico.raios_diurnos.add(
        data_local="2026-12-31",
        prob_raio_25km_n2=0.22,
        prob_raio_15km_n2=0.11,
        prob_tempestade_25km_n10=0.06,
    )

    shard_rec = dinamico_pb2.ShardConsensoClima()
    shard_rec.ParseFromString(shard.SerializeToString())
    assert shard_rec.shard_id == 0
    assert shard_rec.inclui_weathernext_3 is True
    assert shard_rec.versao_modelos == "a1b2c3d4"
    assert shard_rec.picos[0].croqui_uid == "V1StGXR8_Z5jdH"
    assert math.isnan(shard_rec.picos[0].chuva_passada_120h_mm)
    assert math.isnan(shard_rec.picos[0].atmosfera_passada_3h.temp_c[1])
    assert (
        shard_rec.picos[0].chuva_passada_6h[0].proveniencia
        == dinamico_pb2.SeloProvenienciaChuvaPassada.HIBRIDO_CEMADEN
    )


def test_estado_consenso_clima_round_trip_preserva_metadados_e_shards() -> None:
    """Valida round-trip completo do manifesto Single-Writer `EstadoConsensoClima`."""
    sha_exemplo = "9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08"
    estado = dinamico_pb2.EstadoConsensoClima(
        gerado_em="2026-12-31T14:08:12Z",
        data_inicial_local="2026-12-31",
        inclui_weathernext_3=True,
        degradado=True,
        total_pilares_ativos=11,
        fontes_ausentes=["ukmo_global_deterministic_10km"],
    )
    estado.shards.add(
        shard_id=0,
        caminho_relativo_versionado=f"v2/consenso/shards/s00.binarypb?v={sha_exemplo}",
    )
    resumo_mapa = estado.resumos_picos.add(
        croqui_uid="V1StGXR8_Z5jdH",
        shard_id=0,
        chuva_passada_24h_mm=1.4,
        chuva_passada_72h_mm=12.8,
    )
    resumo_mapa.dias.add(
        prob_chuva_2mm=0.12,
        chuva_mm=0.3,
        prob_raio_25km_n2=0.08,
        temp_min_c=16.2,
        temp_max_c=27.5,
    )
    estado_rec = dinamico_pb2.EstadoConsensoClima()
    estado_rec.ParseFromString(estado.SerializeToString())
    assert estado_rec == estado


def test_indice_dinamico_incorpora_consensos_shards_e_alertas_inmet() -> None:
    """Valida round-trip de `IndiceDinamico` com `shards_consenso`, `consensos_picos` e `alertas_inmet`."""
    sha_exemplo = "9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08"
    indice = dinamico_pb2.IndiceDinamico(
        gerado_em="2026-12-31T14:10:00Z",
        consenso_gerado_em="2026-12-31T14:08:12Z",
        consenso_data_inicial_local="2026-12-31",
        consenso_degradado=False,
    )
    indice.shards_consenso.add(
        shard_id=0,
        caminho_relativo_versionado=f"v2/consenso/shards/s00.binarypb?v={sha_exemplo}",
    )
    pico_mapa = indice.consensos_picos.add(
        croqui_uid="V1StGXR8_Z5jdH",
        shard_id=0,
        chuva_passada_24h_mm=1.4,
        chuva_passada_72h_mm=12.8,
    )
    pico_mapa.dias.add(
        prob_chuva_2mm=0.12,
        chuva_mm=0.3,
        prob_raio_25km_n2=0.08,
        temp_min_c=16.2,
        temp_max_c=27.5,
    )
    resumo_din = indice.resumos_picos.add(
        pico_id="br_mg_lapinha",
        atualizado_em="2026-12-31T14:10:00Z",
        alerta_inmet_maximo=dinamico_pb2.NivelAlertaInmet.PERIGO,
    )
    resumo_din.arquivos.add(
        tipo=dinamico_pb2.TipoArtefatoDinamico.COMUNIDADE,
        caminho_relativo="v1/picos/br_mg_lapinha/comunidade.binarypb",
        checksum_sha256=sha_exemplo,
    )
    alerta = resumo_din.alertas_inmet.add(
        id_aviso="AV-1",
        nivel=dinamico_pb2.NivelAlertaInmet.PERIGO,
        evento="Tempestade",
        inicio_utc="2026-12-31T15:00:00Z",
        fim_utc="2027-01-01T00:00:00Z",
        descricao="Chuva intensa e rajadas.",
    )
    alerta.riscos.append("Queda de galhos")

    ind_rec = dinamico_pb2.IndiceDinamico()
    ind_rec.ParseFromString(indice.SerializeToString())
    assert ind_rec == indice
    assert ind_rec.resumos_picos[0].alertas_inmet[0].id_aviso == "AV-1"
    assert ind_rec.shards_consenso[0].caminho_relativo_versionado.endswith(f"?v={sha_exemplo}")


def test_picos_parceiros_proto_serializa_catalogo_com_nanoid_e_srtm() -> None:
    """Valida round-trip completo de `CatalogoPicosParceiros` em `proto/picos_parceiros.proto`."""
    catalogo = picos_parceiros_pb2.CatalogoPicosParceiros(gerado_em="2026-12-31T14:00:00Z")
    catalogo.picos.add(
        uid="PrcUid12345678",
        nome="Pedra do Baú",
        cidade="São Bento do Sapucaí",
        estado="SP",
        pais_iso2="BR",
        latitude=-22.6889,
        longitude=-45.6594,
        altitude_m=1950.5,
        origem="dapraescalar",
    )
    recuperado = picos_parceiros_pb2.CatalogoPicosParceiros()
    recuperado.ParseFromString(catalogo.SerializeToString())
    assert recuperado == catalogo
    assert recuperado.picos[0].uid == "PrcUid12345678"
    assert recuperado.picos[0].pais_iso2 == "BR"
    assert recuperado.picos[0].origem == "dapraescalar"


def test_croqui_idioma_original_e_uids_traducao_entidades() -> None:
    """
    Valida `Croqui.idioma_original = 34` (preservando os 6 campos principais visíveis) e
    o campo `uid` invisível em TrechoNavegacao (7), Estacionamento (6), MarcoNavegacao (7)
    e Patrocinador (5) conforme a PEA-0023.
    """
    desc_croqui = croqui_pb2.Croqui.DESCRIPTOR
    assert "idioma_original" in desc_croqui.fields_by_name
    campo_idioma = desc_croqui.fields_by_name["idioma_original"]
    assert campo_idioma.number == 34
    assert campo_idioma.GetOptions().Extensions[croqui_pb2.texto_na_ui] == "Idioma Original"

    campo_uid_pat = croqui_pb2.Patrocinador.DESCRIPTOR.fields_by_name["uid"]
    assert campo_uid_pat.number == 5
    assert (
        campo_uid_pat.GetOptions().Extensions[croqui_pb2.formato_na_ui]
        == croqui_pb2.CampoFormatoUi.INVISIVEL
    )

    croqui = croqui_pb2.Croqui(
        uid="CrqUid12345678",
        nome="Serra do Cipó",
        idioma_original="pt-BR",
    )
    pat = croqui.patrocinadores.add(
        uid="PatUid12345678",
        nome="Apoio Local",
        mensagem="Mantenha a rocha limpa.",
    )
    est = croqui.mapa_navegacao.conteudo.estacionamentos.add(
        uid="EstUid12345678",
        nome="Estacionamento Principal",
    )
    trecho = croqui.mapa_navegacao.conteudo.trechos.add(
        uid="TrcUid12345678",
        nome="Trilha de Acesso",
    )
    marco = croqui.mapa_navegacao.conteudo.marcos.add(
        uid="MrcUid12345678",
        titulo="Bifurcação",
    )
    assert pat.uid == "PatUid12345678"
    assert est.uid == "EstUid12345678"
    assert trecho.uid == "TrcUid12345678"
    assert marco.uid == "MrcUid12345678"

    recuperado = croqui_pb2.Croqui()
    recuperado.ParseFromString(croqui.SerializeToString())
    assert recuperado.idioma_original == "pt-BR"
    assert recuperado.patrocinadores[0].uid == "PatUid12345678"
    assert recuperado.mapa_navegacao.conteudo.estacionamentos[0].uid == "EstUid12345678"
    assert recuperado.mapa_navegacao.conteudo.trechos[0].uid == "TrcUid12345678"
    assert recuperado.mapa_navegacao.conteudo.marcos[0].uid == "MrcUid12345678"


def test_pacote_traducao_croqui_serializacao_round_trip_e_precomputados() -> None:
    """
    Valida separação em `traducao_croqui.proto`, `OrigemTraducaoPacote.Enum` (Princípio IX),
    `PrecomputadosCroqui.idiomas_traducao_disponiveis`, mapa direto `uid -> campo -> texto`,
    presença IMPLICIT em `PrecomputadosTraducaoCroqui` e round-trip completo em japonês e árabe.
    """
    assert "PacoteTraducaoCroqui" not in croqui_pb2.DESCRIPTOR.message_types_by_name
    assert (
        "idiomas_traducao_disponiveis" in croqui_pb2.PrecomputadosCroqui.DESCRIPTOR.fields_by_name
    )
    assert (
        croqui_pb2.PrecomputadosCroqui.DESCRIPTOR.fields_by_name[
            "idiomas_traducao_disponiveis"
        ].number
        == 9
    )

    assert hasattr(traducao_croqui_pb2.OrigemTraducaoPacote, "Enum")
    assert traducao_croqui_pb2.OrigemTraducaoPacote.INDEFINIDO == 0
    assert traducao_croqui_pb2.OrigemTraducaoPacote.TOTALMENTE_HUMANA == 1
    assert traducao_croqui_pb2.OrigemTraducaoPacote.MISTA_IA_E_HUMANA == 2
    assert traducao_croqui_pb2.OrigemTraducaoPacote.TOTALMENTE_IA == 3

    # Presença IMPLICIT: contem_traducao_desatualizada=False NÃO deve emitir tag 2 (\x10\x00)
    pre_em_dia = traducao_croqui_pb2.PrecomputadosTraducaoCroqui(
        origem_geral=traducao_croqui_pb2.OrigemTraducaoPacote.TOTALMENTE_IA,
        contem_traducao_desatualizada=False,
        total_campos_traduzidos=3,
        total_campos_desatualizados=0,
    )
    bytes_pre = pre_em_dia.SerializeToString()
    assert b"\x10\x00" not in bytes_pre

    croqui_meta = croqui_pb2.Croqui(
        uid="Cj7ql1orkaqEyg",
        idioma_original="pt-BR",
        precomputados=croqui_pb2.PrecomputadosCroqui(
            idiomas_traducao_disponiveis=["ar", "en", "ja"],
        ),
    )
    croqui_rec = croqui_pb2.Croqui()
    croqui_rec.ParseFromString(croqui_meta.SerializeToString())
    assert list(croqui_rec.precomputados.idiomas_traducao_disponiveis) == ["ar", "en", "ja"]

    pacote = traducao_croqui_pb2.PacoteTraducaoCroqui(
        croqui_uid="Cj7ql1orkaqEyg",
        idioma="ar",
        idioma_original="pt-BR",
        precomputados=traducao_croqui_pb2.PrecomputadosTraducaoCroqui(
            origem_geral=traducao_croqui_pb2.OrigemTraducaoPacote.MISTA_IA_E_HUMANA,
            contem_traducao_desatualizada=True,
            total_campos_traduzidos=3,
            total_campos_desatualizados=1,
        ),
    )
    pacote.entidades["Cj7ql1orkaqEyg"].campos["resumo"] = "موقع تسلق كلاسيكي في الحجر الجيري."
    pacote.entidades["Cj7ql1orkaqEyg"].campos["paginas.regras.conteudo"] = (
        "# القواعد المحلية\nحافظ على نظافة الصخور."  # noqa: RUF001
    )
    pacote.entidades["ViaUid12345678"].campos["descricao"] = "مقطع تقني في السقف."

    recuperado = traducao_croqui_pb2.PacoteTraducaoCroqui()
    recuperado.ParseFromString(pacote.SerializeToString())
    assert recuperado == pacote
    assert recuperado.croqui_uid == "Cj7ql1orkaqEyg"
    assert recuperado.idioma == "ar"
    assert recuperado.idioma_original == "pt-BR"
    assert (
        recuperado.precomputados.origem_geral
        == traducao_croqui_pb2.OrigemTraducaoPacote.MISTA_IA_E_HUMANA
    )
    assert recuperado.precomputados.contem_traducao_desatualizada is True
    assert recuperado.precomputados.total_campos_traduzidos == 3
    assert recuperado.precomputados.total_campos_desatualizados == 1
    assert recuperado.entidades["Cj7ql1orkaqEyg"].campos["resumo"] == (
        "موقع تسلق كلاسيكي في الحجر الجيري."
    )
    assert recuperado.entidades["ViaUid12345678"].campos["descricao"] == "مقطع تقني في السقف."


def test_resumo_croqui_remove_e_reserva_descricao_e_resumo_com_compatibilidade_wire() -> None:
    """
    Garante corte limpo de `ResumoCroqui.descricao` (tag 3) e `ResumoCroqui.resumo` (tag 13)
    em `proto/indice.proto`, preservando compatibilidade binária ao ler payloads antigos
    que ainda carreguem bytes nessas tags.
    """
    desc = indice_pb2.ResumoCroqui.DESCRIPTOR
    assert "descricao" not in desc.fields_by_name
    assert "resumo" not in desc.fields_by_name
    assert 3 not in desc.fields_by_number
    assert 13 not in desc.fields_by_number

    # Payload wire legado com tag 1 (id="pico_x"), tag 2 (nome="Pico X"),
    # tag 3 (descricao="Legado"), tag 13 (resumo="Resumo antigo") e tag 14 (cidade="Pains")
    def _campo_str(tag: int, texto: str) -> bytes:
        dados = texto.encode("utf-8")
        return bytes([(tag << 3) | 2, len(dados)]) + dados

    payload_legado = (
        _campo_str(1, "pico_x")
        + _campo_str(2, "Pico X")
        + _campo_str(3, "Legado")
        + _campo_str(13, "Resumo antigo")
        + _campo_str(14, "Pains")
    )
    resumo = indice_pb2.ResumoCroqui()
    resumo.ParseFromString(payload_legado)
    assert resumo.id == "pico_x"
    assert resumo.nome == "Pico X"
    assert resumo.cidade == "Pains"


def test_dinamico_proto_define_enums_comunidade_encapsulados_com_indefinido_zero() -> None:
    """
    Valida que `TipoArtefatoDinamico.COMUNIDADE == 2` e os novos enums comunitários
    seguem o Princípio IX (encapsulados em `Enum` iniciando em `INDEFINIDO = 0`).
    """
    assert dinamico_pb2.TipoArtefatoDinamico.COMUNIDADE == 2
    for cls_enum in (
        dinamico_pb2.TipoAscensaoComunidade,
        dinamico_pb2.CategoriaAlertaComunidade,
    ):
        assert hasattr(cls_enum, "Enum")
        assert cls_enum.INDEFINIDO == 0
    assert dinamico_pb2.TipoAscensaoComunidade.A_VISTA == 1
    assert dinamico_pb2.TipoAscensaoComunidade.FLASH == 2
    assert dinamico_pb2.TipoAscensaoComunidade.TRABALHADO == 3
    assert dinamico_pb2.TipoAscensaoComunidade.TENTATIVA == 4
    assert dinamico_pb2.CategoriaAlertaComunidade.FAUNA == 1
    assert dinamico_pb2.CategoriaAlertaComunidade.ROCHA_AGARRA_INSTAVEL == 2
    assert dinamico_pb2.CategoriaAlertaComunidade.PROTECAO_PRECARIA == 3
    assert dinamico_pb2.CategoriaAlertaComunidade.EXPOSICAO_E4_MAIS == 4


def test_voto_grau_comunidade_omite_identidade_pessoal_e_distingue_delta_zero_de_ausente() -> None:
    """
    Valida que `VotoGrauComunidade` não expõe nome nem avatar do escalador e utiliza
    presença explícita em `delta_grau` e `grau_sugerido` para distinguir `0` de ausente.
    """
    campos = dinamico_pb2.VotoGrauComunidade.DESCRIPTOR.fields_by_name
    assert "autor_nome_publico" not in campos
    assert "autor_avatar_url" not in campos

    voto_justo = dinamico_pb2.VotoGrauComunidade(
        autor_id_publico="autorAlpha1234",
        delta_grau=0,
        grau_sugerido=20,
        tipo_ascensao=dinamico_pb2.TipoAscensaoComunidade.A_VISTA,
        criado_em="2026-12-24T04:00:00Z",
    )
    rec_justo = dinamico_pb2.VotoGrauComunidade()
    rec_justo.ParseFromString(voto_justo.SerializeToString())
    assert rec_justo.HasField("delta_grau")
    assert rec_justo.delta_grau == 0
    assert rec_justo.HasField("grau_sugerido")
    assert rec_justo.grau_sugerido == 20

    voto_sem_delta = dinamico_pb2.VotoGrauComunidade(
        autor_id_publico="autorBeta12345",
        tipo_ascensao=dinamico_pb2.TipoAscensaoComunidade.TENTATIVA,
        criado_em="2026-12-24T04:01:00Z",
    )
    rec_sem_delta = dinamico_pb2.VotoGrauComunidade()
    rec_sem_delta.ParseFromString(voto_sem_delta.SerializeToString())
    assert not rec_sem_delta.HasField("delta_grau")
    assert not rec_sem_delta.HasField("grau_sugerido")


def test_comunidade_pico_serializa_comentarios_e_alertas_ativos_com_pico_id_slug() -> None:
    """
    Valida round-trip completo de `ComunidadePico` indexado por `pico_id` (`id_slug`),
    preservando comentários hidratados e alertas ativos com lista de confirmadores.
    """
    pacote = dinamico_pb2.ComunidadePico(
        pico_id="br_mg_serra_do_cipo",
        gerado_em="2026-12-24T04:00:00Z",
    )
    esc = pacote.escaladas.add(escalada_uid="escUid12345678")
    esc.comentarios.add(
        uid="22222222-2222-4222-8222-222222222222",
        autor_id_publico="autorAlpha1234",
        autor_nome_publico="Renato",
        autor_avatar_url="",
        tipo_ascensao=dinamico_pb2.TipoAscensaoComunidade.TRABALHADO,
        texto="Seca rápido após chuva.",
        criado_em="2026-12-24T03:00:00Z",
    )
    alerta = esc.alertas_ativos.add(
        uid="alertaUid12345",
        categoria=dinamico_pb2.CategoriaAlertaComunidade.PROTECAO_PRECARIA,
        detalhe="Chapeleta oxidada na 3ª costura",
        autor_id_publico="autorAlpha1234",
        autor_nome_publico="Renato",
        criado_em="2026-12-24T03:10:00Z",
    )
    alerta.confirmadores_uids.extend(["autorAlpha1234", "autorBeta12345"])

    rec = dinamico_pb2.ComunidadePico()
    rec.ParseFromString(pacote.SerializeToString())
    assert rec == pacote
    assert rec.pico_id == "br_mg_serra_do_cipo"
    assert list(rec.escaladas[0].alertas_ativos[0].confirmadores_uids) == [
        "autorAlpha1234",
        "autorBeta12345",
    ]
