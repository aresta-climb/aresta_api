# PMA-0057 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0057](../PMA-0057-isolamento-midia-perfil-r2.md) concentrando as mudanças exatas de contrato em `aresta_api`, rotas e bindings do Worker `aresta-app-links`, variáveis de ambiente de `processar-exclusoes-agendadas`, migração SQL e especificação do script idempotente *one-off* para geração dos OpenSpecs.

---

## 1. Contratos Canônicos em `aresta_api`

### 1.1 Evolução de `src/identidade_perfil.py` (corte limpo)

- **Constante de domínio base:**
  - Substituir `URL_CDN_SERVING_PERFIL = "https://serving.arestaclimb.com"` por `URL_CDN_MIDIA_PERFIL = "https://perfil.arestaclimb.com"` (e correspondentes `urlCdnMidiaPerfil` em Dart e `URL_CDN_MIDIA_PERFIL` em TypeScript).
- **Remoção do prefixo redundante `perfil/`:**
  - Remover a constante `PREFIXO_PASTA_MIDIA_PERFIL = "perfil"`.
  - `construir_chave_r2_midia_perfil(autor_id_publico, arquivo = "avatar.webp")` passa a retornar `{autor_id_publico}/{arquivo}`.
  - `construir_prefixo_r2_midia_perfil(autor_id_publico)` passa a retornar `{autor_id_publico}/`.
  - `construir_url_publica_midia_perfil(autor_id_publico, sha256_hex, arquivo = "avatar.webp", base_url = URL_CDN_MIDIA_PERFIL)` passa a retornar `https://perfil.arestaclimb.com/{autor_id_publico}/{arquivo}?v={sha256}`.
  - `extrair_endereco_midia_perfil_de_url(url)` passa a validar estritamente **2 segmentos de path** (`[autor_id_publico, arquivo]`), mantendo todas as validações de NanoID Base62 de 14 caracteres, nome `.webp` seguro e SHA-256 opcional de 64 caracteres hex.
- Atualizar `src/identidade_perfil_test.py` e regenerar os bindings em `openapi/generated/{python,dart,ts}/` via `build.py`.

### 1.2 Evolução de `openapi/midia_perfil.yaml` (versão `2.0.0`, corte limpo)

- `info.title`: `API de Mídia de Perfil e Avatares no Cloudflare R2 (aresta-perfil)`
- `servers[0].url`: `https://perfil.arestaclimb.com`
- Rotas de escrita/remoção mantidas sob o novo host:
  - `PUT /api/v1/perfil/midia/avatar.webp` (`operationId: enviar_avatar_midia_perfil`) — grava `{autor_id_publico}/avatar.webp` no bucket `aresta-perfil`.
  - `DELETE /api/v1/perfil/midia` (`operationId: remover_midia_perfil`) — remove todos os objetos sob `{autor_id_publico}/` no bucket `aresta-perfil`.
- Rota estática CDN atualizada:
  - `GET /{autor_id_publico}/{arquivo}` (`operationId: obter_arquivo_midia_perfil`) — leitura direta pelo Custom Domain `perfil.arestaclimb.com` sem invocação de Worker (`?v={sha256}`).

---

## 2. Infraestrutura Cloudflare e Edge Function (`aresta_backend`)

### 2.1 Novo bucket R2 e Custom Domain

- Criar bucket R2 dedicado **`aresta-perfil`**.
- Conectar o Custom Domain **`perfil.arestaclimb.com`** diretamente ao bucket `aresta-perfil`.
- Criar **R2 API Token dedicado** (`Object Read & Write`) com escopo restrito **exclusivamente** ao bucket `aresta-perfil` (para a Edge Function `processar-exclusoes-agendadas`), revogando o token antigo com acesso a `aresta-serving`.

### 2.2 Worker `cloudflare/app-links` (`wrangler.jsonc` e código)

- **Substituir binding R2:** trocar `SERVING_BUCKET` (`bucket_name: "aresta-serving"`) por **`PERFIL_BUCKET`** (`bucket_name: "aresta-perfil"`). O Worker passa a ter **zero bindings** para `aresta-serving`.
- **Atualizar rotas em `wrangler.jsonc`:**
  - Remover `serving.arestaclimb.com/api/v1/perfil/midia*`.
  - Adicionar `perfil.arestaclimb.com/api/v1/perfil/midia*` e `perfil.arestaclimb.com/robots.txt`.
  - Manter `serving.arestaclimb.com/robots.txt` (removendo a diretiva obsoleta `Disallow: /perfil/`).
