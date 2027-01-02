# PMA-0073 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0073](../PMA-0073-historico-modelos-onnx-datalake-painel.md) reunindo toda a especificação técnica de baixo nível necessária para a geração dos OpenSpecs, revisão adversarial (Swarm) e implementação em TDD nos quatro repositórios impactados (`aresta_api`, `aresta_pipelines`, `aresta_backend` e `aresta_painel`).

---

## 1. Contratos Canônicos e Fronteiras (`aresta_api`)

### 1.1 Alterações em `openapi/clima_dinamico.yaml` (`versao_schema: 2`)

Registrar os contratos formais das novas camadas do Data Lake privado (`aresta-clima-historico`, R2 quente **5 dias** → Google Drive `.tar` frio):

1. **Novos enums canônicos:**
   - `CategoriaFonteDataLake`: `"observacao_tempo_real" | "observacao_satelite" | "previsao_deterministica" | "ensemble_externo" | "modelo_aresta"`
   - `EscopoDataLakeV2`: `"publico" | "estacoes_publicas" | "calibracao"` (estendendo o par anterior `"publico" | "calibracao"` para isolar fisicamente as `~4.583` estações CEMADEN/INMET públicas sem misturar com picos públicos nem com pontos `residencia_camera`).
   - `EstagioObservacaoModeloAresta`: `"provisorio" | "consolidado_d1" | "golden_d16"`
   - `IdModeloAresta`:
     - `"aresta_consenso_chuva_6h"`
     - `"aresta_consenso_chuva_24h"`
     - `"aresta_consenso_secagem"`
     - `"aresta_raios_7d"`
     - `"aresta_chuva_combinada_areal"`
     - `"aresta_chuva_combinada_hibrida"`
     - `"aresta_chuva_combinada_pontual"`
   - **Corte limpo de fonte aposentada:** remover `"met_norway"` da lista de fontes ativas de coleta (preservando leitura histórica read-only no explorador para arquivos antigos já selados no arquivo frio).
2. **Novos schemas de metadados/estado em `v2/meta/`:**
   - `StatusFontePipelineR2`: `{ fonte_id: string, categoria: CategoriaFonteDataLake, origem_coletor: "supabase_10m" | "pipelines_30m" | "pipelines_abi" | "pipelines_cptec" | "pipelines_chirps" | "pipelines_modelos", status: "ok" | "parcial" | "falha" | "indisponivel", ultima_coleta_utc: string | null, ultima_rodada_utc: string | null, cadencia_esperada_min: number, versao_modelo?: string | null, sha256_onnx?: string | null, pilares_ativos?: number | null, total_pilares?: number | null, detalhe?: string | null }`
   - `EstadoModelosArestaR2` (`v2/meta/estado_modelos_aresta.json`): `{ versao_schema: 2, atualizado_em: string, hash_pilares_sinoticos: string, modelos: Record<string, StatusFontePipelineR2>, ultimo_bloco_6h_provisorio_utc: string | null, ultimo_bloco_6h_consolidado_d1_utc: string | null, ultima_data_golden_d16_utc: string | null }`
   - `SeloQcCausalEstacoesR2` (`v2/meta/qc_causal_estacoes.json`): `{ versao_schema: 2, gerado_em: string, janela_causal_dias: 30, total_estacoes_avaliadas: number, total_aprovadas: number, estacoes_aprovadas_ids: string[], resumo_reprovadas: Record<string, string> }` (somente estações públicas CEMADEN/INMET; zero `residencia_camera`).
3. **Padrão obrigatório de layout físico dos Parquets (`zstd` + Byte-Range pruning):**
   - Todo arquivo Parquet gravado por `aresta_pipelines` sob `v2/previsoes/`, `v2/estacoes_publicas/` e `v2/calibracao/` DEVE ser escrito com:
     - **Ordenação determinística:** ordenado por `("celula_id", "hora_utc")` (ou `("ponto_id", "hora_utc")` nos arquivos por ponto dos modelos Aresta);
     - **Tamanho de Row Group:** `row_group_size` entre `25_000` e `50_000` linhas (alvo padrão `32_768`);
     - **Estatísticas de coluna obrigatórias:** `statistics=True` (min/max por Row Group em `celula_id`/`ponto_id` e `hora_utc`) + compressão `zstd` (nível `3`) para permitir *Row Group pruning* direto via `hyparquet` `AsyncBuffer`.
   - Metadados obrigatórios em toda tabela Parquet de previsão dos modelos Aresta: `gerado_em_utc` (`Datetime("us", "UTC")`), `versao_modelo` (`String`), `sha256_onnx` (`String`), `wn3_disponivel` (`Boolean`), `total_pilares_vivos` (`Int16`), `pilares_vivos_mascara` (`UInt16`), `ponto_id` (`String`), `latitude` (`Float32`), `longitude` (`Float32`).
   - Metadados obrigatórios em toda tabela Parquet de observação derivada (`provisorio`, `consolidado_d1`, `golden_d16`): `estagio` (`String`), `gerado_em_utc` (`Datetime("us", "UTC")`), `bloco_6h_utc` (`Datetime("us", "UTC")`, ou `hora_utc` para `combinado_pontual_v1`), `versao_modelo` (`String`), `sha256_onnx` (`String | null`), `fontes_presentes_mascara` (`UInt8`).

