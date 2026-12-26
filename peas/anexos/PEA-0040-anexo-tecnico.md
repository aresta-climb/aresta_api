# PEA-0040 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0040](../PEA-0040-datalake-climatico-escalavel-calibracao.md) concentrando os contratos exatos da versão `2` em `openapi/clima_dinamico.yaml`, tabela de resolução nativa por modelo, modelagem SQL e políticas RLS no Supabase, layout de chaves no R2 Privado e no Google Drive, orçamento de cotas para 32 e 500 picos, catálogo inicial de estações de calibração, especificação dos workflows do GitHub Actions e algoritmo da migração *one-off* de `v1` para `v2`.

---

## 1. Contrato Canônico em `aresta_api` (`openapi/clima_dinamico.yaml`)

Evolução para **`versao_schema: 2`** no Data Lake histórico privado (`aresta-clima-historico`). Os endpoints públicos em borda (`/v1/indice.binarypb`, `/v1/picos/{pico_id}/previsao.binarypb`) e `proto/dinamico.proto` **não sofrem alterações**.

### 1.1 Layout de chaves no Cloudflare R2 Privado (`aresta-clima-historico`)

Particionamento imutável por data UTC (`ano=AAAA/mes=MM/dia=DD`) e separação estrita de privacidade:

| Prefixo / Chave no R2 Privado | Conteúdo | Frequência de gravação | Escopo de privacidade |
| :--- | :--- | :--- | :--- |
| `v2/previsoes/ano=AAAA/mes=MM/dia=DD/{fonte_id}_{AAAAMMDDTHHMMSSZ}.json.gz` | Micro-arquivo `MicroArquivoPrevisaoR2` com as séries de todas as **células de picos públicos** coletadas na rodada | Por rodada (~`50`/dia) | Somente células de picos públicos (sem coordenadas residenciais) |
| `v2/calibracao/previsoes/ano=AAAA/mes=MM/dia=DD/{fonte_id}_{AAAAMMDDTHHMMSSZ}.json.gz` | Micro-arquivo `MicroArquivoPrevisaoR2` contendo apenas as **células exclusivas de pontos privados** (não cobertas por picos públicos) | Por rodada (~`50`/dia, omitido se vazio) | Estritamente privado |
| `v2/observacoes/tempo_real/ano=AAAA/mes=MM/dia=DD/tempo_real_{AAAAMMDDTHHMMSSZ}.json.gz` | `MicroArquivoTempoRealR2`: snapshot nacional completo do CEMADEN (27 UFs) + radar RainViewer dos picos públicos + focos de incêndio | A cada 10 min (`144`/dia) | Nacional + picos públicos |
| `v2/calibracao/observacoes/tempo_real/ano=AAAA/mes=MM/dia=DD/radar_{AAAAMMDDTHHMMSSZ}.json.gz` | `MicroArquivoRadarCalibracaoR2`: leituras RainViewer nas coordenadas dos pontos privados de calibração | A cada 10 min (`144`/dia) | Estritamente privado |
| `v2/observacoes/cemaden_cadastro/ano=AAAA/mes=MM/dia=DD/cadastro_{AAAA-MM-DD}.json.gz` | `SnapshotCadastroCemadenR2`: cadastro diário completo das ~6.055 estações do `311_24.json` (incluindo `idtipoestacao`, `tipoestacao`, `codestacao`, `lat`, `lon`, `status`) | 1×/dia | Nacional público |
| `v2/observacoes/pardig/ano=AAAA/mes=MM/dia=DD/pardig_{AAAAMMDDTHHMMZ}.json.gz` | `MicroArquivoPardigR2`: quadros 15 min do PARDIG nos picos públicos | Quando houver novo quadro (~`24`/dia) | Picos públicos |
| `v2/calibracao/observacoes/pardig/ano=AAAA/mes=MM/dia=DD/pardig_{AAAAMMDDTHHMMZ}.json.gz` | `MicroArquivoPardigR2`: quadros 15 min do PARDIG nos pontos privados | Quando houver novo quadro (~`24`/dia) | Estritamente privado |
| `v2/observacoes/inmet_avisos/ano=AAAA/mes=MM/dia=DD/avisos_{AAAAMMDDTHHMMSSZ}.json.gz` | `MicroArquivoAvisosInmetR2`: avisos oficiais INMET ativos sobre os picos públicos | Somente quando o hash dos avisos mudar (~`1–10`/dia) | Picos públicos |
| `v2/catalogo/ano=AAAA/mes=MM/dia=DD/catalogo_picos_{AAAA-MM-DD}.json.gz` | `CatalogoPontosDiaR2`: snapshot diário dos picos públicos (`pico_id`, `lat`, `lon`, `altitude_m`, `celulas_por_fonte`) | 1×/dia (ou quando mudar) | Picos públicos |
| `v2/calibracao/catalogo/ano=AAAA/mes=MM/dia=DD/catalogo_calibracao_{AAAA-MM-DD}.json.gz` | `CatalogoPontosDiaR2`: snapshot diário dos pontos privados (`ponto_id`, `tipo`, `rotulo`, `lat`, `lon`, `altitude_m`, `estacao_cemaden_id`, `estacao_inmet_codigo`, `celulas_por_fonte`, `escopo_por_fonte`) | 1×/dia (ou quando mudar) | Estritamente privado |
| `v2/meta/indices_frio/ano=AAAA/mes=MM/indice_{AAAA-MM-DD}.json` | `IndiceTarArquivoFrio`: cópia leve de catálogo (~`5–8 KB`, `< 3 MB/ano`) com `drive_file_id`, `sha256` e offsets em bytes de cada membro nos `.tar` do Google Drive (preservada fora do expurgo de 14 dias) | 1×/dia (ao arquivar `D-14`) | Controle operacional / catálogo frio |
| `v2/meta/estado_arquivamento_frio.json` | Estado de controle (última data migrada para o Google Drive + último `Last-Modified`/`ETag` do INMET por ano) | 1×/dia | Controle operacional |

