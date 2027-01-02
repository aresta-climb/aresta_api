# PMA-0005 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0005](../PMA-0005-cameras-clima-picos.md) reunindo toda a especificação técnica de baixo nível necessária para geração dos OpenSpecs locais, revisão adversarial (Swarm) e implementação em TDD — mantendo o documento principal leve e agradável para leitura humana.

---

## 1. Contratos Canônicos e Fronteiras (`aresta_api`)

Toda comunicação entre processos, esquemas binários e DDLs compartilhados reside exclusivamente em `aresta_api`, com geração obrigatória dos bindings (`proto/generated/`, `openapi/generated/`, `sql/generated/`):

1. **`proto/croqui.proto`** *(evolução aditiva preservando `AFETA_VERSAO_SERVING = False`)*:
   - Nova mensagem `CameraPico` anexada como `repeated CameraPico cameras` em `message Pico`, contendo **estritamente metadados públicos** (proibidas credenciais, tokens, URLs RTSP ou IPs locais):
     - `string id` (identificador estável em `kebab_case`/`snake_case`, ex.: `br_mg_igarape_pedra_grande_cam_1`);
     - `string nome` (ex.: `"Vista da Parede Principal"`);
     - `string orientacao` (ponto cardeal/azimute textual, ex.: `"Leste — Face Principal"`);
     - `Coordenada localizacao` (coordenada aproximada de instalação/referência);
     - `string nome_anfitriao` (opcional, ex.: `"Pousada X"` ou `"Parque Estadual do Sumidouro"`);
     - `string url_anfitriao` (opcional, link HTTPS clicável do parceiro).
2. **`openapi/cameras.yaml`** *(novo contrato OpenAPI 3.1, servidor canônico `https://cameras.arestaclimb.com`)*:
   - `POST /v1/ingestao/snapshot`: recebe a imagem crua (`image/jpeg` ou `image/webp`, limite `5 MB`) enviada pelo agente local RTSP ou adaptador FTP. Autenticação obrigatória por `Authorization: Bearer <token_camera>` + cabeçalhos `X-Camera-Id`, `X-Capturado-Em` (ISO-8601 UTC) e `X-Origem-Captura` (`rtsp | ftp | anr`). O `escopo` (`calibracao | publico`) é **sempre resolvido no servidor** a partir de `public.cameras_configuracao`, nunca aceito do payload cliente.
   - `GET /v1/picos/{pico_id}/camera`: rota pública (cache CDN `Cache-Control: public, max-age=60, stale-while-revalidate=120`) devolvendo `RespostaEstadoCameraPico`:
     - `camera_id`, `pico_id`, `nome`, `orientacao`, `anfitriao: { nome, url } | null`;
     - `status_camera`: `"online" | "atrasada" | "offline"`, `indisponivel_desde: string | null`;
     - `ultima_captura_em`, `url_foto_atual`;
     - `timeline_4h`: array ordenado ascendentemente de `{ capturado_em, url_frame }` (frames de `2–3 min` das últimas 4 horas);
     - `resumo_chuva`: `{ chovendo_agora, confianca_chuva, condicao_superficie, visibilidade_parede, ultima_chuva_em, cobertura_4d_percentual, lacuna_durante_eco_radar, janelas_sem_sinal }`.
     - **Isolamento estrito:** qualquer `camera_id` ou `ponto_id` de `escopo = "calibracao"` retorna `404 Not Found` nesta rota pública.
   - `GET /v1/picos/{pico_id}/camera/frames/{arquivo}`: entrega o `.webp` imutável da janela de 4h direto do R2 Público (`Cache-Control: public, max-age=14400, immutable`).
