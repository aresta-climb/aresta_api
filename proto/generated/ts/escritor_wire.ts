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