> **Regra obrigatória de leitura para células compartilhadas (`v2/previsoes/` ↔ `v2/calibracao/previsoes/`):** como `v2/calibracao/previsoes/` guarda **somente** células exclusivas de pontos privados (sem duplicar células que já coincidem com picos públicos), um mesmo ponto privado (ex.: estação CEMADEN ou câmera residencial próxima a um pico) pode ter modelos de grade fina (`0.09°`) em `v2/calibracao/previsoes/` e modelos de grade larga (`0.25°`) em `v2/previsoes/`. Todo consumidor de calibração (Painel Aresta, Colab ou DuckDB) deve consultar primeiro o escopo indicado em `escopo_por_fonte[fonte_id]` no `catalogo_calibracao` e, se a `celula_id` não estiver presente naquele pacote, verificar automaticamente o escopo complementar antes de reportar ausência.

### 1.2 Novos schemas OpenAPI (`openapi/clima_dinamico.yaml`, `versao_schema: 2`)

- **`MicroArquivoPrevisaoR2`**:
  - `versao_schema`: `2`
  - `data_utc`: `YYYY-MM-DD` (baseada em `rodada_modelo_utc` quando presente, senão `coletado_em`)
  - `coletado_em`: ISO-8601 UTC
  - `fonte_id`: `IdFonteClima`
  - `grade_graus`: número (ex.: `0.09`, `0.1`, `0.125`, `0.15`, `0.25`)
  - `escopo`: `"publico" | "calibracao"`
  - `migrado_de_v1`: boolean opcional (`true` apenas em registros convertidos pelo script *one-off*)
  - `previsoes_por_celula`: mapa `celula_id -> SerieCelulaPrevisaoR2` (reaproveitando todos os campos de `SeriePrevisaoHistoricoR2` + `latitude_celula`, `longitude_celula`, `altitude_modelo_m: number | null`).
- **`MicroArquivoTempoRealR2`**:
  - `versao_schema`: `2`, `coletado_em`, `migrado_de_v1?`
  - `cemaden_nacional`: objeto compacto orientado a colunas ou array de tuplas fixas com legenda explícita:
    - `colunas`: `["idestacao", "mm_10m", "acc_1h", "acc_3h", "acc_6h", "acc_12h", "acc_24h", "acc_48h", "acc_72h", "acc_96h", "idade_min", "leitura_em"]`
    - `leituras`: array de linhas (apenas estações com leitura válida `<= 75 min` nas 27 UFs; valores ausentes/traço `"-"` serializados estritamente como `null`, nunca `0`)
    - `ufs_falhas`: lista de UFs que falharam no tick (Fail-Fast explícito)
  - `radar_por_pico`: mapa `pico_id -> ObservacaoRadarPicoR2`
  - `bolhas_incendio_resumo`: contagem + lista compacta de focos ativos (`lat`, `lon`, `frp_mw`, `confianca`) no Brasil.
