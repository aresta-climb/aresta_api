# PEA-0017 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0017](../PEA-0017-fundacao-previsao-climatica-multimodelo.md) concentrando contratos exatos, nomes de campos, tabelas SQL, parâmetros de API, limites operacionais e regras de migração destinados à equipe de engenharia e à geração dos OpenSpecs em `aresta_api`, `aresta_backend` e `aresta_app`.

---

## 1. Contratos Canônicos em `aresta_api`

### 1.1 Novo `proto/dinamico.proto` (compilado para Dart, Python e TypeScript)

Respeitando o Princípio IX do `aresta_api` (enums encapsulados iniciando em `INDEFINIDO = 0`):

- **Mensagem `IndiceDinamico`** (publicada em `v1/indice.binarypb`, alvo ~`6–10 KB`):
  - `gerado_em` (`string` ISO-8601 UTC)
  - Estado ao vivo do globo (alinhado aos campos evoluídos pela `PEA-0015`, sem malha de vento global):
    - `bolhas_chuva` (incluindo `deslocamento_rumo_graus`, `deslocamento_kmh`, `fonte_deslocamento`)
    - `bolhas_incendio`
    - `chuva_24h_por_pico`
    - `picos_sob_radar`
    - `saude_fontes` (status estruturado por `fonte_id`: `ok`, `parcial`, `degradada`, `indisponivel`, última coleta válida e mensagem resumida)
  - `resumos_picos` (lista de `ResumoDinamicoPico`):
    - `pico_id` (`string`)
    - `arquivos` (`repeated ArtefatoDinamicoPico`, lista tipada de sub-arquivos dinâmicos por pico; tag `2` / `checksum_sha256_previsao` reservadas em corte limpo):
      - `tipo` (`TipoArtefatoDinamico.Enum`: `INDEFINIDO = 0`, `PREVISAO = 1`; extensível para futuras camadas como `COMUNIDADE` sem desperdiçar banda em versões antigas do app)
      - `caminho_relativo` (`string`, ex.: `v1/picos/{pico_id}/previsao.binarypb`)
      - `checksum_sha256` (`string`, hash SHA-256 canônico do binário publicado)
    - `atualizado_em` (`string` ISO-8601 UTC)
    - `alerta_inmet_maximo` (`NivelAlertaInmet`: `INDEFINIDO = 0`, `NENHUM = 1`, `PERIGO_POTENCIAL = 2`, `PERIGO = 3`, `GRANDE_PERIGO = 4`)
    - `dias_previsao` (5 entradas de `ResumoDiaPrevisao`):
      - `data_local` (`YYYY-MM-DD`, fuso do pico)
      - `modelos_com_chuva` (`int32`, contagem de modelos com acumulado diário `>= 1,0 mm`)
      - `total_modelos` (`int32`, modelos válidos disponíveis para aquele dia)
      - `chuva_min_mm`, `chuva_mediana_mm`, `chuva_max_mm` (`float`)
      - `temp_min_c`, `temp_max_c` (`float`)

- **Mensagem `PrevisaoPicoDetalhada`** (publicada em `v1/picos/{pico_id}/previsao.binarypb`, alvo ~`8–12 KB`):
  - `pico_id` (`string`)
  - `gerado_em` (`string` ISO-8601 UTC)
  - `alertas_inmet` (lista de `AlertaOficialInmet`: `id_aviso`, `nivel`, `evento`, `inicio_utc`, `fim_utc`, `descricao`, `riscos`)
  - `series` (lista de `SeriePrevisaoFonte`, formato colunar em UTC; **sem consenso horário pré-calculado** para permitir ocultação dinâmica de modelos na futura UI):
    - `fonte_id` (`string`), `nome_fonte` (`string`)
    - `coletado_em` (`string` ISO-8601 UTC), `rodada_modelo_utc` (`string` ISO-8601 UTC)
    - `inicio_utc` (`string` ISO-8601 UTC), `passo_horas` (`int32 = 1`), `horizonte_horas` (`int32 = 120`), `resolucao_nativa_horas` (`int32`)
    - Vetores paralelos opcionais (ausentes quando a fonte não fornece a variável — **proibido preencher com zeros sintéticos**):
      - `temp_c`, `ponto_orvalho_c`, `umidade_pct`
      - `chuva_mm`, `prob_chuva_pct`
      - `vento_kmh`, `rajada_kmh`, `vento_dir_graus`
      - `radiacao_solar_wm2`, `codigo_wmo`
      - `indice_uv`, `indice_uv_ceu_limpo`, `neblina_pct`
    - *Nota sobre ausências pontuais dentro de uma série*: preservar representação explícita de ausência (`NaN` IEEE-754 ou máscara de presença definida no OpenSpec de `aresta_api`) para nunca confundir valor ausente com `0,0`.

