# PMA-0000 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0000](../PMA-0000-consenso-climatico-onnx-shards-borda.md) reunindo toda a especificação técnica de baixo nível necessária para a geração dos OpenSpecs, revisão adversarial (Swarm) e implementação em TDD nos 5 repositórios impactados (`aresta_api`, `aresta_db`, `aresta_pipelines`, `aresta_backend` e `aresta_app`).

---

## 1. Contratos Canônicos e Fronteiras (`aresta_api`)

### 1.1 Novo arquivo `proto/picos_parceiros.proto` (`edition = "2023"`, `package aresta`)

Publicado por `aresta_db` em `https://serving.arestaclimb.com/v4/picos_parceiros.binarypb` e consumido exclusivamente por `aresta_pipelines` (jamais misturado em `v4/indice.binarypb` nem no catálogo SQLite do aplicativo):

```protobuf
// SPDX-FileCopyrightText: Copyright (C) 2026 Aresta Climb Contributors
// SPDX-License-Identifier: MPL-2.0

edition = "2023";

option features.field_presence = IMPLICIT;

package aresta;

// Ponto público de escalada cadastrado por parceiro (fora de `database/`),
// identificado permanentemente por NanoID de 14 caracteres (`uid`).
message PicoParceiro {
  string uid = 1;
  string nome = 2;
  string cidade = 3;
  string estado = 4;
  string pais_iso2 = 5;
  double latitude = 6;
  double longitude = 7;
  float altitude_m = 8;
  string origem = 9; // ex.: "dapraescalar"
}

// Catálogo compilado de picos parceiros publicado em `v4/picos_parceiros.binarypb`.
message CatalogoPicosParceiros {
  string gerado_em = 1;
  repeated PicoParceiro picos = 2;
}
```

### 1.2 Alterações em `proto/dinamico.proto` (`edition = "2023"`, corte limpo)

1. **Remoção em corte limpo:**
   - Remover integralmente as mensagens `SeriePrevisaoFonte`, `PrevisaoPicoDetalhada` e `ResumoDiaPrevisao`.
   - Em `TipoArtefatoDinamico.Enum`: substituir `PREVISAO = 1` por `reserved 1; reserved "PREVISAO";`, mantendo `COMUNIDADE = 2`.
