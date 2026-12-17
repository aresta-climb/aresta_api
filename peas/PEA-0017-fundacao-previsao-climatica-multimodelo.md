# PEA-0017: Fundação de Dados Dinâmicos, Previsão Climática Multimodelo e Data Lake Histórico (R2)

- **PEA**: PEA-0017
- **Status**: Em Revisão
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-16
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app

## 1. Resumo

Estabelece a fundação de coleta, contratos binários, entrega em borda (`dinamico.arestaclimb.com`) e arquivamento histórico privado no Cloudflare R2 para previsões climáticas multimodelo (5 dias, hora a hora, em 7 modelos abertos), alertas oficiais do INMET e observações físicas unificadas (CEMADEN, RainViewer e PARDIG). Na mesma entrega, migra o transporte do estado climático ao vivo (`estado_clima_picos`) do Supabase para o novo índice dinâmico em Protobuf no Cloudflare R2 em corte limpo, preparando toda a base de dados e validação científica antes da construção da futura interface de previsão no aplicativo.

## 2. Problema e Motivação

1. **Decisão de escalada depende de consenso entre múltiplos modelos**: pancadas convectivas tropicais no Brasil apresentam alta divergência entre modelos meteorológicos individuais (em validação real em Minas Gerais, modelos de referência oscilaram entre `0 mm` e `14 mm` para o mesmo dia). Hoje o escalador precisa consultar manualmente diversos portais antes de viajar para o pico.
2. **Ausência de histórico bruto para validação científica**: a página `PaginaEstatisticasClima` no aplicativo permanece sem índices de precisão por falta de um histórico reproduzível e auditável que permita comparar previsões emitidas de 1 a 5 dias antes contra observações reais (pluviômetros, radar e satélite) em cada pico.
3. **Custo de egress no Supabase ao escalar previsões por pico**: servir previsões horárias detalhadas de múltiplos modelos diretamente pelo Supabase Postgres esbarra no teto gratuito de `5 GB/mês` de egress conforme o catálogo e a base de escaladores crescem. Centralizar a entrega quente em arquivos Protobuf estáticos no Cloudflare R2 (`dinamico.arestaclimb.com`, egress gratuito ilimitado e cache na CDN) resolve a escala sem custo adicional.
4. **Harmonia com a PEA-0015**: com a remoção do Open-Meteo do histórico observado de chuva e da malha de vento do globo pela `PEA-0015`, o histórico passado permanece 100% observado e a cota gratuita do Open-Meteo (`10.000` chamadas/dia) fica livre para uso exclusivo em previsões futuras multimodelo (~`717` chamadas/dia para 32 picos, ou ~`7,2%` da cota).

## 3. Experiência do Usuário e Operação Offline

- **Escopo sem telas novas nesta entrega**: a interface atual do `aresta_app` (Globo 3D, selos de condição hídrica e histórico observado de 14 dias da `PEA-0015`) permanece visualmente inalterada; apenas o transporte de rede do estado ao vivo passa a consumir `dinamico.arestaclimb.com/v1/indice.binarypb` com `ETag`/`If-None-Match` (`HTTP 304 Not Modified`), mantendo a operação 100% offline com o último snapshot salvo em disco e exibindo a data/hora explícita da última atualização quando não houver sinal.
- **Preparação para a futura experiência de previsão (próxima PEA)**: o contrato já espelha o padrão comprovado dos croquis — um índice leve global (`v1/indice.binarypb`, contendo estado ao vivo + resumo diário de 5 dias por pico + alertas INMET + `checksum_sha256_previsao`) e um arquivo detalhado por pico (`v1/picos/{pico_id}/previsao.binarypb`), permitindo sincronização sob demanda ao abrir um pico online e atualização automática dos picos baixados offline.
- **Zero dados inventados e separação entre observado e previsto**: variáveis ausentes em uma fonte são mantidas explicitamente nulas (`null` / ausentes no Protobuf), todos os modelos operam com pesos iguais até existir validação estatística auditável por pico e nenhuma previsão numérica contamina o histórico de chuva observada instituído pela `PEA-0015`.

## 4. Fora de Escopo