### 1.2 Evolução de `src/gerador_proto_ts.py`

- Adicionar `EscritorWire` e geração determinística de serializadores `codificar<Mensagem>(valor)` em TypeScript sem dependências externas, espelhando `LeitorWire` já existente.
- Cobertura de testes de ida e volta (*round-trip* TS → Python/Dart e Python/Dart → TS) garantindo 100% de paridade binária na suíte `pytest` + `deno test` do `aresta_api`.

### 1.3 Novo `openapi/clima_dinamico.yaml` e evolução de `openapi/clima.yaml`

- `openapi/clima_dinamico.yaml` (compilado para TS, Python e Dart):
  - Servidor canônico: `https://dinamico.arestaclimb.com`
  - Rotas públicas:
    - `GET /v1/indice.binarypb`
    - `GET /v1/picos/{pico_id}/previsao.binarypb`
  - Schemas versionados (`versao_schema: 1`) para o Data Lake histórico privado em R2:
    - `ArquivoDiarioPrevisoesR2`
    - `ArquivoDiarioObservacoesR2` (incluindo campo booleano `pardig_completo` e snapshot de coordenadas `{pico_id, latitude, longitude, altitude_m}` vigentes naquela data UTC)
- `openapi/clima.yaml`:
  - Mantém `snapshots_altimetria_picos`, `snapshots_malha_viaria_picos`, `historico_chuva_picos` (`PEA-0015`) e a Edge Function `sincronizar-clima-picos`.
  - Remove rotas e DTOs de `estado_clima_picos` em corte limpo **somente após** a publicação da versão compatível do `aresta_app` (Fase 2 da migração).

---

## 2. Registro Declarativo de Fontes (`aresta_backend`)

Agendamento único via `pg_cron` a cada 10 minutos (`3-59/10 * * * *`), escalonando as fontes de previsão entre os slots `:03, :13, :23, :33, :43, :53` para evitar picos simultâneos de CPU/RAM. Todas as previsões fazem **1 consulta individual por pico** (sem agrupamento geográfico em polos).

| `fonte_id` | Categoria | Origem / Endpoint | Ciclo anti-drift | Variáveis principais | Cota estimada (32 picos) | Licença / Observação |
|---|---|---|---|---|---|---|
| `rainviewer` | `MEDICAO_TEMPO_REAL` | RainViewer API (radar Doppler) | `9 min` | Refletividade / taxa de chuva radar + vetor de deslocamento (`PEA-0015`) | 144 ciclos/dia | Privado no Data Lake |
| `cemaden` | `MEDICAO_TEMPO_REAL` | CEMADEN (pluviômetros ativos) | `9 min` | `mm_10m`, `acc_1h`, `acc_24h`, distância da estação mais próxima (32/32 picos ≤ `26,3 km`, mediana `7,2 km`) | 144 ciclos/dia | Dado público brasileiro |
| `nasa_firms_inpe` | `MEDICAO_TEMPO_REAL` | NASA FIRMS / INPE | `58 min` | Focos de incêndio ativos próximos aos picos | 24 ciclos/dia | Dado público |
| `pardig` | `MEDICAO_COM_ATRASO` | `https://storage.googleapis.com/pardig_1/NRT/zarr/2026_to_present/` (Zarr v3 + `zstd`, `float32`) | Contínuo (`<= 2 quadros/tick` sequenciais) | Precipitação em grade de 15 min (~`5–6 h` de latência) | ~96 quadros/dia (~`1,3 MB` cada) | Público Google DeepMind; pico ~`30 MB` RAM e ~`150–300 ms` CPU |
| `open_meteo_ecmwf_ifs` | `PREVISAO` | Open-Meteo `ecmwf_ifs025` (`120 h`, 1h) | `358 min` | 10 vars de escalada (`temp`, `dew_point`, `rh`, `precip`, `precip_prob`, `wind`, `gusts`, `wind_dir`, `shortwave_rad`, `wmo_code`) | 128 req/dia | Free não comercial |
| `open_meteo_ecmwf_aifs` | `PREVISAO` | Open-Meteo `ecmwf_aifs025_single` (`120 h`, 1h) | `358 min` | 10 vars de escalada (onde disponíveis) | 128 req/dia | Free não comercial |
| `open_meteo_gfs` | `PREVISAO` | Open-Meteo `gfs_seamless` (`120 h`, 1h) | `358 min` | 10 vars de escalada + `uv_index` | 128 req/dia | Free não comercial |
| `open_meteo_icon` | `PREVISAO` | Open-Meteo `icon_global` (`120 h`, 1h) | `358 min` | 10 vars de escalada | 128 req/dia | Free não comercial |
| `open_meteo_ukmo` | `PREVISAO` | Open-Meteo `ukmo_global_deterministic_10km` (`120 h`, 1h) | `358 min` | 10 vars de escalada | 128 req/dia | Free não comercial |
| `open_meteo_gem` | `PREVISAO` | Open-Meteo `gem_global` (`120 h`, 1h) | `718 min` | 10 vars de escalada | 64 req/dia | Free não comercial |
| `met_norway` | `PREVISAO` | `api.met.no/weatherapi/locationforecast/2.0/complete` (`Expires` / `If-Modified-Since` → `HTTP 304`) | `358 min` | Temperatura, chuva, vento, `dew_point_temperature`, `ultraviolet_index_clear_sky`, `fog_area_fraction` | Até 128 req/dia (menor com `304`) | CC BY 4.0 (User-Agent identificável obrigatório) |
| `inmet_avisos` | `ALERTA_OFICIAL` | `apiprevmet3.inmet.gov.br/avisos/ativos` (GeoJSON público) | `28 min` | Polígonos oficiais cruzados com `pontoEmPoligono` por pico | 48 req/dia | Público (1 req global por ciclo) |