### 1.2 Alterações em `openapi/painel.yaml`

1. **`GET /api/v1/painel/clima/saude` (`RespostaSaudeClimaPainel`):**
   - Estender `ResumoSaudeFonteClima` adicionando:
     - `categoria`: `CategoriaFonteDataLake`
     - `origem_coletor`: `"supabase_10m" | "pipelines_30m" | "pipelines_abi" | "pipelines_cptec" | "pipelines_chirps" | "pipelines_modelos"`
     - `cadencia_esperada_min`: `integer`
     - `versao_modelo`: `string | null`
     - `pilares_ativos`: `integer | null`
   - Garantir catálogo unificado completo de 100% das fontes ativas (tempo real do `aresta_backend` + todas as fontes de `aresta_pipelines` incluindo `dwd_icon_global_eps` e `cmc_gem_geps` via Open Data + os 7 identificadores de modelos/camadas Aresta), removendo `met_norway` das fontes ativas e a sonda `open-meteo-proxy-vm` dos backends monitorados (pós-`PMA-0068`).
2. **`GET /api/v1/painel/clima/epochs` (`RespostaListarEpochsClima`):**
   - Ampliar `ItemArquivoEpochClima.escopo` para `"publico" | "estacoes_publicas" | "calibracao"`.
   - Ampliar `ItemArquivoEpochClima.categoria` para incluir: `"previsao" | "tempo_real" | "radar_calibracao" | "pardig" | "pardig_nacional" | "avisos_inmet" | "cemaden_cadastro" | "inmet_cadastro" | "catalogo" | "goes19_glm" | "goes19_abi" | "inpe_merge" | "imerg_late" | "chirps_prelim" | "modelo_aresta_previsao" | "modelo_aresta_observacao"`.
   - Adicionar em `ItemArquivoEpochClima`:
     - `formato`: `"json_gz" | "parquet"`
     - `estagio`: `"provisorio" | "consolidado_d1" | "golden_d16" | null`.
3. **`GET /api/v1/painel/clima/epochs/conteudo` (`ParametrosConteudoEpochClima` e resposta):**
   - Adicionar parâmetros opcionais de consulta para leitura seletiva de `.parquet`:
     - `ponto_id` (opcional, `^[A-Za-z0-9_-]{1,128}$`)
     - `celula_id` (opcional, `^[A-Za-z0-9_.:-]{1,64}$`)
     - `colunas` (opcional, lista separada por vírgula validada contra o schema real do Parquet)
     - `limite` (opcional, inteiro `1..1000`, padrão `200`)
     - `offset` (opcional, inteiro `>= 0`, padrão `0`)
   - Adicionar variante tipada `RespostaEpochParquetClima` na resposta de `/conteudo`:
     - `formato: "parquet"`
     - `chave: string`, `camada: "hot" | "cold"`, `escopo: "publico" | "estacoes_publicas" | "calibracao"`
     - `schema_colunas: Array<{ nome: string, tipo: string }>`
     - `total_linhas_arquivo: integer`
     - `total_linhas_filtradas: integer`
     - `row_groups_totais: integer`
     - `row_groups_lidos: integer`
     - `bytes_lidos_range: integer`
     - `truncado: boolean`
     - `linhas: Array<Record<string, unknown>>`
- Recompilar todos os bindings (`uv run python build.py`) em Dart, TypeScript e Python e atualizar testes de contrato em `aresta_api`.

---

## 2. Alterações por Repositório e Módulo

### 2.1 `aresta_api`
- `openapi/clima_dinamico.yaml`, `openapi/painel.yaml` e regeneração de `openapi/generated/{ts,python,dart}/`.
- Testes de schema OpenAPI 3.1 e round-trip de validação dos novos DTOs.

### 2.2 `aresta_pipelines`
- **Catálogo unificado de `~4.815` pontos e deduplicação por célula nativa (`src/aresta_pipelines/producao/`):**
  - Estender `construtor_malha` / carregador de alvos de produção para operar sobre 3 listas disjuntas com privacidade estrita:
    1. `pontos_publicos` (`~32` picos oficiais hoje; até `2.000` com `PMA-0068`) → `v2/previsoes/` e `v2/observacoes/`;
    2. `estacoes_publicas` (`~4.583+` estações CEMADEN + INMET carregadas dinamicamente dos snapshots diários `v2/observacoes/cemaden_cadastro/` e `v2/observacoes/inmet_cadastro/` — com cache consolidado em `v2/meta/catalogo_estacoes_publicas.json` —, incluindo automaticamente qualquer estação nova ou sem `DT_FIM_OPERACAO` em até `24 h`, deduplicadas por grade nativa de cada modelo: `~2.853` células WN3, `~3.074` IFS 9 km, `~2.639` ICON/AICON, `~2.687` GFS, `~1.804` grades `0,25°`) → `v2/estacoes_publicas/`;
    3. `pontos_calibracao` (`~200` pontos privados, incluindo `residencia_camera`) → `v2/calibracao/`.
  - Helper central de escrita Parquet (`escritor_parquet_ordenado.py` + `_test.py`): garante ordenação por `("celula_id", "hora_utc")` ou `("ponto_id", "hora_utc")`, `row_group_size=32_768`, `statistics=True` e `compression="zstd"` em todos os coletores e modelos Aresta.
