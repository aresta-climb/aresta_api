# PEA-0015 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0015](../PEA-0015-historico-chuva-observada-sem-open-meteo.md) concentrando contratos OpenAPI, schemas SQL/RLS/RPC, regras algorítmicas de fechamento pluviométrico e correlação de radar, orçamento de cotas gratuitas e protocolo de migração e convergência pós-`PEA-0017` entre `aresta_api`, `aresta_backend` e `aresta_app`.

---

## 1. Contratos Canônicos em `aresta_api` (`openapi/clima.yaml`)

Regeneração obrigatória dos bindings em `openapi/generated/dart/clima.dart`, `openapi/generated/ts/clima.ts` e `openapi/generated/python/clima.py`:

### 1.1 Novas Rotas e Schemas
- **`GET /rest/v1/historico_chuva_picos`** → lista de `LinhaHistoricoChuvaPico` (consultada pelo cliente para a janela dos últimos **5 dias** encerrados, `data=gte.<hoje-5d>&order=data.asc`):
  - `pico_id` (`string`)
  - `data` (`string`, data civil `America/Sao_Paulo`, formato `AAAA-MM-DD`)
  - `status` (`enum: [medido, sem_medicao, sem_pluviometro]`)
  - `mm` (`number | null`, obrigatório e `>= 0` somente quando `status == 'medido'`; `null` nos demais estados — proibido converter ausência em `0`)
  - `estacao_id` (`string | null`)
  - `estacao_nome` (`string | null`)
  - `distancia_km` (`number | null`)
  - `leitura_em` (`string | null`, instante ISO-8601 UTC exato da leitura utilizada)
- **`POST /rest/v1/rpc/registrar_historico_chuva_picos`** (restrito a `service_role`):
  - Payload `ParametrosRegistrarHistoricoChuva` com upsert idempotente por chave primária `(pico_id, data)`.

### 1.2 Evolução em Duas Etapas e Convergência com a `PEA-0017` (Exceção Autorizada do Princípio VIII)
- **Etapa 1 (aditiva — compatibilidade com apps instalados)**:
  - `BolhaChuvaJson`: adiciona `deslocamento_rumo_graus` (`number`), `deslocamento_kmh` (`number`) e `fonte_deslocamento` (`enum: [radar, indisponivel]`). Os campos legados `vento_rumo_graus` e `vento_kmh` recebem `deprecated: true` e espelham o deslocamento medido pelo radar (`0` quando `indisponivel`).
  - `BolhaIncendioJson`: marca `vento_rumo_graus` e `vento_kmh` com `deprecated: true`, sempre publicados como `0` (pluma vertical).
  - `LinhaEstadoClimaPicos` e `ParametrosRotacionarEstadoClima`: adicionam `chuva_24h_por_pico` (mapa de `Chuva24hPicoJson`: `status`, `mm`, `estacao_nome`, `distancia_km`, `leitura_em`) e `picos_sob_radar` (`string[]` com IDs dos picos cobertos por célula de chuva ativa no instante da coleta). O campo legado `chuva_por_pico` (`EventoChuvaJson`) passa a `deprecated: true`, populado **exclusivamente** pelos acumulados diários medidos em `historico_chuva_picos` (omitindo dias `sem_medicao` ou `sem_pluviometro`).
  - **Regra no cliente (`aresta_app`)**: nenhum código novo pode ler campos marcados `deprecated: true` (auditado por `campos_clima_depreciados_test.dart`).
- **Etapa 2 (remoção definitiva e refatoração pós-`PEA-0017`)**:
  - Após o rollout da distribuição climática dinâmica em borda da `PEA-0017` (`proto/dinamico.proto` no Cloudflare R2) e bloqueio mínimo de versão, o histórico recente observado de 5 dias converge com o pipeline unificado em borda e os campos/rotas legados de `estado_clima_picos` são removidos em conjunto.

---

## 2. Infraestrutura e Coleta em `aresta_backend`

### 2.1 Migration PostgreSQL (`supabase/migrations/<timestamp>_historico_chuva_picos.sql`)
- Tabela `public.historico_chuva_picos`:
  - `PRIMARY KEY (pico_id, data)`
  - `CHECK (status IN ('medido', 'sem_medicao', 'sem_pluviometro'))`
  - `CHECK ((status = 'medido' AND mm IS NOT NULL AND mm >= 0) OR (status <> 'medido' AND mm IS NULL))`
  - RLS habilitado: `SELECT` permitido para `anon` e `authenticated`; escrita exclusiva via `service_role` na RPC `registrar_historico_chuva_picos`.
  - Poda automática de registros com `data < CURRENT_DATE - INTERVAL '90 days'` (mantendo série de 90 dias para auditoria e *hindcast*).
