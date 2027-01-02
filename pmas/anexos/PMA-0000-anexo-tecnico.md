# PMA-0000 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0000](../PMA-0000-historico-modelos-onnx-datalake-painel.md) reunindo toda a especificação técnica de baixo nível necessária para a geração dos OpenSpecs, revisão adversarial (Swarm) e implementação em TDD nos quatro repositórios impactados (`aresta_api`, `aresta_pipelines`, `aresta_backend` e `aresta_painel`).

---

## 1. Contratos Canônicos e Fronteiras (`aresta_api`)

### 1.1 Alterações em `openapi/clima_dinamico.yaml` (`versao_schema: 2`)

Registrar os contratos formais das novas camadas do Data Lake privado (`aresta-clima-historico`, R2 quente 14 dias → Google Drive `.tar` frio):

1. **Novos enums canônicos:**
   - `CategoriaFonteDataLake`: `"observacao_tempo_real" | "observacao_satelite" | "previsao_deterministica" | "ensemble_externo" | "modelo_aresta"`
   - `EstagioObservacaoModeloAresta`: `"provisorio" | "consolidado_d1" | "golden_d16"`
   - `IdModeloAresta`:
     - `"aresta_consenso_chuva_6h"`
     - `"aresta_consenso_chuva_24h"`
     - `"aresta_consenso_secagem"`
     - `"aresta_raios_7d"`
     - `"aresta_chuva_combinada_areal"`
     - `"aresta_chuva_combinada_hibrida"`
     - `"aresta_chuva_combinada_pontual"`
2. **Novos schemas de metadados/estado em `v2/meta/`:**
   - `StatusFontePipelineR2`: `{ fonte_id: string, categoria: CategoriaFonteDataLake, origem_coletor: "supabase_10m" | "pipelines_30m" | "pipelines_abi" | "pipelines_cptec" | "pipelines_chirps" | "pipelines_modelos", status: "ok" | "parcial" | "falha" | "indisponivel", ultima_coleta_utc: string | null, ultima_rodada_utc: string | null, cadencia_esperada_min: number, versao_modelo?: string | null, sha256_onnx?: string | null, pilares_ativos?: number | null, total_pilares?: number | null, detalhe?: string | null }`
   - `EstadoModelosArestaR2` (`v2/meta/estado_modelos_aresta.json`): `{ versao_schema: 2, atualizado_em: string, hash_pilares_sinoticos: string, modelos: Record<string, StatusFontePipelineR2>, ultimo_bloco_6h_provisorio_utc: string | null, ultimo_bloco_6h_consolidado_d1_utc: string | null, ultima_data_golden_d16_utc: string | null }`
   - `SeloQcCausalEstacoesR2` (`v2/meta/qc_causal_estacoes.json`): `{ versao_schema: 2, gerado_em: string, janela_causal_dias: 30, total_estacoes_avaliadas: number, total_aprovadas: number, estacoes_aprovadas_ids: string[], resumo_reprovadas: Record<string, string> }` (somente estações públicas CEMADEN/INMET; zero `residencia_camera`).
3. **Esquema lógico documentado para Parquets dos modelos Aresta e PARDIG nacional:**
   - Metadados obrigatórios em toda tabela Parquet de previsão dos modelos Aresta: `gerado_em_utc` (`Datetime("us", "UTC")`), `versao_modelo` (`String`), `sha256_onnx` (`String`), `wn3_disponivel` (`Boolean`), `total_pilares_vivos` (`Int16`), `pilares_vivos_mascara` (`UInt16`), `ponto_id` (`String`), `latitude` (`Float32`), `longitude` (`Float32`).
   - Metadados obrigatórios em toda tabela Parquet de observação derivada (`provisorio`, `consolidado_d1`, `golden_d16`): `estagio` (`String`), `gerado_em_utc` (`Datetime("us", "UTC")`), `bloco_6h_utc` (`Datetime("us", "UTC")`, ou `hora_utc` para `combinado_pontual_v1`), `versao_modelo` (`String`), `sha256_onnx` (`String | null`), `fontes_presentes_mascara` (`UInt8`).