- **Atualizar `responderRobotsTxtPorHost` em `cloudflare/app-links/src/index.ts`:**
  - Para `perfil.arestaclimb.com`: retornar `User-agent: *\nDisallow: /\n`.
  - Para `serving.arestaclimb.com`: permitir indexação/leitura padrão sem regra obsoleta de `/perfil/`.
- **Atualizar `servico_midia_perfil_r2.ts`:** consumir `env.PERFIL_BUCKET` e as funções geradas de `identidade_perfil.ts` com `URL_CDN_MIDIA_PERFIL`.

### 2.3 Edge Function `supabase/functions/processar-exclusoes-agendadas`

- Atualizar `cliente_midia_r2_sigv4.ts` e `index.ts` em corte limpo:
  - Constante padrão `BUCKET_PERFIL_PADRAO = "aresta-perfil"`.
  - Variáveis de ambiente dedicadas: `R2_PERFIL_ACCOUNT_ID`, `R2_PERFIL_ACCESS_KEY_ID`, `R2_PERFIL_SECRET_ACCESS_KEY`, `R2_BUCKET_PERFIL` (padrão `aresta-perfil`) e `R2_PERFIL_ENDPOINT_URL` (opcional, somente testes/smoke locais) — removendo `R2_SERVING_*` de `processar-exclusoes-agendadas`.
  - Validação de saúde (`dry_run: true`) executa `ListObjectsV2` (`max-keys=1`) sobre `aresta-perfil` confirmando escopo válido do token dedicado.
  - Atualizar `supabase/tests/smoke_exclusao_conta_docker_test.ts` e `README.md`.

---

## 3. Migração Idempotente *One-Off* e Migração SQL (`aresta_backend`)

### 3.1 Script `scripts/migracoes/migrar_midia_perfil_r2.ts` (com `--dry-run` e testes 1:1)

1. Lista todos os objetos sob o prefixo `perfil/` no bucket `aresta-serving` via API S3 (`Accept-Encoding: identity`).
2. Para cada chave `perfil/{autor_id_publico}/{arquivo}`:
   - Valida `validarAutorIdPublico(autor_id_publico)` e `validarNomeArquivoMidiaPerfil(arquivo)` (Fail-Fast se surgir chave inesperada).
   - Baixa os bytes da origem, calcula `SHA-256` local e grava em `aresta-perfil` sob `{autor_id_publico}/{arquivo}` preservando `Content-Type` e `Cache-Control`.
   - Lê de volta o objeto gravado no destino (ou compara `SHA-256`) confirmando igualdade bit a bit; aborta imediatamente sem remover nada em caso de divergência.
3. Somente após confirmação de 100% dos objetos (e com flag explícita `--limpar-origem` após aplicar a migração SQL e validar produção), remove os objetos legados `perfil/*` de `aresta-serving`.

### 3.2 Migração SQL no Supabase (`supabase/migrations/`)

1. Atualiza todas as linhas em `public.perfis` cuja `avatar_url` comece com `https://serving.arestaclimb.com/perfil/`:
   ```sql
   UPDATE public.perfis
   SET avatar_url = regexp_replace(
     avatar_url,
     '^https://serving\.arestaclimb\.com/perfil/',
     'https://perfil.arestaclimb.com/'
   )
   WHERE avatar_url LIKE 'https://serving.arestaclimb.com/perfil/%';
   ```
2. Insere em `public.picos_comunidade_pendentes` todos os `pico_id` distintos de `public.interacoes_comunidade` pertencentes aos autores cujas URLs foram migradas, garantindo republicação automática de `comunidade.binarypb` pelo orquestrador dinâmico (`atualizar-dados-dinamicos`) no ciclo seguinte de 10 minutos.

---

## 4. Atualização nos Clientes Consumidores

- **`aresta_app`**, **`fixalog`** e **`aresta_db` (Editor Desktop)**:
  - Atualizar o submódulo `aresta_api` para o novo commit canônico.
  - Atualizar referências a `urlCdnServingPerfil` → `urlCdnMidiaPerfil` / `URL_CDN_MIDIA_PERFIL` e ajustar testes unitários e de integração/smoke correspondentes (100% de cobertura).
  - Atualizar comentários/documentação que mencionem o host legado.