- Nova interface de previsão no `aresta_app` (card de previsão no Hub do Pico, tela detalhada de consenso e comparador modelo a modelo estilo Windy, filtros/ordenação climática na aba `Explorar`) — objeto da próxima PEA de produto (Camada 1).
- Calibração automática de pesos por pico (`pesos_por_pico`) e publicação de notas de precisão no aplicativo (YAGNI até acumular histórico suficiente no R2).
- Integração de webcams (Windy Webcams — baixa cobertura nos picos atuais — e Clima ao Vivo — dependente de parceria institucional futura).
- Google Maps Platform Weather API (Termos de Serviço exigem exclusão de previsões horárias após 1 hora, inviabilizando arquivamento para validação de 1 a 5 dias).
- Google DeepMind WeatherNext 3 (aguardando aprovação de allowlist no Google Cloud; será plugado futuramente no registro declarativo de fontes).
- Estações Automáticas do INMET (API sob token institucional), SONDA/INPE, Weather Underground (PWS), Open-Meteo Air Quality e modelos globais adicionais além dos 7 selecionados.
- Migração de `snapshots_altimetria_picos`, `snapshots_malha_viaria_picos` e `historico_chuva_picos` do Supabase.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

## 5. Impacto em Contratos e Repositórios

- **Contratos `aresta_api`**:
  - **Novo `proto/dinamico.proto`** (compilado para Dart, Python e TypeScript):
    - `IndiceDinamico` (`v1/indice.binarypb`): `gerado_em`, estado ao vivo do globo (alinhado ao schema observado da `PEA-0015`: `bolhas_chuva` com deslocamento por radar, `bolhas_incendio`, `chuva_24h_por_pico`, `picos_sob_radar` e `saude_fontes`) e mapa/lista de `ResumoDinamicoPico` com `pico_id`, `checksum_sha256_previsao`, `atualizado_em`, `alerta_inmet_maximo` (`NENHUM` | `PERIGO_POTENCIAL` | `PERIGO` | `GRANDE_PERIGO`) e resumo diário pré-calculado de 5 dias (`data_local`, `modelos_com_chuva`, `total_modelos`, `chuva_min_mm`, `chuva_mediana_mm`, `chuva_max_mm`, `temp_min_c`, `temp_max_c`, usando limiar objetivo de voto de chuva `>= 1,0 mm/dia`).
    - `PrevisaoPicoDetalhada` (`v1/picos/{pico_id}/previsao.binarypb`): `pico_id`, `gerado_em`, lista de alertas oficiais ativos do INMET aplicáveis ao pico (`AlertaOficialInmet`) e lista de `SeriePrevisaoFonte` em formato colunar em UTC (`fonte_id`, `nome_fonte`, `coletado_em`, `rodada_modelo_utc`, `inicio_utc`, `passo_horas = 1`, `horizonte_horas = 120`, `resolucao_nativa_horas` e vetores paralelos opcionais para `temp_c`, `ponto_orvalho_c`, `umidade_pct`, `chuva_mm`, `prob_chuva_pct`, `vento_kmh`, `rajada_kmh`, `vento_dir_graus`, `radiacao_solar_wm2`, `codigo_wmo`, `indice_uv`, `indice_uv_ceu_limpo`, `neblina_pct`). Não inclui consenso horário pré-calculado para manter o artefato leve e permitir ocultação dinâmica de modelos na futura UI.
  - **Evolução de `src/gerador_proto_ts.py`**: adiciona `EscritorWire` e geração determinística de serializadores `codificar<Mensagem>()` em TypeScript sem dependências externas, habilitando o `aresta_backend` (Deno) a emitir `.binarypb` diretamente a partir dos contratos canônicos.
  - **Novo `openapi/clima_dinamico.yaml`** (compilado para TS, Python e Dart): registra o servidor canônico `https://dinamico.arestaclimb.com`, as rotas `/v1/indice.binarypb` e `/v1/picos/{pico_id}/previsao.binarypb` e os schemas versionados (`versao_schema: 1`) dos arquivos históricos `.json.gz` do Data Lake no R2 (`ArquivoDiarioPrevisoesR2` e `ArquivoDiarioObservacoesR2`), garantindo tipagem compartilhada entre a coleta em TypeScript e futuros pipelines de análise/hindcast em Python.
  - **Evolução de `openapi/clima.yaml`**: remoção das rotas e schemas de `estado_clima_picos` em corte limpo após a publicação da versão compatível do `aresta_app`, mantendo `snapshots_altimetria_picos`, `snapshots_malha_viaria_picos`, `historico_chuva_picos` (`PEA-0015`) e a Edge Function `sincronizar-clima-picos`.