- **100% Open Data — Ensembles `4×/dia` + DWD `ICON-EPS` + ECCC `GEM-GEPS` + Aposentadoria de `ensemble-api` e `MET Norway` (`src/aresta_pipelines/producao/`):**
  - `coletor_ensembles_open_data.py` (+ `_test.py`):
    - Generalizar `coletar_ecmwf_ifs_ens_12z_open_data` para **`coletar_ecmwf_ifs_ens_open_data`** cobrindo **`00Z`, `06Z`, `12Z`, `18Z`** (teto `168 h` em `00/12Z` e `144 h` em `06/18Z`) extraindo no mesmo `.index` + Range coalescido: `tp`, `2t`, `2d`, `10u`, `10v`, `10fg`, `tcc`, `ssrd`, `msl` e `mucape`.
    - Generalizar `coletar_gefs_cape_open_data` para **`coletar_gefs_open_data`** cobrindo **`00Z`, `06Z`, `12Z`, `18Z`** (`31` membros em `s3://noaa-gefs-pds`) extraindo: `APCP:surface`, `TMP:2 m above ground`, `RH:2 m above ground`, `UGRD:10 m above ground`, `VGRD:10 m above ground`, `GUST:surface`, `TCDC:entire atmosphere`, `DSWRF:surface`, `PRMSL:mean sea level` e `CAPE:surface`.
    - Adicionar **`coletar_dwd_icon_eps_open_data`** (`dwd_icon_global_eps`, `40` membros, `4×/dia` `00/06/12/18Z`) lendo direto do **DWD Open Data v1** (`https://opendata.dwd.de/weather/nwp/v1/m/icon-eps/p/{PARAM}/r/{YYYY-MM-DDTHH:00}/e/{01..40}/`), mapeando a malha icosaédrica `icogl26` (`~26 km`) uma única vez para todas as células brasileiras via índices pré-calculados de vizinho mais próximo e extraindo `TOT_PREC`, `T_2M`, `TD_2M`, `U_10M`, `V_10M`, `VMAX_10M`, `CLCT`, `ASOB_S`, `CAPE_ML` (ou variáveis disponíveis no v1) para todos os `~4.815` pontos.
    - Adicionar **`coletar_eccc_gem_geps_open_data`** (`cmc_gem_geps`, `21` membros, `2×/dia` `00/12Z`) lendo direto do **ECCC MSC Datamart** (`https://dd.weather.gc.ca/today/ensemble/geps/grib2/raw/{00|12}/{HHH}/CMC_geps-raw_{VAR}_latlon0p5x0p5_{YYYYMMDDHH}_P{HHH}_allmbrs.grib2`), aproveitando que cada GRIB2 (~`4,1 MB`) já empacota todos os `21` membros juntos (`APCP`, `CAPE`, `TMP`, `RH`, `UGRD`, `VGRD`, `TCDC`, `DSWRF`, `PRMSL`) na grade regular `0,5°`, cobrindo todos os `~4.815` pontos.
  - **Remoção limpa de `coletor_ensemble_api.py` (e `coletor_ensemble_api_test.py`):** encerrar integralmente o uso de `ensemble-api.open-meteo.com` e remover os segredos `OPEN_METEO_ENSEMBLE_PROXY_URL`, `OPEN_METEO_PROXY_TOKEN`, `OPEN_METEO_PROXY_CF_ACCESS_CLIENT_ID` e `OPEN_METEO_PROXY_CF_ACCESS_CLIENT_SECRET` de `.github/workflows/coletar-datalake-estendido.yml`.
  - **Remoção limpa de `met_norway`:** não coletar `api.met.no` no `aresta_pipelines` (cortando a menção residual herdada da `PMA-0068`).
  - `resumo_ensemble.py` (+ `_test.py`): adicionar suporte a `rajada_kmh` (`rajada_kmh`, `rajada_p90_kmh`), `cobertura_nuvens_pct` e `pressao_nivel_mar_hpa` no `montar_dataframe_resumo_ensemble`.
  - `orquestrador_producao.py` (+ `_test.py`):
    - Remover `"ecmwf_ifs_ens"` e `"noaa_gefs"` de `FONTES_ENSEMBLE_DYNAMICAL`, mantendo exclusivamente `("ecmwf_aifs_ens",)` para ensembles Dynamical.org (além de `nasa_imerg_late` e `ucsb_chirps_prelim`).
    - Emitir `saude_por_fonte: dict[str, StatusFontePipelineR2]` em `v2/meta/estado_coleta_estendida.json`.
    - **Paridade 100% no Cloud Run Failover (`PMA-0068`):** o entrypoint Docker do Cloud Run Job executa exatamente a mesma função `executar_ciclo_producao` com a mesma malha completa (`~4.815` pontos), usando `2 vCPU / 4 GiB RAM` e timeout `600 s`, sem flags de "modo reduzido".