3. **`openapi/clima_dinamico.yaml`** *(evolução aditiva dentro da `versao_schema: 2` da `PMA-0040`)*:
   - Novos prefixos no R2 Privado (`aresta-clima-historico`) para retenção **perpétua** via arquivamento `D-2` no Google Drive (`28 TB`) e expurgo do R2 em `D-14`:
     - `v2/calibracao/cameras/{ponto_id}/ano=AAAA/mes=MM/dia=DD/{AAAAMMDDTHHMMSSZ}.webp`
     - `v2/calibracao/observacoes/cameras/ano=AAAA/mes=MM/dia=DD/camera_{ponto_id}_{AAAAMMDDTHHMMSSZ}.json.gz`
     - `v2/cameras/{pico_id}/ano=AAAA/mes=MM/dia=DD/{AAAAMMDDTHHMMSSZ}.webp`
     - `v2/observacoes/cameras/ano=AAAA/mes=MM/dia=DD/camera_{pico_id}_{AAAAMMDDTHHMMSSZ}.json.gz`
   - Novo schema `MicroArquivoLeituraCameraR2` contendo `versao_schema: 2`, `camera_id`, `ponto_ou_pico_id`, `escopo: "calibracao" | "publico"`, `capturado_em`, `chave_imagem_r2`, `modelo_decisao: "gemini-decision-1"`, `tier_utilizado: "free" | "paid_tier1"`, `blur_onnx: { rostos_borrados, placas_borradas, area_max_pct }`, e o objeto `decisoes` com os scores calibrados `0.0..1.0` de cada pergunta.
   - Extensão de `IndiceTarArquivoFrio.pacotes` aceitando as chaves adicionais `cameras_publico` e `cameras_calibracao` (empacotamento TAR POSIX `ustar` sem dupla compressão, mantendo offsets pós-header de 512 bytes e `sha256Checksum` do Google Drive v3).
4. **`openapi/clima.yaml`**:
   - Extensão do resumo de clima por pico (`ResumoCameraPicoClima` opcional em `LinhaEstadoClimaPicos`) contendo apenas campos leves (`< 200 bytes`/pico): `camera_id`, `ultima_chuva_camera_em`, `cobertura_4d_percentual`, `status_camera`, `indisponivel_desde` e `lacuna_durante_eco_radar` — garantindo consumo offline na `CalculadoraUmidadePico` sem requisição extra no boot do app.
5. **`openapi/painel.yaml`**:
   - Nova rota autenticada (`admin` e `dev` apenas; `403` para `autor_croqui` fora de seus picos públicos e sempre `403` para `calibracao`): `GET /api/v1/painel/clima/cameras/{id}/epochs?data=AAAA-MM-DD` (lista leituras e links assinados efêmeros dos `.webp` do dia, lendo do R2 Privado se `< D-14` ou via HTTP `Range` sobre o `.tar` no Google Drive usando `IndiceTarArquivoFrio` se `>= D-14`).
6. **`openapi/app_links.yaml`, `sql/catalogo.sql` e `sql/catalogo_d1.sql`**:
   - Colunas opcionais leves em `catalogo_croquis`: `possui_camera INTEGER NOT NULL DEFAULT 0`, `camera_id_principal TEXT`, `camera_anfitriao_nome TEXT`, `camera_anfitriao_url TEXT`.

---

## 2. Alterações por Repositório e Módulo

### 2.1 `aresta_backend` *(detentor exclusivo de `cloudflare/`, `supabase/` e `gcp/`)*

- **Serviço de Anonimização ONNX no Google Cloud Run (`gcp/cameras-blur-service/`)**:
  - Serviço Python containerizado (`Dockerfile`, `main.py`, `anonimizador_onnx.py`, `anonimizador_onnx_test.py`) implantado via `.github/workflows/deploy-cloud-run-cameras.yml` na região **Tier 1 `us-central1`** (obrigatório para o *Always Free Tier*), com `min-instances=0`, `max-instances=2`, `cpu=1`, `memory=512Mi`, `--no-cpu-throttling` desabilitado (*request-based billing*) e autenticação por cabeçalho `Authorization: Bearer <BLUR_SERVICE_TOKEN>`.
  - Modelos embarcados na imagem Docker (licenças compatíveis com `MPL-2.0`, proibindo `AGPL-3.0`):
    - Rostos: `face_detection_yunet_2023mar.onnx` (`Apache-2.0`, `~340 KB`);
    - Placas veiculares: `yolo-v9-t-384-license-plate-end2end.onnx` (`MIT`, `~7,8 MB`).
  - Pipeline por foto recebida (`POST /processar`):
    1. Decodifica JPEG/WebP, aplica *crop* normalizado opcional configurado para a câmera (ex.: compensar lente `2.8mm` em câmeras `4 MP`) e redimensiona para teto `1920x1080`;
    2. Roda ambos detectores ONNX em CPU (`< 40 ms` total);
    3. Se qualquer *bounding box* de rosto ocupar `> 15%` da área do quadro, rejeita imediatamente com HTTP `422` (`codigo: "OBSTRUCAO_PESSOA_CLOSE"`) sem retornar imagem;
    4. Caso contrário, aplica *Gaussian blur* elíptico suavizado nas bordas (*feathered oval*, estilo *Street View*) sobre todas as caixas de rosto e placa detectadas, codifica em WebP (`qualidade=82`) e devolve os bytes WebP + cabeçalhos `X-Blur-Rostos`, `X-Blur-Placas` e `X-Blur-Area-Max-Pct`.
  - **Proteção da `vm-servicos` (`e2-micro`):** nenhum contêiner Python/ONNX é adicionado a `gcp/vm-servicos/docker-compose.yml`, preservando a folga de memória abaixo do limiar de `85%` de `monitor-saude.ts`.
