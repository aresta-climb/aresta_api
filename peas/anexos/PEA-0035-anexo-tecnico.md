# PEA-0035 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0035](../PEA-0035-integracao-weathernext-3-bigquery-datalake.md) concentrando contratos exatos em `openapi/clima_dinamico.yaml`, SQL otimizado para o BigQuery, autenticação OAuth2/JWT, conversões de unidades, regras de agendamento/fechamento, filtro geográfico de países restritos e arquitetura futura de conformidade na Cloudflare destinados à geração dos OpenSpecs em `aresta_api` e `aresta_backend`.

---

## 1. Contrato Canônico em `aresta_api` (`openapi/clima_dinamico.yaml`)

Evolução estritamente aditiva mantendo **`versao_schema: 1`** (nenhuma alteração em `proto/dinamico.proto` nem em `openapi/clima.yaml`).

### 1.1 Novos campos opcionais em `SeriePrevisaoHistoricoR2`

Todos os vetores seguem o mesmo formato colunar em UTC (`array` de `number | null`, com `null` para lacunas pontuais e chave omitida quando a fonte não fornece a variável — proibido fabricar `0`):

| Campo OpenAPI (`SeriePrevisaoHistoricoR2`) | Coluna fonte no BigQuery (`weathernext_3_0_0_0p1deg`) | Conversão de unidade |
| --- | --- | --- |
| `temp_c` *(já existente)* | `temperature_2m_mean` | `K - 273.15` (`°C`) |
| `temp_p10_c` *(novo)* | `temperature_2m_p10` | `K - 273.15` (`°C`) |
| `temp_p50_c` *(novo)* | `temperature_2m_p50` | `K - 273.15` (`°C`) |
| `temp_p90_c` *(novo)* | `temperature_2m_p90` | `K - 273.15` (`°C`) |
| `ponto_orvalho_c` *(já existente)* | `dewpoint_temperature_2m_mean` | `K - 273.15` (`°C`) |
| `chuva_mm` *(já existente)* | `total_precipitation_1hr_mean` | `m/h × 1000` (`mm/h`) |
| `chuva_p10_mm` *(novo)* | `total_precipitation_1hr_p10` | `m/h × 1000` (`mm/h`) |
| `chuva_p25_mm` *(novo)* | `total_precipitation_1hr_p25` | `m/h × 1000` (`mm/h`) |
| `chuva_p50_mm` *(novo)* | `total_precipitation_1hr_p50` | `m/h × 1000` (`mm/h`) |
| `chuva_p75_mm` *(novo)* | `total_precipitation_1hr_p75` | `m/h × 1000` (`mm/h`) |
| `chuva_p90_mm` *(novo)* | `total_precipitation_1hr_p90` | `m/h × 1000` (`mm/h`) |
| `chuva_imerg_mm` *(novo)* | `imerg_tp_1hr_mean` | `m/h × 1000` (`mm/h`) |
| `chuva_imerg_p50_mm` *(novo)* | `imerg_tp_1hr_p50` | `m/h × 1000` (`mm/h`) |
| `chuva_imerg_p90_mm` *(novo)* | `imerg_tp_1hr_p90` | `m/h × 1000` (`mm/h`) |
| `vento_kmh` *(já existente)* | `wind_speed_10m_mean` | `m/s × 3.6` (`km/h`) |
| `vento_p90_kmh` *(novo)* | `wind_speed_10m_p90` | `m/s × 3.6` (`km/h`) |
| `vento_dir_graus` *(já existente)* | `u_component_of_wind_10m_mean`, `v_component_of_wind_10m_mean` | `(atan2(-u, -v) × 180 / π + 360) % 360` (`°` meteorológicos, origem do vento; omitido/null se `u` ou `v` ausentes) |
| `cobertura_nuvens_pct` *(novo)* | `total_cloud_cover_mean` | `fração × 100` (`0..100%`) |
| `nuvens_baixas_pct` *(novo)* | `low_cloud_cover_mean` | `fração × 100` (`0..100%`) |
| `radiacao_solar_wm2` *(já existente)* | `surface_solar_radiation_downwards_1hr_mean` | `J/m² em 1h ÷ 3600` (`W/m²`) |
| `radiacao_solar_direta_wm2` *(novo)* | `total_sky_direct_solar_radiation_at_surface_1hr_mean` | `J/m² em 1h ÷ 3600` (`W/m²`) |
| `pressao_nivel_mar_hpa` *(novo)* | `mean_sea_level_pressure_mean` | `Pa ÷ 100` (`hPa`) |