- **`aresta_backend`** (exclusivamente `supabase/` e `cloudflare/`):
  - **Migration SQL (`supabase/migrations/`)**: cria duas tabelas internas **estritamente privadas** (RLS habilitado sem policy pública; acesso exclusivo `service_role`):
    1. `estado_orquestrador_clima` (~`1,5 MB` fixos): armazena metadados de agendamento (`ultima_atualizacao_por_fonte`, `ultimo_quadro_pardig_utc`, `saude_fontes`) e as últimas séries vigentes por pico para permitir mesclagem incremental quando apenas uma fonte atualiza no tick.
    2. `buffer_historico_clima_diario` (`< 5 MB/dia`): acumula por `data_utc` as rodadas de previsão coletadas e os ticks observacionais (CEMADEN, RainViewer e PARDIG) até o flush diário confirmado no R2.
    - Remoção posterior da tabela `estado_clima_picos` e da RPC `rotacionar_estado_clima_picos` após a adoção do novo cliente do app.
  - **Orquestrador único `supabase/functions/sincronizar-clima-picos/`**:
    - Evolui para um **registro declarativo unificado de fontes** tipado em 4 categorias (`MEDICAO_TEMPO_REAL`, `MEDICAO_COM_ATRASO`, `PREVISAO`, `ALERTA_OFICIAL`), com margens anti-drift (`9m / 28m / 58m / 358m / 718m`) e escalonamento por slot de 10 minutos (`:03, :13, :23, :33, :43, :53`).
    - Fontes integradas na v1 (1 consulta individual por pico, sem agrupamento geográfico):
      - `MEDICAO_TEMPO_REAL`: `rainviewer` (radar Doppler), `cemaden` (pluviômetros) e `nasa_firms_inpe` (incêndios), preservando integralmente o fechamento diário observado de 14 dias da `PEA-0015`.
      - `MEDICAO_COM_ATRASO`: `pardig` (Google DeepMind PARDIG-NRT público em `gs://pardig_1/NRT/zarr/2026_to_present/`, Zarr v3 comprimido em `zstd`, processamento **sequencial** limitado a no máximo **2 quadros por tick** para manter pico de RAM em ~`30 MB` e CPU em ~`150–300 ms`).
      - `PREVISAO`: 6 modelos via Open-Meteo (`ecmwf_ifs025`, `ecmwf_aifs025_single`, `gfs_seamless` incluindo `uv_index`, `icon_global`, `ukmo_global_deterministic_10km` a cada `358 min`, e `gem_global` a cada `718 min`, 10 variáveis de escalada, ~`717 calls/dia`) + `met_norway` (`locationforecast/2.0/complete` a cada `358 min` com `Expires`/`If-Modified-Since` → `HTTP 304`, trazendo `ultraviolet_index_clear_sky`, `dew_point_temperature` e `fog_area_fraction`).
      - `ALERTA_OFICIAL`: `inmet_avisos` (`apiprevmet3.inmet.gov.br/avisos/ativos` a cada `28 min`, cruzando polígonos GeoJSON com `pontoEmPoligono`).
    - Publicação direta via S3 `PutObject` assinado com SigV4 (Web Crypto nativo do Deno) para dois buckets R2 isolados:
      1. **Bucket público `aresta-dinamico`** (`https://dinamico.arestaclimb.com`, `Cache-Control: public, max-age=300`): grava `v1/indice.binarypb` a cada tick de tempo real e grava `v1/picos/{pico_id}/previsao.binarypb` somente quando o `checksum_sha256_previsao` do pico mudar.
      2. **Bucket privado `aresta-clima-historico`**: consolida e comprime em `.json.gz` (`CompressionStream("gzip")` nativo do Deno) 1 vez por dia UTC dois arquivos imutáveis contendo também o snapshot das coordenadas vigentes dos picos:
         - `v1/previsoes/ano=AAAA/mes=MM/dia=DD/previsoes_AAAA-MM-DD.json.gz`
         - `v1/observacoes/ano=AAAA/mes=MM/dia=DD/observacoes_AAAA-MM-DD.json.gz`
- **`aresta_app`** (apenas transporte, sem UI nova):
  - Substitui a leitura PostgREST de `estado_clima_picos` em `cliente_clima_altimetria_supabase.dart` por cliente HTTP consumindo `dinamico.arestaclimb.com/v1/indice.binarypb` via `ClienteHttpAresta` (com `ETag`/`If-None-Match` e decodificação Protobuf em `Isolate.run`), mantendo altimetria, malha viária e histórico observado de 14 dias no Supabase e preservando 100% da UI e do cache atômico local (`ArmazenamentoClimaLocal`).