- **Cloudflare Worker de Câmeras (`cloudflare/cameras/`)**:
  - `src/index.ts`, `src/roteador_ingestao.ts`, `src/cliente_blur_cloud_run.ts`, `src/cliente_decisions_gemini.ts`, `src/calculador_solar_noaa.ts`, `src/gerenciador_manutencao_github.ts`, `src/despachante_boletim_waha.ts`, `src/calculador_cobertura_camera.ts` e respectivos `*_fake.ts` e `*_test.ts` (100% cobertura).
  - Bindings Cloudflare: `R2_CAMERAS_PUBLICO` (`aresta-cameras-publico`), `R2_CLIMA_HISTORICO` (`aresta-clima-historico`, privado), Cron Triggers (`*/10 * * * *` para limpeza do buffer `> 4h`, saúde/manutenção `> 8h` e verificação de janela solar de sábado/domingo).
  - **Regra obrigatória de R2 (`backend-datalake-r2-google-drive`):** ao gravar `.json.gz` em `aresta-clima-historico`, definir exclusivamente `Content-Type: application/gzip` **sem** `Content-Encoding: gzip`, e ao ler via `fetch()` em Deno enviar `"Accept-Encoding": "identity"` fora dos `SignedHeaders` SigV4.
- **Arquivamento Perpétuo no Google Drive (`scripts/datalake/arquivar_datalake_google_drive.ts`)**:
  - Estende o empacotador `D-2` (`empacotador_tar_ustar.ts`) para incluir `v2/calibracao/cameras/`, `v2/calibracao/observacoes/cameras/`, `v2/cameras/` e `v2/observacoes/cameras/` em pacotes `.tar` POSIX `ustar` dedicados (`cameras_calibracao_AAAA-MM-DD.tar` e `cameras_publico_AAAA-MM-DD.tar`), sem dupla compressão sobre `.webp` ou `.json.gz`, validando `sha256Checksum` na API Google Drive v3 (`drive.file`) antes do expurgo `D-14` no R2 Privado.
- **Coletor Local RTSP de Referência (`scripts/cameras/agente_captura_rtsp.py` + `agente_captura_rtsp_test.py`)**:
  - Script leve multiplataforma (Linux/ARM/macOS/Windows/Termux) usando `ffmpeg -rtsp_transport tcp -i <RTSP_URL> -vframes 1` e `POST /v1/ingestao/snapshot`, compatível com **TP-Link Tapo C200** e qualquer câmera RTSP/ONVIF. Suporta fila local em disco caso a internet caia (`X-Origem-Captura: anr` no reenvio).
  - Adaptador opcional `scripts/cameras/adaptador_ftp_ingestao.py` caso as Hikvision `DS-2CV1043G2-LIDWF` confirmem FTP agendado + ANR em bancada.
- **Vitrine Web (`cloudflare/app-links/`)**:
  - Atualiza `renderizador_pagina_link.ts` para incluir no corpo HTML da página `/croquis/<uid>/<slug>` o card assíncrono client-side da câmera (buscando `GET https://cameras.arestaclimb.com/v1/picos/{pico_id}/camera` no navegador para **não** quebrar o cache SSR de 7 dias na CDN), exibindo foto atual + última chuva + crédito do anfitrião e CTA bloqueado do slider de `4h` apontando para App Links / Universal Links / lojas. `og:image` permanece estritamente `construirUrlThumbnailOg(...)` (`thumbnail.webp`).
- **Painel API (`cloudflare/painel-api/`)**:
  - Novo módulo `src/cliente_cameras_painel.ts` integrando fotos e probabilidades `gemini-decision-1` ao fluxo `GET /api/v1/painel/clima/cameras/{id}/epochs`, usando `IndiceTarArquivoFrio` + HTTP `Range` quando a data estiver no arquivo frio do Google Drive (`>= D-14`).
