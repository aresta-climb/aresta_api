# PEA-0015: Histórico de 14 Dias de Chuva Observada por Pluviômetros e Remoção do Open-Meteo

- **PEA**: PEA-0015
- **Status**: Em Revisão
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-16
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app

## 1. Resumo

Adiciona ao cartão de condição hídrica de cada pico um histórico diário dos últimos 14 dias de chuva **efetivamente medida** por pluviômetros telemétricos do CEMADEN próximos ao pico, com total do período, nome e distância da estação, disponível 100% offline após a última sincronização. Na mesma entrega, remove integralmente a dependência do Open-Meteo (modelo numérico de previsão) do pipeline de clima: o estado de umidade passa a derivar somente de observações físicas (pluviômetros e radar), o deslocamento das células de chuva no mapa passa a ser medido a partir de quadros consecutivos do próprio radar Doppler e a pluma de fumaça dos incêndios passa a ser sempre vertical.

## 2. Problema e Motivação

1. **O escalador não sabe quanto choveu, só que "possivelmente" choveu.** O cartão atual resume tudo em `Possivelmente úmido (X dias)`. Uma pancada de 2 mm ontem (rocha seca em poucas horas de sol) e 60 mm acumulados em três dias (escorrimento e fendas encharcadas por dias) recebem o mesmo selo. Para tetos, cavernas e vias com escorrimento, a quantidade acumulada nas últimas duas semanas é a informação que decide a viagem do fim de semana. Esse pedido veio diretamente da comunidade.
2. **O histórico atual não é observado.** A janela de 5 dias em `chuva_por_pico` mistura precipitação horária do Open-Meteo (modelo de previsão), chuva estimada do radar (`intensidade × 0,5`, mínimo `1,5 mm`) e pluviômetros CEMADEN, sem registrar a fonte de cada dia. Estender esse histórico para 14 dias exibiria saída de modelo como se fosse registro, violando o Princípio XI (proibição de dados inventados) e o princípio "somente observações geram polígonos" do guia de clima do `aresta_app`.
3. **O Open-Meteo estoura a cota gratuita.** O plano gratuito permite `10.000` chamadas/dia, conta **cada coordenada como uma chamada** e é restrito a uso não comercial. Só a malha mesoescala de vento/chuva (até `36` pontos por região sinótica, `576` no total) executada a cada 30 min consome `~27.600` chamadas/dia, quase 3× o limite, além de `~750`/dia do histórico de 5 dias e das consultas de vento nos focos de incêndio. Hoje a malha cai repetidamente em *backoff* por `HTTP 429`.

## 3. Experiência do Usuário e Operação Offline

- **Onde aparece**: no cartão de condição hídrica da página do Pico e na gaveta do pico na aba `Explorar`, um gráfico de 14 barras diárias (`mm/dia`), do dia mais antigo (à esquerda) até ontem (à direita), com o **total dos 14 dias**, o maior acumulado diário e a etiqueta da fonte: *"Pluviômetro CEMADEN • Nome da Estação • 8 km"*. O dia corrente (incompleto) não entra como barra; o cartão continua mostrando separadamente o acumulado das **últimas 24 h** medido pela mesma estação.
- **Somente dados medidos (sem dados inventados)**:
  - Dia sem leitura válida da estação (estação offline, leitura defasada ou coletor sem execução no horário) → barra hachurada com rótulo **"Sem medição"**, nunca `0 mm`. O total do período informa quantos dias foram medidos (ex.: *"38 mm em 12 de 14 dias medidos"*).
  - Pico sem pluviômetro CEMADEN ativo a até `~12 km` → o gráfico é substituído pelo aviso **"Sem pluviômetro próximo — histórico indisponível para este pico"**.
  - O histórico **não é retroativo**: começa a ser acumulado no dia da implantação. Até completar 14 dias, o cartão informa *"Histórico em formação desde DD/MM"* e exibe apenas os dias já registrados.
- **Selo de umidade**: o selo `Possivelmente úmido` e a contagem de secagem continuam existindo, agora alimentados exclusivamente por (a) acumulados diários medidos pelos pluviômetros e (b) presença de célula de chuva do radar sobre o pico no momento da sincronização. Sem pluviômetro e sem radar, o selo exibe **"Sem medição"** em vez de "Seco".
- **Offline no pé da via**: o histórico fica em cache local após cada sincronização (no máximo uma consulta a cada 6 h ou ao abrir a página de um pico com cache vencido). Sem internet, o cartão exibe os últimos dados salvos com a idade explícita (*"Atualizado em 14/12 às 21:30"*). Sem nenhum cache, exibe o estado de indisponibilidade, nunca valores fabricados.
- **Mapa `Explorar`**: as manchas de chuva passam a se deslocar conforme o movimento real medido entre quadros do radar. Quando o movimento não puder ser medido (célula recém-formada, quadro anterior indisponível ou correlação ambígua), a mancha fica parada. Áreas fora da cobertura do radar deixam de receber chuva estimada por modelo. A fumaça dos incêndios passa a subir sempre na vertical, sem direção de vento.
- **Página de fontes (`PaginaEstatisticasClima`)**: o Open-Meteo deixa de constar entre as fontes nos 5 idiomas.