2. **Novos enums e mensagens de consenso climático:**
   - `SeloProvenienciaChuvaPassada.Enum`:
     - `INDEFINIDO = 0`, `HIBRIDO_CEMADEN = 1` (satélite + pluviômetro CEMADEN saudável próximo), `SATELITE_COMPLETO = 2` (`MERGE + PARDIG + IMERG + GLM`), `SATELITE_MERGE_PARDIG = 3` (`IMERG` ausente, `6–14 h`), `SATELITE_MERGE_RECENTE = 4` (`MERGE + GLM`, `1–6 h`), `INDISPONIVEL = 5`.
   - `MetadadoShardConsenso`:
     - `uint32 shard_id = 1;`
     - `string caminho_relativo_versionado = 2;` — formato exato `v2/consenso/shards/sXX.binarypb?v=<sha256_64hex>` (ou `v2/consenso/sem_wn3/shards/sXX.binarypb?v=<sha256_64hex>` no espelho). **Não** duplica campo `checksum_sha256` separado; o SHA-256 de integridade é extraído diretamente da query `v`.
   - `BlocoChuvaObservada6h`:
     - `int64 inicio_utc_s = 1;`, `float mm = 2;`, `float prob_0p2mm = 3;`, `float prob_2mm = 4;`, `float prob_10mm = 5;`, `SeloProvenienciaChuvaPassada.Enum proveniencia = 6;`
   - `BlocoChuvaConsenso6h`:
     - `int64 inicio_utc_s = 1;`, `float mm_esperado = 2;`, `float mm_p90 = 3;`, `float prob_0p2mm = 4;`, `float prob_2mm = 5;`, `float prob_10mm = 6;`
   - `DiaChuvaConsenso24h`:
     - `string data_local = 1;` (`YYYY-MM-DD`, fuso BRT), `float mm_esperado = 2;`, `float mm_p90 = 3;`, `float prob_0p2mm = 4;`, `float prob_2mm = 5;`, `float prob_10mm = 6;`
   - `SerieAtmosferaSecagem` (estrutura colunar única usada tanto para os `40` passos de `3 h` do passado `120 h` quanto para os `88` passos híbridos `1 h` em `0–48 h` + `3 h` em `48–168 h` do futuro; ausências usam estritamente `NaN` IEEE-754):
     - `repeated int64 timestamp_utc_s = 1;`
     - `repeated float temp_c = 2;`
     - `repeated float ponto_orvalho_c = 3;`
     - `repeated float umidade_pct = 4;`
     - `repeated float vpd_kpa = 5;`
     - `repeated float vento_kmh = 6;`
     - `repeated float direcao_vento_graus = 7;`
     - `repeated float radiacao_solar_wm2 = 8;`
     - `repeated float transmissividade_solar = 9;` (`[0, 1]`, razão `rad / rad_toa`, `NaN` à noite quando `rad_toa <= 0`)
     - `repeated float evaporacao_potencial_mm_h = 10;` (FAO-56 Penman-Monteith físico de referência)
   - `BlocoRaiosConsenso6h`:
     - `int64 inicio_utc_s = 1;`, `float prob_raio_25km_n2 = 2;`, `float prob_raio_15km_n2 = 3;`, `float prob_tempestade_25km_n10 = 4;`
   - `ResumoRaiosDiurno` (`06:00–18:00 BRT`):
     - `string data_local = 1;`, `float prob_raio_25km_n2 = 2;`, `float prob_raio_15km_n2 = 3;`, `float prob_tempestade_25km_n10 = 4;`
   - `ConsensoClimaPico`:
     - `string croqui_uid = 1;` (NanoID 14c canônico; universal para picos oficiais e parceiros)
     - `string gerado_em = 2;`
     - `bool degradado = 3;`
     - `float chuva_passada_24h_mm = 4;`, `float chuva_passada_48h_mm = 5;`, `float chuva_passada_72h_mm = 6;`, `float chuva_passada_120h_mm = 7;`
     - `repeated BlocoChuvaObservada6h chuva_passada_6h = 8;` (`20` blocos = `120 h`)
     - `SerieAtmosferaSecagem atmosfera_passada_3h = 9;` (`40` passos = `120 h`)
     - `repeated BlocoChuvaConsenso6h chuva_futura_6h = 10;` (`28` blocos = `168 h`)
     - `repeated DiaChuvaConsenso24h chuva_futura_24h = 11;` (`7` dias BRT)
     - `SerieAtmosferaSecagem atmosfera_futura = 12;` (`88` passos = `48 × 1 h` + `40 × 3 h`)
     - `repeated BlocoRaiosConsenso6h raios_futuros_6h = 13;` (`28` blocos = `168 h`)
     - `repeated ResumoRaiosDiurno raios_diurnos = 14;` (`7` dias BRT `06–18h`)
   - `ShardConsensoClima`:
     - `uint32 shard_id = 1;`
     - `string gerado_em = 2;`
     - `bool inclui_weathernext_3 = 3;`
     - `string versao_modelos = 4;` (hash curto de `modelos/catalogo_modelos.json`)
     - `repeated ConsensoClimaPico picos = 5;` (ordenados deterministicamente por `croqui_uid`)
   - `ResumoDiaConsensoMapa` (compacto, sem repetir `data_local` em cada pico — indexado a partir de `data_inicial_local` na raiz):
     - `float prob_chuva_2mm = 1;`, `float chuva_mm = 2;`, `float prob_raio_25km_n2 = 3;`, `float temp_min_c = 4;`, `float temp_max_c = 5;`
   - `ResumoConsensoPicoMapa`:
     - `string croqui_uid = 1;`
     - `uint32 shard_id = 2;`
     - `float chuva_passada_24h_mm = 3;`
     - `float chuva_passada_72h_mm = 4;`
     - `repeated ResumoDiaConsensoMapa dias = 5;` (`7` dias a partir de `data_inicial_local`)
   - `EstadoConsensoClima` (manifesto interno escrito atomicamente pelo `aresta_pipelines` em `v2/meta/estado_consenso.binarypb` e `v2/meta/estado_consenso_sem_wn3.binarypb`):
     - `string gerado_em = 1;`
     - `string data_inicial_local = 2;` (`YYYY-MM-DD`)
     - `bool inclui_weathernext_3 = 3;`
     - `bool degradado = 4;`
     - `int32 total_pilares_ativos = 5;`
     - `repeated string fontes_ausentes = 6;`
     - `repeated SaudeFonteDinamica saude_fontes = 7;`
     - `repeated MetadadoShardConsenso shards = 8;`
     - `repeated ResumoConsensoPicoMapa resumos_picos = 9;`
3. **Atualização de `IndiceDinamico` (`v1/indice.binarypb` e espelho `v1/sem_wn3/indice.binarypb`):**
   - Preserva campos `1..7` (`gerado_em`, `bolhas_chuva`, `bolhas_incendio`, `chuva_24h_por_pico`, `picos_sob_radar`, `saude_fontes`, `resumos_picos` — este último mantendo `COMUNIDADE` e `alerta_inmet_maximo` + `repeated AlertaOficialInmet alertas_inmet` em tempo real `10 min`, reservando o campo antigo `dias_previsao = 5` em `ResumoDinamicoPico`).
   - Adiciona na raiz:
     - `string consenso_gerado_em = 8;`
     - `string consenso_data_inicial_local = 9;`
     - `bool consenso_degradado = 10;`
     - `repeated MetadadoShardConsenso shards_consenso = 11;`
     - `repeated ResumoConsensoPicoMapa consensos_picos = 12;` (todos os `~2.000` picos, indexados por `croqui_uid` + `uint32 shard_id`)

