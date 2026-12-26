# PEA-0044 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0044](../PEA-0044-painel-observabilidade-e-dados.md) concentrando os contratos OpenAPI exatos, modelagem SQL e políticas RLS no Supabase, layout de logs operacionais no Cloudflare R2, especificação do mini-índice `.tar` para leitura `Range` no Google Drive, consultas exatas à GA4 Data API v1 e Sentry REST API, arquitetura do repositório `aresta_painel`, orçamento de cotas gratuitas e checklist de corte limpo das 4 fases.

---

## 1. Contrato Canônico em `aresta_api` (`openapi/painel.yaml`)

Novo arquivo `openapi/painel.yaml` (OpenAPI 3.1.0), gerando automaticamente bindings TypeScript em `openapi/generated/ts/painel.ts` (consumidos tanto por `aresta_backend/cloudflare/painel-api/` quanto por `aresta_painel/src/`).

### 1.1 Servidor e Convenção de Roteamento

- **Origem única:** `https://painel.arestaclimb.com`
- **Prefixo de API:** `/api/v1/painel/*` (atendido pelo Worker `aresta-painel-api` em `aresta_backend/cloudflare/painel-api/`, acionado pelo Worker de assets de `aresta_painel` via **Cloudflare Service Binding** `PAINEL_API`, eliminando CORS e subdomínios extras).
- **Cabeçalhos obrigatórios de segurança e privacidade em 100% das respostas:**
  - `X-Robots-Tag: noindex, nofollow, noarchive`
  - `Cache-Control: no-store` em todas as rotas autenticadas (exceto cache interno volátil do próprio BFF em `caches.default` segmentado por papel/escopo)
  - `Content-Security-Policy` estrita na SPA, `X-Content-Type-Options: nosniff`, `Referrer-Policy: same-origin`
  - `GET /robots.txt` devolve `User-agent: *\nDisallow: /`

### 1.2 Mapa Completo de Endpoints e Matriz RBAC

Todas as rotas sob `/api/v1/painel/*` exigem `Authorization: Bearer <supabase_jwt>` válido (exceto `POST /api/v1/painel/ingestao/vm-gcp` e `POST /api/v1/painel/ingestao/saude-clima`, autenticadas por segredo máquina-a-máquina `Bearer <PAINEL_INGESTAO_TOKEN>` em comparação tempo-constante).

