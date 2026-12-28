// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0
// ARQUIVO GERADO AUTOMATICAMENTE POR aresta_api/src/identidade_perfil.py — NÃO EDITE MANUALMENTE.

export const URL_CDN_MIDIA_PERFIL = "https://perfil.arestaclimb.com";
export const NOME_ARQUIVO_AVATAR_PADRAO = "avatar.webp";
export const TAMANHO_AVATAR_PX = 512;
export const QUALIDADE_AVATAR_WEBP = 80;
export const LIMITE_BYTES_AVATAR_WEBP = 524288;
export const LIMITE_CARACTERES_NOME_PUBLICO = 50;
export const LIMITE_CARACTERES_CLUBE_ASSOCIACAO = 160;
export const OPCAO_NAO_ASSOCIADO = "Não sou associado";
export const OPCAO_OUTRO_CLUBE = "Outro";
export const CODIGO_ERRO_CONTA_EXCLUSAO_AGENDADA = "CONTA_EXCLUSAO_AGENDADA";
export const AUTOR_ID_SISTEMA_DESVINCULADO = "00000000000000";
export const AUTOR_NOME_SISTEMA_DESVINCULADO = "Sistema";

export const CATALOGO_CLUBES_ASSOCIACOES_BRASIL: readonly string[] = [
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
] as const;