### 1.2 Alterações em `openapi/painel.yaml`

1. **`GET /api/v1/painel/clima/saude` (`RespostaSaudeClimaPainel`):**
   - Estender `ResumoSaudeFonteClima` adicionando os campos opcionais/estruturados:
     - `categoria`: `CategoriaFonteDataLake`
     - `origem_coletor`: `"supabase_10m" | "pipelines_30m" | "pipelines_abi" | "pipelines_cptec" | "pipelines_chirps" | "pipelines_modelos"`
     - `cadencia_esperada_min`: `integer`
     - `versao_modelo`: `string | null`
     - `pilares_ativos`: `integer | null`
   - Garantir que `fontes` retorne o catálogo unificado completo (as 12 fontes do `aresta_backend` + todas as fontes de `aresta_pipelines` + os 7 identificadores de modelos/camadas Aresta), mantendo compatibilidade de renderização com os campos já existentes (`fonte_id`, `nome_exibicao`, `status_atual`, `uptime_pct`, `ultima_rodada_utc`, `detalhe_atual`).
2. **`GET /api/v1/painel/clima/epochs` (`RespostaListarEpochsClima`):**
   - Ampliar `ItemArquivoEpochClima.categoria` para incluir: `"previsao" | "tempo_real" | "radar_calibracao" | "pardig" | "pardig_nacional" | "avisos_inmet" | "cemaden_cadastro" | "catalogo" | "goes19_glm" | "goes19_abi" | "inpe_merge" | "imerg_late" | "chirps_prelim" | "modelo_aresta_previsao" | "modelo_aresta_observacao"`.
   - Adicionar em `ItemArquivoEpochClima`:
     - `formato`: `"json_gz" | "parquet"`
     - `estagio`: `"provisorio" | "consolidado_d1" | "golden_d16" | null` (preenchido para observações derivadas Aresta).
3. **`GET /api/v1/painel/clima/epochs/conteudo` (`ParametrosConteudoEpochClima` e resposta):**
   - Adicionar parâmetros opcionais de consulta para leitura segura de `.parquet`:
     - `ponto_id` (opcional, `^[A-Za-z0-9_-]{1,128}$`)
     - `celula_id` (opcional, `^[A-Za-z0-9_.:-]{1,64}$`)
     - `colunas` (opcional, lista separada por vírgula validada contra o schema real do Parquet)
     - `limite` (opcional, inteiro `1..1000`, padrão `200`)
     - `offset` (opcional, inteiro `>= 0`, padrão `0`)
   - Adicionar variante tipada `RespostaEpochParquetClima` na resposta de `/conteudo`:
     - `formato: "parquet"`
     - `chave: string`, `camada: "hot" | "cold"`, `escopo: "publico" | "calibracao"`
     - `schema_colunas: Array<{ nome: string, tipo: string }>`
     - `total_linhas_arquivo: integer`
     - `total_linhas_filtradas: integer`
     - `truncado: boolean`
     - `linhas: Array<Record<string, unknown>>`
- Recompilar todos os bindings (`uv run python build.py`) em Dart, TypeScript e Python e atualizar testes de contrato em `aresta_api`.

---

## 2. Alterações por Repositório e Módulo

### 2.1 `aresta_api`
- `openapi/clima_dinamico.yaml`, `openapi/painel.yaml` e regeneração de `openapi/generated/{ts,python,dart}/`.
- Testes de schema OpenAPI 3.1 e round-trip de validação dos novos DTOs.