| Método e Rota | Papéis Permitidos | Função / Comportamento |
| :--- | :---: | :--- |
| `GET /api/v1/painel/sessao` | Qualquer JWT autenticado | Valida JWT no Supabase Auth, vincula pré-cadastro por `email_normalizado` (somente se `email_confirmed_at != null`) ao `user_id` na primeira entrada e retorna `{ autenticado, autorizado, papel, croquis_permitidos, email }`. Sem papel retorna `autorizado: false` (tela neutra *fail-closed*). |
| `GET /api/v1/painel/admin/contas` | `admin` | Lista contas/pré-cadastros (`papeis_painel` + `autores_croquis_painel`) e histórico recente de `auditoria_painel_acesso`. |
| `PUT /api/v1/painel/admin/contas` | `admin` | Cria ou atualiza papel (`admin`, `dev`, `autor_croqui`) e lista de `croqui_id` por e-mail normalizado, gravando evento imutável em `auditoria_painel_acesso`. Impede auto-remoção do último `admin` ativo (*Fail-Fast* `HTTP 409`). |
| `DELETE /api/v1/painel/admin/contas/{conta_id}` | `admin` | Revoga imediatamente o acesso da conta (marca `ativo = false` / remove vínculos + auditoria). Bloqueia revogação do último `admin` (`HTTP 409`). |
| `GET /api/v1/painel/saude/backends` | `admin`, `dev` | Retorna os logs diários `.ndjson` / `.ndjson.gz` de `uptime_backends` e `vm_gcp` para o intervalo solicitado (`inicio`, `fim`, máx. `90` dias) + último estado do banco Supabase (`tamanho_banco_bytes`, `falhas_http`). |
| `GET /api/v1/painel/erros/sentry` | `admin`, `dev` | Proxy live para Sentry Business REST API: série temporal de erros/eventos (`stats_v2`), filtrável por `projeto`, `servico` (tag) e `ambiente` (`producao`, `teste`, `dev`), mais top issues abertas com links diretos para Sentry e GitHub. |
| `GET /api/v1/painel/analytics/panorama` | `admin`, `dev` | Consulta live na GA4 Data API v1 (Panorama Geral — paridade Looker pág. 1 + abas, offline/online, origens Home, `duracao_ms` por `tier_dispositivo`) + resumo live da API Umami (`analytics.arestaclimb.com`). |
| `GET /api/v1/painel/analytics/croquis/{croqui_id}` | `admin`, `dev`, `autor_croqui` *(escopado)* | Consulta live na GA4 Data API v1 para `croqui_id` (paridade Looker pág. 2 + offline/online e origens). Para `autor_croqui`, retorna `HTTP 403` se `croqui_id` não estiver na sua lista autorizada. |
| `GET /api/v1/painel/croquis/{croqui_id}/feedbacks` | `admin`, `dev`, `autor_croqui` *(escopado)* | Consulta live na GitHub REST API por Issues **abertas** em `aresta-climb/aresta_db` filtradas por `labels=feedback:croqui,pico:<trunc50>` (paginado via `Link`, descartando itens com `pull_request` e exigindo match exato delimitado do `croqui_id` completo no título ou corpo), retornando apenas metadados públicos (`numero`, `titulo`, `criado_em`, `labels`, `html_url`, `comentarios`). Jamais lê `feedback_diagnosticos`. |
| `GET /api/v1/painel/clima/saude` | `admin`, `dev` | Retorna histórico de saúde/coletas das 13 fontes climáticas (`logs_saude/saude_clima/`) no período + estado atual em `estado_orquestrador_clima` (incluindo cota mensal BigQuery WeatherNext 3 e UFs falhas do CEMADEN). |
| `GET /api/v1/painel/clima/epochs` | `admin`, `dev` | Lista epochs disponíveis nas 3 camadas: `atual` (Supabase/Edge), `hot` (dias e micro-arquivos `v2/` no R2 Privado) e `cold` (dias com `indice_AAAA-MM-DD.json` / `IndiceTarArquivoFrio` no Google Drive e espelhado em `v2/meta/indices_frio/` no R2), além do catálogo de picos públicos e `pontos_calibracao_privados` (com `escopo_por_fonte` para resolver células compartilhadas). |
| `GET /api/v1/painel/clima/epochs/conteudo` | `admin`, `dev` | Faz *streaming* autenticado do payload solicitado: JSON ao vivo (`camada=atual`), micro-arquivo `.json.gz` via binding R2 (`camada=hot`, `chave=...`) ou fatia exata via `GET Range` no Google Drive (`camada=cold`, `data=...`, `pacote=...`, `arquivo=...`) com `Content-Encoding: identity` e `Content-Type: application/gzip` para descompressão client-side via `DecompressionStream`. Para consultas de previsão por `ponto_id`/`celula_id` de calibração, resolve o `celula_id` nos dois escopos (`previsoes` e `calibracao`) — consultando primeiro o `escopo_por_fonte` do catálogo com fallback determinístico para o escopo complementar antes de falhar. |
| `GET /api/v1/painel/dados-abertos/listar` | `admin`, `dev` | Lista prefixos/pastas e objetos (`chave`, `tamanho_bytes`, `atualizado_em`, `etag`) dos buckets públicos `aresta-serving` ou `aresta-dinamico` via binding R2 nativo (delimitador `/`, paginação por `cursor`). |
| `GET /api/v1/painel/dados-abertos/objeto` | `admin`, `dev` | Entrega o binário bruto `.binarypb` (ou outro arquivo listado) do bucket `aresta-serving` / `aresta-dinamico` com `Content-Type: application/octet-stream` para decodificação 100% no navegador via `aresta_api/proto/generated/ts/`. |
| `POST /api/v1/painel/ingestao/vm-gcp` | Máquina (`PAINEL_INGESTAO_VM_TOKEN`) | Recebe snapshot a cada 5 min do `monitor-saude` (`ram_pct`, `disco_pct`, `load_1m`, `load_5m`, `load_15m`, `containers_saudaveis`, `containers_degradados`) e anexa em `logs_saude/vm_gcp/ano=AAAA/mes=MM/dia=DD/vm_gcp_AAAA-MM-DD.ndjson`. |
| `POST /api/v1/painel/ingestao/saude-clima` | Máquina (`PAINEL_INGESTAO_CLIMA_TOKEN`) | *(Opcional caso o orquestrador não grave direto no R2)* Recebe tick de 10 min de saúde das 13 fontes e anexa em `logs_saude/saude_clima/...`. Alternativamente, o próprio `atualizar-dados-dinamicos` grava o micro-log diretamente no R2 Privado que já possui configurado. |

### 1.3 Evolução de `aresta_api/openapi/clima_dinamico.yaml`

1. **Consumo do schema `IndiceTarArquivoFrio` (definido na `PEA-0040`):** o contrato do mini-índice diário (`indice_AAAA-MM-DD.json`, com `drive_file_id`, `tamanho_bytes`, **`sha256`** / `sha256Checksum` e `entradas[]` com `{ caminho, offset_dados, tamanho_bytes }`) já nasce na primeira versão do workflow `arquivar-datalake-google-drive.yml` na `PEA-0040`, sendo apenas consumido pela Fase 3 desta proposta sem necessidade de *backfill*.
2. **Remoção dos espelhos `.yaml` na Fase 4:** atualizar a documentação de `clima_dinamico.yaml` e a spec `publicacao-dados-dinamicos-r2` (e adendo na `PEA-0037`) removendo a geração dos artefatos `.yaml` em `dinamico.arestaclimb.com` (`v1/indice.yaml`, `v1/picos/{pico_id}/previsao.yaml`, `v1/picos/{pico_id}/comunidade.yaml`).

---

## 2. Modelagem SQL e RLS no Supabase (`aresta_backend/supabase/migrations/`)