- **Coletor `PARDIG-NRT` Brasil inteiro (`src/aresta_pipelines/producao/`):**
  - `coletor_pardig_producao.py` (+ `_test.py`): lê novos quadros `15 min` em `gs://pardig_1/NRT/zarr/2026_to_present`, recorta `BBOX_BRASIL_PARDIG` (`0,10°`), grava Parquet esparso ordenado (`quadro_utc`, `idx_lat`, `idx_lon`, `chuva_mm`) + `pardig_quadros_{carimbo}.parquet` sob `v2/observacoes/pardig_nrt/ano=.../mes=.../dia=.../`.
- **Inferência contínua dos 5 Modelos ONNX + `combinado_pontual_v1` (`src/aresta_pipelines/producao/`):**
  - `montador_features_producao.py` (+ `_test.py`): lê do R2 `v2/` a última rodada válida (`<= 24 h`) de cada um dos 12 pilares canônicos + `ifs025` CAPE e monta as matrizes exatas para os 3 escopos (`publico`, `estacoes_publicas`, `calibracao`).
  - `executor_modelos_sinoticos_producao.py` (+ `_test.py`): dispara somente quando `hash_pilares_sinoticos` muda, executa os 4 modelos ONNX (`consenso_chuva_6h_v1`, `consenso_chuva_24h_v1`, `consenso_secagem_v1`/`v2` via `modelos/catalogo_modelos.json` e `mlp_raios_multihead_7d_v2`) via `inferir_sessao_onnx_cpu` e grava Parquets ordenados `zstd` separados para `publico`, `estacoes_publicas` e `calibracao`.
  - `executor_observacoes_modelos_producao.py` (+ `_test.py`):
    - **`provisorio` (`30 min` ao fechar bloco `6 h UTC`):** QC causal `[-30 d, 0]` sobre CEMADEN, `combinado_pontual_v1`, `combinado_areal_v2_mlp_onnx.onnx` e `construir_combinado_hibrido_v1` para os 3 escopos + atualização de `v2/meta/qc_causal_estacoes.json`.
    - **`consolidado_d1` (`30 min` quando `IMERG Late` fecha o bloco ~`14–24 h` depois, antes de `D-2`):** novo arquivo imutável `_consolidado_d1.parquet` sem sobrescrever `_provisorio.parquet`.
    - **`golden_d16` (workflow diário `sincronizar-golden-d16.yml`, `08:30 UTC`):** janela simétrica `±15 d` sobre `[D-15, D+15]` (lido do R2/Drive), anexando `_golden_d16.parquet` aos pacotes `observacoes_AAAA-MM-DD.tar`, `estacoes_publicas_AAAA-MM-DD.tar` e `calibracao_AAAA-MM-DD.tar` no Google Drive via `publicar_observacao_tardia_com_append_tar` (POSIX `ustar`), preservando intactos `_provisorio.parquet` e `_consolidado_d1.parquet`.
  - `.github/workflows/coletar-goes19-abi.yml` e `.github/workflows/coletar-cptec-modelos.yml`: emitir `saude_por_fonte` em `v2/meta/estado_coleta_abi.json` e `v2/meta/estado_coleta_cptec.json`.

### 2.3 `aresta_backend`
- **`scripts/datalake/arquivar_datalake_google_drive.ts` (+ `_test.ts`):**
  - Alterar retenção da camada quente no R2 de `14` para **`5` dias** (`DIAS_RETENCAO_QUENTE_R2 = 5`, mantendo backup diário em `D-2` e expurgo no R2 a partir de `D-5` exclusivamente após confirmação SHA-256 no Drive + `v2/meta/indices_frio/`).
  - Adicionar grupo de pacote diário **`estacoes_publicas`** (`estacoes_publicas_AAAA-MM-DD.tar`) em `classificarChaveV2` para o prefixo `v2/estacoes_publicas/`, mantendo `previsoes`, `observacoes` e `calibracao` isolados e protegendo `v2/meta/` contra empacotamento/expurgo.