### 1.3 Alterações em `openapi/clima_dinamico.yaml` e Bindings

- Remover rota `/v1/picos/{pico_id}/previsao.binarypb` e sua operação `obter_previsao_pico`.
- Adicionar rotas e schemas OpenAPI 3.1:
  - `GET /v1/sem_wn3/indice.binarypb` (`obter_indice_dinamico_sem_wn3`)
  - `GET /v2/consenso/indice.json` (`obter_indice_consenso_json`) e `GET /v2/consenso/sem_wn3/indice.json`
  - `GET /v2/consenso/shards/{shard_id}.binarypb` (`obter_shard_consenso_binarypb`, query obrigatória recomendada `v` = SHA-256 64 hex) e espelho `/v2/consenso/sem_wn3/shards/{shard_id}.binarypb`
  - `GET /v2/consenso/shards/{shard_id}.json` (`obter_shard_consenso_json`, query `v`) e espelho `/v2/consenso/sem_wn3/shards/{shard_id}.json`
- Atualizar a descrição de `/LICENCA.txt` enumerando integralmente as licenças/atribuições de todas as fontes que alimentam o consenso derivado (`ECMWF IFS/AIFS` via Open-Meteo, `NOAA/NCEP GFS/AIGFS/GEFS/HGEFS`, `DWD ICON/AICON`, `UKMO Global 10 km`, `MET Norway CC BY 4.0`, `Google DeepMind WeatherNext 3`, `Google DeepMind PARDIG-NRT`, `CPTEC/INPE MERGE`, `NASA GPM IMERG`, `NOAA GOES-19 GLM`, `CEMADEN`, `INMET`, `RainViewer` e `NASA FIRMS/INPE`), mantendo ODbL 1.0 restrito exclusivamente a `v1/picos/{pico_id}/comunidade.*`.
- Recompilar bindings gerados (`uv run python build.py`) em Dart, TypeScript e Python.

---

## 2. Alterações por Repositório e Módulo

### 2.1 `aresta_api`
- `proto/picos_parceiros.proto` (novo) e `proto/dinamico.proto` (atualizado).
- `openapi/clima_dinamico.yaml` (atualizado).
- `build.py` / `build_test.py`: incluir `picos_parceiros.proto` na compilação e atualizar testes de contrato.

### 2.2 `aresta_db`
- `parceiros/` (novo diretório fora de `database/`, com `parceiros/README.md` e arquivos `<origem>.yaml`, ex.: `parceiros/dapraescalar.yaml`).
- `scripts/validador_picos_parceiros_lib.py` (+ `_test.py`):
  - Valida formato NanoID 14c do `uid` e unicidade global em `database/ ∪ parceiros/` (proibido duplicar `uid` ou coordenada `< 200 m` de um croqui existente em `database/` sem referenciar o mesmo `uid`).
  - Rejeita coordenadas dentro de países restritos pela licença do `WeatherNext 3` (`JP`, `KR`, `ID` + territórios sancionados OFAC/Google).
  - Preenche ou valida `altitude_m` a partir do relevo SRTM (falha se ausente/inconsistente).
- `serving/update_serving.py` (+ `update_serving_test.py`): compila `CatalogoPicosParceiros` em `v4/picos_parceiros.binarypb`, registra em `ArquivosServing` e publica em `aresta-serving` (`serving.arestaclimb.com`).
- `.github/workflows/`: executar validador de `parceiros/` no PR validator sem acionar pipelines pesados de croquis/imagens quando apenas `parceiros/` mudar.

### 2.3 `aresta_pipelines`
- **Modelo de secagem `v2` (`1 h` em `0–48 h` + `3 h` em `48–168 h`):**
  - `scripts/treinar_consenso_secagem_v2.py` + módulo `src/aresta_pipelines/modelos/secagem_v2_mlp.py` (+ `_test.py`): treina em 5-Fold Espaço-Temporal Estrito (`GroupKFold 0,5°×0,5°`, embargo `±2 d`) sobre o `INMET` horário histórico (`1 h` em `0–48 h` aproveitando `WN3`, `ICON`, `GFS`, `UKMO` e `MET Norway` nativos `1 h` + máscara `IsNaN` para `3 h`/`6 h`, e `3 h` em `48–168 h`), exporta `modelos/consenso_v2/consenso_secagem_v2_mlp_onnx.onnx`, atualiza `modelos/catalogo_modelos.json` (SHA-256), ficha técnica co-locada e `tests/validador_modelos_onnx.py`.