Todas as tabelas de controle de acesso do painel vivem no Supabase Postgres com **RLS habilitado sem nenhuma política pública** (`REVOKE ALL` para `PUBLIC, anon, authenticated`; acesso exclusivo a `service_role` utilizado pelo Worker `painel-api`).

```sql
CREATE TABLE public.papeis_painel (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email_normalizado TEXT NOT NULL UNIQUE
        CHECK (email_normalizado = lower(btrim(email_normalizado)) AND position('@' in email_normalizado) > 1),
    user_id UUID UNIQUE REFERENCES auth.users(id) ON DELETE SET NULL,
    papel TEXT NOT NULL CHECK (papel IN ('admin', 'dev', 'autor_croqui')),
    ativo BOOLEAN NOT NULL DEFAULT true,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    criado_por UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    atualizado_por UUID REFERENCES auth.users(id) ON DELETE SET NULL
);

CREATE TABLE public.autores_croquis_painel (
    conta_id UUID NOT NULL REFERENCES public.papeis_painel(id) ON DELETE CASCADE,
    croqui_id TEXT NOT NULL CHECK (char_length(btrim(croqui_id)) > 0),
    concedido_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    concedido_por UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    PRIMARY KEY (conta_id, croqui_id)
);

CREATE TABLE public.auditoria_painel_acesso (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ocorrido_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    ator_user_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    alvo_conta_id UUID REFERENCES public.papeis_painel(id) ON DELETE SET NULL,
    alvo_email TEXT NOT NULL,
    acao TEXT NOT NULL CHECK (acao IN (
        'CONTA_CRIADA',
        'PAPEL_ALTERADO',
        'VINCULOS_CROQUIS_ATUALIZADOS',
        'ACESSO_REVOGADO',
        'USER_ID_VINCULADO_PRIMEIRO_LOGIN'
    )),
    detalhes JSONB NOT NULL DEFAULT '{}'::jsonb
);
```

### Invariantes de Segurança Obrigatórias
1. **Proteção contra *account takeover* no pré-cadastro:** a amarração automática `papeis_painel.user_id = jwt.sub` só ocorre se o usuário autenticado possuir `email_confirmed_at IS NOT NULL` no Supabase Auth e `lower(btrim(auth_user.email)) = papeis_painel.email_normalizado`, e apenas quando `papeis_painel.user_id IS NULL`. Uma vez preenchido `user_id`, todas as validações subsequentes conferem **`user_id = jwt.sub`** (nunca apenas o e-mail).
2. **Bootstrap do 1º `admin`:** inserção manual única via SQL Editor / Dashboard do Supabase (jamais versionar e-mail pessoal em migrations Git).
3. **Proteção contra lockout:** a RPC transacional de revogação/rebaixamento verifica `COUNT(*) >= 1` de contas com `papel = 'admin' AND ativo = true` restantes; se cair a `0`, aborta com erro `409`.
4. **Alinhamento futuro com `aresta_db` (`mantenedores_croquis`):** a tabela `autores_croquis_painel` utiliza exatamente a chave `(conta_id/user_id, croqui_id)` para futura convergência direta caso a aprovação automatizada de PRs de mantenedores seja ativada.

---

## 3. Logs Operacionais Diários no Cloudflare R2 Privado (Sem D1)

Bucket: **`aresta-clima-historico`** (já existente, privado, acessado via binding nativo R2 no Worker `painel-api`), sob o prefixo isolado **`logs_saude/`** (ignorado pelo workflow de expurgo `v2/` da PEA-0040 para que os logs permaneçam acessíveis por anos no R2 ocupando apenas ~`5–15 MB/ano`).

### 3.1 Escritor Único por Arquivo (Zero Disputa Concorrente)

| Série | Escritor Único | Chave do Dia Corrente (UTC) | Chave Compactada (Dias Fechados) |
| :--- | :--- | :--- | :--- |
| **Uptime dos Backends** | Cron `*/5 * * * *` do `painel-api` | `logs_saude/uptime_backends/ano=AAAA/mes=MM/uptime_AAAA-MM-DD.ndjson` | `...uptime_AAAA-MM-DD.ndjson.gz` |
| **Saúde VM GCP** | `POST /api/v1/painel/ingestao/vm-gcp` (chamado a cada 5 min por `monitor-saude`) | `logs_saude/vm_gcp/ano=AAAA/mes=MM/vm_gcp_AAAA-MM-DD.ndjson` | `...vm_gcp_AAAA-MM-DD.ndjson.gz` |
| **Saúde 13 Fontes Clima** | `atualizar-dados-dinamicos` (a cada tick de 10 min) | `logs_saude/saude_clima/ano=AAAA/mes=MM/saude_clima_AAAA-MM-DD.ndjson` | `...saude_clima_AAAA-MM-DD.ndjson.gz` |