- Variáveis não fornecidas diretamente pelo WeatherNext 3 (`umidade_pct`, `prob_chuva_pct`, `rajada_kmh`, `codigo_wmo`, `indice_uv`, `indice_uv_ceu_limpo`, `neblina_pct`) permanecem **omitidas** (nunca derivadas sinteticamente nem preenchidas com `0`).
- `resolucao_nativa_horas`: `1`; `passo_horas`: `1`.
- `horizonte_horas`: `360` (15 dias completos, conforme Adendo §6) nas rodadas principais (`00, 06, 12, 18 UTC`) e `48` nas rodadas intermediárias (`01..05, 07..11, 13..17, 19..23 UTC`).
- `inicio_utc`: `rodada_modelo_utc + 1 hora` (primeiro passo `f.hours = 1`).
- `fonte_id`: `"weathernext_3"`; `nome_fonte`: `"Google DeepMind WeatherNext 3 (0.1°)"`.

### 1.2 Novo campo opcional em `ArquivoDiarioPrevisoesR2`

- `weathernext_completo` (`boolean`, opcional em `ArquivoDiarioPrevisoesR2`, não incluído em `required` para manter retrocompatibilidade total com `versao_schema: 1`):
  - `true` quando o arquivo diário `data_utc` contém todas as 24 rodadas distintas (`00:00Z..23:00Z` de `data_utc`) de `weathernext_3`;
  - `false` quando o dia fechou no teto de `12:00 UTC` de `D+1` com menos de 24 rodadas (incluindo o primeiro dia parcial após o deploy ou períodos de falha/credencial ausente).

---

## 2. Acesso ao Google BigQuery e Autenticação (`aresta_backend`)

### 2.1 Recursos GCP e menor privilégio
- **Projeto GCP:** `app-escalada-croquis` (sobrescrevível via env `GCP_WEATHERNEXT_PROJECT_ID`).
- **Linked dataset (BigQuery Analytics Hub, zero-cópia):** `app-escalada-croquis.weathernext_3` (sobrescrevível via env `GCP_WEATHERNEXT_DATASET`), vinculado ao listing oficial `projects/871883017250/locations/us/dataExchanges/weathernext_19397e1bcb7/listings/weathernext_3_1a067c1e929`.
- **Tabela alvo:** `weathernext_3_0_0_0p1deg`.
- **Service Account dedicada:** `aresta-clima@app-escalada-croquis.iam.gserviceaccount.com` (já aprovada na allowlist do WeatherNext), com apenas 2 permissões mínimas:
  1. `roles/bigquery.jobUser` no projeto `app-escalada-croquis`;
  2. `READER` (`roles/bigquery.dataViewer`) restrito exclusivamente ao dataset `app-escalada-croquis:weathernext_3`.
- **Segredo na Edge Function:** `GCP_WEATHERNEXT_SA_JSON` (JSON da chave da Service Account contendo `client_email`, `private_key` e `token_uri`).

### 2.2 Autenticação OAuth2 JWT RS256 nativa (Deno Web Crypto API)
- Sem SDK externo pesado: assina JWT `RS256` via `crypto.subtle.importKey("pkcs8", ...)` + `crypto.subtle.sign("RSASSA-PKCS1-v1_5", ...)` e troca em `POST https://oauth2.googleapis.com/token` (`grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer`) solicitando o escopo `https://www.googleapis.com/auth/bigquery` (obrigatório para `bigquery.jobs.create` em `POST /bigquery/v2/projects/{project}/queries`; o acesso a dados continua estritamente limitado ao dataset `weathernext_3` pelo IAM).
- Cache em memória do `access_token` até `exp - 60s` reutilizável entre invocações do mesmo isolate.
- Todas as chamadas HTTP (`oauth2.googleapis.com` e `bigquery.googleapis.com`) usam `AbortSignal.timeout`.