- **Migrations Supabase (`supabase/migrations/`)**:
  - Criação de `public.cameras_configuracao` e `public.leituras_cameras_picos` com RLS estrito `service_role`.

### 2.2 `aresta_db`

- Atualização de `scripts/gerar_catalogo_sqlite_lib.py` para gravar `possui_camera`, `camera_id_principal`, `camera_anfitriao_nome` e `camera_anfitriao_url` ao compilar croquis que possuam `Pico.cameras`.
- Cadastro dos metadados públicos em `database/br_mg_igarape_pedra_grande/` e `database/br_mg_lagoa_santa_gruta_da_lapinha/` após homologação em bancada das Hikvisions (após atualização do submódulo `aresta_api` e compilador devido a `ignore_unknown_fields=False`).

### 2.3 `aresta_app`

- `frontend/lib/services/clima/calculadora_umidade_pico.dart`:
  - Nova sobrecarga/parâmetro opcional `ResumoCameraPicoClima? resumoCamera`:
    - Se `resumoCamera != null && resumoCamera.cobertura4dPercentual >= 90.0 && !resumoCamera.lacunaDuranteEcoRadar`: a observação da câmera prevalece sobre `eventos` de radar/satélite (se `ultimaChuvaCameraEm` cair na janela de 4 dias, marca úmido com proveniência `"Confirmado pela câmera do pico"`; caso contrário, marca `seco` inocentando eventual falso-positivo regional).
    - Caso contrário (cobertura `< 90%` ou queda durante eco de radar): aplica fusão conservadora mantendo o pior estado entre câmera e radar e expondo as lacunas explícitas na UI.
- `frontend/lib/services/clima/cliente_cameras_pico.dart` + `frontend/test/fakes/cliente_cameras_pico_fake.dart` (consumindo exclusivamente DTOs/URLs gerados de `frontend/lib/aresta_api/openapi/generated/dart/cameras.dart` via `ClienteHttpAresta`).
- `frontend/lib/widgets/clima/card_camera_pico.dart` e `frontend/lib/pages/pico_subpages/camera_pico_page.dart`:
  - Operação estritamente online (sem persistência em disco de snapshots; sem sinal exibe estado explícito + dado textual de `ultimaChuvaCameraEm` vindo de `estado_clima_picos`).
  - Slider de `4h` com pré-carregamento assíncrono limitado em memória (LRU pequeno) e `Image(..., gaplessPlayback: true)` garantindo `< 4 ms` de custo de frame no UI Isolate.

### 2.4 `aresta_painel` e `aresta_pipelines`

- **`aresta_painel`**: componente de tira de frames + badge de scores calibrados da câmera integrado à tela *Clima e Explorador de Epochs* (acessível apenas a `admin` e `dev` para `escopo = "calibracao"`).
- **`aresta_pipelines`**: coletor/leitor `src/aresta_pipelines/coletores/cameras_datalake.py` lendo `MicroArquivoLeituraCameraR2` do R2 Privado ou dos `.tar` no Google Drive para Parquet (`zstd`) e métricas DuckDB (POD, precisão, FAR, CSI) comparando os 15+ modelos contra chuva confirmada pela câmera + CEMADEN/INMET.

---

## 3. Modelagem de Dados, Rotas, Payloads e Políticas de Acesso

### 3.1 Tabelas Supabase PostgreSQL (RLS estrito `service_role`)