- **`CatalogoPontosDiaR2`**:
  - `versao_schema`: `2`, `data_utc`, `gerado_em`, `escopo`: `"publico" | "calibracao"`
  - `pontos`: array de `{ id, tipo, rotulo?, uf?, latitude, longitude, altitude_m, estacao_cemaden_id?, estacao_inmet_codigo?, celulas_por_fonte: Record<string, string>, escopo_por_fonte?: Record<string, "publico" | "calibracao"> }` (onde `escopo_por_fonte` é preenchido nos pontos de `escopo: "calibracao"` indicando em qual prefixo/pacote a célula daquela fonte foi gravada no dia).
- **`IndiceTarArquivoFrio`**:
  ```yaml
  IndiceTarArquivoFrio:
    type: object
    required: [versao_schema, data_utc, gerado_em, pacotes]
    properties:
      versao_schema:
        type: integer
        const: 2
      data_utc:
        type: string # YYYY-MM-DD
      gerado_em:
        type: string # ISO-8601 UTC
      pacotes:
        type: object # chaves: previsoes | observacoes | calibracao
        additionalProperties:
          type: object
          required: [drive_file_id, nome_arquivo, tamanho_bytes, sha256, entradas]
          properties:
            drive_file_id: { type: string }
            nome_arquivo: { type: string }
            tamanho_bytes: { type: integer }
            sha256: { type: string } # sha256Checksum retornado pela Google Drive API v3
            entradas:
              type: array
              items:
                type: object
                required: [caminho, offset_dados, tamanho_bytes]
                properties:
                  caminho: { type: string }
                  offset_dados: { type: integer } # byte exato do início do conteúdo (após header TAR POSIX ustar de 512B)
                  tamanho_bytes: { type: integer }
  ```

---

## 2. Grade Nativa por Modelo e Correção de Altitude SRTM

### 2.1 Tabela declarativa em `registro_fontes_clima.ts`

Cada fonte de previsão passa a declarar `gradeDeduplicacaoGraus`:

| `fonte_id` | Modelo / API | Resolução física no Brasil | `gradeDeduplicacaoGraus` | Horizonte máximo (Data Lake) | Células estimadas em 550 pontos |
| :--- | :--- | :--- | :---: | :---: | :---: |
| **`open_meteo_ecmwf_ifs`** | `ecmwf_ifs` *(upgrade de `ecmwf_ifs025`!)* | ~9 km (`O1280` interpolado `0,09°`) | **`0.09`** | `360 h` | ~150–175 |
| **`open_meteo_ukmo`** | `ukmo_global_deterministic_10km` | ~10 km | **`0.09`** | `168 h` | ~150–175 |
| **`met_norway`** | `locationforecast/2.0/complete` (ECMWF HRES) | ~9 km | **`0.09`** | ~`223 h` | ~150–175 |
| **`weathernext_3`** | BigQuery `weathernext_3_0_0_0p1deg` | ~11 km (`0,1°` exato) | **`0.10`** | `360 h` / `48 h` | ~140–170 |
| **`open_meteo_icon`** | `icon_global` | ~13 km (`0,125°`) | **`0.125`** | `180 h` | ~120–145 |
| **`open_meteo_gfs`** | `gfs_seamless` (`gfs_global` no BR) | ~13–25 km *(conservador em `0,125°`)* | **`0.125`** | `384 h` | ~120–145 |
| **`open_meteo_gem`** | `gem_global` | ~15 km (`0,15°`) | **`0.15`** | `240 h` | ~105–130 |
| **`open_meteo_ecmwf_aifs`** | `ecmwf_aifs025_single` | ~28 km (`0,25°`) | **`0.25`** | `360 h` | ~70–95 |

### 2.2 Fórmula determinística de `celula_id` e ajuste de altitude local