### 2.3 Coleta em 2 passos e consultas SQL exatas

**Passo 1 — Ping leve de disponibilidade (`~0,67 MB` processados, mínimo cobrado `10 MB`):**
Disparado somente quando `agora >= proximoInitUtc + janelaMinimaMs`, sendo `janelaMinimaMs = 7h10` para rodadas intermediárias e `7h55` para rodadas `00, 06, 12, 18 UTC`. Usa 1 único ponto âncora arredondado em `0.1°` dentre os picos elegíveis:

```sql
SELECT
  t.init_time,
  ARRAY_LENGTH(t.forecast) AS horizonte_h
FROM `app-escalada-croquis.weathernext_3.weathernext_3_0_0_0p1deg` AS t
WHERE t.init_time >= TIMESTAMP(@proximo_init_utc)
  AND t.init_time < TIMESTAMP_ADD(TIMESTAMP(@proximo_init_utc), INTERVAL 24 HOUR)
  AND ST_DWITHIN(t.geography, ST_GEOGPOINT(@lon_ancora, @lat_ancora), 1000)
ORDER BY t.init_time
```

- Se a lista retornada estiver vazia (ou não contiver ainda rodadas elegíveis), encerra imediatamente com `0` consultas completas e **sem** ativar backoff de erro (tenta novamente no próximo tick de 10 min).

**Passo 2 — Consulta completa de 21 métricas (disparada apenas quando o Passo 1 confirma `init_time` novo):**
- Agrupa até `MAX_RODADAS_WEATHERNEXT_POR_TICK = 2` rodadas pendentes pertencentes à **mesma data UTC** (`init_time IN (...)`) para compartilhar o mesmo scan de partição diária (~800–850 MB).
- Arredonda as coordenadas de todos os picos elegíveis para centros da grade `0.1°` (`Math.round(v * 10) / 10`), deduplica células únicas mantendo o mapa `chaveCelula -> pico_id[]` (replicando a série para todos os picos na mesma célula), e injeta um literal `MULTIPOINT(...)` para preservar `99,96%` de *clustering pruning* (proibido usar `JOIN`):

```sql
SELECT
  t.init_time,
  ST_X(t.geography) AS lon,
  ST_Y(t.geography) AS lat,
  ARRAY(
    SELECT AS STRUCT
      f.hours,
      f.temperature_2m_mean,
      f.temperature_2m_p10,
      f.temperature_2m_p50,
      f.temperature_2m_p90,
      f.dewpoint_temperature_2m_mean,
      f.total_precipitation_1hr_mean,
      f.total_precipitation_1hr_p10,
      f.total_precipitation_1hr_p25,
      f.total_precipitation_1hr_p50,
      f.total_precipitation_1hr_p75,
      f.total_precipitation_1hr_p90,
      f.imerg_tp_1hr_mean,
      f.imerg_tp_1hr_p50,
      f.imerg_tp_1hr_p90,
      f.wind_speed_10m_mean,
      f.wind_speed_10m_p90,
      f.u_component_of_wind_10m_mean,
      f.v_component_of_wind_10m_mean,
      f.total_cloud_cover_mean,
      f.low_cloud_cover_mean,
      f.surface_solar_radiation_downwards_1hr_mean,
      f.total_sky_direct_solar_radiation_at_surface_1hr_mean,
      f.mean_sea_level_pressure_mean
    FROM UNNEST(t.forecast) AS f
    WHERE f.hours <= @horizonte_max_h
    ORDER BY f.hours
  ) AS serie
FROM `app-escalada-croquis.weathernext_3.weathernext_3_0_0_0p1deg` AS t
WHERE t.init_time IN UNNEST(@inits_utc)
  AND ST_DWITHIN(t.geography, ST_GEOGFROMTEXT('MULTIPOINT(...)'), 1000)
```

