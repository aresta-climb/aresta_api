# PMA-0060 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0060](../PMA-0060-previsao-climatica-multimodelo-hub-pico.md) detalhando os contratos exatos consumidos de `aresta_api`, as regras de projeção matemática e tratamento de `NaN`, a arquitetura de ViewModels/navegação em `aresta_app` e a matriz de testes exigida na implementação.

---

## 1. Contratos Canônicos Consumidos (`aresta_api` — Sem Alterações)

Nenhum arquivo em `proto/`, `sql/` ou `openapi/` precisa ser modificado. O `aresta_app` consome exclusivamente os tipos já gerados em `frontend/lib/aresta_api/proto/generated/dinamico.pb.dart` e `frontend/lib/aresta_api/openapi/generated/dart/clima_dinamico.dart`:

### 1.1 Resumo de 5 dias e alerta máximo no Hub do Pico (`IndiceDinamico`)

Lido de `ResumoDinamicoPico` (em `IndiceDinamico.resumosPicos`, chave `picoId == cragId`):

- `atualizadoEm` (`String` ISO-8601 UTC)
- `alertaInmetMaximo` (`NivelAlertaInmet_Enum`: `NENHUM = 1`, `PERIGO_POTENCIAL = 2`, `PERIGO = 3`, `GRANDE_PERIGO = 4`; `INDEFINIDO = 0` já é rejeitado *Fail-Fast* por `DecodificadorIndiceDinamico`)
- `diasPrevisao` (`List<ResumoDiaPrevisao>`, até 5 dias em ordem cronológica `YYYY-MM-DD` no fuso civil do pico):
  - `dataLocal` (`String`, formato `YYYY-MM-DD`)
  - `modelosComChuva` (`int`, contagem de modelos com precipitação diária `>= 1,0 mm`)
  - `totalModelos` (`int`, total de modelos válidos naquele dia; se `== 0`, exibir dia sem consenso em vez de `0/0`)
  - `chuvaMinMm`, `chuvaMedianaMm`, `chuvaMaxMm` (`double` — valores `NaN` IEEE-754 indicam indisponibilidade e DEVEM ser convertidos para `null`, nunca `0.0`)
  - `tempMinC`, `tempMaxC` (`double` — valores `NaN` IEEE-754 convertidos para `null`)

### 1.2 Séries horárias dos 7 modelos e alertas detalhados (`PrevisaoPicoDetalhada`)

Obtido via `SyncDinamicoService.obterPrevisaoPico(cragId)` (`v1/picos/{pico_id}/previsao.binarypb`), já validado e decodificado em `Isolate.run` por `DecodificadorPrevisaoDinamica`:

- `picoId` (`String`), `geradoEm` (`String` ISO-8601 UTC)
- `alertasInmet` (`List<AlertaOficialInmet>`):
  - `idAviso`, `nivel` (`NivelAlertaInmet_Enum`), `evento`, `inicioUtc`, `fimUtc`, `descricao`, `riscos` (`List<String>`)
- `series` (`List<SeriePrevisaoFonte>`, até 7 modelos públicos vigentes: `open_meteo_ecmwf_ifs`, `open_meteo_ecmwf_aifs`, `open_meteo_gfs`, `open_meteo_icon`, `open_meteo_ukmo`, `open_meteo_gem`, `met_norway`):
  - Metadados temporais: `fonteId`, `nomeFonte`, `coletadoEm`, `rodadaModeloUtc`, `inicioUtc`, `passoHoras`, `horizonteHoras`, `resolucaoNativaHoras`
  - **Subconjunto estrito de vetores consumidos na v1 (Comparador Compacto):**
    1. **Chuva:** `chuvaMm` (`List<double>`) e `probChuvaPct` (`List<double>`, opcional — vazio em fontes determinísticas puras como MET Norway/ICON dependendo da grade)
    2. **Temperatura:** `tempC` (`List<double>`, já ajustada para a altitude SRTM do pico pelo backend conforme `PMA-0040`)
    3. **Vento:** `ventoKmh` (`List<double>`), `rajadaKmh` (`List<double>`, opcional) e `ventoDirGraus` (`List<double>`, `0..360°` meteorológicos — de onde o vento sopra)
  - **Vetores deliberadamente ignorados na UI da v1:** `pontoOrvalhoC`, `umidadePct`, `radiacaoSolarWm2`, `codigoWmo`, `indiceUv`, `indiceUvCeuLimpo`, `neblinaPct`.