## 6. Fluxo de Dados e Arquitetura

```mermaid
flowchart TD
    Cron["pg_cron 10 min (slots :03..:53)"] --> Edge["Edge Function sincronizar-clima-picos (aresta_backend)"]
    Real["MEDICAO_TEMPO_REAL: RainViewer + CEMADEN + FIRMS/INPE"] --> Edge
    Atraso["MEDICAO_COM_ATRASO: PARDIG Zarr zstd (<= 2 quadros/tick)"] --> Edge
    Prev["PREVISAO: 6 modelos Open-Meteo + MET Norway /complete"] --> Edge
    Alerta["ALERTA_OFICIAL: INMET Avisos GeoJSON"] --> Edge

    Edge <--> Estado["Supabase Privado: estado_orquestrador_clima (~1,5 MB)"]
    Edge --> Buffer["Supabase Privado: buffer_historico_clima_diario (<5 MB/dia)"]
    Edge --> Hist14["Supabase Publico: historico_chuva_picos (PEA-0015 intacto)"]

    Edge -->|"Protobuf via SigV4 (indice + picos alterados)"| R2Hot["R2 Publico: aresta-dinamico (dinamico.arestaclimb.com)"]
    Buffer -->|"Flush diario 08:00-12:00 UTC (.json.gz)"| R2Cold["R2 Privado: aresta-clima-historico"]
    R2Cold -->|"HTTP 200 confirmado -> purga dia"| Buffer

    R2Hot -->|"GET ETag/304 (egress gratis)"| App["aresta_app: ClienteHttpAresta + Isolate.run"]
    Edge --> Sentry["Sentry: transicoes saude_fontes, guarda de orcamento e Sentry Crons"]
```

- **Política de flush diário e atraso do PARDIG**: o PARDIG-NRT publica quadros de 15 minutos com latência média de `~5–6 h`. O fechamento do dia UTC `D` dispara a partir das `08:00 UTC` do dia `D+1`: se o quadro `23:45Z` do PARDIG já foi coletado, o flush fecha imediatamente; caso contrário, o orquestrador aguarda até o teto rígido de **`12:00 UTC`** e fecha o arquivo imutável com o que houver, registrando `pardig_completo: false` no cabeçalho do arquivo e status `parcial` em `saude_fontes`.
- **Proteção contra falha do R2 privado**: o dia no `buffer_historico_clima_diario` só é apagado após `HTTP 200` confirmado do R2. Se o R2 ficar indisponível por múltiplos dias, o buffer retém até **7 dias pendentes** (~`30–35 MB`, bem abaixo dos `500 MB` do Supabase Free), mantendo alerta contínuo no Sentry; somente acima de 7 dias o dia mais antigo é purgado com erro crítico reportado ao Sentry para proteger a operação do banco de cadernetas.
- **Fail-Fast, limites de CPU (`2s`) e observabilidade no Sentry**:
  - Cada fonte possui backoff e registro isolados em `saude_fontes` (reportados nas transições via `reportarTransicoesSaudeSentry`); nenhuma falha de previsão derruba a coleta de tempo real ou gera valores sintéticos.
  - O orquestrador aplica guarda interna de orçamento (*soft deadline* de wall-clock e tempo de processamento) para encerrar novas coletas antes de um *hard-kill* do runtime (`504` / `WORKER_LIMIT`), enviando evento explícito ao Sentry antes de responder.
  - A Edge Function emite check-ins para **Sentry Crons** (`in_progress` → `ok`/`error`) para detectar automaticamente eventuais mortes abruptas de isolate por CPU/memória que impeçam o bloco `catch` de executar.
  - No `aresta_app`, erros HTTP definitivos ou quebras de contrato Protobuf são reportados via `AppLogger` com `StackTrace` completo, preservando o último cache em disco com idade explícita.
- **Orçamento de meio frame (`< 4 ms` / `< 8 ms`)**: `v1/indice.binarypb` (~`6–10 KB`) e `v1/picos/{pico_id}/previsao.binarypb` (~`8–12 KB`) são desserializados em `Isolate.run` (`< 0,5 ms` em Dart) e notificados de forma coalescida à UI.