- **Coleta unificada de fontes migradas (`src/aresta_pipelines/producao/`):**
  - `coletor_weathernext3_producao.py` (+ `_test.py`): lê `gs://weathernext_3_0_0_statistics/zarr/predictions.zarr/res_0p1` via GCS Zarr v3 autenticado pela Service Account (`GOOGLE_APPLICATION_CREDENTIALS` ou Workload Identity/IAM nativo no Cloud Run — zero BigQuery!).
  - `coletor_pardig_producao.py` (+ `_test.py`) e `coletor_met_norway_producao.py` (+ `_test.py`): migram integralmente `PARDIG-NRT` e `MET Norway` do `aresta_backend`.
  - `leitor_cemaden_r2.py` (+ `_test.py`): lê `v2/observacoes/cemaden_nacional/...` do bucket privado `aresta-clima-historico` + máscara diária de estações saudáveis pós-QC (`qc_cemaden_diario.json`) para o `combinado_hibrido_v2`.
  - `pontos_producao.py` (+ `_test.py`): lê `serving.arestaclimb.com/v4/indice.binarypb` (`croqui_uid` oficiais) **+** `serving.arestaclimb.com/v4/picos_parceiros.binarypb` (`uid` parceiros), garantindo zero `residencia_camera` na publicação pública (`dinamico.arestaclimb.com`).
- **Motor de inferência, empacotamento em shards e publicação (`src/aresta_pipelines/consenso_producao/`):**
  - `estado_rolante_r2.py` (+ `_test.py`): persiste em `aresta-clima-historico` (prefixo `v2/estado_consenso/`) o cache das últimas rodadas válidas de cada pilar NWP (`<= 24 h`) e o histórico rolante de `120 h` da atmosfera/secagem (`40` passos `3 h` de lead curto `+0..3 h`). Se um pico recém-cadastrado tiver `< 120 h`, mantém `NaN` explícito nos passos sem histórico.
  - `fisica_secagem.py` (+ `_test.py`): calcula deterministicamente `umidade_pct`, `vpd_kpa` (Magnus), `transmissividade_solar` (`rad / rad_toa`) e `evaporacao_potencial_mm_h` (FAO-56 Penman-Monteith físico) + média circular de `direcao_vento_graus`.
  - `motor_inferencia_consenso.py` (+ `_test.py`): aplica regra de quórum (`>= 4` pilares NWP `<= 24 h`, com `>= 1` líder dentre `weathernext_3`, `ecmwf_ifs`, `ecmwf_aifs025_single`, `dwd_icon_unificado`), roda os 5 modelos ONNX em lote CPU para todos os `~2.000` picos (passada completa + passada `sem_wn3` com features `wn3_* = NaN`) + `combinado_hibrido_v2` causal nas últimas `120 h`.
  - `empacotador_shards_consenso.py` (+ `_test.py`): ordena todos os picos por curva de Hilbert/Geohash, fatia em blocos fixos de até `50` picos/shard (`s00`..`sNN`), serializa `ShardConsensoClima` em `.binarypb` e `.json`, calcula SHA-256 de cada payload e monta `v2/consenso/indice.json` + `v2/meta/estado_consenso.binarypb` (e espelhos `sem_wn3`).
  - `publicador_dinamico_r2.py` (+ `_test.py`): grava em `aresta-dinamico` na ordem atômica estrita **(1) shards → (2) `indice.json` → (3) `estado_consenso.binarypb`**, com checagem prévia anti-regressão (`gerado_em_novo > gerado_em_atual` em `v2/meta/estado_consenso.binarypb`).
- **Infraestrutura Cloud Run Job failover:**
  - `Dockerfile` (raiz de `aresta_pipelines`): `python:3.12-slim` + `uv sync --frozen --no-dev`, `ENTRYPOINT ["uv", "run", "--no-sync", "python", "-u", "scripts/coletar_datalake_producao.py"]`.
  - `.github/workflows/deploy-cloud-run-failover.yml`: disparado em `push` na `main` e `workflow_dispatch`; autentica via GCP Workload Identity Federation (OIDC), faz build/push para Artifact Registry (`us-central1-docker.pkg.dev/app-escalada-croquis/aresta-pipelines/producao:latest`), sincroniza 1 único segredo JSON (`aresta-pipelines-env-producao`) no GCP Secret Manager apenas quando o hash SHA-256 mudar (desativando/destruindo versões antigas para ficar em `<= 2` versões ativas) e executa `gcloud run jobs update aresta-pipelines-producao`.