- **Descomissionamento do `open-meteo-proxy` e do `met_norway` (pós-merge da `PMA-0068`):**
  - `gcp/vm-servicos/`: remover o serviço `open-meteo-proxy` de `docker-compose.yml`, apagar `Caddyfile`, remover `"open-meteo-proxy"` de `monitor_saude.ts` e `.env.example`, remover `OPEN_METEO_PROXY_TOKEN` do `.env` da VM e remover o hostname público `open-meteo-proxy.arestaclimb.com` do Cloudflare Tunnel (recuperando **`64 MiB` de RAM** na VM GCP de `1 GB`).
  - `supabase/functions/atualizar-dados-dinamicos/`:
    - No mesmo ciclo diário (`24 h`) que já grava `v2/observacoes/cemaden_cadastro/.../cadastro_AAAA-MM-DD.json.gz`, consultar `GET https://apitempo.inmet.gov.br/estacoes/T` (endpoint público sem token, `~258 KB`, `User-Agent` explícito, timeout curto) e gravar o snapshot completo das estações automáticas INMET em `v2/observacoes/inmet_cadastro/ano=AAAA/mes=MM/dia=DD/cadastro_AAAA-MM-DD.json.gz` (preservando o último snapshot válido em caso de falha transitória com reporte imediato ao Sentry).
    - Confirmar remoção definitiva de `coletor_previsao_met_norway.ts`, referências a `met_norway` em `registro_fontes_clima.ts`, `saude_fontes.ts`, `emissor_saude_clima_painel.ts` e `cliente_estado_orquestrador.ts` (com migration SQL opcional/limpa removendo a coluna `cache_met_norway_por_pico` se ainda presente após a `PMA-0068`), sem alterar pacotes frios antigos no Drive.
  - `cloudflare/painel-api/`: remover a sonda `open-meteo-proxy-vm` de `src/sonda_uptime_backends.ts` e `src/roteador_painel.ts` (e os segredos `OPEN_METEO_PROXY_CF_ACCESS_CLIENT_*` no Cloudflare Workers), e remover `"met_norway"` da lista de fontes ativas em `src/cliente_clima_epochs.ts`.
- **`cloudflare/painel-api/` — Leitura parcial Parquet via `hyparquet` `AsyncBuffer` Byte-Range:**
  - `src/leitor_parquet_worker.ts` (+ `_test.ts`):
    - Implementar fábrica de `AsyncBuffer` (`{ byteLength, slice(start, end) }`) com duas origens sem carregar o arquivo inteiro em RAM:
      1. **Camada quente (R2):** `HISTORICO_BUCKET.get(chave, { range: { offset: start, length: end - start } })`;
      2. **Camada fria (Google Drive `.tar`):** `GET https://www.googleapis.com/drive/v3/files/{fileId}?alt=media` com header `Range: bytes=${tarOffset + start}-${tarOffset + end - 1}` (`HTTP 206 Partial Content`), usando `tarOffset` e `tamanhoBytes` do `v2/meta/indices_frio/indice_AAAA-MM-DD.json`.
    - Executar `parquetMetadataAsync(asyncBuffer)` lendo apenas o rodapé (`~64 KB`).
    - Aplicar **Row Group pruning** inspecionando `row_groups[i].columns[colIdx].meta_data.statistics.{min_value, max_value}` para `celula_id` ou `ponto_id` solicitado, selecionando exclusivamente os Row Groups cujo intervalo contém o alvo (ou exigindo `ponto_id`/`celula_id` quando o arquivo exceder `4 MiB` para evitar *full scan* de grade nacional).
    - Ler apenas os Row Groups filtrados e as colunas solicitadas (`colunas`) com descompressor `fzstd`, respeitando guarda Fail-Fast de orçamento de leitura **`MAX_BYTES_LEITURA_RANGE_PARQUET = 16 * 1024 * 1024` (`16 MiB`)** acumulado no `AsyncBuffer` e teto `limite <= 1000` linhas — mantendo o **pico de RAM do Worker `< 2 MB`** mesmo em Parquets de `45 MB` dentro de `.tar` de `650 MB`!
  - `src/cliente_clima_epochs.ts` (+ `_test.ts`):
    - **`obterSaudeClimaPainel`:** ler em paralelo `estado_orquestrador_clima` + `v2/meta/estado_coleta_estendida.json` + `v2/meta/estado_coleta_abi.json` + `v2/meta/estado_coleta_cptec.json` + `v2/meta/estado_modelos_aresta.json` no `HISTORICO_BUCKET`.
    - **`classificarChaveV2`:** reconhecer `.json.gz` e `.parquet` em todos os prefixos `v2/` (incluindo `v2/estacoes_publicas/...`, `previsoes/modelos_aresta/`, `observacoes/pardig_nrt/`, `observacoes/modelos_aresta/` e equivalentes em `calibracao/`), extraindo `escopo`, `fonte_id`, `formato`, `coletado_em` e `estagio`.
    - **`obterConteudoEpochClima`:** rotear `.json.gz` para descompressão gzip e `.parquet` para `leitor_parquet_worker.ts` (com `AsyncBuffer` R2 ou Google Drive `HTTP 206`).
  - `src/index.ts` (+ `test/index.test.ts`): validar e repassar `ponto_id`, `celula_id`, `colunas`, `limite`, `offset` (`HTTP 400` em valor inválido).