- **Total Open-Meteo (32 picos)**: ~`704–717 req/dia` (~`7,2%` da cota gratuita de `10.000/dia`, com folga linear até ~`400` picos).
- **Limiar de voto de chuva no resumo diário**: `>= 1,0 mm/dia` acumulados na janela local do dia.

---

## 3. Persistência Privada no Supabase (`aresta_backend/supabase/migrations/`)

Ambas as tabelas têm **RLS habilitado sem policy pública** (acesso estrito via `service_role`):

1. **`estado_orquestrador_clima`** (~`1,5 MB` fixos):
   - Metadados de agendamento: `ultima_atualizacao_por_fonte`, `ultimo_quadro_pardig_utc`, `backoff_por_fonte`, `saude_fontes`.
   - Últimas séries vigentes e `checksum_sha256_previsao` por `pico_id` para permitir mesclagem incremental quando apenas uma fonte atualiza no tick.
2. **`buffer_historico_clima_diario`** (`< 5 MB/dia`):
   - Particionado logicamente por `data_utc` (`YYYY-MM-DD`), acumulando rodadas coletadas de previsão e ticks observacionais (CEMADEN, RainViewer, PARDIG) até o flush diário confirmado no R2.
   - **Política de proteção contra falha do R2 privado**:
     - Só purga `data_utc` após `HTTP 200` confirmado do `PutObject` dos dois arquivos do dia no R2.
     - Retém até **7 dias pendentes** (~`30–35 MB`, bem abaixo dos `500 MB` do Supabase Free), emitindo alerta contínuo ao Sentry.
     - Somente acima de 7 dias pendentes o dia mais antigo é purgado com erro crítico reportado ao Sentry para proteger a operação do banco de cadernetas.

---

## 4. Buckets Cloudflare R2, Cache e Orçamento de Escritas

Upload direto da Edge Function via S3 `PutObject` assinado com **SigV4** (Web Crypto API nativa do Deno, zero SDK externo pesado):

### 4.1 Bucket público `aresta-dinamico` (`https://dinamico.arestaclimb.com`)
- Headers: `Content-Type: application/x-protobuf`, `Cache-Control: public, max-age=300`, `ETag` nativo do R2.
- Chaves:
  - `v1/indice.binarypb`: gravado a cada tick de tempo real (`4.464 PutObject/mês`, constante `O(1)`).
  - `v1/picos/{pico_id}/previsao.binarypb`: gravado **imediatamente** (sem atrasar publicação) somente quando o `checksum_sha256_previsao` do pico mudar.
- **Orçamento mensal de escritas Classe A (mês de 31 dias, sem coalescer/atrasar)**:
  - 32 picos: `4.464 (índice) + 27.776 (pior caso: 28 gravações/dia/pico) + 62 (data lake) = 32.302 PutObject/mês` = **3,2% do free tier de 1.000.000/mês**.
  - Teto do free tier sem alterar estratégia: ~`1.146` picos (acima do teto de ~`400` picos do Open-Meteo gratuito).
  - Zero chamadas `ListObjects` no orquestrador (estado mantido no Supabase).

