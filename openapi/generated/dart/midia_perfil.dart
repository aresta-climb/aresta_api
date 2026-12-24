// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/gerador_openapi.py — NÃO EDITE MANUALMENTE.

const String urlServidorPadraoMidiaPerfil = 'https://serving.arestaclimb.com';
const String rotaEnviarAvatarMidiaPerfil = '/api/v1/perfil/midia/avatar.webp';
const String rotaRemoverMidiaPerfil = '/api/v1/perfil/midia';
const String rotaRemoverMidiaPerfilAdmin = '/api/v1/admin/perfil/{autor_id_publico}/midia';
const String rotaVerificarSaudeAdminMidiaPerfil = '/api/v1/admin/perfil/saude';
const String rotaObterArquivoMidiaPerfil = '/perfil/{autor_id_publico}/{arquivo}';

class RespostaUploadMidiaPerfil {
  final String autorIdPublico;
  final String avatarUrl;
  final String sha256;
  final int tamanhoBytes;

  const RespostaUploadMidiaPerfil({
    required this.autorIdPublico,
    required this.avatarUrl,
    required this.sha256,
    required this.tamanhoBytes,
  });

  factory RespostaUploadMidiaPerfil.fromJson(Map<String, dynamic> json) {
    return RespostaUploadMidiaPerfil(
      autorIdPublico: json['autor_id_publico'] as String,
      avatarUrl: json['avatar_url'] as String,
      sha256: json['sha256'] as String,
      tamanhoBytes: json['tamanho_bytes'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'autor_id_publico': autorIdPublico,
      'avatar_url': avatarUrl,
      'sha256': sha256,
      'tamanho_bytes': tamanhoBytes,
    };
  }
}

class RespostaRemocaoMidiaPerfil {
  final String autorIdPublico;
  final int arquivosRemovidos;

  const RespostaRemocaoMidiaPerfil({
    required this.autorIdPublico,
    required this.arquivosRemovidos,
  });

  factory RespostaRemocaoMidiaPerfil.fromJson(Map<String, dynamic> json) {
    return RespostaRemocaoMidiaPerfil(
      autorIdPublico: json['autor_id_publico'] as String,
      arquivosRemovidos: json['arquivos_removidos'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'autor_id_publico': autorIdPublico,
      'arquivos_removidos': arquivosRemovidos,
    };
  }
}

class RespostaSaudeAdminMidiaPerfil {
  final String status;
  final String servico;
  final String verificadoEm;

  const RespostaSaudeAdminMidiaPerfil({
    required this.status,
    required this.servico,
    required this.verificadoEm,
  });

  factory RespostaSaudeAdminMidiaPerfil.fromJson(Map<String, dynamic> json) {
    return RespostaSaudeAdminMidiaPerfil(
      status: json['status'] as String,
      servico: json['servico'] as String,
      verificadoEm: json['verificado_em'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      'servico': servico,
      'verificado_em': verificadoEm,
    };
  }
}

class ErroMidiaPerfil {
  final String erro;
  final String mensagem;

  const ErroMidiaPerfil({
    required this.erro,
    required this.mensagem,
  });

  factory ErroMidiaPerfil.fromJson(Map<String, dynamic> json) {
    return ErroMidiaPerfil(
      erro: json['erro'] as String,
      mensagem: json['mensagem'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'erro': erro,
      'mensagem': mensagem,
    };
  }
}