- `@horizonte_max_h` é `360` se o lote contiver alguma rodada principal (`00/06/12/18Z`) ou `48` se contiver apenas rodadas intermediárias (cortando cada série individualmente no seu horizonte real: `360` para principais e `48` para intermediárias; `0 MB` extras no BigQuery em relação a `120h`).
- Lê `totalBytesBilled` (via resposta do `/queries` ou `GET /jobs/{jobId}`) em **ambos** os passos (Passo 1 + Passo 2) para alimentar o contador mensal de cota.

---

## 3. Registro Declarativo, Estado Persistido e Fechamento Diário (`aresta_backend`)

### 3.1 Barreira de exposição em `registro_fontes_clima.ts`
- Adiciona `exposicao: "PUBLICO_DINAMICO" | "PRIVADO_DATALAKE"` em `DefinicaoFonteClima`:
  - Todas as 12 fontes existentes mantêm `"PUBLICO_DINAMICO"` (com `pardig` continuando observacional privado no Data Lake).
  - Nova entrada `weathernext_3`: `{ fonteId: "weathernext_3", categoria: "PREVISAO", exposicao: "PRIVADO_DATALAKE", nomeFonte: "Google DeepMind WeatherNext 3 (0.1°)", cicloMinutos: 0, resolucaoNativaHoras: 1, slotPreferencial: null }`.
- Invariante garantida por testes em `index.ts`: fontes com `exposicao === "PRIVADO_DATALAKE"` **jamais** escrevem em `estadoOrq.estado_picos[picoId].series_por_fonte`, `montarPrevisaoPicoDetalhadaBinario` ou `montarIndiceDinamicoCompleto` (nem em `.binarypb`, nem em `.yaml`). Apenas `saude_fontes["weathernext_3"]` (metadado de saúde sem dados climáticos) entra em `v1/indice.binarypb`/`.yaml`.

### 3.2 Persistência de ponteiro e cota sem novas migrações SQL
Reutiliza `public.estado_orquestrador_clima.cache_estado_tempo_real` (JSONB) e `public.buffer_historico_clima_diario` (já com deduplicação automática por `(fonte_id, rodada_modelo_utc)` na RPC `acumular_buffer_historico_clima_diario`):
- `ultimo_init_weathernext_utc?: string` — último `init_time` ISO-8601 UTC coletado ou pulado por lacuna permanente.
  - **Cold-start (quando ausente):** inicia em `truncarParaHoraUtc(agora - 8h)` (sem tentar baixar dias anteriores).
  - **Lacuna permanente:** se `proximoInitUtc` permanecer ausente por `> 12h` após sua janela oficial de publicação (ou se o Passo 1 retornar rodadas posteriores já publicadas há `> 2h` sem `proximoInitUtc`), avança o ponteiro sobre a lacuna, marca `weathernext_3` como `parcial` e emite aviso deduplicado no Sentry.
- `mes_cota_bigquery_utc?: string` (`"YYYY-MM"`), `bytes_cobrados_bigquery_mes?: number` e `ultimo_alerta_cota_bigquery_em?: string`:
  - Zera `bytes_cobrados_bigquery_mes` automaticamente na virada de mês UTC.
  - Emite evento `warning` deduplicado ao Sentry (`fingerprint: ["bigquery-cota-mensal-80-pct"]`, batimento `INTERVALO_BATIMENTO_PERSISTENCIA_SENTRY_MS`) ao atingir `>= 80%` de `1 TiB` (`879_609_302_220` bytes), **sem** pausar automaticamente a coleta.
- **Roteamento de buffer:** cada rodada coletada é acumulada na `data_utc = rodada_modelo_utc.slice(0, 10)` (ignorando datas `<= ultima_data_arquivada_utc` para preservar imutabilidade), preservando o `coletado_em` real da chegada (ex.: rodada `D T18:00:00Z` que chega às `D+1 T02:23:00Z` vai para `data_utc = D` com `coletado_em = D+1 T02:23:00Z`).
- **Fechamento diário em `arquivador_datalake_r2.ts` (`08:00`–`12:00 UTC` de `D+1`):**
  - Verifica tanto `pardigCompleto` quanto `weathernextCompleto` (presença das 24 rodadas distintas `00Z..23Z` de `weathernext_3` naquele dia `D`).
  - Se ambos estiverem completos a partir das `08:00 UTC`, fecha imediatamente. Caso contrário, aguarda até o teto rígido das `12:00 UTC` de `D+1` e fecha de forma imutável gravando `weathernext_completo: false` em `ArquivoDiarioPrevisoesR2`, registrando `parcial` (quando não já `indisponivel`) e avançando o ponteiro se necessário.