### 4.2 Bucket privado `aresta-clima-historico`
- Sem exposição pública; compressão com `CompressionStream("gzip")` nativo do Deno.
- Chaves diárias imutáveis:
  - `v1/previsoes/ano=AAAA/mes=MM/dia=DD/previsoes_AAAA-MM-DD.json.gz`
  - `v1/observacoes/ano=AAAA/mes=MM/dia=DD/observacoes_AAAA-MM-DD.json.gz`
- **Política de fechamento diário e atraso do PARDIG**:
  - Dispara a partir das `08:00 UTC` do dia `D+1`.
  - Se o quadro `23:45Z` do dia `D` no PARDIG já foi coletado, fecha imediatamente (`pardig_completo: true`).
  - Caso contrário, aguarda até o teto rígido de **`12:00 UTC`** e fecha o arquivo imutável com os dados disponíveis, registrando `pardig_completo: false` no cabeçalho e status `parcial` em `saude_fontes`.
- **Armazenamento estimado**: ~`0,5–1,5 MB/dia` comprimido para 32 picos → ~`0,2–0,5 GB/ano` (free tier R2: `10 GB`).

---

## 5. Observabilidade, Performance e Ordem de Migração

- **Orçamento da Edge Function (`2 s` CPU / `256 MB` RAM)**:
  - Guarda interna de orçamento (*soft deadline* de wall-clock e processamento) interrompe novas coletas antes de um *hard-kill* (`504` / `WORKER_LIMIT`), enviando evento explícito ao Sentry.
  - Check-ins de **Sentry Crons** (`in_progress` → `ok`/`error`) para detectar mortes abruptas de isolate fora do bloco `catch`.
  - Transições de saúde de fonte reportadas via `reportarTransicoesSaudeSentry`.
- **Orçamento de meio frame e arquitetura de sincronização por composição no `aresta_app` (`< 4 ms` / `< 8 ms`)**:
  - Extrai bibliotecas compartilhadas por composição em `services/http/` (`BuscadorIndiceEtag` e `ArmazemArtefatoSha256`, reutilizando `SyncStorage` e `executarLoteComConcorrenciaLimitada`) consumidas tanto pelo `SyncService` (`serving.arestaclimb.com`) quanto pelo novo `SyncDinamicoService` (`dinamico.arestaclimb.com`).
  - `SyncDinamicoService` sincroniza `dinamico.arestaclimb.com/v1/indice.binarypb` via `ETag`/`If-None-Match` (`HTTP 304`) com decodificação em `Isolate.run` (`< 0,5 ms`), filtra `ResumoDinamicoPico.arquivos` pelo conjunto de `TipoArtefatoDinamico` suportados (`{PREVISAO}`), mantém cópia offline dos artefatos de todos os picos baixados em `<docs>/dinamico/picos/<picoId>/...` (isolado do Modo Experimental) e atende picos online via hierarquia de 4 etapas (`RAM` → `offline` → `<temp>/temp_cache/dinamico/<picoId>/<arquivo>.<sha256>` → `CDN ?v=<sha256>` + salva-vidas offline).
  - Coordena o ciclo de vida nos 4 ganchos do aplicativo (independente da flag beta de UI): boot (`setupAppServices`) + retorno ao foreground + timer de 10 min; botões manuais de atualizar / pull-to-refresh (`forcar: true`); `downloadCrag` (melhor esforço, sem bloquear o croqui em falha dinâmica); e `deleteCrag` (limpeza dos artefatos dinâmicos offline do pico).
  - `ServicoClimaAltimetria` consome reativamente o índice dinâmico do `SyncDinamicoService`, preservando altimetria SRTM, histórico observado de 14 dias no Supabase e `ArmazenamentoClimaLocal`.
  - Erros HTTP definitivos e quebras de contrato Protobuf reportados via `AppLogger` com `StackTrace` completo.
- **Sequência segura de deploy (corte limpo, coordenado com Etapa 2 da `PEA-0015`)**:
  1. Merge da `PEA-0017` aprovada → implementação de contratos em `aresta_api`.
  2. Deploy em `aresta_backend` publicando `dinamico.arestaclimb.com` + Data Lake privado (mantendo `estado_clima_picos` temporariamente apenas até o release do app).
  3. Release do `aresta_app` consumindo exclusivamente `dinamico.arestaclimb.com/v1/indice.binarypb`.
  4. Após adoção do novo app, remoção definitiva da tabela `estado_clima_picos`, da RPC `rotacionar_estado_clima_picos` e das rotas legadas em `openapi/clima.yaml`.