- **Normalização de coordenada por grade:**
  - `arredondarNaGrade(valor, passo) = Math.round(valor / passo) * passo` (eliminando `-0`).
  - Formato canônico da chave: `g{passo}:{lat},{lon}` (com 3 casas decimais para `0.09`/`0.125`/`0.15`, e 1 casa decimal para `0.10` compatível com o `MULTIPOINT` do BigQuery, ou formato unificado `toFixed(3)` mantendo literal `1 casa` no SQL `MULTIPOINT` do WeatherNext 3).
- **Correção local de temperatura e ponto de orvalho no app (`dinamico.arestaclimb.com`):**
  - Quando a célula é consultada nos coletores Open-Meteo e MET Norway, registramos `altitude_modelo_m` (retornada pela própria API da célula ou altitude média SRTM da célula).
  - Na montagem de cada `PrevisaoPicoDetalhada` em `montador_dinamico_protobuf.ts`, se `pico.altitude_m != null` e `serie.altitude_modelo_m != null`:
    - `deltaC = -0.0065 * (pico.altitude_m - serie.altitude_modelo_m)`
    - Aplica-se `deltaC` em `temp_c` e `ponto_orvalho_c` (garantindo `ponto_orvalho_c <= temp_c` e clamp de precipitação `>= 0` para eliminar ruído numérico negativo de modelos de IA como `-0,09 mm`).
  - No **Data Lake (R2 Privado)**, gravam-se os valores **brutos da célula** sem alteração sintética (junto com `altitude_modelo_m` e o catálogo de `altitude_m` SRTM de cada pico), preservando 100% da fidelidade científica.

---

## 3. Modelagem SQL e RLS no Supabase (`aresta_backend/supabase/migrations/`)

### 3.1 Tabela `public.estado_celulas_clima` (substitui `estado_orquestrador_clima.estado_picos`)

Armazena apenas o estado quente de **`120 h`** dos **7 modelos públicos** para montagem do `dinamico.arestaclimb.com` (nunca armazena `weathernext_3` nem pontos privados):

```sql
CREATE TABLE public.estado_celulas_clima (
    fonte_id TEXT NOT NULL,
    celula_id TEXT NOT NULL,
    grade_graus DOUBLE PRECISION NOT NULL,
    latitude_celula DOUBLE PRECISION NOT NULL,
    longitude_celula DOUBLE PRECISION NOT NULL,
    altitude_modelo_m DOUBLE PRECISION,
    rodada_modelo_utc TEXT,
    atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    serie_120h JSONB NOT NULL,
    PRIMARY KEY (fonte_id, celula_id)
);
```

- **RLS:** habilitada sem políticas públicas (`REVOKE ALL` para `PUBLIC, anon, authenticated`; acesso exclusivo de `service_role`).
- **Metadados leves por pico:** os checksums publicados (`checksum_sha256_previsao_publicado`) e alertas INMET ativos por pico permanecem leves (`~150 bytes/pico` → ~`75 KB` para 500 picos) em `estado_orquestrador_clima` (removendo a coluna pesada `estado_picos` ou reduzindo-a exclusivamente a metadados leves sem séries horárias).
- **RPC de atualização em lote (`upsert_estado_celulas_clima`):** recebe apenas as células da 1 fonte executada no tick e faz `INSERT ... ON CONFLICT (fonte_id, celula_id) DO UPDATE`, além de limpeza periódica de células órfãs (picos removidos do catálogo).
- **Remoção do buffer monolítico:** após a execução bem-sucedida da migração *one-off* dos dias `v1` e confirmação de 48h estáveis em `v2`, uma migração de limpeza remove `public.buffer_historico_clima_diario` e suas RPCs (`acumular_buffer_historico_clima_diario`, `remover_buffer_historico_clima_diario`).

### 3.2 Tabela `public.pontos_calibracao_privados`