### 2.4 `aresta_backend`
- **`supabase/functions/atualizar-dados-dinamicos/`:**
  - Remover coletores migrados (`coletor_previsao_open_meteo.ts`, `coletor_previsao_met_norway.ts`, `coletor_pardig_zarr.ts`, `coletor_previsao_weathernext.ts`, `cliente_bigquery_rest.ts`, `cliente_bigquery_fake.ts` e testes correspondentes) e o publicador de `v1/picos/{pico_id}/previsao.binarypb`.
  - Adicionar `leitor_estado_consenso_r2.ts` (+ `_test.ts`): lê `v2/meta/estado_consenso.binarypb` e `v2/meta/estado_consenso_sem_wn3.binarypb` do bucket `aresta-dinamico`.
  - Atualizar `montador_dinamico_protobuf.ts` e `index.ts`: compor e publicar `v1/indice.binarypb` e `v1/sem_wn3/indice.binarypb` unindo tempo real `10 min` (`CEMADEN`, `RainViewer`, `NASA FIRMS`, `INMET Avisos`, `Comunidade`) com `shards_consenso` + `consensos_picos` + `saude_fontes` do `EstadoConsensoClima`.
  - Atualizar `publicador_licenca_dinamico.ts` (ou equivalente) com o novo `/LICENCA.txt`.
- **`cloudflare/alertas/` (`aresta-alertas-worker`):**
  - `wrangler.jsonc`: adicionar binding R2 somente-leitura `DINAMICO_BUCKET` (`bucket_name: "aresta-dinamico"`).
  - `src/cliente_cloud_run_jobs.ts` (+ `_fake.ts`, `_test.ts`, `_fake_test.ts`): assina JWT RS256 via `crypto.subtle` com SA mínima `aresta-alertas-invoker@app-escalada-croquis.iam.gserviceaccount.com` (`roles/run.invoker`), troca por OAuth2 token e executa `POST https://run.googleapis.com/v2/projects/app-escalada-croquis/locations/us-central1/jobs/aresta-pipelines-producao:run`.
  - `src/index.ts` (`dispararWorkflowsAgendados30m`):
    1. Se for a janela semanal de smoke (terça-feira `09:07 UTC`): dispara diretamente o Cloud Run Job (`tag: smoke_semanal`, sem abrir erro no Sentry em caso de sucesso; abre erro se falhar).
    2. Nos demais ciclos `:07` / `:37`: lê `v2/meta/estado_consenso.binarypb` via `DINAMICO_BUCKET`.
    3. Se `idade <= 45 min`: dispara GitHub Actions `workflow_dispatch`. Se retornar HTTP `!= 204` ou timeout → aciona imediatamente o Cloud Run Job + reporta erro ao Sentry (`motivo: "github_dispatch_falhou"`).
    4. Se `idade > 45 min` (ou arquivo ausente): pula o GitHub Actions, aciona diretamente o Cloud Run Job + reporta erro ao Sentry (`motivo: "github_atrasado_ou_falhou"`, `idade_minutos`).
    5. Se o próprio failover Cloud Run falhar → alerta crítico (`fatal`) no Sentry + canais `incidentes_prod`.
- **Cloudflare Dashboard / IaC (`docs/` + `cloudflare/`):**
  - Regra gratuita de **Transform Rule (URL Rewrite)** na zona `arestaclimb.com` para `http.host eq "dinamico.arestaclimb.com"` e `ip.geoip.country in {"JP" "KR" "ID" "CU" "IR" "KP" "SY" "RU" "BY"}`:
    - `/v1/indice.binarypb` → `/v1/sem_wn3/indice.binarypb`
    - `/v2/consenso/indice.json` → `/v2/consenso/sem_wn3/indice.json`
    - `/v2/consenso/shards/<x>` → `/v2/consenso/sem_wn3/shards/<x>` (preservando query `?v=`).
- **`gcp/vm-servicos/monitor_saude.ts` (+ `_test.ts`):**
  - Adicionar checagem independente `HEAD https://dinamico.arestaclimb.com/v2/meta/estado_consenso.binarypb` com limiar de emergência `> 75 min` (cobrindo inclusive falha no cron da Cloudflare).

### 2.5 `aresta_app`
- Remover `frontend/lib/services/clima/decodificador_previsao_dinamica.dart` antigo (+ teste) e substituir por `decodificador_consenso_climatico.dart` (+ `_test.dart`) decodificando `ShardConsensoClima` e `ConsensoClimaPico`.
- Atualizar `frontend/lib/services/clima/decodificador_indice_dinamico.dart` (+ `_test.dart`) para ler `shards_consenso` e `consensos_picos` (indexados por `croqui_uid`).
- Atualizar `frontend/lib/services/http/gerenciador_artefatos_dinamicos_pico.dart` (+ `_test.dart`):
  - Deduplicar downloads em lote por `caminho_relativo_versionado` (quando múltiplos picos offline compartilham o mesmo `shard_id`, baixa o shard apenas 1 vez).
  - Extrair o SHA-256 esperado de `uri.queryParameters['v']` (validando exatamente 64 hex chars + invariante anti-SSRF `uriResolvida.origin == uriBase.origin`) e armazenar no `ArmazemArtefatoSha256` por `shard_id`.
