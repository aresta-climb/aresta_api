# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Gerador determinístico de contratos, decodificadores e serializadores binários Protobuf em TypeScript.

Compila arquivos `.proto` (incluindo Protobuf Edition 2023 e proto3) utilizando o
`FileDescriptorSet` oficial do `grpc_tools.protoc`, emitindo interfaces TypeScript,
decodificadores (`LeitorWire`) e serializadores (`EscritorWire`) sobre `Uint8Array`
sem dependências externas em tempo de execução.
"""

from __future__ import annotations

import tempfile
from dataclasses import dataclass
from importlib.resources import files
from pathlib import Path

from google.protobuf import descriptor_pb2
from grpc_tools import protoc as _protoc

FDP = descriptor_pb2.FieldDescriptorProto

MAPA_ESCALARES_TS: dict[int, tuple[str, str, str, str, int, bool]] = {
    # tipo_proto: (tipo_ts, padrao_ts, metodo_leitor, metodo_escritor, wire_type, empacotavel)
    FDP.TYPE_DOUBLE: ("number", "0", "lerDouble", "escreverDouble", 1, True),
    FDP.TYPE_FLOAT: ("number", "0", "lerFloat", "escreverFloat", 5, True),
    FDP.TYPE_INT64: ("number", "0", "lerInt64", "escreverInt64", 0, True),
    FDP.TYPE_UINT64: ("number", "0", "lerUint64", "escreverUint64", 0, True),
    FDP.TYPE_INT32: ("number", "0", "lerInt32", "escreverInt32", 0, True),
    FDP.TYPE_FIXED64: ("number", "0", "lerFixed64", "escreverFixed64", 1, True),
    FDP.TYPE_FIXED32: ("number", "0", "lerFixed32", "escreverFixed32", 5, True),
    FDP.TYPE_BOOL: ("boolean", "false", "lerBool", "escreverBool", 0, True),
    FDP.TYPE_STRING: ("string", '""', "lerString", "escreverString", 2, False),
    FDP.TYPE_BYTES: ("Uint8Array", "new Uint8Array(0)", "lerBytes", "escreverBytes", 2, False),
    FDP.TYPE_UINT32: ("number", "0", "lerUint32", "escreverUint32", 0, True),
    FDP.TYPE_SFIXED32: ("number", "0", "lerSfixed32", "escreverSfixed32", 5, True),
    FDP.TYPE_SFIXED64: ("number", "0", "lerSfixed64", "escreverSfixed64", 1, True),
    FDP.TYPE_SINT32: ("number", "0", "lerSint32", "escreverSint32", 0, True),
    FDP.TYPE_SINT64: ("number", "0", "lerSint64", "escreverSint64", 0, True),
}

CONTEUDO_LEITOR_WIRE_TS = """\
// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.
// SPDX-License-Identifier: MPL-2.0

const DECODIFICADOR_UTF8 = new TextDecoder("utf-8");

/** Representação de `google.protobuf.Timestamp` em TypeScript. */
export interface TimestampProtobuf {
  seconds: number;
  nanos: number;
}

/** Leitor binário enxuto do formato wire do Protocol Buffers sobre `Uint8Array`. */
export class LeitorWire {
  private readonly view: DataView;
  private pos = 0;

  constructor(private readonly dados: Uint8Array) {
    this.view = new DataView(dados.buffer, dados.byteOffset, dados.byteLength);
  }

  possuiMaisBytes(): boolean {
    return this.pos < this.dados.length;
  }

  lerVarintBigInt(): bigint {
    let resultado = 0n;
    let deslocamento = 0n;
    while (this.pos < this.dados.length) {
      const byte = this.dados[this.pos++];
      resultado |= BigInt(byte & 0x7f) << deslocamento;
      if ((byte & 0x80) === 0) {
        return resultado;
      }
      deslocamento += 7n;
    }
    return resultado;
  }

  lerTag(): [number, number] {
    const valor = Number(this.lerVarintBigInt());
    return [valor >>> 3, valor & 0x07];
  }

  lerInt32(): number {
    return Number(BigInt.asIntN(32, this.lerVarintBigInt()));
  }

  lerUint32(): number {
    return Number(BigInt.asUintN(32, this.lerVarintBigInt()));
  }

  lerInt64(): number {
    return Number(BigInt.asIntN(64, this.lerVarintBigInt()));
  }

  lerUint64(): number {
    return Number(BigInt.asUintN(64, this.lerVarintBigInt()));
  }

  lerSint32(): number {
    const n = this.lerUint32();
    return (n >>> 1) ^ -(n & 1);
  }

  lerSint64(): number {
    const n = this.lerVarintBigInt();
    return Number((n >> 1n) ^ -(n & 1n));
  }

  lerBool(): boolean {
    return this.lerVarintBigInt() !== 0n;
  }

  lerFloat(): number {
    const v = this.view.getFloat32(this.pos, true);
    this.pos += 4;
    return v;
  }