### 2.4 `aresta_painel`
- Atualizar módulo de saúde climática para agrupar fontes ativas por `categoria`, exibir badges de versão ONNX/pilares ativos e remover `met_norway` e `open-meteo-proxy-vm`.
- Atualizar explorador de epochs para filtrar por `escopo` (`publico` | `estacoes_publicas` | `calibracao`), categoria, formato e estágio (`provisorio` | `consolidado_d1` | `golden_d16`), exibindo a resposta tabular `RespostaEpochParquetClima` (incluindo estatística de Row Groups/bytes lidos e aviso de truncamento).

---

## 3. Modelagem de Dados, Rotas, Payloads e Políticas de Acesso

### 3.1 Mapa Completo de Chaves no R2 Privado (`aresta-clima-historico`, retenção `5` dias)

| Prefixo / Chave | Escopo / Privacidade | Formato | Frequência | Pacote `.tar` Drive (`D-2`) |
| :--- | :--- | :---: | :--- | :---: |
| `v2/previsoes/{estendido,ensembles,dynamical,weathernext_3,cptec,modelos_aresta}/ano=.../*.parquet` | Público (`zero residencia_camera`) | Parquet `zstd` ordenado | Por rodada / `30 min` | `previsoes` |
| `v2/estacoes_publicas/{estendido,ensembles,dynamical,weathernext_3,cptec,modelos_aresta,observacoes}/ano=.../*.parquet` | Estações públicas CEMADEN/INMET (`~4.583` pontos, `zero residencia_camera`) | Parquet `zstd` ordenado | Por rodada / `30 min` + `golden_d16` | `estacoes_publicas` |
| `v2/calibracao/{previsoes,observacoes}/.../ano=.../*.parquet` | Privado (calibração + `residencia_camera`) | Parquet `zstd` ordenado | Por rodada / `30 min` + `golden_d16` | `calibracao` |
| `v2/observacoes/modelos_aresta/ano=.../{modelo_id}_{AAAAMMDDTHHMMZ}_{estagio}.parquet` | Público (`zero residencia_camera`) | Parquet `zstd` ordenado | `provisorio` (`6 h`), `consolidado_d1` (`D+1`), `golden_d16` (`D+16` append `.tar`) | `observacoes` |
| `v2/observacoes/pardig_nrt/ano=.../pardig_{AAAAMMDDTHHMMSSZ}.parquet` + `pardig_quadros_{...}.parquet` | Público (grade Brasil `0,10°` esparsa) | Parquet `zstd` ordenado | `30 min` (quadros `15 min` novos) | `observacoes` |
| `v2/observacoes/inmet_cadastro/ano=.../cadastro_AAAA-MM-DD.json.gz` | Público (cadastro completo automático INMET `/estacoes/T`, `24 h`) | JSON gzip | `24 h` (mesmo ciclo do `cemaden_cadastro`) | `observacoes` |
| `v2/meta/catalogo_estacoes_publicas.json` | Público (cache consolidado CEMADEN + INMET) | JSON | `24 h` (quando cadastro muda) | Nunca empacotado/expurgado |
| `v2/meta/estado_modelos_aresta.json` | Metadado operacional | JSON | `30 min` + diário (`golden_d16`) | Nunca empacotado/expurgado |
| `v2/meta/qc_causal_estacoes.json` | Público (IDs CEMADEN/INMET) | JSON | `6 h` / diário | Nunca empacotado/expurgado |

### 3.2 Segurança e Privacidade
- `painel-api` mantém 100% da autenticação Supabase JWT + RBAC (`admin`, `dev`) + cabeçalhos `X-Robots-Tag: noindex, nofollow, noarchive` e `Cache-Control: no-store`.
- Validação de caminho seguro em `obterConteudoEpochClima` continua rejeitando `..`, caracteres fora da allowlist e chaves sob `v2/meta/`.
- Pontos `tipo = 'residencia_camera'` permanecem estritamente isolados sob `v2/calibracao/`, nunca gravados em `v2/previsoes/`, `v2/estacoes_publicas/`, `v2/observacoes/` nem em `v2/meta/qc_causal_estacoes.json`.

---

## 4. Comportamento Fail-Fast, Observabilidade (Sentry), Performance e Cotas

### 4.1 Fail-Fast e Observabilidade no Sentry
- **Inferência de modelos Aresta (`aresta_pipelines`):**
  - Validação criptográfica obrigatória do SHA-256 de cada `.onnx` contra `modelos/catalogo_modelos.json` antes da inferência; divergência levanta `ErroIntegridadeModeloOnnx` e reporta ao Sentry (`servico: "aresta-pipelines-modelos-aresta"`, `level: "error"`).
  - Ausência de `WeatherNext 3` (`wn3_disponivel = False`) ou de qualquer pilar NWP **não** aborta a rodada (exercita máscara `IsNaN` nativa), mas emite aviso estruturado no Sentry (`level: "warning"`, tags `modelo_id`, `pilares_ausentes`) e registra `status: "parcial"` em `v2/meta/estado_modelos_aresta.json`.
  - Violação de invariante físico na saída (`NaN`/`Inf`, `p10 > p2`, `Td > T`, `chuva < 0`) aborta imediatamente a publicação daquela rodada (`ErroInvarianteFisicoSaida`) e dispara erro crítico no Sentry.
  - Em `golden_d16`: qualquer falha de integridade SHA-256 no `.tar` ou `indice_AAAA-MM-DD.json` do Google Drive aborta antes do upload (preservando `provisorio` e `consolidado_d1` intactos).