### 2.2 `aresta_pipelines`
- **Ensembles `4×/dia` completos e limpeza Dynamical.org (`src/aresta_pipelines/producao/`):**
  - `coletor_ensembles_open_data.py` (+ `_test.py`):
    - Generalizar `coletar_ecmwf_ifs_ens_12z_open_data` para **`coletar_ecmwf_ifs_ens_open_data`** cobrindo **`00Z`, `06Z`, `12Z`, `18Z`** (respeitando teto `168 h` em `00/12Z` e `144 h` em `06/18Z` via `_passo_sentinela_ecmwf`) e extraindo todos os parâmetros no mesmo `.index` + HTTP Range coalescido: `tp`, `2t`, `2d`, `10u`, `10v`, `10fg` (rajada!), `tcc` (cobertura de nuvens!), `ssrd`, `msl` e `mucape` — unificando e substituindo o antigo `ecmwf_ifs025_ensemble_12z` e `ecmwf_ifs025_ensemble_cape`.
    - Generalizar `coletar_gefs_cape_open_data` para **`coletar_gefs_open_data`** cobrindo **`00Z`, `06Z`, `12Z`, `18Z`** (`31` membros em `s3://noaa-gefs-pds`) extraindo no mesmo `.idx` + Range coalescido: `APCP:surface`, `TMP:2 m above ground`, `RH:2 m above ground`, `UGRD:10 m above ground`, `VGRD:10 m above ground`, `GUST:surface`, `TCDC:entire atmosphere`, `DSWRF:surface`, `PRMSL:mean sea level` e `CAPE:surface`.
  - `resumo_ensemble.py` (+ `_test.py`): adicionar suporte a `rajada_kmh` (`rajada_kmh`, `rajada_p90_kmh`), `cobertura_nuvens_pct` e `pressao_nivel_mar_hpa` no `montar_dataframe_resumo_ensemble` (paridade 100% com o schema de `coletores/dynamical_zarr.py`).
  - `orquestrador_producao.py` (+ `_test.py`):
    - Remover `"ecmwf_ifs_ens"` e `"noaa_gefs"` de `FONTES_ENSEMBLE_DYNAMICAL`, mantendo exclusivamente `("ecmwf_aifs_ens",)` para ensembles Dynamical.org (além de `nasa_imerg_late` e `ucsb_chirps_prelim`).
    - Adicionar reporte estruturado de status por fonte dentro de `estado_coleta_estendida.json` (`saude_por_fonte: dict[str, StatusFontePipelineR2]`).
- **Coletor `PARDIG-NRT` Brasil inteiro (`src/aresta_pipelines/producao/`):**
  - `coletor_pardig_producao.py` (+ `_test.py`): lê novos quadros `15 min` em `gs://pardig_1/NRT/zarr/2026_to_present`, recorta `BBOX_BRASIL_PARDIG` (`0,10°`), grava Parquet esparso (`quadro_utc`, `idx_lat`, `idx_lon`, `chuva_mm`) + `pardig_quadros_{carimbo}.parquet` (`quadro_utc`, `status`, `celulas_positivas`) sob `v2/observacoes/pardig_nrt/ano=.../mes=.../dia=.../`, mantendo conjunto deslizante de quadros coletados (`24 h`) em `estado_coleta_estendida.json`. Integrado em `orquestrador_producao.py`.
