// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.

// SPDX-License-Identifier: MPL-2.0



import { EscritorWire, codificarTimestampProtobufEscritor } from "./escritor_wire.ts";
import { LeitorWire, TimestampProtobuf, decodificarTimestampProtobufLeitor } from "./leitor_wire.ts";

export interface CroquiExperimental {
  autores: string[];
  data_criacao?: TimestampProtobuf;
  ultima_edicao?: TimestampProtobuf;
  croqui_uid: string;
  id_original: string;
  pull_request_url: string;
  pull_request_branch: string;
  pull_request_fork_owner: string;
  commit_base_sha: string;
}

export function decodificarCroquiExperimentalLeitor(leitor: LeitorWire): CroquiExperimental {
  const msg: CroquiExperimental = {
    autores: [],
    croqui_uid: "",
    id_original: "",
    pull_request_url: "",
    pull_request_branch: "",
    pull_request_fork_owner: "",
    commit_base_sha: "",
  };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    switch (campo) {
      case 1:
        msg.autores.push(leitor.lerString());
        break;
      case 2:
        msg.data_criacao = decodificarTimestampProtobufLeitor(leitor.criarSubleitor());
        break;
      case 3:
        msg.ultima_edicao = decodificarTimestampProtobufLeitor(leitor.criarSubleitor());
        break;
      case 10:
        msg.croqui_uid = leitor.lerString();
        break;
      case 5:
        msg.id_original = leitor.lerString();
        break;
      case 6:
        msg.pull_request_url = leitor.lerString();
        break;
      case 7:
        msg.pull_request_branch = leitor.lerString();
        break;
      case 8:
        msg.pull_request_fork_owner = leitor.lerString();
        break;
      case 9:
        msg.commit_base_sha = leitor.lerString();
        break;
      default:
        leitor.pularCampo(wireType);
        break;
    }
  }
  return msg;
}

export function decodificarCroquiExperimental(bytes: Uint8Array): CroquiExperimental {
  return decodificarCroquiExperimentalLeitor(new LeitorWire(bytes));
}

export function codificarCroquiExperimentalEscritor(
  msg: CroquiExperimental,
  escritor: EscritorWire,
): void {
  for (const item of msg.autores) {
    escritor.escreverTag(1, 2);
    escritor.escreverString(item);
  }
  if (msg.data_criacao !== undefined) {
    const valor = msg.data_criacao;
    escritor.escreverSubmensagem(2, (sub) => codificarTimestampProtobufEscritor(valor, sub));
  }
  if (msg.ultima_edicao !== undefined) {
    const valor = msg.ultima_edicao;
    escritor.escreverSubmensagem(3, (sub) => codificarTimestampProtobufEscritor(valor, sub));
  }
  if (msg.id_original.length > 0) {
    escritor.escreverTag(5, 2);
    escritor.escreverString(msg.id_original);
  }
  if (msg.pull_request_url.length > 0) {
    escritor.escreverTag(6, 2);
    escritor.escreverString(msg.pull_request_url);
  }
  if (msg.pull_request_branch.length > 0) {
    escritor.escreverTag(7, 2);
    escritor.escreverString(msg.pull_request_branch);
  }
  if (msg.pull_request_fork_owner.length > 0) {
    escritor.escreverTag(8, 2);
    escritor.escreverString(msg.pull_request_fork_owner);
  }
  if (msg.commit_base_sha.length > 0) {
    escritor.escreverTag(9, 2);
    escritor.escreverString(msg.commit_base_sha);
  }
  if (msg.croqui_uid.length > 0) {
    escritor.escreverTag(10, 2);
    escritor.escreverString(msg.croqui_uid);
  }
}

export function codificarCroquiExperimental(msg: CroquiExperimental): Uint8Array {
  const escritor = new EscritorWire();
  codificarCroquiExperimentalEscritor(msg, escritor);
  return escritor.finalizar();
}