## 7. Alternativas Descartadas e Riscos

**Alternativas descartadas**
- **Fundir o clima dentro do `v4/indice.binarypb` dos croquis**: descartado por introduzir *race condition* (*Lost Update*) entre dois escritores independentes (GitHub Actions Python do `aresta_db` e Edge Function TypeScript do `aresta_backend`), duplicar a lógica de fusão em duas linguagens, exigir permissão de escrita no bucket `aresta` dos croquis (violando menor privilégio) e acoplar atualizações frequentes de clima ao `SyncService` de croquis (`1.651` linhas com travas de mapa aberto e toasts).
- **Servir previsões via Supabase Postgres, PowerSync ou Cloudflare D1 Delta Sync**: descartado porque o Supabase Free limita egress a `5 GB/mês`, o PowerSync exige autenticação de usuário e replica pelo WAL do Postgres (reservado estritamente a `perfis` e `cadenas`) e o Cloudflare D1 Free limita `100.000 row writes/dia` (insuficiente para séries horárias multimodelo).
- **Usar Protobuf no Data Lake histórico do R2**: descartado em favor de `.json.gz` tipado via OpenAPI 3.1 (`versao_schema: 1`), que evita custo de CPU re-encodando lotes diários em Protobuf na Edge Function e permite consulta direta por DuckDB/Python sem compilar `.proto`.
- **Google Maps Platform Weather API e Windy Point Forecast API**: descartados por restrições contratuais/técnicas — os Termos do Google exigem deletar previsões horárias após `1 hora` (mesmo em armazenamento privado), e o plano gratuito da Windy Forecast embaralha dados propositalmente (com o Pro custando `990 €/ano` sem ECMWF).
- **Agrupamento geográfico de picos em polos**: descartado por reduzir apenas de 32 para ~27 consultas (economia marginal) ao custo de perder precisão altimétrica e aumentar complexidade.
- **Webcams (Windy / Clima ao Vivo), SONDA/INPE e Weather Underground**: descartados nesta entrega — na medição real nos 32 picos, a Windy apresentou mediana de `54,8 km` (máx. `412 km`) e proíbe cache no R2; Clima ao Vivo não possui API pública (depende de parceria futura); SONDA/INPE não tem API JSON em tempo real; Weather Underground proíbe redistribuição em apps de terceiros.

**Riscos e mitigações**
- **Licença não comercial do plano gratuito do Open-Meteo**: embora o consumo previsto (`~717 calls/dia`) fique em `7,2%` da cota de `10.000/dia` (eliminando os `HTTP 429` relatados na `PEA-0015`), o tier público gratuito é restrito a uso não comercial. Mitigação: o Aresta Climb hoje é projeto comunitário aberto sem monetização; caso passe a ter receita comercial ou ultrapasse ~`400` picos, o registro declarativo permite migrar para plano comercial do Open-Meteo, self-host open-source (AGPLv3) ou operar apenas com fontes CC BY 4.0 comerciais (`MET Norway` + `DeepMind WeatherNext 3`).
- **Teto de `2s` de CPU e `256 MB` de RAM da Supabase Edge Function**: especialmente relevante ao descomprimir quadros Zarr `zstd` do PARDIG (~`26 MB` descomprimidos cada) e fazer o flush gzip diário. Mitigação: escalonamento das fontes entre slots de 10 minutos, processamento estritamente sequencial do PARDIG limitado a `<= 2 quadros/tick`, `CompressionStream("gzip")` nativo, guarda interna de orçamento e monitoramento via **Sentry Crons**.
- **Ordem de deploy do corte limpo de `estado_clima_picos`**: remover a tabela do Supabase antes do release do novo `aresta_app` interromperia o clima ao vivo nos celulares em uso. Mitigação: publicar primeiro `dinamico.arestaclimb.com` no backend, lançar o release do `aresta_app` lendo o novo índice dinâmico e somente após a adoção remover a tabela/RPC legadas do Supabase (coordenado com a Etapa 2 da `PEA-0015`).
- **Estabilidade do endpoint público `apiprevmet3.inmet.gov.br` e do bucket `pardig_1`**: serviços externos públicos podem alterar formato ou sofrer indisponibilidade temporária. Mitigação: isolamento total por fonte no registro declarativo, falha explícita registrada em `saude_fontes` e reportada ao Sentry sem jamais interromper as demais fontes nem fabricar dados.