```sql
CREATE TABLE public.pontos_calibracao_privados (
    ponto_id TEXT PRIMARY KEY,
    rotulo TEXT NOT NULL,
    tipo TEXT NOT NULL CHECK (tipo IN ('estacao_cemaden', 'estacao_inmet', 'residencia_camera')),
    uf TEXT NOT NULL,
    latitude DOUBLE PRECISION NOT NULL CHECK (latitude BETWEEN -90 AND 90),
    longitude DOUBLE PRECISION NOT NULL CHECK (longitude BETWEEN -180 AND 180),
    altitude_m DOUBLE PRECISION,
    estacao_cemaden_id INTEGER,
    estacao_inmet_codigo TEXT,
    ativo BOOLEAN NOT NULL DEFAULT true,
    observacoes TEXT,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

- **RLS:** habilitada; acesso estritamente restrito a `service_role`.
- **Proibição de segredo/endereço em Git:** endereços residenciais (`tipo = 'residencia_camera'`) **jamais** são incluídos em migrations ou arquivos versionados — são inseridos diretamente no painel do Supabase em produção. Apenas estações públicas oficiais (CEMADEN/INMET) podem constar em scripts de *seed* opcionais.

---

## 4. Catálogo Inicial Recomendado de Estações Públicas de Calibração

Validado ao vivo em `23/12/2026` (`311_24.json` + `getJson2.php` em 20 UFs + `apitempo.inmet.gov.br/estacoes/T`), priorizando estações **vivas hoje**, nova geração **`G2-*`**, clusters com vizinhos vivos `< 5 km` e pares colados em estações **INMET** (validação tripla):

### 4.1 Foco MG Central (15 estações CEMADEN + 3 pares INMET bônus)

| `ponto_id` sugerido | Município / Estação | Tipo | ID CEMADEN | Par INMET próximo |
| :--- | :--- | :---: | :---: | :--- |
| `cal_mg_santa_luzia_carreira` | Santa Luzia — Carreira Comprida | G1 | `9410` | `A521` (`17,2 km`) |
| `cal_mg_sjdr_tijuco2` | São João del-Rei — Tijuco2 | G1 | `3790` | **`A514` (`4,6 km`)** |
| `cal_mg_caete_cidade_jardim` | Caeté — Cidade Jardim | G1 | `6219` | `A572` (`31,4 km`) |
| `cal_mg_betim_chacara` | Betim — Chácara | G1 | `4137` | `A535` (`24,2 km`) |
| `cal_mg_cmd_centro` | Conceição do Mato Dentro — Centro | G1 | `7170` | `A533` (`57,8 km`) |
| `cal_mg_sete_lagoas_g2` | Sete Lagoas — `G2-316720202A` | **G2** | `19562` | **`A569` (`7,7 km`)** |
| `cal_mg_mariana_rosario` | Mariana — Rosário | G1 | `4148` | `A513` (`40,1 km`) |
| `cal_mg_ouro_preto_melo_franco` | Ouro Preto — Rodovia Melo Franco | G1 | `4161` | `A513` (`32,3 km`) |
| `cal_mg_matozinhos_g2` | Matozinhos — `G2-314110803A` | **G2** | `19445` | `A569` (`17,9 km`) |
| `cal_mg_sabara_ravena` | Sabará — Ravena | G1 | `6211` | `A521` (`24,7 km`) |
| `cal_mg_barao_cocais_g2` | Barão de Cocais — `G2-310540003A` | **G2** | `19285` | `A572` (`47,6 km`) |
| `cal_mg_igarape_g2` | Igarapé — `G2-313010103A` | **G2** | `19397` | `A535` (`22,6 km`) |
| `cal_mg_ferros_g2` | Ferros — `G2-312590301A` | **G2** | `19377` | `A533` (`48,9 km`) |
| `cal_mg_formiga_g2` | Formiga — `G2-312610903A` *(polo Arcos)* | **G2** | `17272` | **`A524` (`1,1 km`)** |
| `cal_mg_jaboticatubas_centro` | Jaboticatubas — Centro *(polo Serra do Cipó)* | G1 | `9353` | `A569` (`45,4 km`) |
| `cal_mg_florestal_g2_inmet` *(bônus)* | Florestal — `G2-312600003A` | **G2** | `19381` | **`A535` (`1,2 km`)** |
| `cal_mg_bh_jaragua_inmet` *(bônus)* | Belo Horizonte — AC Jaraguá | G1 | `3168` | **`A521` (`3,8 km`)** |
| `cal_mg_diamantina_inmet` *(bônus)* | Diamantina — Estação INMET `A537` *(polo Diamaboulder)* | INMET | — | **`A537` (`0,0 km`)** |

### 4.2 Distribuição Nacional Proporcional (~32 estações vivas nos grandes polos)

- **RJ (6):** Teresópolis PARNASO (`13822`), Petrópolis Bingen (`13817`), Três Picos/Vieira2 (`3349`), Rio CIEP (`7597`), Itatiaia (`7553`), Maricá/Itaipuaçu (`3717`).
- **ES + Leste MG (7):** Vitória Romão (`4299`), Colatina (`3136`), Venda Nova/Pedra Azul (`9796`), Castelo Pouso Alto (`6181`), São Gabriel da Palha `G2` (`17338`), Gov. Valadares (`7180`), Frei Gaspar/Teófilo Otoni (`9337`).
- **Sul MG (2):** Campos do Jordão/Baú (`6692`), Águas da Prata `G2`/Poços (`17408`).
- **SP (5):** Pedra Bela (`8154`), Botucatu `G2` (`19784`), Analândia (`8121`), Ubatuba (`3512`), Mairiporã/Cantareira (`7075`).
- **Sul PR/SC/RS (6):** Urubici (`6284`), Florianópolis Campeche (`6291`), Morretes/Marumbi (`6356`), Rio Branco do Sul (`6377`), Caxias do Sul `G2` (`17784`), São Sepé `G2` (`17062`).
- **Nordeste (4):** Remígio/Araruna (`8379`), Gravatá `G2` (`17208`), Itabaiana `G2` (`17234`), Itatira `G2` (`18710`), Barro Alto/BA (`7947`).
- **Centro-Oeste e Norte (4):** Pirenópolis (`6779`), Bonito `G2` (`17400`), Chapada dos Guimarães (`7889`), Presidente Figueiredo (`9726`).
- **Residências privadas (2–3):** cadastradas manualmente direto no Supabase Dashboard com `tipo = 'residencia_camera'`.

---

## 5. Camada Fria no Google Drive e Sincronização Diária do INMET (GitHub Actions)

### 5.1 Autenticação OAuth 2.0 no Google Drive (`drive.file` em modo `In Production`)

- **Projeto GCP:** reutilizar `app-escalada-croquis` habilitando a **Google Drive API**.
- **Tela de Consentimento OAuth:** configurar como **External**, publicar em modo **`In Production`** (não exige processo de verificação de marca do Google para uso pessoal `< 100` usuários; basta clicar em *Avançado -> Ir para o app* na autorização única inicial) para eliminar a expiração automática de 7 dias do modo *Testing*.
- **Escopo mínimo:** `https://www.googleapis.com/auth/drive.file`.
- **Criação da pasta raiz (evitando `HTTP 404` do `drive.file`):** como o escopo `drive.file` só enxerga arquivos e pastas criados pelo próprio aplicativo, o script inicial de configuração cria automaticamente a pasta raiz `aresta-clima-historico` na raiz do *Meu Drive* e imprime seu `GOOGLE_DRIVE_PASTA_RAIZ_ID`. Depois disso, o usuário pode mover essa pasta livremente para qualquer subpasta no Google Drive sem alterar o ID nem quebrar o acesso!
- **Secrets no GitHub Actions (`aresta_backend`):** `GOOGLE_DRIVE_CLIENT_ID`, `GOOGLE_DRIVE_CLIENT_SECRET`, `GOOGLE_DRIVE_REFRESH_TOKEN`, `GOOGLE_DRIVE_PASTA_RAIZ_ID`, além das credenciais já existentes do R2 Privado e `SENTRY_DSN`.