### 3.3 Falha isolada por fonte (credenciais, auth e HTTP)
- Ausência de `GCP_WEATHERNEXT_SA_JSON`, JSON malformado, erro OAuth2 ou HTTP `401`/`403`/`5xx`/timeout do BigQuery **não** retornam `HTTP 500` nem abortam o tick: registram `weathernext_3` como `indisponivel` em `saude_fontes`, disparam `reportarTransicoesSaudeSentry` e aplicam backoff exponencial anti-drift (`9 -> 19 -> 39 -> 59 min`) isoladamente em `backoff_por_fonte["weathernext_3"]`.

---

## 4. Filtro Proativo de Países Restritos (*Restricted Countries*)

Antes de montar a consulta ao BigQuery, `coletor_previsao_weathernext.ts` aplica um filtro puramente local de dupla camada sobre `picos`:
1. **Prefixo ISO de `pico_id`:** exclui qualquer pico cujo prefixo case-insensitive comece com `jp_`, `kr_`, `id_`, `cu_`, `ir_` ou `kp_`.
2. **Caixas geográficas (*bounding boxes*) conservadoras sobre `(latitude, longitude)`:**
   - Japão (`JP`): `lat [20.0, 46.0]`, `lon [122.0, 154.5]`
   - Coreia do Sul (`KR`) e Coreia do Norte (`KP`): `lat [33.0, 43.2]`, `lon [124.0, 131.5]`
   - Indonésia (`ID`): `lat [-11.5, 6.5]`, `lon [94.5, 141.5]`
   - Cuba (`CU`): `lat [19.5, 23.6]`, `lon [-85.2, -73.9]`
   - Irã (`IR`): `lat [24.8, 40.0]`, `lon [43.8, 63.6]`
   - Crimeia, Donetsk e Luhansk: `lat [44.2, 50.1]`, `lon [32.3, 40.3]`
- Picos filtrados são omitidos apenas da consulta do WeatherNext 3 (continuam recebendo normalmente os 7 modelos abertos e observações).

---

## 5. Orçamento de Recursos e Arquitetura Futura de Exposição Pública

### 5.1 Orçamento medido (32 picos atuais, 24 rodadas/dia, 21 métricas)

| Recurso | Consumo estimado | Cota gratuita | Ocupação |
| --- | --- | --- | --- |
| **BigQuery (24×/dia + pings 10 MB)** | ~`600–640 GB/mês` (excedente: `US$ 6,25/TiB`) | `1.024 GiB/mês` | ~`60%` (`US$ 0`) |
| **Edge Function — CPU / Wall-Clock / RAM** | `< 50 ms` CPU · `~8–10 s` wall-clock · `~5–15 MB` RAM | `2.000 ms` / `150 s` / `256 MB` | Folga `> 85%` |
| **Postgres Buffer (`buffer_historico_clima_diario`)** | ~`14–16 MB/dia` total (8 modelos no horizonte máximo; 7d emergência `~110 MB`) | `500 MB` | ~`22%` pior caso |
| **R2 Privado (`aresta-clima-historico`)** | `0` writes extras; ~`0,7–0,8 GB/ano` gzip (todos os 8 modelos) | `10 GB` / `1M` writes | `< 8%` |
| **R2 Público (`dinamico.arestaclimb.com`)** | `0` writes extras · `0` bytes de dados WeatherNext · `previsao.binarypb` mantido em `120 h` | `1M` writes/mês | `0%` |

- **Revisão planejada em 30 dias:** com os dados reais coletados, reavaliar se mantemos 24×/dia ou reduzimos para 4×/dia (`~100 GB/mês`) ou janela diurna + 4 principais (`~270 GB/mês`) e podar colunas sem ganho preditivo.

