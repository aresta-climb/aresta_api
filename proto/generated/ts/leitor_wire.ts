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