### 5.2 Workflow 1: `arquivar-datalake-google-drive.yml` (diário às `06:00 UTC`)

1. Lista todos os dias `data_utc <= hoje - 14 dias` presentes sob `v2/` no R2 Privado (mantendo janela quente de `14 dias` no R2 e preservando sempre `v2/meta/` intacto).
2. Para cada dia elegível, agrupa os micro-arquivos `.json.gz` em até 3 pacotes `.tar` (formato POSIX ustar, bloco de cabeçalho de `512 bytes`, conteúdo alinhado em múltiplos de `512 bytes`, sem dupla compressão sobre os `.json.gz`), registrando durante a montagem a lista exata `{ caminho, offset_dados, tamanho_bytes }` de cada membro (onde `offset_dados` aponta para o 1º byte de dados logo após o header TAR de `512 bytes`):
   - `aresta-clima-historico/v2/ano=AAAA/mes=MM/previsoes_AAAA-MM-DD.tar`
   - `aresta-clima-historico/v2/ano=AAAA/mes=MM/observacoes_AAAA-MM-DD.tar`
   - `aresta-clima-historico/v2/ano=AAAA/mes=MM/calibracao_AAAA-MM-DD.tar`
3. Calcula o `SHA-256` local de cada `.tar`, realiza *resumable upload* na Google Drive API v3 (idempotente: se o arquivo já existir com o mesmo `SHA-256`, não duplica) e solicita explicitamente `fields=id,name,sha256Checksum` na resposta do Drive.
4. Monta o mini-índice **`IndiceTarArquivoFrio`** (`indice_AAAA-MM-DD.json`, ~`5–8 KB`, contendo `drive_file_id`, `sha256` e `entradas` de cada pacote `.tar` do dia) e grava-o em **dois locais**:
   - No Google Drive junto à pasta do mês (`aresta-clima-historico/v2/ano=AAAA/mes=MM/indice_AAAA-MM-DD.json`), validando também o `sha256Checksum` retornado pelo Drive; e
   - Uma cópia leve de catálogo no R2 Privado (`v2/meta/indices_frio/ano=AAAA/mes=MM/indice_AAAA-MM-DD.json`, `< 3 MB/ano`, fora do expurgo de 14 dias) para listagem instantânea e leitura parcial via HTTP `Range` pelo Painel Aresta sem precisar de *backfill*.