- **Compactação diária automática:** na primeira execução do cron após `00:05 UTC`, o `painel-api` compacta o `.ndjson` de `D-1` de cada uma das 3 séries para `.ndjson.gz` (usando `CompressionStream('gzip')`), valida `HTTP 200` e remove o `.ndjson` bruto do dia anterior.
- **Alvos sondados pelo Cron de 5 min (`uptime_backends`):**
  1. `aresta-catalogo` (`https://catalogo.arestaclimb.com/health` — adicionar rota `/health` leve na Fase 1)
  2. `aresta-app-links` (`https://aresta.cc/health` — adicionar rota `/health` leve na Fase 1)
  3. `aresta-feedback-gateway` (`https://feedback.arestaclimb.com/health` — já existe)
  4. `aresta-previa-relay` (`https://previa.arestaclimb.com/health` — já existe)
  5. `aresta-alertas-worker` (`https://alertas.arestaclimb.com/health` — já existe)
  6. `aresta-fixalog-worker` (`https://fixalog.app/health` — já existe)
  7. `open-meteo-proxy-vm` (`https://open-meteo-proxy.arestaclimb.com/health` — já existe)
  8. `ntfy-vm` (`https://ntfy.arestaclimb.com/v1/health` — já existe)
  9. `cdn-serving` (`HEAD https://serving.arestaclimb.com/v4/indice.binarypb`)
  10. `cdn-dinamico` (`HEAD https://dinamico.arestaclimb.com/v1/indice.binarypb`)
  11. `supabase-postgres` (chamada autenticada a `auditar_saude_infra_clima`, registrando latência, `tamanho_banco_bytes` e contagem de falhas `5xx/546/timed_out`)
  12. `umami-web` (`GET https://analytics.arestaclimb.com/api/heartbeat`)
- **Schema de cada linha NDJSON (`uptime_backends`):**
  `{"ts":"2026-12-24T10:00:00Z","alvos":{"aresta-catalogo":{"ok":true,"status":200,"ms":42},...},"db_bytes":52428800}`
- **Schema de cada linha NDJSON (`saude_clima`):**
  `{"ts":"2026-12-24T10:03:12Z","duracao_ms":4120,"cpu_ms":380,"fontes":{"open_meteo_ecmwf_ifs":{"status":"ok","coletou":true,"rodada_utc":"..."},"weathernext_3":{"status":"ok","coletou":false,"bytes_mes":...},...}}`
- **Sem duplicação de alertas:** quedas pontuais nas sondas de 5 min são gravadas no histórico visual (e falhas internas do próprio cron de monitoramento são reportadas ao Sentry + Sentry Crons `aresta-painel-uptime-cron`), sem disparar alertas duplicados de queda que o Sentry/Cloudflare já monitoram.

---

## 4. Integração GA4 Data API v1 (Live) e Paridade com o Looker Studio

### 4.1 Autenticação no Servidor (Menor Privilégio)

- **Caminho Primário (Service Account):**
  - Criar conta de serviço dedicada `painel-ga4-readonly@app-escalada-croquis.iam.gserviceaccount.com` (ou reutilizar `firebase-adminsdk` com papel restrito) vinculada exclusivamente com `predefinedRoles/viewer` à propriedade `properties/540204745` via **Google Analytics Admin API** (`POST https://analyticsadmin.googleapis.com/v1alpha/properties/540204745/accessBindings`).
  - O Worker `painel-api` assina JWT RS256 via **Web Crypto API** nativa (`crypto.subtle`) usando a chave privada em secret (`GA4_SERVICE_ACCOUNT_JSON`) e troca pelo *access token* curto em `https://oauth2.googleapis.com/token` (escopo `https://www.googleapis.com/auth/analytics.readonly`), armazenado em cache volátil por ~50 min.
- **Contingência Explícita Documentada:** exclusivamente se o Google recusar `accessBindings` de Service Account em conta pessoal na validação prática, usar OAuth 2.0 `In Production` (`GA4_OAUTH_CLIENT_ID`, `GA4_OAUTH_CLIENT_SECRET`, `GA4_OAUTH_REFRESH_TOKEN`) com escopo exclusivo `analytics.readonly` (separado do token do Drive).

### 4.2 Normalização Histórica `2x → 1x` em Tempo Real

Aplicada no BFF em toda consulta de contagem de eventos sobre os 5 eventos afetados pelo bug corrigido na PR #70 (`acao_croqui`, `abrir_setor`, `abrir_grupo`, `acao_escalada`, `abrir_mapa`):
- A query à GA4 Data API inclui a dimensão `appVersion` quando solicita contagem desses eventos.
- Para linhas em que `eventName ∈ {acao_croqui, abrir_setor, abrir_grupo, acao_escalada, abrir_mapa}` **e** `/^0\.(6\..*|7\.[0-3]([^0-9].*)?)$/.test(appVersion)`: `eventCountNormalizado = Math.round(eventCount / 2)` (ou soma em ponto flutuante arredondada ao final da agregação).
- Versões `>= 0.7.4` permanecem `1x`. A UI exibe um selo discreto *"Histórico v0.6–v0.7.3 normalizado automaticamente"* com opção de alternar para bruto para auditoria (`admin`/`dev`).

### 4.3 Mapeamento Exato das 2 Páginas do Looker Studio + Evoluções