```sql
CREATE TABLE public.cameras_configuracao (
    camera_id TEXT PRIMARY KEY,
    escopo TEXT NOT NULL CHECK (escopo IN ('calibracao', 'publico')),
    pico_id TEXT,
    ponto_calibracao_id TEXT REFERENCES public.pontos_calibracao_privados(ponto_id),
    rotulo TEXT NOT NULL,
    latitude DOUBLE PRECISION NOT NULL CHECK (latitude BETWEEN -90 AND 90),
    longitude DOUBLE PRECISION NOT NULL CHECK (longitude BETWEEN -180 AND 180),
    token_hash_sha256 TEXT NOT NULL,
    crop_normalizado JSONB, -- opcional: { x, y, w, h } em [0, 1]
    intervalo_esperado_min INTEGER NOT NULL DEFAULT 10 CHECK (intervalo_esperado_min BETWEEN 1 AND 60),
    nome_anfitriao TEXT,
    url_anfitriao TEXT,
    grupo_whatsapp_id TEXT, -- somente escopo = 'publico'
    boletim_ativo BOOLEAN NOT NULL DEFAULT false,
    issue_manutencao_numero INTEGER,
    ativa BOOLEAN NOT NULL DEFAULT true,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_camera_vinculo_escopo CHECK (
        (escopo = 'publico' AND pico_id IS NOT NULL AND ponto_calibracao_id IS NULL)
        OR (escopo = 'calibracao' AND ponto_calibracao_id IS NOT NULL AND pico_id IS NULL AND grupo_whatsapp_id IS NULL AND boletim_ativo = false)
    )
);

CREATE TABLE public.leituras_cameras_picos (
    id BIGSERIAL PRIMARY KEY,
    camera_id TEXT NOT NULL REFERENCES public.cameras_configuracao(camera_id),
    capturado_em TIMESTAMPTZ NOT NULL,
    chave_imagem_r2 TEXT NOT NULL,
    chovendo_score DOUBLE PRECISION NOT NULL CHECK (chovendo_score BETWEEN 0 AND 1),
    condicao_superficie TEXT NOT NULL CHECK (condicao_superficie IN ('seca', 'umida', 'molhada_com_pocas', 'inconclusiva')),
    condicao_superficie_score DOUBLE PRECISION NOT NULL CHECK (condicao_superficie_score BETWEEN 0 AND 1),
    visibilidade_parede TEXT NOT NULL CHECK (visibilidade_parede IN ('sol_direto', 'nublado_limpo', 'neblina_parcial', 'encoberto_neblina', 'escuro_noturno')),
    saude_fisica TEXT NOT NULL CHECK (saude_fisica IN ('ok', 'lente_suja_teia', 'desalinhada', 'obstruida_pessoa_borrada')),
    pii_escapado_score DOUBLE PRECISION NOT NULL CHECK (pii_escapado_score BETWEEN 0 AND 1),
    tier_decisions TEXT NOT NULL CHECK (tier_decisions IN ('free', 'paid_tier1')),
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (camera_id, capturado_em)
);

CREATE INDEX idx_leituras_cameras_recentes
    ON public.leituras_cameras_picos (camera_id, capturado_em DESC);
```

Ambas as tabelas recebem `ENABLE ROW LEVEL SECURITY`, `REVOKE ALL FROM PUBLIC, anon, authenticated` e `GRANT ... TO service_role`. Retenção quente no Postgres limitada aos últimos `14 dias` (limpeza diária), pois 100% da série histórica vive permanentemente nos arquivos `.json.gz` / `.tar` do Data Lake no Google Drive (`28 TB`).

### 3.2 Chamada à Gemini Decisions API (`gemini-decision-1`)

Endpoint `POST https://generativelanguage.googleapis.com/v1beta/decisions` (via `@google/genai` com `apiVersion: "v1beta"`), enviando a imagem `.webp` (inline base64 ou URI assinada, `resolution: "medium"` para preservar detalhe de superfície molhada) uma única vez com 5 perguntas paralelas (`0` output tokens):

- `chovendo_agora` (`type: "noul"`): *"Is rain actively falling in this outdoor camera image (visible rain streaks, splashes, or droplets on the lens from active rainfall)?"* — limiar positivo calibrado `>= 0.75`.
- `condicao_superficie` (`type: "choice"`): opções `seca`, `umida`, `molhada_com_pocas`, `inconclusiva` (se confiança do vencedor `< 0.70`, gravado como `inconclusiva` sem fabricar certeza).
- `visibilidade_parede` (`type: "choice"`): opções `sol_direto`, `nublado_limpo`, `neblina_parcial`, `encoberto_neblina`, `escuro_noturno`.
- `saude_fisica` (`type: "choice"`): opções `ok`, `lente_suja_teia`, `desalinhada`, `obstruida_pessoa_borrada`.
- `pii_visivel_sem_blur` (`type: "noul"`): *"Does this image contain any clearly identifiable unblurred human face or readable vehicle license plate?"* — se `score >= 0.70`, o frame público é imediatamente removido do R2 Público, mantido o frame anterior limpo e disparado evento de auditoria no Sentry.

### 3.3 Cálculo Solar NOAA e Boletim WhatsApp (`waha-gcp`)

