# SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
# SPDX-License-Identifier: MPL-2.0

"""
Gerador determinístico de contratos e decodificadores binários Protobuf em TypeScript.

Compila arquivos `.proto` (incluindo Protobuf Edition 2023 e proto3) utilizando o
`FileDescriptorSet` oficial do `grpc_tools.protoc`, emitindo interfaces TypeScript
e decodificadores wire (`Uint8Array`) sem dependências externas em tempo de execução.
"""

from __future__ import annotations

import tempfile
from dataclasses import dataclass
from importlib.resources import files
from pathlib import Path

from google.protobuf import descriptor_pb2
from grpc_tools import protoc as _protoc

FDP = descriptor_pb2.FieldDescriptorProto

MAPA_ESCALARES_TS: dict[int, tuple[str, str, str, bool]] = {
    # tipo_proto: (tipo_ts, valor_padrao_ts, metodo_leitor, empacotavel)
    FDP.TYPE_DOUBLE: ("number", "0", "lerDouble", True),
    FDP.TYPE_FLOAT: ("number", "0", "lerFloat", True),
    FDP.TYPE_INT64: ("number", "0", "lerInt64", True),
    FDP.TYPE_UINT64: ("number", "0", "lerUint64", True),
    FDP.TYPE_INT32: ("number", "0", "lerInt32", True),
    FDP.TYPE_FIXED64: ("number", "0", "lerFixed64", True),
    FDP.TYPE_FIXED32: ("number", "0", "lerFixed32", True),
    FDP.TYPE_BOOL: ("boolean", "false", "lerBool", True),
    FDP.TYPE_STRING: ("string", '""', "lerString", False),
    FDP.TYPE_BYTES: ("Uint8Array", "new Uint8Array(0)", "lerBytes", False),
    FDP.TYPE_UINT32: ("number", "0", "lerUint32", True),
    FDP.TYPE_SFIXED32: ("number", "0", "lerSfixed32", True),
    FDP.TYPE_SFIXED64: ("number", "0", "lerSfixed64", True),
    FDP.TYPE_SINT32: ("number", "0", "lerSint32", True),
    FDP.TYPE_SINT64: ("number", "0", "lerSint64", True),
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


@dataclass(frozen=True)
class EnumAchatado:
    """Enum Protobuf com seu nome achatado no módulo TypeScript."""

    nome_ts: str
    descritor: descriptor_pb2.EnumDescriptorProto


def _coletar_tipos_arquivo(
    pacote: str,
    modulo_ts: str,
    mensagens_topo: list[descriptor_pb2.DescriptorProto],
    enums_topo: list[descriptor_pb2.EnumDescriptorProto],
    registro_global: dict[str, RegistroTipoProto],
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
        registro_global[fqn] = RegistroTipoProto(
            modulo_ts=modulo_ts, nome_ts=nome_ts, eh_enum=True
        )
        enums_coletados.append(EnumAchatado(nome_ts=nome_ts, descritor=enum_desc))

    def visitar_mensagem(
        msg_desc: descriptor_pb2.DescriptorProto,
        caminho_fqn: str,
        caminho_ts: list[str],
    ) -> None:
        novo_ts = [*caminho_ts, msg_desc.name]
        nome_ts = "_".join(novo_ts)
        fqn = f"{caminho_fqn}.{msg_desc.name}"
        registro_global[fqn] = RegistroTipoProto(
            modulo_ts=modulo_ts, nome_ts=nome_ts, eh_enum=False
        )
        for sub_enum in msg_desc.enum_type:
            visitar_enum(sub_enum, fqn, novo_ts)
        for sub_msg in msg_desc.nested_type:
            visitar_mensagem(sub_msg, fqn, novo_ts)
        mensagens_coletadas.append(MensagemAchatada(nome_ts=nome_ts, descritor=msg_desc))

    for enum_topo in enums_topo:
        visitar_enum(enum_topo, prefixo_fqn, [])
    for msg_topo in mensagens_topo:
        visitar_mensagem(msg_topo, prefixo_fqn, [])

    return enums_coletados, mensagens_coletadas


def _eh_campo_em_oneof_real(
    campo: descriptor_pb2.FieldDescriptorProto,
) -> bool:
    return campo.HasField("oneof_index") and not campo.proto3_optional


def _gerar_modulo_ts_arquivo(
    modulo_ts: str,
    enums: list[EnumAchatado],
    mensagens: list[MensagemAchatada],
    registro_global: dict[str, RegistroTipoProto],
) -> str:
    imports_por_modulo: dict[str, set[str]] = {"leitor_wire": {"LeitorWire"}}

    def registrar_import(alvo: RegistroTipoProto) -> None:
        if alvo.modulo_ts == modulo_ts:
            return
        simbolos = imports_por_modulo.setdefault(alvo.modulo_ts, set())
        simbolos.add(alvo.nome_ts)
        if not alvo.eh_enum:
            simbolos.add(f"decodificar{alvo.nome_ts}Leitor")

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

        for campo in msg_desc.field:
            repetido = campo.label == FDP.LABEL_REPEATED
            em_oneof = _eh_campo_em_oneof_real(campo)

            if campo.type in (FDP.TYPE_MESSAGE, FDP.TYPE_ENUM):
                info_tipo = registro_global[campo.type_name]
                registrar_import(info_tipo)
                tipo_ts = info_tipo.nome_ts
                eh_mensagem = not info_tipo.eh_enum
            else:
                tipo_ts, padrao_escalar, metodo_leitor, empacotavel = MAPA_ESCALARES_TS[campo.type]
                eh_mensagem = False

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
                elif em_oneof:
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
                    _, padrao_escalar, metodo_leitor, _ = MAPA_ESCALARES_TS[campo.type]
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

    nomes_locais = {p.name for p in arquivos_proto}
    registro_global: dict[str, RegistroTipoProto] = {
        ".google.protobuf.Timestamp": RegistroTipoProto(
            modulo_ts="leitor_wire",
            nome_ts="TimestampProtobuf",
            eh_enum=False,
        )
    }

    ast_por_modulo: list[tuple[str, list[EnumAchatado], list[MensagemAchatada]]] = []
    for arq_desc in conjunto.file:
        if arq_desc.name not in nomes_locais:
            continue
        modulo_ts = Path(arq_desc.name).stem
        enums, mensagens = _coletar_tipos_arquivo(
            pacote=arq_desc.package,
            modulo_ts=modulo_ts,
            mensagens_topo=list(arq_desc.message_type),
            enums_topo=list(arq_desc.enum_type),
            registro_global=registro_global,
        )
        ast_por_modulo.append((modulo_ts, enums, mensagens))

    arquivos_emitidos: list[Path] = [caminho_leitor]
    for modulo_ts, enums, mensagens in ast_por_modulo:
        conteudo_ts = _gerar_modulo_ts_arquivo(modulo_ts, enums, mensagens, registro_global)
        caminho_ts = diretorio_saida_ts / f"{modulo_ts}.ts"
        caminho_ts.write_text(conteudo_ts, encoding="utf-8")
        arquivos_emitidos.append(caminho_ts)

    return arquivos_emitidos