Todas as chamadas usam `batchRunReports` (até 5 relatórios por requisição HTTP), incluindo sempre **2 `dateRanges`** (`periodo_atual` e `periodo_anterior` de igual duração) para calcular os deltas `%` dos scorecards.

**Página 1 — Panorama Geral (`admin`, `dev`):**
- **6 Scorecards (+ delta %):**
  1. `Escaladores Ativos`: `activeUsers`
  2. `Tempo de Sessão`: `averageSessionDuration`
  3. `Eventos por Sessão`: `eventsPerSession`
  4. `Croquis Abertos`: `eventCount` filtrado por `eventName == 'acao_croqui'` e `customEvent:acao == 'abrir_croqui'` (normalizado)
  5. `Setores Visualizados`: `eventCount` filtrado por `eventName IN ('abrir_setor', 'abrir_grupo')` (normalizado)
  6. `Escaladas Consultadas`: `eventCount` filtrado por `eventName == 'acao_escalada'` (normalizado)
- **Gráficos e Tabelas (paridade Looker + novos):**
  - `Sessões ao longo do tempo`: dimensão `date`, métrica `sessions`
  - `Picos mais acessados`: dimensão `customEvent:id_croqui`, métricas `sessions` e `eventCount` (aberturas normalizadas), `% do Total`, enriquecido com o nome legível do pico vindo do catálogo
  - `Novos escaladores`: dimensão `date`, `eventCount` filtrado por `eventName == 'first_open'`
  - `Distribuição por Plataforma`: dimensão `operatingSystem` (`Android` vs `iOS`), métrica `activeUsers`
  - `Distribuição por Versão`: dimensões `date` + `appVersion`, métrica `activeUsers` (área 100% empilhada)
  - **Evoluções nativas (já suportadas pela PR #94 + definições GA4):** uso por aba (`navegar_aba` × `customEvent:acao`), abertura `Offline vs Online` (`customEvent:detalhe`), origens na Home (`home_salvos_offline` vs `home_picos_proximos` em `customEvent:origem`), latência média/distribuição `duracao_ms` por `tier_dispositivo` (exibida explicitamente como *"pendente de cadastro no GA4"* caso as definições customizadas ainda não retornem dados), e card de tráfego web da API do **Umami**.

**Página 2 — Detalhes por Croqui (`admin`, `dev`, `autor_croqui` escopado):**
- **Correção de escopo de sessão (vs. Looker Studio):** na GA4 Data API, filtrar métricas de sessão (`averageSessionDuration`, `eventsPerSession`) por uma dimensão de evento (`customEvent:id_croqui`) gera inconsistências conhecidas quando o usuário visitou múltiplos picos na mesma sessão. Portanto:
  - `Escaladores no pico`: `activeUsers` filtrado por `customEvent:id_croqui == <id>`
  - `Tempo médio de engajamento no croqui`: `userEngagementDuration / activeUsers` (ou `engagementRate` / tempo de engajamento filtrado por `id_croqui`, exibindo a legenda precisa)
  - `Ações por Visita`: `(total de eventos do croqui normalizados) / sessions` filtrados por `id_croqui` (cálculo determinístico consistente!)
  - `Acessos ao Croqui`: `acao_croqui` (`abrir_croqui`) normalizado
  - `Setores Explorados`: `abrir_setor` + `abrir_grupo` normalizado
  - `Escaladas Consultadas`: `acao_escalada` normalizado
- **Gráficos e Tabelas:**
  - `Top Setores Mais Visitados`: dimensão `customEvent:nome_setor` (normalizado)
  - `Top Escaladas Mais Consultadas`: dimensão `customEvent:nome_escalada` (normalizado)
  - `Sessões ao Longo do Tempo`: dimensão `date`, métrica `sessions` (filtrado por `id_croqui`)
  - `Novos Downloads Para Uso Offline`: dimensão `date`, `eventCount` filtrado por `eventName == 'acao_explorar'`, `customEvent:acao == 'baixar'` e `customEvent:id_croqui == <id>`
  - **Evoluções:** `Online vs Offline` (`customEvent:detalhe`), `Origens de Descoberta` (`customEvent:origem`), e tabela de **Feedbacks abertos do croqui** (Issues abertas em `aresta-climb/aresta_db`).

---

## 5. Integração Sentry Business REST API & GitHub API

- **Sentry REST API (`https://sentry.io/api/0/`):**
  - Token read-only de *Internal Integration* em secret `SENTRY_API_TOKEN` (permissões mínimas: `project:read`, `event:read`, `org:read`).
  - Endpoint de série temporal: `GET /organizations/{org}/stats_v2/?field=sum(quantity)&groupBy=project&groupBy=outcome&interval=1h|1d&statsPeriod=...` e `GET /organizations/{org}/events-stats/` para filtros por tag `servico` (dentro de `aresta-backend`: `sincronizar-clima-picos`/`atualizar-dados-dinamicos`, `aresta-alertas-worker`, `aresta-catalogo`, `aresta-app-links`, `aresta-feedback-gateway`, `aresta-previa-relay`, `aresta-fixalog-worker`, `gcp-vm-servicos-monitor`, `painel-api`) e `environment` (`producao`, `teste`, `dev`).
  - Top issues abertas: `GET /organizations/{org}/issues/?query=is:unresolved&sort=freq&limit=25`, devolvendo título, projeto, ambiente, contagem, usuários afetados, `permalink` do Sentry e link da Issue no GitHub (quando anotado).
  - Cache volátil de `3 minutos` na borda (`caches.default`).
- **GitHub API (Feedbacks `[Croqui]` para `autor_croqui` / `admin` / `dev`):**
  - Consulta `GET https://api.github.com/repos/aresta-climb/aresta_db/issues?state=open&labels=feedback:croqui,<label_pico_trunc50>&per_page=100` (com `GITHUB_READ_TOKEN` — `5.000 req/h`), onde `<label_pico_trunc50>` aplica exatamente a mesma regra de truncamento em `50` caracteres do `app-feedback` (`sanitizarLabel("pico:" + croqui_id)`), eliminando no servidor do GitHub todos os PRs, issues de CI/Sentry e demais picos.
  - Pagina todas as páginas via cabeçalho `Link: rel="next"` e descarta defensivamente qualquer item com propriedade `pull_request` presente (blindagem extra contra a mistura de PRs no endpoint `/issues` do GitHub).
  - Aplica **casamento exato e delimitado pelo `croqui_id` completo** no BFF — exigindo que `title` comece exatamente com `[Croqui | ${croqui_id}]` **ou** que `body` contenha a linha estruturada ``- **Pico / Croqui:** `${croqui_id}` `` — garantindo zero colisão entre slugs parecidos (ex.: `br_mg_ouro_preto_ouroboulder` vs. `br_mg_ouro_preto_ouroboulder_sunset`) e desempate exato quando slugs longos empatarem nos primeiros 50 caracteres da label `pico:...`, sem jamais usar busca solta por nome legível do pico. Cache volátil de `5 minutos`.
- **Observabilidade própria do novo stack:**
  - Novo projeto Sentry **`aresta-painel`** (DSN pública no build Vite + upload de *source maps* via `@sentry/vite-plugin` no CI).
  - Worker `painel-api` usa `relator_sentry.ts` (projeto `aresta-backend`, tag `servico: painel-api`) + **Sentry Crons** (`monitorSlug: aresta-painel-uptime-cron`, expressão `*/5 * * * *`).

---

## 6. Consumo do Mini-Índice `.tar` (`IndiceTarArquivoFrio`) e Leitura `Range` do Cold Storage (Pós-PEA-0040)

### 6.1 Pré-requisito já entregue na v1 da `PEA-0040`

A geração do mini-índice **`IndiceTarArquivoFrio`** (`indice_AAAA-MM-DD.json`, ~`5–8 KB`, com `drive_file_id`, `tamanho_bytes`, **`sha256`** / `sha256Checksum` validado pela Google Drive API v3 e offsets exatos `offset_dados` / `tamanho_bytes` de cada membro `.json.gz` dentro dos pacotes `.tar` sem dupla compressão) já nasce pronta na primeira versão do workflow `arquivar-datalake-google-drive.yml` da `PEA-0040`, gravada em dois locais (dispensando qualquer *backfill* na Fase 3):
- No Google Drive junto à pasta do mês (`aresta-clima-historico/v2/ano=AAAA/mes=MM/indice_AAAA-MM-DD.json`); e
- Uma cópia de catálogo leve no R2 Privado (`v2/meta/indices_frio/ano=AAAA/mes=MM/indice_AAAA-MM-DD.json`, < `3 MB/ano`) para que a listagem de dias e epochs frios no painel aconteça em **< 20 ms via binding R2** sem sequer listar pastas no Google Drive.

### 6.2 Leitura Sob Demanda e Resolução de Células Compartilhadas no Worker `painel-api`

1. Usuário (`admin`/`dev`) clica em uma data (em `hot` no R2 ou `cold` > 14 dias no Drive) e seleciona um ponto (pico público ou ponto privado de calibração) e um epoch (ex.: `open_meteo_ecmwf_ifs_20261201T000000Z.json.gz`).
2. **Resolução nos dois escopos para pontos privados (`previsoes` ↔ `calibracao`):** pela `PEA-0040`, `v2/calibracao/previsoes/` armazena apenas células exclusivas de pontos privados (sem duplicar células compartilhadas com picos públicos próximos). Portanto, ao inspecionar um ponto privado, o explorador lê o `catalogo_calibracao_AAAA-MM-DD.json.gz`, obtém `celula_id = celulas_por_fonte[fonte_id]` e consulta primeiro o escopo indicado em `escopo_por_fonte[fonte_id]` (`"publico"` → `v2/previsoes/` / pacote `previsoes`; `"calibracao"` → `v2/calibracao/previsoes/` / pacote `calibracao`). Se a `celula_id` (ou o arquivo da rodada) não for encontrada no escopo primário, faz **fallback determinístico automático no escopo complementar** — tanto em `camada=hot` (R2) quanto em `camada=cold` (Google Drive via `IndiceTarArquivoFrio`) — só falhando e reportando ao Sentry se a célula não existir em nenhum dos dois pacotes.
3. No modo `cold`, o Worker lê `v2/meta/indices_frio/.../indice_AAAA-MM-DD.json` no R2 Privado, obtém `drive_file_id`, `offset_dados` e `tamanho_bytes` do pacote escolhido (`previsoes` ou `calibracao`) e executa:
   ```http
   GET https://www.googleapis.com/drive/v3/files/{drive_file_id}?alt=media
   Authorization: Bearer <google_drive_access_token>
   Range: bytes={offset_dados}-{offset_dados + tamanho_bytes - 1}
   ```
4. Valida `HTTP 206 Partial Content` (ou falha explicitamente com alerta ao Sentry — *Fail-Fast*) e devolve o `ReadableStream` dos bytes `.json.gz` diretamente ao navegador.
5. O navegador descomprime via `new Response(stream.pipeThrough(new DecompressionStream('gzip'))).json()`, consome **~0 ms de CPU de descompressão no Worker** e plota o gráfico no Apache ECharts ou exibe o JSON bruto.

---

## 7. Novo Repositório `aresta_painel` e Visualizador `.binarypb` Client-Side

### 7.1 Estrutura e Stack

- **Repositório:** `aresta-climb/aresta_painel` (com submódulo `aresta_api/`, `AGENTS.md` aderente aos Princípios Aresta: PT-BR, TDD estrito com 100% de cobertura comportamental, espelhamento 1:1 `.test.ts(x)`, anti-mocking, Fail-Fast, SPDX MPL-2.0).
- **Stack:** React 19 + TypeScript estrito + Vite + Tailwind CSS + Apache ECharts + Vitest + Testing Library + `@sentry/react` + `@supabase/supabase-js`.
- **Hospedagem (`wrangler.jsonc`):**
  ```jsonc
  {
    "name": "aresta-painel",
    "main": "worker/entrada.ts",
    "compatibility_date": "2026-08-01",
    "assets": {
      "directory": "./dist",
      "binding": "ASSETS",
      "not_found_handling": "single-page-application"
    },
    "services": [
      { "binding": "PAINEL_API", "service": "aresta-painel-api" }
    ],
    "routes": [
      { "pattern": "painel.arestaclimb.com", "custom_domain": true }
    ]
  }
  ```
  - Requisições para `/api/v1/painel/*` são encaminhadas via `env.PAINEL_API.fetch(req)` (0 ms de rede, zero CORS).
  - Demais rotas estáticas são servidas gratuitamente pelo binding `ASSETS` (sem consumir a cota de requisições do Worker), acrescidas de `X-Robots-Tag: noindex, nofollow`.

### 7.2 Decodificação `.binarypb` 100% no Navegador

O módulo `src/decodificadores/resolvedor_proto.ts` mapeia deterministicamente o padrão do caminho do objeto no R2 para o decoder TypeScript oficial importado de `aresta_api/proto/generated/ts/`:

| Bucket / Padrão de Chave | Decoder `aresta_api/proto/generated/ts/` | Visualização Dedicada + Reconstrução YAML |
| :--- | :--- | :--- |
| `aresta-serving`: `*/indice.binarypb` | `indice.ts` (`Indice`) | Tabela de picos, versões, checksums SHA-256, tamanhos e coordenadas |
| `aresta-serving`: `*/picos/*/compilado.binarypb` | `croqui.ts` (`Croqui`) | Árvore navegável Pico → Grupos → Setores → Escaladas + metadados e referências de mapas |
| `aresta-serving`: `*/traducoes/*.binarypb` | `traducao_croqui.ts` | Tabela de chaves traduzidas por idioma |
| `aresta-dinamico`: `v1/indice.binarypb` | `dinamico.ts` (`IndiceDinamico`) | Clima ao vivo por pico, alertas INMET, saúde das fontes e checksums dos artefatos dinâmicos |
| `aresta-dinamico`: `v1/picos/*/previsao.binarypb` | `dinamico.ts` (`PrevisaoPicoDetalhada`) | Gráfico horário ECharts dos 7 modelos públicos + tabela de alertas |
| `aresta-dinamico`: `v1/picos/*/comunidade.binarypb` | `dinamico.ts` (`ComunidadePico`) | Votos de grau, comentários de beta e alertas de segurança |

Qualquer arquivo decodificado gera instantaneamente a aba **YAML reconstruído** no navegador (usando serializador YAML determinístico com `NaN`/`WMO -1` mapeados para `null` e enums convertidos para nomes simbólicos — reproduzindo fielmente o espelho antigo) com botões *Copiar* e *Baixar `.yaml` / `.json`*.

---

## 8. Orçamento de Cotas Gratuitas (Margem de Segurança)

| Recurso | Limite Gratuito | Consumo Estimado (`painel.arestaclimb.com`) | Margem |
| :--- | :--- | :--- | :---: |
| **Cloudflare Workers Static Assets** | Ilimitado | ~`500–5.000` pageviews/mês | **100% livre** |
| **Cloudflare Workers (`painel-api` + cron 5 min)** | `100.000` req/dia | ~`288` cron + `288` VM + ~`200` UI = ~`800` req/dia | **99,2% livre** |
| **R2 Privado — Escritas (`logs_saude/`)** | `1.000.000` Class A/mês | `~8.640` (uptime) + `~8.640` (VM) + `~4.320` (clima) = `~21.600`/mês | **97,8% livre** *(somado à PEA-0040: ~96,5% livre)* |
| **R2 Privado — Armazenamento (`logs_saude/` + `indices_frio/`)** | `10 GB` | `~10–18 MB/ano` (compactados `.gz`) | **>99% livre** |
| **R2 Público — Economia com corte dos `.yaml`** | `1.000.000` Class A/mês | **Redução de 50%** das escritas em `aresta-dinamico` e `aresta-serving` | **Ganho líquido positivo** |
| **GA4 Data API v1** | `25.000` tokens/hora | `< 200` tokens/hora em uso humano manual | **>99% livre** |
| **Sentry REST API** | Sponsored Business Plan | `< 100` req/dia (cache 3 min) | **Folga ampla** |
| **GitHub REST API (`aresta_db`)** | `5.000` req/hora (autenticado) | `< 30` req/hora (cache 5 min) | **>99% livre** |
| **Google Drive API (`GET Range`)** | `12.000` req/min | Uso pontual sob demanda no explorador frio | **>99,9% livre** |
| **Supabase Postgres (tabelas RBAC)** | `500 MB` | `< 100 KB` (dezenas/centenas de contas e auditoria) | **99,98% livre** |

---

## 9. Plano de Execução por Fases e Protocolo de Corte Limpo dos `.yaml`

1. **Fase 1 — Fundação, Auth/RBAC e Saúde/Erros:**
   - Criar `aresta_api/openapi/painel.yaml` e gerar bindings TS.
   - Aplicar migration SQL/RLS (`papeis_painel`, `autores_croquis_painel`, `auditoria_painel_acesso`) no `aresta_backend`; bootstrap único do 1º `admin`.
   - Adicionar `/health` em `cloudflare/catalogo` e `cloudflare/app-links`.
   - Implementar `cloudflare/painel-api` (Auth/RBAC, gestão de contas, cron 5 min + logs R2, ingestão `POST /vm-gcp`, Sentry REST API, Sentry Crons).
   - Atualizar `gcp/vm-servicos/monitor_saude.ts` para enviar o `POST` autenticado a cada 5 min (com reporte de erro ao Sentry se falhar).
   - Criar repositório `aresta_painel` (Workers Static Assets + Service Binding + projeto Sentry `aresta-painel` + telas Login, Acesso Restrito, Gestão de Contas, Saúde/Uptime Backends+VM e Erros Sentry).
2. **Fase 2 — Analytics Live (GA4 + Umami) e Portal do Autor:**
   - Configurar Service Account `Viewer` na propriedade GA4 `540204745` (via Admin API; contingência OAuth só se recusada pelo servidor).
   - Implementar rotas `/analytics/panorama`, `/analytics/croquis/{croqui_id}` (normalização `2x → 1x` + correção de escopo de sessão) e `/croquis/{croqui_id}/feedbacks` (GitHub API em `aresta_db`).
   - Implementar páginas **Panorama Geral** e **Detalhes por Croqui** no `aresta_painel` e validar paridade numérica contra o relatório atual do Looker Studio.
3. **Fase 3 — Saúde & Explorador de Epochs Climáticos (depende da PEA-0040):**
   - Gravar tick histórico das 13 fontes em `logs_saude/saude_clima/` a cada 10 min no orquestrador dinâmico.
   - Consumir o `indice_AAAA-MM-DD.json` (`IndiceTarArquivoFrio`, validado em `SHA-256`) já gerado desde a v1 pela `PEA-0040` (no Drive e espelhado em `v2/meta/indices_frio/` no R2 Privado, sem necessidade de *backfill*).
   - Implementar rotas `/clima/saude`, `/clima/epochs` e `/clima/epochs/conteudo` (Atual + Hot R2 + Cold Drive `Range`, com resolução nos dois escopos `previsoes` ↔ `calibracao` para pontos privados) e tela gráfica/bruta no `aresta_painel` (descompressão client-side + ECharts comparativo 8 modelos + P10/P50/P90 vs chuva medida).
4. **Fase 4 — Explorador `.binarypb` e Corte Limpo dos `.yaml`:**
   - Implementar rotas `/dados-abertos/listar` e `/dados-abertos/objeto` no `painel-api` e o visualizador com decoders `aresta_api/proto/generated/ts/` + reconstrução YAML no `aresta_painel`.
   - Validar em produção a leitura completa de `serving.arestaclimb.com` e `dinamico.arestaclimb.com` via `painel.arestaclimb.com`.
   - **Somente após validação:** remover a geração/upload de `.yaml` em `aresta_backend` (`atualizar-dados-dinamicos`) e `aresta_db` (`deploy_generated.py`), atualizar testes/specs (incluindo adendo na `PEA-0037`) e executar script *one-off* de limpeza dos `.yaml` legados nos buckets R2 `aresta-serving` e `aresta-dinamico`.