const REGEX_AUTOR_ID_PUBLICO = /^[0-9A-Za-z]{14}$/;
const REGEX_NOME_ARQUIVO_WEBP = /^[a-z0-9][a-z0-9._-]*\.webp$/;
const REGEX_SHA256_HEX = /^[0-9a-fA-F]{64}$/;
const REGEX_IDIOMA_PREFERIDO = /^[a-z]{2}(-[A-Za-z0-9]{2,8})?$/;
const REGEX_REGIAO_DUAS_LETRAS = /^[A-Za-z]{2}$/;
const REGEX_ESPACOS_ASCII_BORDAS = /^[ \t\r\n]+|[ \t\r\n]+$/g;
const REGEX_ESPACOS_HORIZONTAIS_BORDAS = /^[ \t]+|[ \t]+$/g;
const REGEX_BASE_URL_ORIGEM = /^(https?):\/\/([^/?#@\\\s:]+)(?::(\d{1,5}))?\/?$/i;
const REGEX_URL_MIDIA_ABSOLUTA = /^(https?):\/\/([^/?#@\\\s:]+)(?::(\d{1,5}))?(\/[^\s\\#]*)$/i;
const REGEX_CAUDA_MIDIA_PERFIL = /^\/([^/?#]+)\/([^/?#]+)(?:\?v=([^&#]+))?$/;

export interface EnderecoMidiaPerfil {
  autor_id_publico: string;
  arquivo: string;
  sha256: string | null;
}

export function validarAutorIdPublico(valor: string): boolean {
  return REGEX_AUTOR_ID_PUBLICO.test(valor);
}

export function validarNomeArquivoMidiaPerfil(nomeArquivo: string): boolean {
  return (
    nomeArquivo.length >= 1 &&
    nomeArquivo.length <= 64 &&
    !nomeArquivo.includes("..") &&
    REGEX_NOME_ARQUIVO_WEBP.test(nomeArquivo)
  );
}

export function validarSha256Hex(valor: string): boolean {
  return REGEX_SHA256_HEX.test(valor);
}

export function validarAssinaturaWebp(dados: Uint8Array): boolean {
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
}

function normalizarOrigemBaseUrl(baseUrl: string): [string, string, number] {
  const limpa = baseUrl.replace(REGEX_ESPACOS_HORIZONTAIS_BORDAS, "");
  const match = REGEX_BASE_URL_ORIGEM.exec(limpa);
  if (!match) {
    throw new Error(
      `base_url inválida (esperado http(s)://host[:porta] sem userinfo/path): ${baseUrl}`,
    );
  }
  const esquema = match[1].toLowerCase();
  const host = match[2].toLowerCase();
  const portaStr = match[3];
  const porta = portaStr !== undefined ? Number(portaStr) : (esquema === "https" ? 443 : 80);
  if (porta < 1 || porta > 65535) {
    throw new Error(`base_url com porta fora do intervalo 1..65535: ${baseUrl}`);
  }
  return [esquema, host, porta];
}

export function construirChaveR2MidiaPerfil(
  autorIdPublico: string,
  arquivo: string = NOME_ARQUIVO_AVATAR_PADRAO,
): string {
  if (!validarAutorIdPublico(autorIdPublico)) {
    throw new Error(`autor_id_publico inválido (esperado NanoID 14c): ${autorIdPublico}`);
  }
  if (!validarNomeArquivoMidiaPerfil(arquivo)) {
    throw new Error(`Nome de arquivo de mídia de perfil inválido: ${arquivo}`);
  }
  return `${autorIdPublico}/${arquivo}`;
}

export function construirPrefixoR2MidiaPerfil(autorIdPublico: string): string {
  if (!validarAutorIdPublico(autorIdPublico)) {
    throw new Error(`autor_id_publico inválido (esperado NanoID 14c): ${autorIdPublico}`);
  }
  return `${autorIdPublico}/`;
}

export function construirUrlPublicaMidiaPerfil(
  autorIdPublico: string,
  sha256Hex: string,
  arquivo: string = NOME_ARQUIVO_AVATAR_PADRAO,
  baseUrl: string = URL_CDN_MIDIA_PERFIL,
): string {
  const chave = construirChaveR2MidiaPerfil(autorIdPublico, arquivo);
  if (!validarSha256Hex(sha256Hex)) {
    throw new Error(`Digest sha256 inválido (esperado 64 hex): ${sha256Hex}`);
  }
  const baseLimpa = baseUrl.trim().replace(/\/+$/, "");
  return `${baseLimpa}/${chave}?v=${sha256Hex.toLowerCase()}`;
}

export function extrairEnderecoMidiaPerfilDeUrl(
  url: string,
  baseUrl: string = URL_CDN_MIDIA_PERFIL,
): EnderecoMidiaPerfil | null {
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
  ) {
    return null;
  }
  const matchCauda = REGEX_CAUDA_MIDIA_PERFIL.exec(matchUrl[4]);
  if (!matchCauda) return null;
  const [, autorId, arquivo, versao] = matchCauda;
  if (!validarAutorIdPublico(autorId) || !validarNomeArquivoMidiaPerfil(arquivo)) {
    return null;
  }
  if (versao === undefined) {
    return { autor_id_publico: autorId, arquivo, sha256: null };
  }
  if (!validarSha256Hex(versao)) return null;
  return {
    autor_id_publico: autorId,
    arquivo,
    sha256: versao.toLowerCase(),
  };
}

export function validarNomePublicoExibicao(valor: string): string {
  const limpo = valor.trim();
  if (!limpo) {
    throw new Error("O nome público de exibição não pode estar vazio.");
  }
  if (limpo.length > LIMITE_CARACTERES_NOME_PUBLICO) {
    throw new Error(
      `O nome público deve ter no máximo ${LIMITE_CARACTERES_NOME_PUBLICO} caracteres.`,
    );
  }
  return limpo;
}

export function normalizarClubeAssociacao(valor: string | null | undefined): string | null {
  if (valor === null || valor === undefined) return null;
  const limpo = valor.trim();
  if (!limpo || limpo === OPCAO_NAO_ASSOCIADO) return null;
  if (limpo === OPCAO_OUTRO_CLUBE) {
    throw new Error("Informe o nome do clube ou associação ao selecionar 'Outro'.");
  }
  if (limpo.length > LIMITE_CARACTERES_CLUBE_ASSOCIACAO) {
    throw new Error(
      `O clube/associação deve ter no máximo ${LIMITE_CARACTERES_CLUBE_ASSOCIACAO} caracteres.`,
    );
  }
  return limpo;
}

export function validarIdiomaPreferido(valor: string): boolean {
  return REGEX_IDIOMA_PREFERIDO.test(valor);
}

export function normalizarIdiomaPreferido(valor: string | null | undefined): string | null {
  if (valor === null || valor === undefined) return null;
  const limpo = valor.replace(REGEX_ESPACOS_ASCII_BORDAS, "");
  const partes = limpo.split("-");
  let candidato: string;
  if (partes.length === 1) {
    candidato = partes[0].toLowerCase();
  } else if (partes.length === 2) {
    const lingua = partes[0].toLowerCase();
    const subtag = REGEX_REGIAO_DUAS_LETRAS.test(partes[1])
      ? partes[1].toUpperCase()
      : partes[1];
    candidato = `${lingua}-${subtag}`;
  } else {
    candidato = "";
  }
  if (!validarIdiomaPreferido(candidato)) {
    throw new Error(
      `idioma_preferido inválido (esperado BCP-47 curto ex. 'pt' ou 'pt-BR'): ${valor}`,
    );
  }
  return candidato;
}