- **Novos coletores abertos (`dwd_icon_global_eps`, `cmc_gem_geps`):**
  - Falha HTTP/parsing ou schema inesperado reporta ao Sentry (`servico: "aresta-pipelines-estendido"`, tag `fonte_id`) sem bloquear os 12 pilares canônicos nem a publicação dos modelos Aresta.
- **Leitor Parquet Byte-Range no `painel-api` (`aresta_backend`):**
  - Consulta a arquivo `> 4 MiB` sem `ponto_id` nem `celula_id` retorna `HTTP 400` orientando informar o filtro (sem tentar *full scan*).
  - Leitura acumulada no `AsyncBuffer` acima de `MAX_BYTES_LEITURA_RANGE_PARQUET = 16 MiB` ou Parquet corrompido/sem estatísticas aborta Fail-Fast (`HTTP 422` / `HTTP 502`) e reporta ao Sentry (`servico: "painel-api"`, tag `formato: "parquet"`).

### 4.2 Orçamento de Performance e Cotas Gratuitas (`~4.815` pontos totais: `4.583` estações + `32` picos + `200` calibração)

| Recurso | Consumo estimado (malha completa) | Limite gratuito | Margem |
| :--- | :---: | :---: | :---: |
| **Cloudflare R2 quente (`5` dias)** | `~3,6 GB` (`~720 MB/dia × 5`), `~35.000` PUTs/mês | `10 GB` + `1.000.000` PUTs/mês | `36%` disco / `3,5%` PUTs (\$0,00) |
| **Google Drive frio (`D-2` + append `D+16`)** | `~262 GB/ano` (`~720 MB/dia`) | `28 TB` | `< 1%/ano` (\$0,00) |
| **Cloud Run Failover (`2 vCPU / 4 GiB`, `~120 s`/rodada)** | `4` smokes/mês = `960 vCPU-s` (`0,4%`); queda de `24 h` (`48` runs) = `11.520 vCPU-s` (`4,8%`) / `23.040 GiB-s` (`5,1%`) | `240.000 vCPU-s` / `450.000 GiB-s` mês | `< 5,1%` mesmo em pane de 24 h (\$0,00) |
| **Inferência CPU 5 ONNX (`~4.815` pontos)** | `< 1,5 s` por ciclo (`~24–30` execuções/dia) | Timeout job `35 min` | `< 0,2%` |
| **API HTTP Open-Meteo & `MET Norway`** | **`0` requisições/dia** | — | **100% eliminadas** |
| **RAM da `vm-servicos` GCP (`1 GB`)** | **`-64 MiB`** (descomissionamento do `open-meteo-proxy`) | `1 GB` (`e2-micro` Always Free) | Ganho líquido de memória |
| **Supabase Postgres** | **`0 bytes` e `0` escritas adicionais** | `500 MB` | **`0%` impacto** |
| **Cloudflare Worker `painel-api` (Byte-Range `hyparquet`)** | Pico `< 2 MB` RAM (rodapé `~64 KB` + `1` Row Group `~300 KB–1,2 MB` para Parquets `35–45 MB`) | `128 MB` RAM | `< 2%` da RAM |

---

## 5. Estratégia de Testes, Fakes Determinísticos e Plano de Migração/Rollout

### 5.1 Testes Comportamentais (100% Cobertura, Zero Mocks Internos)
- **`aresta_api`:** validação OpenAPI 3.1 de `clima_dinamico.yaml` e `painel.yaml` (incluindo `escopo: "estacoes_publicas"` e campos `row_groups_totais`/`row_groups_lidos`/`bytes_lidos_range`), geração e paridade dos stubs Dart/TS/Python.
- **`aresta_pipelines` (100% cobertura exigida no CI):**
  - Fakes determinísticos (`ClienteR2Fake`, `ClienteDriveFake`, `ServidorHttpFake`, `*_fake_test.py`):
    - `coletor_ensembles_open_data_test.py`: valida `ECMWF IFS-ENS` e `GEFS` em `00/06/12/18Z` com variáveis completas, **`coletar_dwd_icon_eps_open_data`** (40 membros, `00/06/12/18Z`, grade icosaédrica sobre fixture GRIB2 real), **`coletar_eccc_gem_geps_open_data`** (21 membros em 1 GRIB2 `allmbrs`, `00/12Z`), remoção total de `coletor_ensemble_api` e remoção dos 2 ensembles legados do Dynamical.
    - `escritor_parquet_ordenado_test.py`: verifica ordenação por `("celula_id", "hora_utc")`, múltiplos Row Groups (`row_group_size`) e presença efetiva de `min/max` statistics em todo Row Group via inspeção real do rodapé Parquet.
    - `coletor_pardig_producao_test.py`: testa quadros `15 min` em Zstd real, quadro `404` em `pardig_quadros`, recorte `BBOX_BRASIL_PARDIG` e idempotência.
    - `executor_modelos_sinoticos_producao_test.py`: testa disparo condicional por `hash_pilares_sinoticos`, execução real em CPU dos `.onnx` versionados, ausência de `WeatherNext 3` (`wn3_disponivel=False`), separação estrita dos 3 escopos (`publico`, `estacoes_publicas`, `calibracao`, zero `residencia_camera` fora de `calibracao`), bloqueio Fail-Fast por SHA-256 inválido ou invariante físico violado.
    - `executor_observacoes_modelos_producao_test.py`: testa jornada completa dos **3 estágios imutáveis** (`provisorio` → `consolidado_d1` → `golden_d16` anexado via POSIX `ustar` nos `.tar` de `observacoes`, `estacoes_publicas` e `calibracao` no `ClienteDriveFake`).