  lerDouble(): number {
    const v = this.view.getFloat64(this.pos, true);
    this.pos += 8;
    return v;
  }

  lerFixed32(): number {
    const v = this.view.getUint32(this.pos, true);
    this.pos += 4;
    return v;
  }

  lerSfixed32(): number {
    const v = this.view.getInt32(this.pos, true);
    this.pos += 4;
    return v;
  }

  lerFixed64(): number {
    const v = Number(this.view.getBigUint64(this.pos, true));
    this.pos += 8;
    return v;
  }

  lerSfixed64(): number {
    const v = Number(this.view.getBigInt64(this.pos, true));
    this.pos += 8;
    return v;
  }

  lerBytes(): Uint8Array {
    const tamanho = this.lerUint32();
    const fatia = this.dados.subarray(this.pos, this.pos + tamanho);
    this.pos += tamanho;
    return fatia;
  }

  lerString(): string {
    return DECODIFICADOR_UTF8.decode(this.lerBytes());
  }

  criarSubleitor(): LeitorWire {
    return new LeitorWire(this.lerBytes());
  }

  pularCampo(wireType: number): void {
    if (wireType === 0) {
      this.lerVarintBigInt();
    } else if (wireType === 1) {
      this.pos += 8;
    } else if (wireType === 2) {
      const tam = this.lerUint32();
      this.pos += tam;
    } else if (wireType === 5) {
      this.pos += 4;
    } else {
      throw new Error(`Wire type Protobuf inválido ou não suportado: ${wireType}`);
    }
  }
}

export function decodificarTimestampProtobufLeitor(leitor: LeitorWire): TimestampProtobuf {
  const msg: TimestampProtobuf = { seconds: 0, nanos: 0 };
  while (leitor.possuiMaisBytes()) {
    const [campo, wireType] = leitor.lerTag();
    if (campo === 1) {
      msg.seconds = leitor.lerInt64();
    } else if (campo === 2) {
      msg.nanos = leitor.lerInt32();
    } else {
      leitor.pularCampo(wireType);
    }
  }
  return msg;
}
"""

CONTEUDO_ESCRITOR_WIRE_TS = """\
// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.
// SPDX-License-Identifier: MPL-2.0

import type { TimestampProtobuf } from "./leitor_wire.ts";

const CODIFICADOR_UTF8 = new TextEncoder();

/** Escritor binário enxuto do formato wire do Protocol Buffers sobre `Uint8Array`. */
export class EscritorWire {
  private buffer: Uint8Array;
  private view: DataView;
  private pos = 0;

  constructor(capacidadeInicial = 256) {
    const cap = Math.max(16, Math.trunc(capacidadeInicial));
    this.buffer = new Uint8Array(cap);
    this.view = new DataView(this.buffer.buffer);
  }

  private garantirCapacidade(adicional: number): void {
    const necessario = this.pos + adicional;
    if (necessario <= this.buffer.length) {
      return;
    }
    let novaCapacidade = Math.max(16, this.buffer.length * 2);
    while (novaCapacidade < necessario) {
      novaCapacidade *= 2;
    }
    const novo = new Uint8Array(novaCapacidade);
    novo.set(this.buffer.subarray(0, this.pos));
    this.buffer = novo;
    this.view = new DataView(this.buffer.buffer);
  }

  escreverVarintBigInt(valor: bigint): void {
    let v = BigInt.asUintN(64, valor);
    while (v > 0x7fn) {
      this.garantirCapacidade(1);
      this.buffer[this.pos++] = Number((v & 0x7fn) | 0x80n);
      v >>= 7n;
    }
    this.garantirCapacidade(1);
    this.buffer[this.pos++] = Number(v);
  }

  escreverTag(campo: number, wireType: number): void {
    this.escreverVarintBigInt((BigInt(campo) << 3n) | BigInt(wireType));
  }

  escreverInt32(valor: number): void {
    this.escreverVarintBigInt(BigInt.asUintN(64, BigInt(valor | 0)));
  }

  escreverUint32(valor: number): void {
    this.escreverVarintBigInt(BigInt(valor >>> 0));
  }

  escreverInt64(valor: number): void {
    this.escreverVarintBigInt(BigInt.asUintN(64, BigInt(Math.trunc(valor))));
  }

  escreverUint64(valor: number): void {
    this.escreverVarintBigInt(BigInt.asUintN(64, BigInt(Math.trunc(valor))));
  }

  escreverSint32(valor: number): void {
    const n = valor | 0;
    this.escreverVarintBigInt(BigInt(((n << 1) ^ (n >> 31)) >>> 0));
  }

  escreverSint64(valor: number): void {
    const n = BigInt(Math.trunc(valor));
    this.escreverVarintBigInt(BigInt.asUintN(64, (n << 1n) ^ (n >> 63n)));
  }

  escreverBool(valor: boolean): void {
    this.escreverVarintBigInt(valor ? 1n : 0n);
  }