- Atualização de `estado_clima_picos` e RPC `rotacionar_estado_clima_picos` para persistir `chuva_24h_por_pico` e `picos_sob_radar`.

### 2.2 Edge Function `supabase/functions/sincronizar-clima-picos`
- **Remoção total do Open-Meteo**: exclusão de `cliente_open_meteo.ts` e das fontes `open_meteo_historico`, `open_meteo_malha` e `open_meteo_vento_incendio` (`0` chamadas externas ao Open-Meteo, eliminando as `~27.600` chamadas/dia da malha `16 x 36 = 576` coordenadas a cada 30 min e erros `HTTP 429`).
- **Fechamento diário observado (`historico_chuva_cemaden.ts`)**:
  - Na primeira execução do cron `pg_cron` (a cada 30 min) entre `00:00` e `01:00` no fuso `America/Sao_Paulo`, seleciona para cada pico a estação telemétrica CEMADEN ativa mais próxima em raio `<= 0,11°` (`~12 km`) cuja leitura tenha idade `<= 75 min`, gravando `acc24hr` como total do dia civil anterior (`D-1`) com `leitura_em` exato.
  - Se nenhuma execução válida ocorrer na janela `00:00–01:00`, grava `status = 'sem_medicao'` na primeira execução subsequente; picos sem estação ativa no raio `0,11°` recebem `status = 'sem_pluviometro'`.
- **Deslocamento medido por correlação de radar (`deslocamento_radar.ts`)**:
  - Baixa o quadro atual e o quadro de `20 min` antes nas tiles RainViewer `z=7` (`~48` tiles por execução).
  - Busca máximo de correlação cruzada em janela limitada a deslocamento físico de `~40 km` em `20 min` sobre a grade fina já construída (`<= 136 x 136`).
  - Correlação abaixo do limiar, célula recém-formada ou quadro anterior ausente → `fonte_deslocamento = 'indisponivel'`, `deslocamento_rumo_graus = 0`, `deslocamento_kmh = 0`.
- **Zonas fora do radar e observabilidade**:
  - Em `fusao_contornos_chuva.ts`, áreas sem cobertura de radar recebem apenas interpolação IDW dos pluviômetros CEMADEN, sem preenchimento por modelo numérico.
  - Falhas em `historico_cemaden` ou `radar_quadro_anterior` atualizam `saude_fontes` e disparam alerta deduplicado no Sentry via `reportarTransicoesSaudeSentry`.

---

## 3. Cliente Móvel (`aresta_app`), Performance e Orçamento de Cotas

- **Módulos e UI MVVM ("Dumb UI", espelhamento 1:1 em `frontend/test/`)**:
  - Cliente e cache local do histórico de **5 dias** (TTL `6 h`, revalidado ao abrir pico com cache vencido), desserializando o payload (`<= 31 picos x 5 dias`, `~7 KB` JSON / `~2 KB` gzip) fora do UI Isolate via `Isolate.run` (`< 4 ms` / `< 8 ms`).
  - `HistoricoChuvaPicoViewModel` pré-calcula as **5 barras diárias** normalizadas (`D-5`..`D-1`), acumulado de 5 dias, contagem de dias medidos, aviso `"Histórico em formação desde DD/MM"` e estados `Sem medição` (barra hachurada) / `Sem pluviômetro próximo`.
  - `GraficoHistoricoChuvaPico` na página do Pico (`CartaoCondicaoHidricaPico`) e resumo compacto de 5 dias em `CartaoItemGavetaExplorar`.
  - `NivelUmidadePico.semMedicao` em `selo_umidade_pico.dart` e `CalculadoraUmidadePico` alimentada exclusivamente por pluviômetros + `picos_sob_radar`.
  - Pintores de fumaça do globo com pluma vertical e oscilação suave puramente estética, e remoção de `estatClimaFonteOpenMeteoDesc` nos 5 dicionários de idioma.
  - Falhas HTTP definitivas ou quebras de schema reportadas via `AppLogger.logFalhaSyncOuDownload` / `logError` com `StackTrace` completo ao Sentry, mantendo o cache offline anterior com timestamp explícito.
- **Enquadramento no Plano Gratuito Supabase**:
  - Armazenamento em banco: `~31 picos x 90 dias = ~2.790` linhas (`< 500 KB` contra limite de `500 MB`).
  - Edge Functions: `0` invocações extras (roda no cron existente de 30 min).
  - Egress estimado (janela de 5 dias com TTL `6 h`): `~60 MB/mês` para `1.000` usuários ativos/dia (contra limite de `5 GB/mês`).
