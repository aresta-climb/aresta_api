# PEA-0061 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0061](../PEA-0061-diretorio-centralizado-manutencoes-fixalog-aresta.md) concentrando as evoluções exatas de contratos em `aresta_api` (`sql/` e `openapi/`), regras de extração offline de links `aresta.cc`, metadados assinados no EPUB, consultas D1 e invariantes de segurança e observabilidade.

---

## 1. Evolução dos Contratos Canônicos em `aresta_api`

### 1.1 `sql/catalogo.sql` (SQLite embarcado + Cloudflare D1 `aresta-catalogo`)

Evolução da tabela `catalogo_aresta` adicionando a data histórica de manutenção compilada dos `.binarypb`:

```sql
CREATE TABLE IF NOT EXISTS catalogo_aresta (
    uid TEXT PRIMARY KEY,
    tipo TEXT NOT NULL,
    croqui_uid TEXT NOT NULL,
    nome TEXT NOT NULL,
    escalada_grau TEXT,
    escalada_tipo TEXT,
    setor_uid TEXT,
    grupo_uid TEXT,
    data_manutencao TEXT
);

CREATE INDEX IF NOT EXISTS idx_catalogo_aresta_manutencao
ON catalogo_aresta(data_manutencao)
WHERE data_manutencao IS NOT NULL;
```

- **Semântica de `data_manutencao`:** copiada pelo compilador do `aresta_db` a partir de `ViaEsportiva.data_manutencao`, `ViaMovel.data_manutencao`, `ViaMultiplasEnfiadas.data_manutencao` ou `Highline.data_manutencao` (`proto/croqui.proto`, string `trim()` não vazia; `NULL` quando ausente). **Proibido** fabricar datas padrão.

### 1.2 `sql/fixalog_d1.sql` (Cloudflare D1 `aresta-catalogo`)

As colunas `escalada_uid TEXT`, `latitude REAL` e `longitude REAL` **já existem** em `laudos_fixalog` (assim como `idx_laudos_fixalog_escalada`). Adicionamos índice composto para paginação eficiente da listagem pública de manutenções:

```sql
CREATE INDEX IF NOT EXISTS idx_laudos_fixalog_categoria_atualizado
ON laudos_fixalog(categoria, atualizado_em DESC);
```

- **Nota semântica sobre `laudos_fixalog.escalada_uid`:** aceita qualquer `uid` canônico de 14 caracteres (`^[A-Za-z0-9]{14}$`) referenciando `catalogo_aresta.uid` (tipicamente `tipo = 'escalada'`, mas resolvendo também `tipo IN ('setor', 'grupo', 'croqui')` quando o mantenedor escanear uma placa física de setor/bloco na rocha).

### 1.3 `openapi/fixalog.yaml` (Rotas Públicas e Metadados XHTML Assinados)

Adição de duas rotas públicas em `https://fixalog.app`:

1. **`GET /api/v1/manutencoes`** (`operationId: listar_manutencoes_publicas_fixalog`):
   - Query params opcionais:
     - `busca` (`string`, `maxLength: 120`, filtra por nome da via/setor/pico, cidade, estado, título do laudo, nome do mantenedor ou clube);
     - `origem` (`enum: [todas, laudo_fixalog, historico_croqui]`, default `todas`);
     - `croqui_uid` (`string`, filtro exato por pico);
     - `entidade_uid` (`string`, filtro exato por via/setor/grupo/croqui);
     - `uf` (`string`, 2 letras);
     - `limite` (`integer`, `1..100`, default `30`);
     - `cursor` (`string`, paginação determinística opaca por `(chave_data_iso, id_item)`).
   - Resposta `200` (`RespostaDiretorioManutencoesFixalog`):
     - `itens` (`List<ItemDiretorioManutencaoFixalog>`):
       - `origem`: `'laudo_fixalog' | 'historico_croqui'`
       - `data_exibicao`: `string` (ISO timestamp do laudo ou texto exato `data_manutencao` do croqui)
       - `data_ordenacao_iso`: `string` (`YYYY-MM-DD` derivada sem alterar `data_exibicao`)
       - `id_sessao`: `string | null` (presente quando `origem == 'laudo_fixalog'`)
       - `versao_laudo`: `integer | null`
       - `url_laudo`: `string | null` (`https://fixalog.app/v/{id_sessao}`)
       - `titulo`: `string`
       - `nome_mantenedor`: `string | null`
       - `clube_mantenedor`: `string | null`
       - `fingerprint_chave`: `string | null`
       - `vinculo_aresta`: `VinculoCatalogoManutencao | null`:
         - `entidade_uid`, `entidade_tipo` (`'escalada' | 'setor' | 'grupo' | 'croqui'`), `entidade_nome`, `escalada_grau`, `escalada_tipo`
         - `setor_nome`, `croqui_uid`, `croqui_id_slug`, `croqui_nome`, `cidade`, `estado`
         - `url_vitrine_aresta` (`https://arestaclimb.com/croquis/{entidade_uid}`)
       - `entidade_uid_nao_localizada`: `string | null` (preenchido quando o laudo assinou um UID válido ainda ausente em `catalogo_aresta`)
       - `data_historica_croqui_associada`: `string | null` (preenchido no item `laudo_fixalog` quando a mesma via também possui `catalogo_aresta.data_manutencao`, evitando linha duplicada separada)
     - `proximo_cursor`: `string | null`
     - `total_laudos_assinados`: `integer`
     - `total_registros_croqui`: `integer`