---

## 2. Regras de Domínio, Fuso Civil e Tratamento Estrito de Ausências (`aresta_app`)

1. **Proibição absoluta de `NaN -> 0.0` (Princípio XI):**
   - Função utilitária pura `double? lerFloatPrevisaoValido(List<double> vetor, int indice)`: retorna `null` se `vetor.isEmpty`, se `indice < 0 || indice >= vetor.length`, ou se `!vetor[indice].isFinite` (`isNaN` ou `isInfinite`).
   - Para `chuvaMm`, `probChuvaPct`, `ventoKmh` e `rajadaKmh`, valores negativos não esperados (caso escapem de validação) lançam `FormatException` reportada ao `AppLogger`.
2. **Alinhamento temporal das séries horárias:**
   - Cada `SeriePrevisaoFonte` define seu instante base `inicioUtc` e incremento `passoHoras` (normalmente `1 h`, ou `6 h` em trechos distantes do MET Norway com `resolucaoNativaHoras > 1`, já interpolados ou espaçados pelo passo declarado).
   - O instante UTC do índice `k` é `inicioUtc.add(Duration(hours: k * passoHoras))`.
   - O agrupamento por dia civil utiliza o mesmo deslocamento civil dos picos brasileiros (`America/Sao_Paulo`, `UTC-3`, ou fuso derivado da coordenada quando aplicável, alinhado à chave `YYYY-MM-DD` de `ResumoDiaPrevisao.dataLocal`) e um **relógio injetável** (`DateTime Function() agoraUtc`) para:
     - Ocultar dias integralmente passados quando o pacote em cache offline for antigo;
     - Sinalizar `previsaoDesatualizada = agoraUtc().difference(geradoEmUtc) > const Duration(hours: 24)`.
3. **Agregação dinâmica por subconjunto de modelos selecionados:**
   - Estado do filtro no `PrevisaoClimaPicoViewModel`: `Set<String> fontesAtivasIds` (inicializado com todas as `series` presentes no pacote; impede desmarcar o último modelo ativo ou exibe estado vazio instruindo selecionar ao menos 1 modelo).
   - Para cada hora `t` do dia selecionado, considerando apenas `fontesAtivasIds` com leitura não-nula naquela variável:
     - **Chuva:** `minMm`, `medianaMm`, `maxMm` + valores por modelo + `maxProbChuvaPct` (se ao menos 1 modelo ativo fornecer `probChuvaPct` finito na hora `t`; caso contrário `null`);
     - **Temperatura:** `minTempC`, `medianaTempC`, `maxTempC` + valores por modelo;
     - **Vento:** `minVentoKmh`, `medianaVentoKmh`, `maxVentoKmh`, `maxRajadaKmh` (opcional) e direção circular média vetorial (`atan2(mean(sin θ), mean(cos θ))`) apenas sobre ângulos finitos válidos (`[0, 360]`).

---

## 3. Arquitetura MVVM, Navegação em Árvore e Fronteira de Feature Flag

### 3.1 Gate da Feature Flag Beta (`ControladorExploracaoClimaBeta`)

- Em `PicoViewModel`:
  - O cartão de previsão futura (`exibirPrevisaoMultimodelo`) observa o mesmo `ControladorExploracaoClimaBeta.notificadorAtivo` que controla `exibirStatusUmidade` (`!flag` mantém 100% do comportamento atual sem renderizar o cartão nem disparar pré-busca desnecessária).
  - Também observa `SyncDinamicoService` (ou `ServicoClimaAltimetria` / notificador do `IndiceDinamico` decodificado) para expor reativamente `ResumoPrevisaoPicoUi? resumoPrevisaoPico` sem acoplamento na View.

### 3.2 Árvore de Navegação (`AppNav` / `TreeNavigationController`)

- Novo nó tipado `PrevisaoClimaPicoNode` em `frontend/lib/navigation/` como filho de `PicoNode` (recebendo `cragId`, `nomePico` e `diaInicialOpcional`):
  - Transição via `AppNav.toPrevisaoClimaPico(context, cragId: ..., dataInicial: ...)`;
  - Retorno via `AppNav.back(context)` (preservando posição de rolagem e estado de `PicoDetailsPage` em `_paginasDaPilhaCache`);
  - `AppBar` padrão com botão explícito de voltar (`Icons.arrow_back` / adaptativo) e botão de feedback (`buildFeedbackButton`) conforme `PMA-0029`.