- **Inferência contínua em Modo Sombra dos 5 Modelos ONNX + `combinado_pontual_v1` (`src/aresta_pipelines/producao/`):**
  - `montador_features_producao.py` (+ `_test.py`): lê do R2 `v2/` a última rodada válida (`<= 24 h`) de cada um dos 12 pilares canônicos + `ifs025` CAPE (usando `v2/meta/estado_coleta_estendida.json` para descobrir as chaves mais recentes sem listar o bucket inteiro) e monta as matrizes exatas exigidas por `COLUNAS_CHUVA_6H_107`, `COLUNAS_CHUVA_24H_86`, `COLUNAS_SECAGEM_86` e `COLUNAS_FEATURES_RAIOS_7D_V2` para todos os pontos públicos + pontos de calibração.
  - `executor_modelos_sinoticos_producao.py` (+ `_test.py`):
    - Calcula `hash_pilares_sinoticos` (SHA-256 canônico dos `init_ts` correntes dos 12 pilares + `ifs025`). Se idêntico ao persistido em `v2/meta/estado_modelos_aresta.json`, retorna `status: "sem_mudanca_pilares"` sem gravar duplicata.
    - Quando qualquer pilar avança, executa os 4 modelos ONNX (`consenso_chuva_6h_v1`, `consenso_chuva_24h_v1`, `consenso_secagem_v1` — ou `v2` automaticamente via `modelos/catalogo_modelos.json` — e `mlp_raios_multihead_7d_v2`) via `inferir_sessao_onnx_cpu` e publica Parquets `zstd` separados para `publico` e `calibracao`.
  - `executor_observacoes_modelos_producao.py` (+ `_test.py`):
    - **`provisorio` (no ciclo `30 min`):** ao fechar bloco `6 h UTC` (`00/06/12/18Z`) com `MERGE` ou `PARDIG` disponíveis (tolerando `IMERG = NaN`), executa QC causal `[-30 d, 0]` sobre CEMADEN (`v2/observacoes/tempo_real/`) contra `PARDIG`/`IMERG` dos últimos 30 dias, grava `combinado_pontual_v1` (`estagio=provisorio`), roda `combinado_areal_v2_mlp_onnx.onnx` + `construir_combinado_hibrido_v1` e grava os 3 Parquets sob `v2/observacoes/modelos_aresta/` (+ `v2/calibracao/observacoes/modelos_aresta/`) e atualiza `v2/meta/qc_causal_estacoes.json`.
    - **`consolidado_d1` (no ciclo `30 min`, disparado quando `IMERG Late` completa o bloco `6 h` ~14–24 h depois, sempre antes do fechamento `D-2`):** re-executa o bloco com `IMERG Late` + `qualidade_imerg` + `MERGE` + `PARDIG` + `GLM` + `CEMADEN` (e `INMET` horário quando a API key for habilitada), gravando novo arquivo imutável com sufixo `_consolidado_d1.parquet` sem sobrescrever `_provisorio.parquet`.
    - **`golden_d16` (workflow diário dedicado `sincronizar-golden-d16.yml`, após `08:30 UTC`):** para cada dia `<= hojeUtc - 16 dias` ainda não fechado em `ultima_data_golden_d16_utc`, lê o intervalo `[D-15, D+15]` do R2/Drive, executa `avaliar_qc_pluviometros_diario` (janela simétrica `±15 d`), `combinado_pontual_v1`, `combinado_areal_v2_mlp_onnx.onnx` e `combinado_hibrido_v2`, e anexa os Parquets `_golden_d16.parquet` no `observacoes_AAAA-MM-DD.tar` (e `calibracao_AAAA-MM-DD.tar`) no Google Drive usando `publicar_observacao_tardia_com_append_tar` (POSIX `ustar`), preservando intactos `_provisorio.parquet` e `_consolidado_d1.parquet`.
  - `.github/workflows/coletar-datalake-estendido.yml`: aciona `executor_modelos_sinoticos_producao` e `executor_observacoes_modelos_producao` (`provisorio` + `consolidado_d1`) ao final do ciclo de `30 min` (isolando erros por modelo via Sentry).
  - `.github/workflows/coletar-goes19-abi.yml` e `.github/workflows/coletar-cptec-modelos.yml`: incluir bloco padronizado `saude_por_fonte` em `v2/meta/estado_coleta_abi.json` e `v2/meta/estado_coleta_cptec.json`.
  - `.github/workflows/sincronizar-golden-d16.yml` (novo, cron diário `30 8 * * *` após o arquivador `D-2` das `06:00 UTC` e o `CHIRPS` das `08:00 UTC`).

### 2.3 `aresta_backend`
- **`scripts/datalake/arquivar_datalake_google_drive.ts` (+ `_test.ts`):**
  - Confirmar em teste que todas as novas chaves (`v2/previsoes/modelos_aresta/...`, `v2/calibracao/previsoes/modelos_aresta/...`, `v2/observacoes/modelos_aresta/...`, `v2/calibracao/observacoes/modelos_aresta/...`, `v2/observacoes/pardig_nrt/...`) são classificadas corretamente nos pacotes `previsoes`, `observacoes` e `calibracao` em `classificarChaveV2`, preservando proteção estrita contra empacotar/remover `v2/meta/`.