## 4. Fora de Escopo

- Linha do tempo de polígonos de chuva de dias passados no mapa `Explorar` (seletor `-1d … -7d`) e a tabela `historico_poligonos_clima` (Fases 2–3 do guia de clima).
- Hachura visual de "zona sem radar" no mapa (permanece prevista no guia de clima; nesta entrega apenas deixamos de preencher essas áreas com modelo).
- Recuperação retroativa de histórico (portais de download do CEMADEN ou INMET) e reanálises (ERA5, MERGE/CPTEC).
- Previsão do tempo futura de qualquer natureza no cartão do pico.
- Direção de vento para fumaça de incêndio a partir de estações INMET (rede esparsa e API sob token); a pluma vertical é suficiente para o uso atual.
- Alteração da curva de secagem (`CalculadoraUmidadePico`) além da troca da fonte de entrada; recalibração fica para a fase de validação do guia de clima.
- Publicação de qualquer índice de precisão.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: `openapi/clima.yaml` (com regeneração dos bindings em `openapi/generated/dart/clima.dart`, `openapi/generated/ts/clima.ts` e `openapi/generated/python/clima.py`), em **duas etapas** com janela de compatibilidade explicitamente autorizada pelo autor (exceção do Princípio VIII, detalhada na seção 7):
  - **Novo** `GET /rest/v1/historico_chuva_picos` → lista de `LinhaHistoricoChuvaPico`: `pico_id`, `data` (data civil `America/Sao_Paulo`, `AAAA-MM-DD`), `status` (`medido` | `sem_medicao` | `sem_pluviometro`), `mm` (obrigatório somente quando `status = medido`), `estacao_id`, `estacao_nome`, `distancia_km` e `leitura_em` (instante UTC da leitura usada).
  - **Novo** `POST /rest/v1/rpc/registrar_historico_chuva_picos` (restrito a `service_role`) → `ParametrosRegistrarHistoricoChuva` com upsert idempotente por `(pico_id, data)`.
  - **Etapa 1 (aditiva)**:
    - `BolhaChuvaJson`: adiciona `deslocamento_rumo_graus`, `deslocamento_kmh` e `fonte_deslocamento` (`radar` | `indisponivel`); `vento_rumo_graus` / `vento_kmh` passam a `deprecated: true` e espelham o deslocamento medido pelo radar (`0` quando indisponível).
    - `BolhaIncendioJson`: `vento_rumo_graus` / `vento_kmh` passam a `deprecated: true` e são sempre publicados como `0` (pluma vertical).
    - `LinhaEstadoClimaPicos` / `ParametrosRotacionarEstadoClima`: adiciona `chuva_24h_por_pico` (`Chuva24hPicoJson`: `status`, `mm`, `estacao_nome`, `distancia_km`, `leitura_em`) e `picos_sob_radar` (ids de picos cobertos por célula de chuva ativa); `chuva_por_pico` (`EventoChuvaJson`) passa a `deprecated: true` e é preenchido **exclusivamente** com os acumulados diários medidos de `historico_chuva_picos` (dias `sem_medicao` ou `sem_pluviometro` são omitidos, nunca convertidos em `0 mm`).
    - O novo app lê apenas os campos novos; nenhum código novo lê campos `deprecated`.
  - **Etapa 2 (remoção)**: ao fim da janela de compatibilidade, remoção de `vento_rumo_graus` / `vento_kmh` de ambas as bolhas, de `chuva_por_pico` e de `EventoChuvaJson`, com nova migration e regeneração dos bindings.