- Atualizar `frontend/lib/services/http/sync_dinamico_service.dart` e `frontend/lib/services/smoke_ci/verificador_invariantes_servidor_smoke.dart` (+ testes). **Nenhuma tela ou widget novo de UI nesta PMA.**

---

## 3. Modelagem de Dados, Rotas, Payloads e Políticas de Acesso

### 3.1 Mapa de chaves no bucket R2 `aresta-dinamico` (`https://dinamico.arestaclimb.com`)

| Prefixo / Chave | Escritor único | Cadência | `Cache-Control` | Consumidor |
| :--- | :--- | :---: | :--- | :--- |
| `v1/indice.binarypb` | `aresta_backend` | `10 min` | `public, max-age=60, stale-while-revalidate=300` | `aresta_app` (países permitidos) |
| `v1/sem_wn3/indice.binarypb` | `aresta_backend` | `10 min` | `public, max-age=60, stale-while-revalidate=300` | `aresta_app` (países restritos via Transform Rule) |
| `v1/picos/{pico_id}/comunidade.{binarypb,yaml}` | `aresta_backend` | Sob mudança | Inalterado (`ODbL 1.0`) | `aresta_app` e comunidade |
| `v2/consenso/indice.json` | `aresta_pipelines` | `30 min` | `public, max-age=60, stale-while-revalidate=300` | Parceiros web (`dapraescalar.com.br`) |
| `v2/consenso/shards/sXX.{binarypb,json}` | `aresta_pipelines` | `30 min` | `public, max-age=60, stale-while-revalidate=300` + `ETag` (cache-bust via `?v=<sha256>`) | `aresta_app` (`.binarypb`) e parceiros (`.json`) |
| `v2/consenso/sem_wn3/{indice.json,shards/sXX.*}` | `aresta_pipelines` | `30 min` | Idêntico ao acima | Países restritos via Transform Rule |
| `v2/meta/estado_consenso{,_sem_wn3}.binarypb` | `aresta_pipelines` | `30 min` | `no-store` (leitura direta via binding/S3 R2 e `HEAD` monitor) | `aresta_backend`, `aresta-alertas-worker`, `monitor_saude.ts` |

Todos os objetos públicos em `v2/consenso/` recebem `Access-Control-Allow-Origin: *`, `Access-Control-Expose-Headers: ETag` e `ETag` forte derivado do SHA-256 do payload.

### 3.2 Esquema exato de `v2/consenso/indice.json` (zero duplicação de `sha256`)

```json
{
  "versao_schema": 2,
  "gerado_em": "2026-12-31T14:08:12Z",
  "data_inicial_local": "2026-12-31",
  "inclui_weathernext_3": true,
  "degradado": false,
  "licenca_url": "https://dinamico.arestaclimb.com/LICENCA.txt",
  "shards": {
    "0": {
      "url": "https://dinamico.arestaclimb.com/v2/consenso/shards/s00.json?v=9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08"
    }
  },
  "picos": {
    "V1StGXR8_Z5jdH": {
      "shard_id": 0,
      "chuva_passada_24h_mm": 1.4,
      "chuva_passada_72h_mm": 12.8,
      "dias": [
        { "p_chuva_2mm": 0.12, "chuva_mm": 0.3, "p_raio_25km": 0.08, "t_min_c": 16.2, "t_max_c": 27.5 }
      ]
    }
  }
}
```

*(No espelho `v2/consenso/sem_wn3/indice.json`, `"inclui_weathernext_3": false` e cada `shards[id].url` aponta diretamente para `https://dinamico.arestaclimb.com/v2/consenso/sem_wn3/shards/sXX.json?v=<sha256_sem_wn3>`.)*

### 3.3 Privacidade Estrita
- Os `3` registros `tipo = 'residencia_camera'` em `public.pontos_calibracao_privados` são **estritamente proibidos** em `v4/picos_parceiros.binarypb`, `v1/indice.binarypb`, `v2/consenso/*` e logs/Sentry (validado por teste unitário e teste de contrato em CI).

---

## 4. Comportamento Fail-Fast, Observabilidade (Sentry), Performance e Cotas