- **`cloudflare/painel-api/`:**
  - `src/leitor_parquet_worker.ts` (+ `_test.ts`): leitor Parquet `zstd` puro em JS usando `hyparquet` + `fzstd` (sem WASM nativo), suportando:
    - Leitura apenas de metadados/footer para obter `schema_colunas` e `total_linhas_arquivo`;
    - Projeção de colunas solicitadas (`colunas`);
    - Filtro de linhas por `ponto_id`, `celula_id` ou bbox;
    - Paginação determinística (`offset`, `limite <= 1000`, `truncado: true/false`);
    - Guarda Fail-Fast de tamanho máximo de arquivo lido em memória (`MAX_BYTES_PARQUET_WORKER = 24 * 1024 * 1024`).
  - `src/cliente_clima_epochs.ts` (+ `_test.ts`):
    - **`obterSaudeClimaPainel`:** ler em paralelo via `Promise.all` o estado do Supabase (`estado_orquestrador_clima`) + `v2/meta/estado_coleta_estendida.json` + `v2/meta/estado_coleta_abi.json` + `v2/meta/estado_coleta_cptec.json` + `v2/meta/estado_modelos_aresta.json` no `HISTORICO_BUCKET` (zero novas tabelas no Supabase!). Consolidar catálogo completo unificado agrupado por `categoria`, respeitando a janela de frescor (`cadencia_esperada_min × 2`) para classificar `ok` vs `falha`.
    - **`classificarChaveV2`:** atualizar regex e mapeamento de prefixos para suportar `.json.gz` **e** `.parquet` em todos os prefixos `v2/` (incluindo `previsoes/estendido/`, `previsoes/ensembles/`, `previsoes/dynamical/`, `previsoes/weathernext_3/`, `previsoes/cptec/`, `previsoes/modelos_aresta/`, `observacoes/goes19_glm/`, `observacoes/goes19_abi/`, `observacoes/inpe_merge/`, `observacoes/imerg_late/`, `observacoes/chirps_prelim/`, `observacoes/pardig_nrt/`, `observacoes/modelos_aresta/` e seus equivalentes sob `calibracao/`), extraindo `fonte_id`, `formato`, `coletado_em` e `estagio`.
    - **`obterConteudoEpochClima`:** rotear `.json.gz` pelo descompressor gzip atual e `.parquet` pelo `leitor_parquet_worker.ts`, funcionando de forma transparente tanto na camada `hot` (R2 `HISTORICO_BUCKET.get`) quanto na camada `cold` (Google Drive `GET Range HTTP 206` sobre a entrada indexada do `.tar`, inclusive com fallback `previsoes ↔ calibracao` quando aplicável).
  - `src/index.ts` (+ `test/index.test.ts`): repassar parâmetros de query `ponto_id`, `celula_id`, `colunas`, `limite`, `offset` com validação estrita (`HTTP 400` em valor inválido) para `obterConteudoEpochClima`.
  - `package.json` / `deno.json`: declarar `hyparquet` e `fzstd` e validar compatibilidade integral em `deno test` + `vitest` (`@cloudflare/vitest-pool-workers` Workerd).

### 2.4 `aresta_painel`
- Atualizar módulo de saúde climática para agrupar fontes por `categoria` (`Observações Tempo Real`, `Satélites e Radares`, `Previsões Determinísticas`, `Ensembles Globais`, `Modelos Aresta ONNX`) exibindo badges de versão ONNX e contagem de pilares ativos.
- Atualizar explorador de epochs para filtrar por categoria/formato/estágio (`provisorio` | `consolidado_d1` | `golden_d16`), renderizar resposta tabular `RespostaEpochParquetClima` com seletor de ponto/célula, colunas e aviso claro de truncamento quando `truncado === true`.

---

## 3. Modelagem de Dados, Rotas, Payloads e Políticas de Acesso

### 3.1 Mapa Completo de Chaves no R2 Privado (`aresta-clima-historico`)