2. **`GET /manutencoes`** (`operationId: renderizar_diretorio_manutencoes_html`):
   - Página HTML SSR responsiva (mobile-first, CSP estrita sem scripts inline inseguros, sanitização anti-XSS de todos os campos livres e localização nos 9 idiomas do ecossistema via `Accept-Language` / seletor `?lang=`), consumindo a mesma camada de consulta D1 e exibindo busca, filtros e cartões com selos de origem.

---

## 2. Extração Offline de Link/QR Code e Metadados Assinados (`fixalog`)

### 2.1 Parser Offline Canônico de URLs do Aresta

Módulo puro `AnalisadorLinkArestaOffline` em `fixalog/app/lib/core/utils/analisador_link_aresta_offline.dart` (espelhando `analisador_rota_link.ts` do `aresta_backend`):

- Aceita (com ou sem query params UTM/trailing slash, ou UID puro de 14 caracteres):
  1. `https://aresta.cc/<uid14>` e `https://aresta.cc/<prefixo>/<uid14>` onde `<prefixo> ∈ {m, s, sm, ms, q, qm, mq}`;
  2. As 8 rotas físicas legadas das placas de Igarapé (`https://app.arestaclimb.com/br_mg_igarape_pedra_grande/<placa>`);
  3. `https://arestaclimb.com/croquis/<uid14>` e `https://arestaclimb.com/croquis/<uid14>/<slug>`.
- Valida `^[A-Za-z0-9]{14}$`. Qualquer URL de domínio externo ou caminho inválido falha imediatamente com erro de validação explícito na UI (sem gravar string arbitrária).

### 2.2 Persistência Local e Cadeia de Custódia no EPUB (`OEBPS/relatorio.xhtml`)

- Em `fixalog/app/protos/registro.proto`: adição do campo opcional `string entidade_aresta_uid = ...;` no envelope do registro (preservando retrocompatibilidade Protobuf com rascunhos locais já salvos no dispositivo).
- Em `EpubDocumentBuilder` (`OEBPS/relatorio.xhtml`, dentro de `<head>`):
  - `<meta name="fixalog:aresta-uid" content="<uid14>" />` (omitida quando vazio);
  - `<meta name="fixalog:latitude" content="<lat_decimal>" />` e `<meta name="fixalog:longitude" content="<lon_decimal>" />` (extraídas do step GPS do formulário quando preenchido, omitidas quando ausente — proibido gravar `0.0, 0.0`).
- Como `OEBPS/relatorio.xhtml` é listado e assinado em `META-INF/signatures.xml` (XML-DSig ECDSA `secp256r1`), qualquer adulteração pós-assinatura invalida o pacote no upload.

---

## 3. Persistência, Regras de Consulta e Segurança no Worker (`aresta_backend`)

1. **Extração em `cloudflare/fixalog/src/index.ts` (`extrairMetadadosXhtml` + `persistirVersaoEpubValidada`):**
   - Lê `fixalog:aresta-uid`, `fixalog:latitude` e `fixalog:longitude` do `OEBPS/relatorio.xhtml` já verificado por XML-DSig.
   - Validação *Fail-Fast*: se `fixalog:aresta-uid` estiver presente mas não casar com `^[A-Za-z0-9]{14}$`, ou se latitude/longitude estiverem fora de `[-90, 90]` / `[-180, 180]` (ou apenas uma das duas estiver presente), retorna `HTTP 400` rejeitando o pacote malformado.
   - Persiste `meta.entidadeArestaUid ?? null`, `meta.latitude ?? null`, `meta.longitude ?? null` tanto no `INSERT INTO laudos_fixalog` quanto no `UPDATE laudos_fixalog` (permitindo que o autor vincule um laudo antigo ao emitir uma versão `v2` assinada!).
2. **Invariante de Moderação e Segurança:**
   - A consulta pública filtra **estritamente** `l.categoria = 'manutencao'` e `v.status_moderacao = 'ativo'` (onde `v.versao = l.versao_atual`).
   - Laudos `categoria = 'material'` e versões `em_analise`, `suspenso` ou `bloqueado` **nunca** entram em `GET /api/v1/manutencoes` nem em `GET /manutencoes`.
3. **Cache de Borda e Observabilidade:**
   - `Cache-Control: public, max-age=60, s-maxage=120` nas respostas `200` de `/manutencoes` e `/api/v1/manutencoes` (invalidando o cache local da borda quando a fila de moderação aprova/bloqueia um laudo, exatamente como `/sitemap.xml`).
   - Erros D1 ou quebras inesperadas acionam `RelatorSentry` com stack trace completo e retornam `HTTP 500` tipado (`ErroApiFixalog`), sem degradar para lista vazia falsa.

---

## 4. Migração Coordenada e Testes Exigidos

1. **Ordem de PRs por repositório:**
   - **PR 1 (`aresta_api`):** `sql/catalogo.sql`, `sql/fixalog_d1.sql`, `openapi/fixalog.yaml` e geração automática dos bindings.
   - **PR 2 (`aresta_db`):** atualização do compilador `catalogo.db` para popular `catalogo_aresta.data_manutencao` + testes unitários/integração do compilador.
   - **PR 3 (`aresta_backend`):** migration D1 (`data_manutencao` + índice composto), extração `extrairMetadadosXhtml` no upload, endpoints `GET /api/v1/manutencoes` e `GET /manutencoes` com testes reais em `workerd`/Miniflare (incluindo matriz red-team garantindo ocultação de `em_analise`/`bloqueado` e `categoria = 'material'`, além de escape anti-XSS).
   - **PR 4 (`fixalog`):** `AnalisadorLinkArestaOffline`, campo de QR/link no wizard de manutenção, metatags assinadas no XHTML e testes 1:1 com 100% LCOV.
   - **PR 5 (`arestaclimb.com`):** link institucional para `https://fixalog.app/manutencoes` validado por testes Vitest/Playwright.