- **aresta_backend** (exclusivamente):
  - Migration `supabase/migrations/<timestamp>_historico_chuva_picos.sql`: tabela `historico_chuva_picos` (PK `(pico_id, data)`, `CHECK` de `status` e de `mm` obrigatório quando medido), RLS com `SELECT` para `anon`/`authenticated`, escrita apenas por `service_role` via RPC, poda de registros com mais de 90 dias, e alteração de `estado_clima_picos` / `rotacionar_estado_clima_picos` para o novo payload.
  - Edge Function `sincronizar-clima-picos`: remoção de `cliente_open_meteo.ts` e de todas as chamadas ao Open-Meteo (`open_meteo_historico`, `open_meteo_malha`, `open_meteo_vento_incendio`); novo `historico_chuva_cemaden.ts` (fechamento diário) e `deslocamento_radar.ts` (movimento por correlação entre quadros); `fusao_contornos_chuva.ts` e `incendios_satelite.ts` sem campo de modelo.
- **aresta_app**: novo cliente/cache do histórico consumindo os DTOs gerados, `HistoricoChuvaPicoViewModel`, widget Dumb UI do gráfico de 14 barras (espelhado 1:1 em testes), adaptação de `SnapshotClimaAltimetria`, `CalculadoraUmidadePico`, pintores de chuva/fumaça do globo e remoção das chaves `estatClimaFonteOpenMeteoDesc` e menções ao Open-Meteo nos 5 dicionários.

## 6. Fluxo de Dados e Arquitetura

```mermaid
flowchart TD
    Cron["pg_cron a cada 30 min"] --> Edge["Edge Function sincronizar-clima-picos (aresta_backend)"]
    Cemaden["CEMADEN: pluviômetros telemétricos 10 min"] --> Edge
    Radar["RainViewer: quadro atual e quadro de 20 min atrás"] --> Edge
    Edge --> Fechamento["Fechamento diário: acc24hr na 1a execução após 00:00 local"]
    Fechamento --> RpcHist["RPC registrar_historico_chuva_picos"]
    RpcHist --> TabHist["Tabela historico_chuva_picos (90 dias)"]
    Edge --> Movimento["Deslocamento por correlação entre quadros do radar"]
    Movimento --> RpcEstado["RPC rotacionar_estado_clima_picos"]
    Edge --> Chuva24h["chuva_24h_por_pico e picos_sob_radar"]
    Chuva24h --> RpcEstado
    RpcEstado --> TabEstado["Tabela estado_clima_picos (atual e copia_seguranca)"]
    TabHist --> App["aresta_app: cache local do histórico (TTL 6 h)"]
    TabEstado --> AppSnap["aresta_app: snapshot de clima (TTL 10 min)"]
    App --> UI["Gráfico de 14 barras e selo de umidade (Dumb UI)"]
    AppSnap --> UI
    Edge --> Sentry["Sentry: transições de saúde das fontes"]
```

- **Fechamento diário (observado)**: o CEMADEN expõe apenas o acumulado móvel de 24 h (`acc24hr`) por estação. Na primeira execução do coletor com horário local entre `00:00` e `01:00` (`America/Sao_Paulo`), o acumulado de cada estação com leitura de até `75 min` de idade é gravado como total do dia civil anterior, com `leitura_em` registrando o instante exato (janela deslocada em no máximo 1 h, transparente na proveniência). Se nenhuma execução válida ocorrer nessa janela, o dia é gravado como `sem_medicao` na primeira execução seguinte. A estação associada ao pico é a ativa mais próxima a até `0,11°` (`~12 km`), mesmo critério já usado hoje. Pico sem estação no raio → `sem_pluviometro`.
- **Deslocamento pelo radar**: o coletor baixa, além do quadro mais recente, o quadro de 20 min antes, nas mesmas tiles `z=7` já usadas. Para cada célula de chuva, uma busca de máximo de correlação em janela limitada (deslocamento máximo de `~40 km` em 20 min) sobre a grade fina já construída (`≤ 136 × 136`) produz o vetor de movimento. Correlação abaixo do limiar, célula sem correspondente ou quadro anterior indisponível → `fonte_deslocamento = indisponivel` e deslocamento `0`; nunca se infere direção.
- **Sem modelo nas zonas cegas**: fora da cobertura do radar, o campo fino recebe apenas a interpolação dos pluviômetros CEMADEN (IDW existente), sem `interp.mmHora` de modelo.
- **Fail-Fast e Sentry**: falha no fechamento diário, na leitura do quadro anterior do radar ou na RPC de histórico é registrada em `saude_fontes` (`historico_cemaden`, `radar_quadro_anterior`) e reportada ao Sentry pela rotina deduplicada existente (`reportarTransicoesSaudeSentry`), sem substituir silenciosamente por outra fonte. No app, falhas HTTP definitivas e quebras de contrato do histórico são reportadas via `AppLogger.logFalhaSyncOuDownload` / `logError` com `StackTrace`, mantendo o cache anterior visível com sua idade explícita.
- **Orçamento de meio frame**: o histórico tem no máximo `31 picos × 14 dias` linhas (`~20 KB` JSON, `~5 KB` comprimido); a desserialização roda fora do UI Isolate (`Isolate.run`) e o gráfico usa apenas 14 barras pré-calculadas no ViewModel.
- **Cota gratuita (Supabase)**: banco `~31 × 90` linhas (poucas centenas de KB, limite `500 MB`); nenhuma invocação nova de Edge Function (o fechamento roda dentro do cron existente); egress estimado em `~150 MB/mês` para 1.000 usuários ativos/dia (limite `5 GB`). Open-Meteo: `0` chamadas.