| Prefixo / Chave | Escopo / Privacidade | Formato | Frequência | Pacote `.tar` Drive (`D-2`) |
| :--- | :--- | :---: | :--- | :---: |
| `v2/previsoes/modelos_aresta/ano=.../{modelo_id}_{AAAAMMDDTHHMMSSZ}.parquet` | Público (`zero residencia_camera`) | Parquet `zstd` | Event-driven (`30 min`, ~`24–30×/dia`) | `previsoes` |
| `v2/calibracao/previsoes/modelos_aresta/ano=.../{modelo_id}_{AAAAMMDDTHHMMSSZ}.parquet` | Privado (calibração) | Parquet `zstd` | Event-driven (`30 min`, ~`24–30×/dia`) | `calibracao` |
| `v2/observacoes/modelos_aresta/ano=.../{modelo_id}_{AAAAMMDDTHHMMZ}_{estagio}.parquet` | Público (`zero residencia_camera`) | Parquet `zstd` | `provisorio` (`6 h`), `consolidado_d1` (`D+1`), `golden_d16` (`D+16` append `.tar`) | `observacoes` |
| `v2/calibracao/observacoes/modelos_aresta/ano=.../{modelo_id}_{AAAAMMDDTHHMMZ}_{estagio}.parquet` | Privado (calibração) | Parquet `zstd` | Idem acima | `calibracao` |
| `v2/observacoes/pardig_nrt/ano=.../pardig_{AAAAMMDDTHHMMSSZ}.parquet` + `pardig_quadros_{...}.parquet` | Público (grade Brasil `0,10°` esparsa) | Parquet `zstd` | `30 min` (todos os quadros `15 min` novos) | `observacoes` |
| `v2/previsoes/ensembles/ano=.../{ecmwf_ifs025_ensemble,ncep_gefs025}_{AAAAMMDDTHHMMSSZ}.parquet` | Público (`calibracao/` separado) | Parquet `zstd` | `4×/dia` (`00/06/12/18Z`) | `previsoes` / `calibracao` |
| `v2/meta/estado_modelos_aresta.json` | Metadado operacional | JSON | `30 min` + diário (`golden_d16`) | Nunca empacotado/expurgado |
| `v2/meta/qc_causal_estacoes.json` | Público (IDs CEMADEN/INMET) | JSON | `6 h` / diário | Nunca empacotado/expurgado |

### 3.2 Segurança e Privacidade
- `painel-api` mantém 100% da autenticação Supabase JWT + RBAC (`admin`, `dev`) + cabeçalhos `X-Robots-Tag: noindex, nofollow, noarchive` e `Cache-Control: no-store`.
- Validação de caminho seguro em `obterConteudoEpochClima` continua rejeitando `..`, caracteres fora da allowlist e chaves sob `v2/meta/`.
- Pontos `tipo = 'residencia_camera'` permanecem estritamente isolados sob `v2/calibracao/`, nunca gravados em `v2/previsoes/`, `v2/observacoes/` nem em `v2/meta/qc_causal_estacoes.json`.

---

## 4. Comportamento Fail-Fast, Observabilidade (Sentry), Performance e Cotas

### 4.1 Fail-Fast e Observabilidade no Sentry
- **Inferência de modelos Aresta (`aresta_pipelines`):**
  - Validação criptográfica obrigatória do SHA-256 de cada `.onnx` contra `modelos/catalogo_modelos.json` antes da inferência; divergência levanta `ErroIntegridadeModeloOnnx` e reporta ao Sentry (`servico: "aresta-pipelines-modelos-aresta"`, `level: "error"`).
  - Ausência de `WeatherNext 3` (`wn3_disponivel = False`) ou de qualquer outro pilar NWP **não** aborta a rodada (exercita a máscara `IsNaN` nativa dos modelos), mas emite aviso estruturado no Sentry (`level: "warning"`, tags `modelo_id`, `pilares_ausentes`) e registra `status: "parcial"` em `v2/meta/estado_modelos_aresta.json`.
  - Violação de invariante físico na saída (`NaN`/`Inf`, `p10 > p2`, `Td > T`, `chuva < 0`) aborta imediatamente a publicação daquela rodada (`ErroInvarianteFisicoSaida`) e dispara erro crítico no Sentry — jamais grava previsão fisicamente corrompida no histórico.
  - Em `golden_d16`: qualquer falha de integridade SHA-256 no `.tar` ou `indice_AAAA-MM-DD.json` do Google Drive aborta antes do upload (preservando `provisorio` e `consolidado_d1` intactos).