5. **Validação Fail-Fast:** verifica `resposta.sha256Checksum === sha256Local` para **todos** os pacotes `.tar` e para o `indice_AAAA-MM-DD.json` no Drive, além do `HTTP 200` na cópia em `v2/meta/indices_frio/`. Se qualquer validação falhar, se `sha256Checksum` vier ausente ou ocorrer erro HTTP/OAuth, **aborta a deleção no R2**, envia evento de erro ao Sentry e encerra com código de falha.
6. Somente após confirmação integral de `SHA-256` de todos os artefatos do dia, remove os micro-arquivos brutos daquele dia do R2 Privado (preservando `v2/meta/`) e atualiza `v2/meta/estado_arquivamento_frio.json`.

### 5.3 Workflow 2: `sincronizar-inmet-historico.yml` (diário às `07:00 UTC` — ping 24h)

1. Consulta via `HEAD` a URL oficial `https://portal.inmet.gov.br/uploads/dadoshistoricos/{ano}.zip` (ano corrente; e também `{ano - 1}.zip` durante janeiro/fevereiro para capturar o fechamento de dezembro).
2. Compara `Last-Modified` + `Content-Length` + `ETag` com `v2/meta/estado_arquivamento_frio.json`.
3. Se inalterado: encerra com sucesso em ~2 segundos sem baixar nada.
4. Se alterado: baixa o ZIP (~`90 MB`), calcula `SHA-256`, sobe para `aresta-clima-historico/inmet/ano=AAAA/inmet_AAAA_AAAAMMDD.zip` no Google Drive, confirma `sha256Checksum` (`fields=id,name,sha256Checksum`), e persiste o novo estado no R2 Privado. Qualquer falha HTTP (`!= 200`) reporta ao Sentry.

---

## 6. Orçamento de Cotas e Escala (`32` vs. `500` Picos + `~55` Calibração)