### 4.1 Quórum NWP, Degradação Graciosa e Proteção Anti-Regressão
- **Cache de rodadas válidas:** cada um dos `12` pilares NWP tem sua última extração íntegra mantida por até `24 h` no estado rolante em `aresta-clima-historico`. Acima de `24 h`, suas entradas recebem `NaN` (ativando a máscara `IsNaN` treinada nos ONNX) e o pilar entra em `fontes_ausentes`, marcando `degradado = true` e disparando `sentry_sdk.capture_message(..., level="warning")` com tags `etapa="inferencia_consenso"` e `fonte_ausente`.
- **Quórum mínimo obrigatório:** `total_pilares_ativos >= 4` **E** ao menos `1` pilar líder ativo dentre `{"weathernext_3", "ecmwf_ifs", "ecmwf_aifs025_single", "dwd_icon_unificado"}`. Se violado, o pipeline levanta `ErroQuorumConsensoInsuficiente` (*Fail-Fast*), **não sobrescreve** nenhum shard nem `estado_consenso.binarypb` e reporta erro crítico ao Sentry.
- **Anti-regressão monotônica:** antes de sobrescrever `v2/meta/estado_consenso.binarypb`, o publicador lê o `gerado_em` vigente; se `gerado_em_novo <= gerado_em_atual`, aborta a sobrescrita com log de aviso operacional (impedindo que um job GitHub atrasado pise sobre um failover Cloud Run mais recente).
- **Eventos Sentry no failover (`aresta-alertas-worker`):**
  - `fingerprint: ["failover-cloud-run-pipelines", motivo]`, `level: "error"`, tags `motivo` (`github_dispatch_falhou` | `github_atrasado_ou_falhou`), `idade_consenso_min`, `executor: "gcp_cloud_run"`.
  - No smoke semanal (`terca 09:07 UTC`): sucesso envia apenas check-in `ok` no Sentry Crons; falha envia `level: "error"` com `fingerprint: ["smoke-semanal-cloud-run-falha"]`.

### 4.2 Orçamento de Performance e Cotas Gratuitas (`2.000` picos, `40` shards, `48` ciclos/dia)

| Recurso | Consumo estimado (`2.000` picos) | Limite gratuito | Margem |
| :--- | :---: | :---: | :---: |
| **Cloudflare R2 — Class A (PUTs/mês)** | `40` shards × `2` fmt × `2` var (`com`/`sem_wn3`) + `4` meta/índices = `164 × 1.440` ≈ **`236.160` PUTs/mês** (+ `8.640` do `v1/indice`) | `1.000.000` PUTs/mês | **`24,5%`** |
| **Cloudflare R2 — Storage + Egress** | `< 20 MB` ativos no `aresta-dinamico`; egress ilimitado via CDN | `10 GB` + egress ilimitado | **`< 0,2%`** |
| **Cloudflare Workers** | `0` reqs no caminho feliz (`99,99%` direto no R2 CDN); `48` crons/dia no `alertas` | `100.000` reqs/dia | **`< 0,1%`** |
| **BigQuery (`WeatherNext 3`)** | **`0 B`** (100% migrado para GCS Zarr v3 sem *Requester Pays*) | `1 TiB/mês` | **`0%`** (US$ 0,00) |
| **GCP Cloud Run Jobs + Artifact Registry + Secret Manager** | Failover esporádico + `4` smokes/mês (`~4 min/mês`); `~250 MB` imagem; `<= 2` versões ativas segredo | `240k` vCPU-s + `450k` GiB-s; `0,5 GB`; `6` versões | **`< 0,5%`** (US$ 0,00) |
| **CPU Deno (`atualizar-dados-dinamicos`, `10 min`)** | Desserializar + re-embutir `~380 KB` de `estado_consenso.binarypb` (`~20–40 ms`) | Teto seguro `< 1.400 ms` | **`< 3%`** |
| **CPU ONNX (`aresta_pipelines`, `2.000` picos)** | `5` modelos ONNX × `2` variantes em lote NumPy (`~4–8 s` em 2 vCPUs) | Timeout `25 min` | **`< 1%`** |
| **Payload mobile (`aresta_app`)** | `v1/indice.binarypb`: `~100–130 KB` gzip; `1` shard (`50` picos): `~55–70 KB` gzip; desserialização fora do UI Isolate (`Isolate.run`, `< 4–8 ms` no UI Isolate) | — | Menor que 1 foto de croqui |

---

## 5. Estratégia de Testes, Fakes Determinísticos e Plano de Migração/Rollout