- **Leitor Parquet no `painel-api` (`aresta_backend`):**
  - Arquivo maior que `24 MB` sem suporte de leitura parcial por faixa ou arquivo Parquet corrompido lança `ErroDominioPainel` (`HTTP 422` / `HTTP 502`) e reporta ao Sentry (`servico: "painel-api"`, tag `formato: "parquet"`), sem devolver array vazio disfarçado.

### 4.2 Orçamento de Performance e Cotas Gratuitas (`~230` pontos hoje; escala `500–2.000` picos)

| Recurso | Consumo adicional estimado | Limite gratuito | Margem |
| :--- | :---: | :---: | :---: |
| **Inferência CPU 5 ONNX (`aresta_pipelines`, `230` pontos)** | `< 80 ms` por ciclo (`~24–30` execuções/dia) | Timeout job `35 min` | `< 0,1%` |
| **Ensembles `4×/dia` (ECMWF IFS-ENS GCS + GEFS AWS)** | `+3` ciclos/dia por fonte (`~25–45 s` apenas nos ticks com rodada nova, 1 a cada `6 h`) | GitHub Actions repo público ilimitado | Folgada |
| **PARDIG-NRT Brasil inteiro (`aresta_pipelines`)** | `~2` quadros/ciclo (`~2–3 s`), `~3 MB/dia` (`~90 MB/mês`) | R2 `10 GB` (14d ≈ `42 MB`) + Drive `28 TB` | `< 0,5%` |
| **Parquets dos 5 modelos Aresta (`provisorio`/`consolidado_d1`/`golden_d16` + sinóticos)** | `~6–12 MB/mês` (14d quente no R2 ≈ `< 6 MB`, `~180` PUTs/dia) | R2 `1.000.000` PUTs/mês + `10 GB` | `< 0,6%` |
| **Supabase Postgres** | **`0 bytes` e `0` escritas adicionais** | `500 MB` | **`0%` impacto** |
| **Cloudflare Worker `painel-api` (RAM/CPU)** | Leitura sob demanda por mantenedor (`< 15 MB` pico RAM para Parquets `50 KB–8 MB` com filtro de colunas/linhas; `limite <= 1000`) | `128 MB` RAM / `30 s` CPU paid ou `10 ms` free (sob demanda admin) | Seguro com guarda `24 MB` |

---

## 5. Estratégia de Testes, Fakes Determinísticos e Plano de Migração/Rollout

### 5.1 Testes Comportamentais (100% Cobertura, Zero Mocks Internos)
- **`aresta_api`:** validação OpenAPI 3.1 de `clima_dinamico.yaml` e `painel.yaml`, geração e paridade dos stubs Dart/TS/Python.
- **`aresta_pipelines` (100% cobertura exigida no CI):**
  - Fakes determinísticos (`ClienteR2Fake`, `ClienteDriveFake`, `ServidorHttpFake`, `*_fake_test.py`):
    - Ensembles `4×/dia`: valida `00/06/12/18Z`, cap `144 h` em `06/18Z`, extração de `10fg`/`tcc`/`msl`/`mucape` (ECMWF) e `APCP`/`TMP`/`RH`/`UGRD`/`VGRD`/`GUST`/`TCDC`/`DSWRF`/`PRMSL`/`CAPE` (GEFS), e remoção dos 2 ensembles legados do Dynamical mantendo `ecmwf_aifs_ens`.
    - `coletor_pardig_producao_test.py`: testa quadros `15 min` em Zstd real, quadro `404` registrado em `pardig_quadros`, recorte `BBOX_BRASIL_PARDIG` e idempotência.
    - `executor_modelos_sinoticos_producao_test.py`: testa disparo apenas quando `hash_pilares_sinoticos` muda, execução real em CPU dos `.onnx` versionados em `modelos/`, ausência de `WeatherNext 3` (`wn3_disponivel=False`), separação estrita `publico` vs `calibracao` (zero `residencia_camera`), bloqueio Fail-Fast por SHA-256 inválido ou invariante físico violado.
    - `executor_observacoes_modelos_producao_test.py`: testa jornada completa dos **3 estágios imutáveis** (`provisorio` com `IMERG=NaN` e QC causal `[-30 d, 0]` → `consolidado_d1` pós-IMERG sem sobrescrever `provisorio` → `golden_d16` com janela `±15 d` anexado via POSIX `ustar` no `.tar` do `ClienteDriveFake`, validando integridade dos 3 arquivos coexistindo no mesmo `.tar`!).