- Função pura `calcularNascerDoSolUtc(latitude, longitude, dataUtc)` implementando a equação solar astronômica da NOAA (ângulo horário para elevação solar `-0.833°`, `~25` linhas, `0` chamadas externas, erro `< 2 min`).
- Aos sábados e domingos, o cron de 10 min verifica câmeras públicas com `boletim_ativo = true` cuja janela `nascer_sol + 15 min` já abriu e ainda não enviaram naquela data civil local (`America/Sao_Paulo`):
  - Se a última foto válida tiver idade `> 45 min`: suprime envio no grupo e abre/registra a Issue `manutencao-camera`.
  - Se saudável: aplica *jitter* determinístico/aleatório entre `30 s` e `90 s` entre grupos e envia via `POST ${WAHA_BASE_URL}/api/sendImage` a imagem `.webp`/`.jpg` matinal com legenda curta (`<Pico>`, estado atual, há quanto tempo choveu + cobertura `%`, crédito opcional do anfitrião e link curto `https://aresta.cc/...?utm_source=whatsapp_boletim`).

---

## 4. Comportamento Fail-Fast, Observabilidade (Sentry), Performance e Cotas

### 4.1 Fail-Fast e Isolamento de Alertas

- **Erros de infraestrutura/contrato** (falha HTTP no Cloud Run de blur, erro `5xx` na Gemini Decisions API, falha de gravação no R2 ou falha no `waha-gcp`): lançam exceções tipadas (`ErroBlurOnnxCamera`, `ErroDecisionsApiCamera`, `ErroBoletimWahaCamera`) reportadas imediatamente ao **Sentry** com tags `camera_id`, `escopo` e `tier_decisions`.
- **Failover explícito autorizado (`429`):** apenas quando `GEMINI_API_KEY_FREE` retornar HTTP `429 Too Many Requests`, o cliente tenta `GEMINI_API_KEY_PAID` (Tier 1 pré-pago) registrando breadcrumb/evento informativo de transbordo no Sentry; qualquer outro erro (`400`, `401`, `403`, `5xx`) falha ruidosamente sem mascarar o defeito.
- **Manutenção física de campo (`manutencao-camera`):** câmera sem envio há `> 8 h` ou com `saude_fisica != "ok"` persistente por `> 8 h` (ou falha no boletim de fim de semana) abre **1 única GitHub Issue deduplicada** via `Aresta Climb Bot` com label `manutencao-camera` (armazenando `issue_manutencao_numero` em `cameras_configuracao`), **nunca** roteada para `#emergencias` fatal. Ao acumular `3` capturas consecutivas saudáveis, o Worker comenta o horário de retorno e fecha a Issue automaticamente.

### 4.2 Orçamento de Cotas Gratuitas (2 Residências + 2 Picos Piloto → 20 Picos)

| Recurso | 4 Câmeras (2 Residências + 2 Picos) | 20 Picos Públicos | Limite Free Tier |
| :--- | :--- | :--- | :--- |
| **Cloud Run Blur (`us-central1` Tier 1)** | `~37.400` req/mês (`~5.600 vCPU-s`) | `~288.000` req/mês (`~43.200 vCPU-s`) | `2.000.000` req / `180.000 vCPU-s` |
| **R2 Público (buffer rolante 4h, 2–3 min)** | `~25 MB` fixos | `~240 MB` fixos | `10 GB` (egress grátis) |
| **R2 Privado (janela quente `D-14`, 10 min)** | `~900 MB` | `~4,5 GB` | `10 GB` (arquiva `D-2`, purga `D-14`) |
| **Google Drive Arquivo Frio Perpétuo** | `~24 GB / ano` | `~120 GB / ano` | `28 TB` disponíveis |
| **Gemini Decisions API (`10 min`)** | `576` req/dia (`~5,8%` do Free Tier) | `2.880` req/dia (`~28,8%` do Free Tier) | `10.000` req/dia Free (`US$ 0,10/1M` Tier 1) |
| **VM `vm-servicos` (`e2-micro` 1 GB)** | **`0 MB` adicionados** | **`0 MB` adicionados** | Preserva teto `< 85%` RAM |

---

## 5. Estratégia de Testes, Fakes Determinísticos e Plano de Rollout

### 5.1 Testes e Fakes (100% Cobertura, Zero Mocks Internos)