## 7. Alternativas Descartadas e Riscos

**Alternativas descartadas**
- **Estender o histórico atual de `chuva_por_pico` para 14 dias**: exibiria precipitação de modelo (Open-Meteo) como registro, violando o Princípio XI.
- **Reduzir a malha do Open-Meteo para caber na cota**: mantém dependência de modelo, restrição de uso não comercial e risco de `HTTP 429`; os únicos usos restantes (vento e chuva em zona cega) são substituíveis por observação ou explicitamente dispensáveis.
- **Somar os valores de 10 min do CEMADEN a cada execução**: o coletor roda a cada 30 min e veria apenas 1 de cada 3 leituras de 10 min, subestimando o total; o acumulado de 24 h fechado à meia-noite é a medida integral disponível.
- **Chuva estimada pelo radar como histórico em mm**: a conversão atual (`intensidade × 0,5`) não é medição; o radar entra apenas como presença de chuva sobre o pico no momento.
- **Embutir o histórico no snapshot `estado_clima_picos`**: aumentaria o payload consultado a cada 10 min por todos os dispositivos; tabela separada com TTL de 6 h reduz o egress.
- **Vento de estações INMET para a fumaça**: rede esparsa nos picos e API sob token; pluma vertical aceita pelo produto.

**Riscos**
- **Picos sem pluviômetro próximo** ficam sem histórico e, sem célula de radar, com selo `Sem medição`. Mitigação: estado explícito na UI e monitoramento da cobertura por pico na resposta da Edge Function.
- **Mudança de comportamento do selo de umidade**: sem chuva de modelo, picos podem passar a aparecer como `Sem medição` ou secos em situações que antes eram marcadas úmidas por previsão. É o comportamento correto sob o Princípio XI, mas deve ser comunicado nas notas da versão.
- **Termos e limites do RainViewer**: baixar um quadro adicional dobra as tiles `z=7` por execução (`~48`); confirmar limites vigentes da API gratuita antes da implantação.
- **CPU da Edge Function**: decodificar dois quadros PNG em JavaScript aumenta o custo já apontado no guia de clima. Mitigação: correlação apenas sobre a grade fina já existente e medição do tempo de execução em produção antes de ativar o deslocamento para todas as regiões.
- **Dependência do horário do cron**: falhas recorrentes do coletor entre `00:00` e `01:00` geram dias `sem_medicao`; o alerta de saúde no Sentry torna o problema visível.
- **Compatibilidade com versões do app já instaladas (decisão: janela de compatibilidade, exceção autorizada do Princípio VIII)**: as versões publicadas leem `chuva_por_pico` e exigem `vento_rumo_graus` / `vento_kmh` em `BolhaChuvaJson` e `BolhaIncendioJson`; um corte limpo no servidor derrubaria a camada de clima desses usuários. O autor autorizou explicitamente a Etapa 1 aditiva descrita na seção 5, com as seguintes regras:
  - **Somente dados observados nos campos legados**: `chuva_por_pico` recebe apenas acumulados medidos pelos pluviômetros; `vento_*` recebe o deslocamento medido pelo radar ou `0`. Nenhum valor de modelo ou inventado é publicado.
  - **Consequência aceita nas versões antigas**: picos sem pluviômetro passam a aparecer como secos nessas versões (elas não conhecem o estado `Sem medição`); as notas da versão orientam a atualização.
  - **Critério de encerramento**: a Etapa 2 é executada quando a versão mínima exigida pelo bloqueio de versão existente do app passar a incluir esta entrega, ou em no máximo **90 dias** após a implantação da Etapa 1, o que ocorrer primeiro.
  - **Rastreabilidade**: os campos legados ficam marcados `deprecated: true` no contrato, e um teste de fronteira no `aresta_app` garante que nenhum código novo os lê.
- **Alternativa de compatibilidade descartada**: aguardar a adoção da nova versão antes de implantar o servidor atrasaria a remoção do Open-Meteo, mantendo o estouro de cota e os `HTTP 429` durante semanas.