- **`aresta_backend` (`cloudflare/painel-api` + `scripts/datalake`):**
  - `leitor_parquet_worker_test.ts`: cria Parquets reais comprimidos com `zstd` (via fixture gerada por Polars/PyArrow ou builder real), testa leitura de schema, projeção de colunas, filtro por `ponto_id`/`celula_id`, paginação (`offset`/`limite`/`truncado`), rejeição Fail-Fast de arquivo corrompido ou acima do teto `24 MB` — validado tanto em `deno test` quanto em **Workerd real** (`vitest-pool-workers`).
  - `cliente_clima_epochs_test.ts`: testa saúde unificada lendo `estado_orquestrador_clima` + 4 arquivos `v2/meta/estado_*.json` (incluindo detecção de fonte atrasada), listagem de todos os prefixos `.parquet` e `.json.gz` (com `estagio` preenchido) e leitura de Parquet tanto em `hot` (R2 fake) quanto em `cold` (Google Drive `GET Range 206` sobre `.tar` real com `empacotarTarUstar`).
  - `arquivar_datalake_google_drive_test.ts`: valida empacotamento `D-2` e expurgo `D-14` das novas chaves `modelos_aresta` e `pardig_nrt`.
- **`aresta_painel`:** testes de componentes/view-models para agrupamento de fontes por categoria, badge de versão ONNX, seletor de estágios (`provisorio`/`consolidado_d1`/`golden_d16`) e tabela paginada de Parquet com aviso de truncamento.

### 5.2 Ordem Topológica de Rollout e Compatibilidade com a `PMA-0068`

1. **Onda 1 — `aresta_api`:** atualizar `openapi/clima_dinamico.yaml` e `openapi/painel.yaml` + gerar bindings.
2. **Onda 2 — `aresta_pipelines`:**
   - PR 2A: elevar `ecmwf_ifs_ens` (GCS) e `noaa_gefs` (AWS) para `4×/dia` completos, validar 1 ciclo real verde no R2 e só então remover as 2 entradas redundantes de `FONTES_ENSEMBLE_DYNAMICAL`; incluir `coletor_pardig_producao.py` (Brasil inteiro) e emissão padronizada de `saude_por_fonte` nos 3 arquivos `v2/meta/estado_*.json`.
   - PR 2B: ativar `executor_modelos_sinoticos_producao.py`, `executor_observacoes_modelos_producao.py` (`provisorio` + `consolidado_d1` no ciclo `30 min`) e `sincronizar-golden-d16.yml` (diário `08:30 UTC` com append POSIX `ustar` no Drive).
3. **Onda 3 — `aresta_backend`:** atualizar submódulo `aresta_api`, confirmar cobertura de testes no `arquivar_datalake_google_drive.ts`, implementar `leitor_parquet_worker.ts` + unificação de saúde/epochs em `cloudflare/painel-api` e validar smoke em produção.
4. **Onda 4 — `aresta_painel`:** atualizar submódulo `aresta_api` e publicar nova UI unificada de saúde por categoria e explorador tabular de Parquet / estágios dos modelos Aresta.
5. **Independência e sinergia com a `PMA-0068`:** esta PMA pode ser implementada antes, em paralelo ou depois da `PMA-0068`. Quando `consenso_secagem_v2` da `PMA-0068` for versionado em `modelos/catalogo_modelos.json`, o histórico desta PMA passa automaticamente a registrar a nova versão e SHA-256 lado a lado com o histórico `v1`.