- **`aresta_api`**: `validador_pma_test.py`, `validador_paridade_test.py` (garantindo paridade SQL/OpenAPI/Proto e geração de stubs Dart/TS/Python).
- **`aresta_backend` (Cloud Run Python + Worker TS + Scripts)**:
  - Testes reais de integração no `anonimizador_onnx_test.py` usando imagens *fixture* com rosto sintético, placa legível, pessoa cobrindo `> 15%` da área (validando HTTP `422`), e paisagem limpa de chuva/neblina (validando zero falso bloqueio).
  - Fakes determinísticos testados 1:1 (`*_fake.ts` + `*_fake_test.ts`): `ClienteBlurCloudRunFake`, `ClienteDecisionsGeminiFake` (cobrindo scores calibrados, failover exato em `429` para `paid_tier1`, remoção de frame em `pii_visivel_sem_blur >= 0.70` e erro ruidoso em `500`), `ClienteWahaBoletimFake` e `ClienteGithubManutencaoFake`.
  - Testes de isolamento de privacidade comprovando que câmera `escopo = "calibracao"` **nunca** é gravada no R2 Público, **nunca** responde em `GET /v1/picos/{id}/camera` (`404`) e **nunca** entra em boletim WhatsApp.
  - Testes determinísticos do `calculador_solar_noaa.ts` validando horários de verão e inverno em Igarapé (`-20.07, -44.30`) e Gruta da Lapinha (`-19.56, -43.96`) com tolerância `< 3 min` frente à tabela oficial NOAA.
  - Testes comportamentais do `arquivar_datalake_google_drive.ts` cobrindo empacotamento `ustar` de `.webp` + `.json.gz`, validação `sha256Checksum` e aborto seguro antes do `DeleteObject` em erro de rede.
- **`aresta_app`**: testes unitários de `CalculadoraUmidadePico` (soberania `>= 90%`, lacuna durante eco de radar, câmera offline), testes de `ClienteCamerasPicoFake` e `testWidgets` da página da câmera (modo online com arraste do slider de `4h`, crédito clicável do anfitrião e modo offline sem foto cacheada).

### 5.2 Ordem Topológica de Rollout (4 Fatias Incrementais)

1. **Fatia 1 — Contratos + Calibração Privada Imediata (TP-Link Tapo C200):**
   - PR 1 (`aresta_api`): contratos `cameras.yaml`, extensão `clima_dinamico.yaml` e `painel.yaml` + geração de bindings.
   - PR 2 (`aresta_backend`): serviço Cloud Run ONNX (`us-central1`), Worker `cloudflare/cameras` (ingestão privada + `gemini-decision-1` Free/Tier 1), migrations Supabase, extensão do arquivador Google Drive e `agente_captura_rtsp.py` rodando nas 2 residências (`pontos_calibracao_privados`).
   - PR 3 (`aresta_painel` + `aresta_pipelines`): visualização das fotos privadas no Explorador de Epochs e ingestor DuckDB/Parquet para cruzar a chuva visual com os 15+ modelos.
2. **Fatia 2 — Picos Piloto Públicos (Hikvision `DS-2CV1043G2-LIDWF` em Igarapé e Lapinha):**
   - Homologação em bancada das 2 câmeras com microSD `WD Purple SC QD101 64 GB` (validando FTP+ANR vs. coletor RTSP).
   - PR 4 (`aresta_api` + `aresta_db`): `CameraPico` em `croqui.proto`, propagação ao catálogo e cadastro de Igarapé e Gruta da Lapinha.
   - PR 5 (`aresta_backend`): ativação do R2 Público (buffer `4h` `2–3 min`), rota pública `GET /v1/picos/{pico_id}/camera` e automação de Issues `manutencao-camera` com auto-fechamento.
3. **Fatia 3 — Experiência no Aplicativo e Vitrine Web:**
   - PR 6 (`aresta_app`): soberania/fusão na `CalculadoraUmidadePico` + tela/card online da câmera e slider de `4h`.
   - PR 7 (`aresta_backend` — `cloudflare/app-links`): card client-side da câmera e CTA de conversão em `arestaclimb.com/croquis/<uid>/<slug>` preservando `og:image` da capa do croqui.
4. **Fatia 4 — Boletim Matinal de Fim de Semana no WhatsApp:**
   - PR 8 (`aresta_backend`): cálculo solar NOAA + cron sáb/dom com *jitter* no `waha-gcp` para o número dedicado nos grupos regionais parceiros.