| Recurso | Limite gratuito | Hoje (`32` picos + `~55` cal.) | Horizonte 6 meses (`500` picos + `~55` cal.) | Margem |
| :--- | :--- | :--- | :--- | :---: |
| **R2 Privado — Escritas (Class A)** | `1.000.000` / mês | ~`13.400` / mês | ~`13.400` / mês *(1 arquivo por rodada/tick!)* | **98,7% livre** |
| **R2 Privado — Armazenamento** | `10 GB` | ~`0,3 GB` (janela 14 d) | ~`1,2–1,6 GB` (janela 14 d; resto no Drive) | **84% livre** |
| **Google Drive — Armazenamento** | `28 TB` livres | ~`0,6 GB` / mês | ~`2,5–3,0 GB` / mês (~`36 GB`/ano) | **99,8% livre** |
| **Google Drive — Upload API** | `750 GB` / dia | ~`20 MB` / dia | ~`100 MB` / dia + `90 MB`/mês INMET | **99,98% livre** |
| **Supabase Postgres — Banco** | `500 MB` | ~`1,5 MB` (`estado_celulas_clima`) | ~`4–5 MB` (`~950` linhas por modelo/célula) | **99% livre** |
| **Open-Meteo — Reqs ponderadas/dia** | `10.000` / dia | ~`1.800` / dia | ~`3.600–4.300` / dia *(com grade por modelo!)* | **57–64% livre** |
| **Google BigQuery — WeatherNext 3** | `1 TiB` / mês | ~`600 GB` / mês | ~`600 GB` / mês *(cobrança por partição, não por ponto)* | **40% livre** |
| **MET Norway — GETs/dia** | Uso justo + `304` | ~`75` células × `4`/dia | ~`165` células × `4`/dia (maioria `HTTP 304`) | Saudável |

---

## 7. Script de Migração *One-Off* (`v1` → `v2`)

Executado uma única vez (`migrar_datalake_v1_para_v2.ts`, com suporte a `--dry-run`, idempotente e validado por testes unitários):

1. **Listagem:** lista todos os objetos `v1/previsoes/ano=.../*.json.gz` e `v1/observacoes/ano=.../*.json.gz` no bucket `aresta-clima-historico`.
2. **Backup intacto no Google Drive:** antes de qualquer modificação, envia cópia íntegra dos arquivos `v1` originais para `aresta-clima-historico/backup_v1/` e valida o `sha256Checksum` devolvido pelo Drive.
3. **Conversão para `v2`:** para cada data UTC encontrada:
   - Gera `v2/catalogo/.../catalogo_picos_{data}.json.gz` a partir de `picos_coordenadas`, computando `celulas_por_fonte` pela grade nativa de cada modelo;
   - Para cada rodada em `previsoes_{data}.json.gz`, agrupa `previsoes_por_pico` em `previsoes_por_celula` (mantendo 100% das séries e marcando `migrado_de_v1: true`) e grava `v2/previsoes/.../{fonte_id}_{ts}.json.gz`;
   - Para `observacoes_{data}.json.gz`, grava os quadros PARDIG em `v2/observacoes/pardig/...`, avisos INMET em `v2/observacoes/inmet_avisos/...` e ticks em `v2/observacoes/tempo_real/...` (com `migrado_de_v1: true`, preservando as estações CEMADEN originais do `v1`).
4. **Auditoria de integridade:** compara contagem de rodadas por fonte, contagem de ticks, quadros PARDIG e avisos entre `v1` e `v2`; aborta em qualquer divergência.
5. **Corte limpo:** apenas com backup no Drive e auditoria 100% aprovados, remove os objetos `v1/` do R2 Privado (e o workflow do Drive absorve os dias `> 14d` normalmente).

---

## 8. Gancho para Extensões Futuras Documentadas

### 8.1 Pipeline offline de confiabilidade e limpeza de estações (janelas móveis)
Após 15–30 dias de coleta em `v2`, um pipeline offline (Python/DuckDB no Colab ou local) avaliará cada estação CEMADEN em janela móvel de 30–60 dias sobre 5 sinais: (1) *uptime* `>= 85%`, (2) detecção de falso zero por entupimento comparando contra vizinhos `< 10 km`, RainViewer, PARDIG e INMET, (3) remoção de *spikes* elétricos absurdos, (4) viés sistemático de volume e (5) correlação espacial — produzindo um catálogo versionado (`APROVADA` / `QUARENTENA` / `REPROVADA`) que entra/sai automaticamente conforme manutenção da rede e permite gerar relatórios técnicos para a Defesa Civil.

### 8.2 Umidade do solo das estações CEMADEN Acqua (API PED)
Assim que o token gratuito da Plataforma de Entrega de Dados (`https://sws.cemaden.gov.br/PED/rest/`) for emitido, o novo formato `v2` permite adicionar o prefixo aditivo `v2/observacoes/cemaden_acqua/` sem alterar nenhum contrato existente, coletando os sensores de umidade do solo (10 cm e 20 cm) das `476` estações Acqua.