- **`aresta_backend` (`cloudflare/painel-api`, `scripts/datalake`, `gcp/vm-servicos`):**
  - `leitor_parquet_worker_test.ts`: cria Parquets multi-Row-Group reais (`zstd`, ordenados, com `statistics=True`), instrumenta o `AsyncBuffer` para contar chamadas `slice()` e bytes transferidos, e prova **Row Group pruning real** (`row_groups_lidos < row_groups_totais`, `bytes_lidos_range << tamanhoArquivo`), funcionando tanto sobre R2 fake quanto sobre Google Drive `GET Range 206` dentro de `.tar` real (`empacotarTarUstar`), além de testar rejeição Fail-Fast (`HTTP 400` sem filtro em arquivo `> 4 MiB`, `HTTP 422` em estouro de `16 MiB` ou arquivo corrompido) em `deno test` e **Workerd real** (`vitest-pool-workers`).
  - `cliente_clima_epochs_test.ts`: testa saúde unificada (sem `met_norway` ativo), listagem dos 3 escopos (`publico`, `estacoes_publicas`, `calibracao`) com `.parquet` e `.json.gz`, e leitura parcial `hot` + `cold`.
  - `arquivar_datalake_google_drive_test.ts`: valida retenção quente **`5` dias (`D-5`)**, backup `D-2`, pacote diário `estacoes_publicas_AAAA-MM-DD.tar` e preservação intacta de `v2/meta/`.
  - `gcp/vm-servicos/monitor_saude_test.ts`: valida lista atualizada de contêineres esperados sem `open-meteo-proxy`.
- **`aresta_painel`:** testes de componentes/view-models para agrupamento por categoria, filtro dos 3 escopos, estágios `provisorio`/`consolidado_d1`/`golden_d16`, tabela Parquet e exibição de metadados de leitura seletiva/truncamento.

### 5.2 Ordem Topológica de Rollout e Dependência Explícita da `PMA-0068`

1. **Pré-requisito obrigatório:** conclusão e merge da implementação da **`PMA-0068`** (que move a publicação de previsões para `aresta_pipelines` + Cloud Run failover e retira `coletor_previsao_open_meteo.ts` da Edge Function de `10 min`).
2. **Onda 1 — `aresta_api`:** atualizar `openapi/clima_dinamico.yaml` e `openapi/painel.yaml` + gerar bindings.
3. **Onda 2 — `aresta_pipelines`:**
   - PR 2A: `escritor_parquet_ordenado`, escala nacional `~4.815` pontos (`v2/estacoes_publicas/`), ensembles `4×/dia` completos (`ECMWF IFS-ENS`, `GEFS`), coletores abertos `DWD ICON-EPS` + `ECCC GEM-GEPS`, remoção de `coletor_ensemble_api.py` e de `met_norway`, remoção dos 2 ensembles legados do Dynamical, `coletor_pardig_producao.py` (Brasil inteiro), paridade total do Cloud Run Job com os `~4.815` pontos e `saude_por_fonte` nos arquivos `v2/meta/estado_*.json`.
   - PR 2B: `executor_modelos_sinoticos_producao.py`, `executor_observacoes_modelos_producao.py` (`provisorio` + `consolidado_d1` no ciclo `30 min`) e `sincronizar-golden-d16.yml` (diário `08:30 UTC` com append POSIX `ustar` no Drive).
4. **Onda 3 — `aresta_backend`:** atualizar submódulo `aresta_api`, ajustar retenção quente R2 para **`5` dias** + grupo `estacoes_publicas` em `arquivar_datalake_google_drive.ts`, descomissionar `open-meteo-proxy` em `gcp/vm-servicos/` (+ Cloudflare Tunnel + segredos) e `met_norway` legado, implementar `leitor_parquet_worker.ts` com `AsyncBuffer` Byte-Range + unificação de saúde/epochs em `cloudflare/painel-api` e validar smoke em produção.
5. **Onda 4 — `aresta_painel`:** atualizar submódulo `aresta_api` e publicar a nova UI unificada de saúde e explorador tabular de Parquet / estágios dos modelos Aresta.