### 3.3 Modularidade 1:1 e Responsabilidades (`frontend/lib/` ↔ `frontend/test/`)

Cada novo arquivo `.dart` em `frontend/lib/` DEVE ter seu espelho `_test.dart` 1:1 em `frontend/test/` com **100% de cobertura LCOV**:

- `frontend/lib/data/modelos/modelos_previsao_pico.dart`: modelos imutáveis de domínio/UI (`ResumoPrevisaoPicoUi`, `DiaConsensoPrevisaoUi`, `AlertaInmetPicoUi`, `PontoHorarioComparadorUi`, `DiaComparadorPrevisaoUi`) e projetor puro `ProjetorPrevisaoMultimodelo`.
- `frontend/lib/view/view_models/previsao_clima_pico_view_model.dart`: `ChangeNotifier` gerenciando ciclo de carregamento assíncrono (`carregando`, `carregado`, `indisponivelOffline`, `erroCarregamento`), seleção de dia (`0..N-1`), ativação/desativação de modelos (`alternarModelo(String fonteId)`), recarga manual (`recarregar()`), relógio injetável e reporte de falhas inesperadas ao `AppLogger`.
- `frontend/lib/widgets/clima/cartao_previsao_cinco_dias_pico.dart`: cartão Dumb UI exibido em `PicoDetailsPage` (banner de alerta INMET quando `alertaInmetMaximo != NENHUM`, grade de 5 dias de consenso, timestamp de atualização e callback `aoAbrirComparador`).
- `frontend/lib/pages/pico_subpages/previsao_clima_pico_page.dart` + widgets modulares em `frontend/lib/widgets/clima/` (seletor de dias e chips dos 7 modelos, quadro expansível de alertas INMET e painéis comparativos compactos de Chuva, Temperatura e Vento).
- `frontend/lib/i18n/<9-idiomas>/clima.i18n.yaml`: chaves novas traduzidas nos 9 idiomas (`pt-BR`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ar`, `ja`), regeneradas via `slang`, sem `letterSpacing > 0` e usando exclusivamente `EdgeInsetsDirectional` / `AlignmentDirectional`.

---

## 4. Observabilidade no Sentry e Critérios de Aceitação em Testes

1. **Observabilidade (`AppLogger`):**
   - Qualquer `FormatException`, `StateError` ou falha HTTP não-offline durante `obterPrevisaoPico` DEVE acionar `AppLogger.instance.logError` (ou `logFalhaSyncOuDownload` já emitido na camada de transporte, evitando duplicação dupla do mesmo evento) com `StackTrace` completo.
   - Quando offline sem cache local de `previsao.binarypb` (`obterPrevisaoPico` retorna `null`), exibir estado amigável `indisponivelOffline` sem reportar falso erro ao Sentry.
2. **Testes obrigatórios (Zero Mocks Internos, Princípios III–V e X):**
   - Testes unitários do `ProjetorPrevisaoMultimodelo` cobrindo: séries com `NaN` pontuais, vetores opcionais vazios (`probChuvaPct`, `rajadaKmh`), passos de `1 h` vs. `6 h`, virada de fuso `UTC -> UTC-3`, pacotes com mais de 24 h (alerta de desatualização e poda de horas passadas) e média vetorial circular de direção do vento (`350°` + `10°` → `0°`, nunca `180°` aritmético!);
   - Testes do `PrevisaoClimaPicoViewModel` e `PicoViewModel` com `SyncDinamicoService` real apontando para micro-servidor `HttpServer.bind(InternetAddress.loopbackIPv4, 0)` e diretório temporário real (`Directory.systemTemp`), validando funcionamento online, 100% offline pós-sync, offline sem cache e falha de integridade SHA-256 reportada ao `AppLoggerFake`;
   - Testes de widget (`testWidgets`) da jornada completa: `PicoDetailsPage` (sob `ControladorExploracaoClimaBeta` desligado vs. ligado) → toque no cartão de 5 dias → navegação para `PrevisaoClimaPicoPage` → alternância de dias e chips dos 7 modelos → expansão de alerta INMET → retorno via `AppNav.back` preservando o Hub do Pico, além de verificação em `320 px` de largura e locale RTL (`ar`).