### 5.1 Testes Comportamentais (100% Cobertura, Zero Mocks Internos)
- **`aresta_api`:** testes de serialização/round-trip dos novos `.proto` (`picos_parceiros`, `ConsensoClimaPico`, `ShardConsensoClima`, `EstadoConsensoClima`, `IndiceDinamico`), validação OpenAPI 3.1 e verificação de que `PrevisaoPicoDetalhada`/`SeriePrevisaoFonte` foram removidos.
- **`aresta_db`:** testes unitários 100% de `validador_picos_parceiros_lib.py` (NanoID inválido, colisão com `database/`, país restrito `JP`/`KR`/`ID`, altitude SRTM ausente, geração determinística de `v4/picos_parceiros.binarypb` usando `ClienteR2Fake`).
- **`aresta_pipelines`:**
  - `tests/validador_modelos_onnx.py` atualizado para incluir `consenso_secagem_v2_mlp_onnx.onnx` (paridade CPU, cenários `normal`, `sem_wn3`, `sem_fonte_lider`, `100pct_nan`, `0` violações físicas).
  - Fakes determinísticos de fronteira com seus próprios `*_fake_test.py`: servidor HTTP/S3 local para R2/Zarr/MET Norway, validando: ordenação espacial determinística, quebra em `N` shards (`32` picos → `1` shard; `125` picos → `3` shards), quórum `< 4` abortando sobrescrita, proteção anti-regressão de `gerado_em`, ausência total de `residencia_camera`, geração casada `com_wn3` / `sem_wn3` e igualdade entre `url?v=<sha256>` e o SHA-256 real dos bytes publicados.
- **`aresta_backend`:**
  - `ClienteCloudRunJobsFake` (+ `cliente_cloud_run_jobs_fake_test.ts`): testa os 5 ramos de decisão do `aresta-alertas-worker` (normal `<= 45 min` → GitHub `204`; GitHub `500` → failover Cloud Run + Sentry; estado `> 45 min` → Cloud Run direto + Sentry; terça `09:07 UTC` → smoke semanal sem erro; falha dupla → alerta fatal).
  - Testes de integração em `atualizar-dados-dinamicos` verificando composição de `v1/indice.binarypb` + `v1/sem_wn3/indice.binarypb` com `2.000` picos sintéticos em memória e tempo de CPU dentro do orçamento.
- **`aresta_app`:**
  - Testes de `GerenciadorArtefatosDinamicosPico` verificando deduplicação de 10 picos no mesmo shard (1 único `GET` no servidor HTTP local fake), extração e validação de `?v=<sha256>`, rejeição anti-SSRF de outra origem e preservação offline com `NaN` explícito sem inventar dados.

### 5.2 Ordem Topológica de Rollout e Passos Manuais de Infraestrutura

1. **Pré-requisito manual único antes da Onda 3:**
   - Validar leitura `storage.objects.get` de `aresta-clima@app-escalada-croquis.iam.gserviceaccount.com` em `gs://weathernext_3_0_0_statistics/zarr/predictions.zarr/res_0p1/zarr.json`.
   - Provisionar no GCP (projeto `app-escalada-croquis`, `us-central1`): repositório Artifact Registry `aresta-pipelines` (cleanup policy: manter 2 últimas tags), Workload Identity Federation para `aresta-climb/aresta_pipelines`, segredo `aresta-pipelines-env-producao` no Secret Manager, Cloud Run Job `aresta-pipelines-producao` e SA mínima `aresta-alertas-invoker` (`roles/run.invoker`), cadastrando sua chave privada nos secrets do `aresta-alertas-worker`.
   - Criar na Cloudflare (zona `arestaclimb.com`) a Transform Rule gratuita para redirecionamento de países restritos (`JP`, `KR`, `ID` e sancionados) para `sem_wn3`.
2. **Onda 1 — `aresta_api`:** PR atualizando `dinamico.proto`, criando `picos_parceiros.proto`, atualizando `clima_dinamico.yaml` e gerando bindings.
3. **Onda 2 — `aresta_db`:** PR criando `parceiros/`, validador CI e publicação de `v4/picos_parceiros.binarypb` (inicialmente vazio ou com primeiros picos validados).
4. **Onda 3 — `aresta_pipelines`:** PR treinando/versionando `consenso_secagem_v2`, migrando `WeatherNext 3` (Zarr v3), `PARDIG` e `MET Norway`, ativando publicação de `v2/consenso/*` e `v2/meta/estado_consenso*.binarypb`, e subindo `Dockerfile` + deploy/sync do Cloud Run Job (validado com 1 execução manual real antes de ativar o failover).
5. **Onda 4 — `aresta_backend`:** PR enxugando `atualizar-dados-dinamicos` (corte limpo das fontes migradas e composição de `v1/indice.binarypb` + `v1/sem_wn3/indice.binarypb`), ativando failover + smoke semanal no `aresta-alertas-worker` (binding R2) e atualizando `monitor_saude.ts`.
6. **Onda 5 — `aresta_app`:** PR atualizando submódulo `aresta_api`, removendo leitor de `PrevisaoPicoDetalhada` e adaptando `gerenciador_artefatos_dinamicos_pico.dart` + smoke CI para shards de consenso.