  escreverFloat(valor: number): void {
    this.garantirCapacidade(4);
    this.view.setFloat32(this.pos, valor, true);
    this.pos += 4;
  }

  escreverDouble(valor: number): void {
    this.garantirCapacidade(8);
    this.view.setFloat64(this.pos, valor, true);
    this.pos += 8;
  }

  escreverFixed32(valor: number): void {
    this.garantirCapacidade(4);
    this.view.setUint32(this.pos, valor >>> 0, true);
    this.pos += 4;
  }

  escreverSfixed32(valor: number): void {
    this.garantirCapacidade(4);
    this.view.setInt32(this.pos, valor | 0, true);
    this.pos += 4;
  }

  escreverFixed64(valor: number): void {
    this.garantirCapacidade(8);
    this.view.setBigUint64(this.pos, BigInt.asUintN(64, BigInt(Math.trunc(valor))), true);
    this.pos += 8;
  }

  escreverSfixed64(valor: number): void {
    this.garantirCapacidade(8);
    this.view.setBigInt64(this.pos, BigInt.asIntN(64, BigInt(Math.trunc(valor))), true);
    this.pos += 8;
  }

  escreverBytes(dados: Uint8Array): void {
    this.escreverUint32(dados.length);
    this.garantirCapacidade(dados.length);
    this.buffer.set(dados, this.pos);
    this.pos += dados.length;
  }

  escreverString(texto: string): void {
    this.escreverBytes(CODIFICADOR_UTF8.encode(texto));
  }

  escreverSubmensagem(campo: number, preencher: (sub: EscritorWire) => void): void {
    const sub = new EscritorWire();
    preencher(sub);
    const bytes = sub.finalizar();
    this.escreverTag(campo, 2);
    this.escreverBytes(bytes);
  }

  finalizar(): Uint8Array {
    return this.buffer.slice(0, this.pos);
  }
}

export function codificarTimestampProtobufEscritor(
  msg: TimestampProtobuf,
  escritor: EscritorWire,
): void {
  if (msg.seconds !== 0) {
    escritor.escreverTag(1, 0);
    escritor.escreverInt64(msg.seconds);
  }
  if (msg.nanos !== 0) {
    escritor.escreverTag(2, 0);
    escritor.escreverInt32(msg.nanos);
  }
}