### 5.2 Referência arquitetural para futura exposição pública (fora de escopo desta PEA)
Caso a equipe do Google autorize uso público (seja apenas no consenso agregado *Non-Retrievable VAS* ou também em linha comparativa) exigindo geo-exclusão de usuários acessando o app a partir de países restritos:
- Configurar **1 Transform Rule gratuita** (URL Rewrite) em `dinamico.arestaclimb.com` na Cloudflare: `ip.geoip.country in {"JP" "KR" "ID" "CU" "IR" "KP"}` → reescreve o path para `/restrito/...` (executando antes do roteador de Workers).
- Vincular **1 Worker Route** em `dinamico.arestaclimb.com/restrito/*` (plano gratuito: `100.000 req/dia`; `99,99%` do tráfego global nem passa pelo Worker): lê o bucket via **R2 Binding** (sem loop HTTP), serve `v1/indice_sem_wn.binarypb` (~8 KB) para o índice e filtra/recalcula `previsao.binarypb` na borda a partir das 7 séries abertas, mantendo o app disponível globalmente nas lojas a custo `$0`.

---

## 6. Adendo (aprovado em 2026-12-23) — Horizontes Máximos e Variáveis Extras dos 7 Modelos no Data Lake

Estende a coleta no `aresta_backend` para arquivar o horizonte máximo disponível e alinhar as variáveis de escalada em todos os 8 modelos no Data Lake privado (`aresta-clima-historico`), preservando corte estrito de **`120 h` (5 dias)** ao serializar `PrevisaoPicoDetalhada` (`montador_dinamico_protobuf.ts`) e no `estado_picos` público:

| Fonte (`fonte_id`) | Horizonte Data Lake (`horizonte_horas`) | Variáveis adicionais coletadas | Cota estimada (32 picos) |
| --- | --- | --- | --- |
| `weathernext_3` | `360 h` (`00/06/12/18Z`) / `48 h` (intermediárias) | Todas as 21 métricas (§1.1) | `0 MB` extras no BigQuery (~`600–640 GB/mês`) |
| `open_meteo_ecmwf_ifs` | `360 h` (`forecast_days=15`) | `cloud_cover`, `cloud_cover_low`, `direct_radiation`, `pressure_msl` | ~`192` weight/dia |
| `open_meteo_ecmwf_aifs` | `360 h` (`forecast_days=15`) | mesmas 4 extras | ~`192` weight/dia |
| `open_meteo_gfs` | `384 h` (`forecast_days=16`) | mesmas 4 extras (`uv_index` já coletado pela PEA-0017) | ~`219` weight/dia |
| `open_meteo_gem` | `240 h` (`forecast_days=10`) | mesmas 4 extras | ~`90` weight/dia |
| `open_meteo_icon` | `180 h` (`forecast_hours=180`) | mesmas 4 extras | ~`179` weight/dia |
| `open_meteo_ukmo` | `168 h` (`forecast_days=7`) | mesmas 4 extras | ~`179` weight/dia |
| `met_norway` | Completo retornado (~`216–240 h`, sem corte em `120 h`) | `cloud_area_fraction`, `cloud_area_fraction_low`, `air_pressure_at_sea_level` | `0` reqs extras (já vêm na mesma resposta) |

- **Total Open-Meteo (*Call Weight* oficial):** ~`1.051/dia` (`~10,5%` da cota gratuita de `10.000/dia`), respeitando `n_Locations × max(1, days/14) × max(1, vars/10)`.
- **Recorte público em `montador_dinamico_protobuf.ts`:** ao converter cada `SeriePrevisaoHistoricoR2` para `SeriePrevisaoFonte` (`PrevisaoPicoDetalhada`), fatiar todos os vetores para `Math.min(120, serie.horizonte_horas)` (mantendo o payload binário do app móvel em `~8–12 KB` e `dias_previsao` de `IndiceDinamico` em `5` dias locais).
- **Espaçamento estrutural:** em horizontes longos (ex.: MET Norway > ~60h em passos de 6h, ECMWF IFS/AIFS, GFS, ICON, GEM), slots horários intermediários sem valor nativo permanecem `null` no Data Lake (sem interpolação pelo pipeline Aresta; valores da fonte arquivados como recebidos).