export function codificarTimestampProtobuf(msg: TimestampProtobuf): Uint8Array {
  const escritor = new EscritorWire();
  codificarTimestampProtobufEscritor(msg, escritor);
  return escritor.finalizar();
}
"""


class ErroGeracaoProtoTs(RuntimeError):
    """Exceção levantada quando a compilação de `.proto` para TypeScript falha."""


@dataclass(frozen=True)
class RegistroTipoProto:
    """Metadados de resolução de uma mensagem ou enum Protobuf."""

    modulo_ts: str
    nome_ts: str
    eh_enum: bool


@dataclass(frozen=True)
class MensagemAchatada:
    """Mensagem Protobuf com seu nome achatado no módulo TypeScript."""

    nome_ts: str
    descritor: descriptor_pb2.DescriptorProto
    empacotamento_padrao: bool = True
    presenca_explicita_padrao: bool = False


@dataclass(frozen=True)
class EnumAchatado:
    """Enum Protobuf com seu nome achatado no módulo TypeScript."""

    nome_ts: str
    descritor: descriptor_pb2.EnumDescriptorProto


@dataclass(frozen=True)
class MapaProto:
    """Metadados de uma submensagem sintética `map_entry` (`map<string, V>`)."""

    campo_valor: descriptor_pb2.FieldDescriptorProto


def _resolver_empacotamento_features(
    features: descriptor_pb2.FeatureSet,
    padrao_pai: bool,
) -> bool:
    if features.repeated_field_encoding == descriptor_pb2.FeatureSet.EXPANDED:
        return False
    if features.repeated_field_encoding == descriptor_pb2.FeatureSet.PACKED:
        return True
    return padrao_pai


def _resolver_presenca_explicita_features(
    features: descriptor_pb2.FeatureSet,
    padrao_pai: bool,
) -> bool:
    if features.field_presence == descriptor_pb2.FeatureSet.IMPLICIT:
        return False
    if features.field_presence == descriptor_pb2.FeatureSet.EXPLICIT:
        return True
    return padrao_pai


def _coletar_tipos_arquivo(
    pacote: str,
    modulo_ts: str,
    mensagens_topo: list[descriptor_pb2.DescriptorProto],
    enums_topo: list[descriptor_pb2.EnumDescriptorProto],
    registro_global: dict[str, RegistroTipoProto],
    mapas_globais: dict[str, MapaProto],
    empacotamento_padrao_arquivo: bool = True,
    presenca_explicita_padrao_arquivo: bool = False,
) -> tuple[list[EnumAchatado], list[MensagemAchatada]]:
    prefixo_fqn = f".{pacote}" if pacote else ""
    enums_coletados: list[EnumAchatado] = []
    mensagens_coletadas: list[MensagemAchatada] = []

    def visitar_enum(
        enum_desc: descriptor_pb2.EnumDescriptorProto,
        caminho_fqn: str,
        caminho_ts: list[str],
    ) -> None:
        nome_ts = "_".join([*caminho_ts, enum_desc.name])
        fqn = f"{caminho_fqn}.{enum_desc.name}"
        registro_global[fqn] = RegistroTipoProto(modulo_ts=modulo_ts, nome_ts=nome_ts, eh_enum=True)
        enums_coletados.append(EnumAchatado(nome_ts=nome_ts, descritor=enum_desc))

    def visitar_mensagem(
        msg_desc: descriptor_pb2.DescriptorProto,
        caminho_fqn: str,
        caminho_ts: list[str],
        padrao_pai: bool,
        presenca_pai: bool,
    ) -> None:
        fqn = f"{caminho_fqn}.{msg_desc.name}"
        if msg_desc.options.map_entry:
            campos_por_num = {f.number: f for f in msg_desc.field}
            campo_chave = campos_por_num[1]
            if campo_chave.type != FDP.TYPE_STRING:
                raise ErroGeracaoProtoTs(
                    f"Apenas campos map<string, V> são suportados no gerador TS (encontrado em {fqn})."
                )
            mapas_globais[fqn] = MapaProto(campo_valor=campos_por_num[2])
            return

        padrao_msg = _resolver_empacotamento_features(msg_desc.options.features, padrao_pai)
        presenca_msg = _resolver_presenca_explicita_features(
            msg_desc.options.features,
            presenca_pai,
        )
        novo_ts = [*caminho_ts, msg_desc.name]
        nome_ts = "_".join(novo_ts)
        registro_global[fqn] = RegistroTipoProto(
            modulo_ts=modulo_ts, nome_ts=nome_ts, eh_enum=False
        )
        for sub_enum in msg_desc.enum_type:
            visitar_enum(sub_enum, fqn, novo_ts)
        for sub_msg in msg_desc.nested_type:
            visitar_mensagem(sub_msg, fqn, novo_ts, padrao_msg, presenca_msg)
        mensagens_coletadas.append(
            MensagemAchatada(
                nome_ts=nome_ts,
                descritor=msg_desc,
                empacotamento_padrao=padrao_msg,
                presenca_explicita_padrao=presenca_msg,
            )
        )

    for enum_topo in enums_topo:
        visitar_enum(enum_topo, prefixo_fqn, [])
    for msg_topo in mensagens_topo:
        visitar_mensagem(
            msg_topo,
            prefixo_fqn,
            [],
            empacotamento_padrao_arquivo,
            presenca_explicita_padrao_arquivo,
        )

    return enums_coletados, mensagens_coletadas


def _eh_campo_em_oneof_real(
    campo: descriptor_pb2.FieldDescriptorProto,
) -> bool:
    return campo.HasField("oneof_index") and not campo.proto3_optional


def _possui_presenca_explicita_escalar(
    campo: descriptor_pb2.FieldDescriptorProto,
    presenca_mensagem: bool,
) -> bool:
    if (
        campo.label == FDP.LABEL_REPEATED
        or campo.type == FDP.TYPE_MESSAGE
        or _eh_campo_em_oneof_real(campo)
    ):
        return False
    if campo.proto3_optional:
        return True
    return _resolver_presenca_explicita_features(campo.options.features, presenca_mensagem)


def _eh_campo_repetido_empacotado(
    campo: descriptor_pb2.FieldDescriptorProto,
    empacotamento_padrao: bool,
) -> bool:
    if campo.options.HasField("packed"):
        return bool(campo.options.packed)
    return _resolver_empacotamento_features(campo.options.features, empacotamento_padrao)


def _condicao_escalar_presente(tipo_campo: int, expr: str) -> str:
    if tipo_campo in (FDP.TYPE_FLOAT, FDP.TYPE_DOUBLE):
        return f"!Object.is({expr}, 0)"
    if tipo_campo == FDP.TYPE_BOOL:
        return expr
    if tipo_campo in (FDP.TYPE_STRING, FDP.TYPE_BYTES):
        return f"{expr}.length > 0"
    return f"{expr} !== 0"


def _gerar_linhas_codificacao_campo(
    campo: descriptor_pb2.FieldDescriptorProto,
    *,
    tipo_ts: str,
    eh_mensagem: bool,
    em_oneof: bool,
    presenca_explicita: bool,
    empacotamento_padrao: bool,
) -> str:
    repetido = campo.label == FDP.LABEL_REPEATED
    num = campo.number
    acesso = f"msg.{campo.name}"

    if repetido:
        if eh_mensagem:
            cod_fn = f"codificar{tipo_ts}Escritor"
            return (
                f"  for (const item of {acesso}) {{\n"
                f"    escritor.escreverSubmensagem({num}, (sub) => {cod_fn}(item, sub));\n"
                f"  }}"
            )
        if campo.type == FDP.TYPE_ENUM:
            metodo_esc, wt, empacotavel = "escreverInt32", 0, True
        else:
            _, _, _, metodo_esc, wt, empacotavel = MAPA_ESCALARES_TS[campo.type]

        if empacotavel and _eh_campo_repetido_empacotado(campo, empacotamento_padrao):
            return (
                f"  if ({acesso}.length > 0) {{\n"
                f"    const sub = new EscritorWire();\n"
                f"    for (const item of {acesso}) sub.{metodo_esc}(item);\n"
                f"    escritor.escreverTag({num}, 2);\n"
                f"    escritor.escreverBytes(sub.finalizar());\n"
                f"  }}"
            )
        return (
            f"  for (const item of {acesso}) {{\n"
            f"    escritor.escreverTag({num}, {wt});\n"
            f"    escritor.{metodo_esc}(item);\n"
            f"  }}"
        )

    if eh_mensagem:
        cod_fn = f"codificar{tipo_ts}Escritor"
        return (
            f"  if ({acesso} !== undefined) {{\n"
            f"    const valor = {acesso};\n"
            f"    escritor.escreverSubmensagem({num}, (sub) => {cod_fn}(valor, sub));\n"
            f"  }}"
        )

    if campo.type == FDP.TYPE_ENUM:
        metodo_esc, wt = "escreverInt32", 0
    else:
        _, _, _, metodo_esc, wt, _ = MAPA_ESCALARES_TS[campo.type]

    if em_oneof or presenca_explicita:
        return (
            f"  if ({acesso} !== undefined) {{\n"
            f"    escritor.escreverTag({num}, {wt});\n"
            f"    escritor.{metodo_esc}({acesso});\n"
            f"  }}"
        )

    cond = _condicao_escalar_presente(campo.type, acesso)
    return (
        f"  if ({cond}) {{\n"
        f"    escritor.escreverTag({num}, {wt});\n"
        f"    escritor.{metodo_esc}({acesso});\n"
        f"  }}"
    )


def _gerar_linhas_codificacao_mapa(
    campo: descriptor_pb2.FieldDescriptorProto,
    *,
    campo_valor: descriptor_pb2.FieldDescriptorProto,
    tipo_valor_ts: str,
    valor_eh_mensagem: bool,
) -> str:
    num = campo.number
    acesso = f"msg.{campo.name}"
    if valor_eh_mensagem:
        bloco_valor = f"      sub.escreverSubmensagem(2, (subVal) => codificar{tipo_valor_ts}Escritor(valor, subVal));"
    elif campo_valor.type == FDP.TYPE_ENUM:
        bloco_valor = "      sub.escreverTag(2, 0);\n      sub.escreverInt32(valor);"
    else:
        _, _, _, metodo_esc, wt_val, _ = MAPA_ESCALARES_TS[campo_valor.type]
        bloco_valor = f"      sub.escreverTag(2, {wt_val});\n      sub.{metodo_esc}(valor);"

    return (
        f"  for (const chave of Object.keys({acesso}).sort()) {{\n"
        f"    const valor = {acesso}[chave];\n"
        f"    escritor.escreverSubmensagem({num}, (sub) => {{\n"
        f"      sub.escreverTag(1, 2);\n"
        f"      sub.escreverString(chave);\n"
        f"{bloco_valor}\n"
        f"    }});\n"
        f"  }}"
    )


def _gerar_modulo_ts_arquivo(
    modulo_ts: str,
    enums: list[EnumAchatado],
    mensagens: list[MensagemAchatada],
    registro_global: dict[str, RegistroTipoProto],
    mapas_globais: dict[str, MapaProto],
) -> str:
    imports_por_modulo: dict[str, set[str]] = {
        "leitor_wire": {"LeitorWire"},
        "escritor_wire": {"EscritorWire"},
    }

    def registrar_import(alvo: RegistroTipoProto) -> None:
        if alvo.modulo_ts == modulo_ts:
            return
        simbolos = imports_por_modulo.setdefault(alvo.modulo_ts, set())
        simbolos.add(alvo.nome_ts)
        if not alvo.eh_enum:
            simbolos.add(f"decodificar{alvo.nome_ts}Leitor")
            if alvo.modulo_ts == "leitor_wire":
                imports_por_modulo["escritor_wire"].add(f"codificar{alvo.nome_ts}Escritor")
            else:
                simbolos.add(f"codificar{alvo.nome_ts}Escritor")

    blocos_enums: list[str] = []
    for item_enum in enums:
        entradas = [f"  {v.name}: {v.number}," for v in item_enum.descritor.value]
        blocos_enums.append(
            f"export const {item_enum.nome_ts} = {{\n"
            + "\n".join(entradas)
            + f"\n}} as const;\nexport type {item_enum.nome_ts} = number;"
        )

    blocos_mensagens: list[str] = []
    for item_msg in mensagens:
        msg_desc = item_msg.descritor
        grupos_oneof: dict[int, list[str]] = {}
        for c in msg_desc.field:
            if _eh_campo_em_oneof_real(c):
                grupos_oneof.setdefault(c.oneof_index, []).append(c.name)

        linhas_interface: list[str] = []
        linhas_init: list[str] = []
        linhas_cases: list[str] = []
        campos_codificacao: list[tuple[int, str]] = []

        for campo in msg_desc.field:
            if campo.type == FDP.TYPE_MESSAGE and campo.type_name in mapas_globais:
                campo_valor = mapas_globais[campo.type_name].campo_valor
                if campo_valor.type in (FDP.TYPE_MESSAGE, FDP.TYPE_ENUM):
                    info_val = registro_global[campo_valor.type_name]
                    registrar_import(info_val)
                    tipo_val_ts = info_val.nome_ts
                    valor_eh_msg = not info_val.eh_enum
                else:
                    tipo_val_ts, padrao_val, metodo_leitor_val, _, _, _ = MAPA_ESCALARES_TS[
                        campo_valor.type
                    ]
                    valor_eh_msg = False

                if valor_eh_msg:
                    init_val = f"decodificar{tipo_val_ts}Leitor(new LeitorWire(new Uint8Array(0)))"
                    leitura_val = f"decodificar{tipo_val_ts}Leitor(sub.criarSubleitor())"
                elif campo_valor.type == FDP.TYPE_ENUM:
                    init_val = "0"
                    leitura_val = "sub.lerInt32()"
                else:
                    init_val = padrao_val
                    leitura_val = f"sub.{metodo_leitor_val}()"

                linhas_interface.append(f"  {campo.name}: Record<string, {tipo_val_ts}>;")
                linhas_init.append(f"    {campo.name}: {{}},")
                linhas_cases.append(
                    f"      case {campo.number}: {{\n"
                    f"        const sub = leitor.criarSubleitor();\n"
                    f'        let chave = "";\n'
                    f"        let valor: {tipo_val_ts} = {init_val};\n"
                    f"        while (sub.possuiMaisBytes()) {{\n"
                    f"          const [subCampo, subWire] = sub.lerTag();\n"
                    f"          if (subCampo === 1) {{\n"
                    f"            chave = sub.lerString();\n"
                    f"          }} else if (subCampo === 2) {{\n"
                    f"            valor = {leitura_val};\n"
                    f"          }} else {{\n"
                    f"            sub.pularCampo(subWire);\n"
                    f"          }}\n"
                    f"        }}\n"
                    f"        Object.defineProperty(msg.{campo.name}, chave, {{\n"
                    f"          value: valor,\n"
                    f"          enumerable: true,\n"
                    f"          writable: true,\n"
                    f"          configurable: true,\n"
                    f"        }});\n"
                    f"        break;\n"
                    f"      }}"
                )
                campos_codificacao.append(
                    (
                        campo.number,
                        _gerar_linhas_codificacao_mapa(
                            campo,
                            campo_valor=campo_valor,
                            tipo_valor_ts=tipo_val_ts,
                            valor_eh_mensagem=valor_eh_msg,
                        ),
                    )
                )
                continue

            repetido = campo.label == FDP.LABEL_REPEATED
            em_oneof = _eh_campo_em_oneof_real(campo)
            presenca_explicita = _possui_presenca_explicita_escalar(
                campo,
                item_msg.presenca_explicita_padrao,
            )

            if campo.type in (FDP.TYPE_MESSAGE, FDP.TYPE_ENUM):
                info_tipo = registro_global[campo.type_name]
                registrar_import(info_tipo)
                tipo_ts = info_tipo.nome_ts
                eh_mensagem = not info_tipo.eh_enum
            else:
                tipo_ts, padrao_escalar, metodo_leitor, _, _, empacotavel = MAPA_ESCALARES_TS[
                    campo.type
                ]
                eh_mensagem = False

            campos_codificacao.append(
                (
                    campo.number,
                    _gerar_linhas_codificacao_campo(
                        campo,
                        tipo_ts=tipo_ts,
                        eh_mensagem=eh_mensagem,
                        em_oneof=em_oneof,
                        presenca_explicita=presenca_explicita,
                        empacotamento_padrao=item_msg.empacotamento_padrao,
                    ),
                )
            )

            if repetido:
                linhas_interface.append(f"  {campo.name}: {tipo_ts}[];")
                linhas_init.append(f"    {campo.name}: [],")
                if eh_mensagem:
                    decod_fn = f"decodificar{tipo_ts}Leitor"
                    linhas_cases.append(
                        f"      case {campo.number}:\n"
                        f"        msg.{campo.name}.push({decod_fn}(leitor.criarSubleitor()));\n"
                        f"        break;"
                    )
                elif campo.type == FDP.TYPE_ENUM:
                    linhas_cases.append(
                        f"      case {campo.number}:\n"
                        f"        if (wireType === 2) {{\n"
                        f"          const sub = leitor.criarSubleitor();\n"
                        f"          while (sub.possuiMaisBytes()) msg.{campo.name}.push(sub.lerInt32());\n"
                        f"        }} else {{\n"
                        f"          msg.{campo.name}.push(leitor.lerInt32());\n"
                        f"        }}\n"
                        f"        break;"
                    )
                elif empacotavel:
                    linhas_cases.append(
                        f"      case {campo.number}:\n"
                        f"        if (wireType === 2) {{\n"
                        f"          const sub = leitor.criarSubleitor();\n"
                        f"          while (sub.possuiMaisBytes()) msg.{campo.name}.push(sub.{metodo_leitor}());\n"
                        f"        }} else {{\n"
                        f"          msg.{campo.name}.push(leitor.{metodo_leitor}());\n"
                        f"        }}\n"
                        f"        break;"
                    )
                else:
                    linhas_cases.append(
                        f"      case {campo.number}:\n"
                        f"        msg.{campo.name}.push(leitor.{metodo_leitor}());\n"
                        f"        break;"
                    )
            else:
                limpeza_oneof = ""
                if em_oneof:
                    irmaos = [n for n in grupos_oneof[campo.oneof_index] if n != campo.name]
                    limpeza_oneof = "".join(f"        delete msg.{irmao};\n" for irmao in irmaos)

                if eh_mensagem:
                    linhas_interface.append(f"  {campo.name}?: {tipo_ts};")
                    decod_fn = f"decodificar{tipo_ts}Leitor"
                    linhas_cases.append(
                        f"      case {campo.number}:\n"
                        f"{limpeza_oneof}"
                        f"        msg.{campo.name} = {decod_fn}(leitor.criarSubleitor());\n"
                        f"        break;"
                    )
                elif em_oneof or presenca_explicita:
                    linhas_interface.append(f"  {campo.name}?: {tipo_ts};")
                    leitura_expr = (
                        "leitor.lerInt32()"
                        if campo.type == FDP.TYPE_ENUM
                        else f"leitor.{MAPA_ESCALARES_TS[campo.type][2]}()"
                    )
                    linhas_cases.append(
                        f"      case {campo.number}:\n"
                        f"{limpeza_oneof}"
                        f"        msg.{campo.name} = {leitura_expr};\n"
                        f"        break;"
                    )
                elif campo.type == FDP.TYPE_ENUM:
                    linhas_interface.append(f"  {campo.name}: {tipo_ts};")
                    linhas_init.append(f"    {campo.name}: 0,")
                    linhas_cases.append(
                        f"      case {campo.number}:\n"
                        f"        msg.{campo.name} = leitor.lerInt32();\n"
                        f"        break;"
                    )
                else:
                    _, padrao_escalar, metodo_leitor, _, _, _ = MAPA_ESCALARES_TS[campo.type]
                    linhas_interface.append(f"  {campo.name}: {tipo_ts};")
                    linhas_init.append(f"    {campo.name}: {padrao_escalar},")
                    linhas_cases.append(
                        f"      case {campo.number}:\n"
                        f"        msg.{campo.name} = leitor.{metodo_leitor}();\n"
                        f"        break;"
                    )

        corpo_switch = (
            "    switch (campo) {\n"
            + "\n".join(linhas_cases)
            + "\n      default:\n        leitor.pularCampo(wireType);\n        break;\n    }"
        )
        corpo_init = "\n".join(linhas_init)
        bloco_init = f"{{\n{corpo_init}\n  }}" if corpo_init else "{}"
        corpo_codificacao = "\n".join(bloco for _, bloco in sorted(campos_codificacao))

        blocos_mensagens.append(
            f"export interface {item_msg.nome_ts} {{\n"
            + "\n".join(linhas_interface)
            + "\n}\n\n"
            + f"export function decodificar{item_msg.nome_ts}Leitor(leitor: LeitorWire): {item_msg.nome_ts} {{\n"
            + f"  const msg: {item_msg.nome_ts} = {bloco_init};\n"
            + "  while (leitor.possuiMaisBytes()) {\n"
            + "    const [campo, wireType] = leitor.lerTag();\n"
            + f"{corpo_switch}\n"
            + "  }\n"
            + "  return msg;\n"
            + "}\n\n"
            + f"export function decodificar{item_msg.nome_ts}(bytes: Uint8Array): {item_msg.nome_ts} {{\n"
            + f"  return decodificar{item_msg.nome_ts}Leitor(new LeitorWire(bytes));\n"
            + "}\n\n"
            + f"export function codificar{item_msg.nome_ts}Escritor(\n"
            + f"  msg: {item_msg.nome_ts},\n"
            + "  escritor: EscritorWire,\n"
            + "): void {\n"
            + (f"{corpo_codificacao}\n" if corpo_codificacao else "")
            + "}\n\n"
            + f"export function codificar{item_msg.nome_ts}(msg: {item_msg.nome_ts}): Uint8Array {{\n"
            + "  const escritor = new EscritorWire();\n"
            + f"  codificar{item_msg.nome_ts}Escritor(msg, escritor);\n"
            + "  return escritor.finalizar();\n"
            + "}"
        )

    linhas_imports = [
        f'import {{ {", ".join(sorted(simbolos))} }} from "./{mod}.ts";'
        for mod, simbolos in sorted(imports_por_modulo.items())
    ]

    partes = [
        "// ARQUIVO GERADO AUTOMATICAMENTE A PARTIR DE proto/*.proto — NÃO EDITE MANUALMENTE.",
        "// SPDX-License-Identifier: MPL-2.0",
        "",
        "\n".join(linhas_imports),
    ]
    if blocos_enums:
        partes.append("\n\n".join(blocos_enums))
    if blocos_mensagens:
        partes.append("\n\n".join(blocos_mensagens))

    return "\n\n".join(partes) + "\n"


def compilar_protos_para_ts(
    diretorio_proto: Path,
    diretorio_saida_ts: Path,
) -> list[Path]:
    """
    Compila todos os arquivos `*.proto` em `diretorio_proto` para módulos TypeScript
    sem dependências externas em `diretorio_saida_ts`.
    """
    arquivos_proto = sorted(diretorio_proto.glob("*.proto"))
    if not arquivos_proto:
        raise ErroGeracaoProtoTs(f"Nenhum arquivo .proto encontrado em {diretorio_proto}")

    well_known_types_dir = str(files("grpc_tools").joinpath("_proto"))

    with tempfile.TemporaryDirectory() as pasta_temp:
        caminho_desc = Path(pasta_temp) / "descritores.pb"
        args_protoc = [
            "grpc_tools.protoc",
            f"-I{diretorio_proto}",
            f"-I{well_known_types_dir}",
            f"--descriptor_set_out={caminho_desc}",
            "--include_imports",
            *[str(p) for p in arquivos_proto],
        ]
        codigo_saida = _protoc.main(args_protoc)
        if codigo_saida != 0:
            raise ErroGeracaoProtoTs(
                f"Falha ao compilar FileDescriptorSet com protoc (código {codigo_saida})."
            )

        conjunto = descriptor_pb2.FileDescriptorSet.FromString(caminho_desc.read_bytes())

    diretorio_saida_ts.mkdir(parents=True, exist_ok=True)
    caminho_leitor = diretorio_saida_ts / "leitor_wire.ts"
    caminho_leitor.write_text(CONTEUDO_LEITOR_WIRE_TS, encoding="utf-8")
    caminho_escritor = diretorio_saida_ts / "escritor_wire.ts"
    caminho_escritor.write_text(CONTEUDO_ESCRITOR_WIRE_TS, encoding="utf-8")

    nomes_locais = {p.name for p in arquivos_proto}
    registro_global: dict[str, RegistroTipoProto] = {
        ".google.protobuf.Timestamp": RegistroTipoProto(
            modulo_ts="leitor_wire",
            nome_ts="TimestampProtobuf",
            eh_enum=False,
        )
    }

    mapas_globais: dict[str, MapaProto] = {}
    ast_por_modulo: list[tuple[str, list[EnumAchatado], list[MensagemAchatada]]] = []
    for arq_desc in conjunto.file:
        if arq_desc.name not in nomes_locais:
            continue
        modulo_ts = Path(arq_desc.name).stem
        padrao_arquivo = _resolver_empacotamento_features(
            arq_desc.options.features,
            padrao_pai=arq_desc.syntax != "",
        )
        presenca_arquivo = _resolver_presenca_explicita_features(
            arq_desc.options.features,
            padrao_pai=False,
        )
        enums, mensagens = _coletar_tipos_arquivo(
            pacote=arq_desc.package,
            modulo_ts=modulo_ts,
            mensagens_topo=list(arq_desc.message_type),
            enums_topo=list(arq_desc.enum_type),
            registro_global=registro_global,
            mapas_globais=mapas_globais,
            empacotamento_padrao_arquivo=padrao_arquivo,
            presenca_explicita_padrao_arquivo=presenca_arquivo,
        )
        ast_por_modulo.append((modulo_ts, enums, mensagens))

    arquivos_emitidos: list[Path] = [caminho_leitor, caminho_escritor]
    for modulo_ts, enums, mensagens in ast_por_modulo:
        conteudo_ts = _gerar_modulo_ts_arquivo(
            modulo_ts, enums, mensagens, registro_global, mapas_globais
        )
        caminho_ts = diretorio_saida_ts / f"{modulo_ts}.ts"
        caminho_ts.write_text(conteudo_ts, encoding="utf-8")
        arquivos_emitidos.append(caminho_ts)

    return arquivos_emitidos
