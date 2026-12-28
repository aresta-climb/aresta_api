# PMA-0056 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0056](../PMA-0056-avaliacao-lojas-nao-invasiva.md) detalhando chaves de persistência local, parâmetros do Firebase Remote Config, contrato do canal nativo Android/iOS, esquema de telemetria com trilha compacta de breadcrumbs, pontos de integração no `aresta_app` e plano de verificação em TDD.

---

## 1. Persistência Local (`SharedPreferences`) e Resistência a `moveTaskToBack`

Todo o estado de elegibilidade e proteção fica estritamente local ao dispositivo em `SharedPreferences` (gerenciado por um serviço dedicado, ex.: `lib/services/avaliacao_loja/armazenamento_avaliacao_loja.dart`), usando datas calendário locais (`AAAA-MM-DD`) e relógio injetável (`DateTime Function()`) para resistir à retenção da `FlutterEngine` em memória pelo `MainActivity.moveTaskToBack(true)` no Android:

| Chave `SharedPreferences` | Tipo | Finalidade |
|---|---|---|
| `avaliacao_loja_dias_app` | `List<String>` | Conjunto deduplicado de datas locais (`AAAA-MM-DD`) em que o aplicativo foi utilizado (limitado aos últimos 30 dias distintos para manter payload mínimo). |
| `avaliacao_loja_dias_croqui` | `List<String>` | Conjunto deduplicado de datas locais (`AAAA-MM-DD`) em que ao menos um croqui foi aberto (limitado aos últimos 30 dias distintos). |
| `avaliacao_loja_total_cadenas` | `int` | Contagem acumulada de novas cadenas concluídas (`tipoAscensao.isCadena` em criação, excluindo edições e tentativas). |
| `avaliacao_loja_ultimo_pedido_ms` | `int` | Timestamp UTC em milissegundos da última chamada efetiva ao diálogo nativo da loja. |
| `avaliacao_loja_ultima_versao_pedida` | `String` | Versão do aplicativo (`PackageInfo.version`, ex.: `0.7.4`) na qual o último pedido nativo foi disparado. |
| `avaliacao_loja_ultimo_atrito_ms` | `int` | Timestamp UTC em milissegundos do último atrito elegível (envio de feedback via `BetterFeedback` ou falha definitiva de download/sync/abertura de croqui). |
| `avaliacao_loja_ultimo_clique_manual_ms` | `int` | Timestamp UTC em milissegundos do último toque no atalho manual da Camada 1 (`HubPerfilCadernetaPage` — Seção 2 Aplicativo e Comunidade, ou `ModalBetaAberto`). |

---

## 2. Parâmetros do Firebase Remote Config (`remote_config.dart`)

Adicionar em `RemoteConfigService` (`frontend/lib/services/firebase/remote_config.dart`) com padrões locais seguros para operação 100% offline:

| Chave Remote Config | Tipo | Valor Padrão | Descrição |
|---|---|---|---|
| `avaliacao_loja_ativa` | `bool` | `true` | Kill-switch remoto para ativar ou pausar imediatamente o convite nativo automático. |
| `avaliacao_loja_min_dias_app` | `int` | `2` | Mínimo de dias locais distintos de uso do app exigidos antes de qualquer disparo automático. |
| `avaliacao_loja_min_dias_croqui` | `int` | `3` | Mínimo de dias locais distintos abrindo croquis para elegibilidade pela trilha de croquis. |
| `avaliacao_loja_min_cadenas` | `int` | `2` | Mínimo de novas cadenas concluídas para elegibilidade pela trilha da caderneta. |
| `avaliacao_loja_cooldown_dias` | `int` | `120` | Intervalo mínimo em dias entre dois disparos do diálogo nativo. |
| `avaliacao_loja_cooldown_atrito_dias` | `int` | `14` | Pausa em dias após envio de feedback ou falha definitiva de download/abertura de croqui. |
| `avaliacao_loja_silencio_manual_dias` | `int` | `365` | Período em dias de supressão automática após clique no botão manual da loja. |
| `avaliacao_loja_bloquear_mesma_versao` | `bool` | `true` | Quando `true`, impede novo pedido nativo enquanto `PackageInfo.version` for igual à última versão solicitada. |
| `store_url_ios` *(existente)* | `String` | `"https://apps.apple.com/app/id6776467893"` | Atualiza o padrão local (antes `""`) com o ID oficial já publicado no `arestaclimb.com`, preservando sobrescrita remota. |

---

## 3. Orquestrador de Elegibilidade e Pontos de Gancho

Novo módulo de domínio e coordenação (`lib/services/avaliacao_loja/orquestrador_avaliacao_loja.dart`), sem importar `material.dart`, respeitando o orçamento de `< 4 ms` no UI Isolate:

### Regra de elegibilidade (pré-condição de valor)

```text
elegivel =
  diasAppDistintos >= minDiasApp
  AND (totalCadenas >= minCadenas OR diasCroquiDistintos >= minDiasCroqui)
```

### Ordem determinística de avaliação das guardas (quando `elegivel == true`)

1. **Ambiente de execução / testes**: se `estaEmFirebaseTestLab`, `Smoke CI` ativo ou modo de desenvolvimento bloqueado em teste sem override → aborta sem telemetria de produção.
2. **Controle remoto**: se `!avaliacaoLojaAtiva` → suprime com motivo `flag_desligada`.
3. **Contexto especial ativo**: se modo experimental, Editor Desktop conectado, `VerificadorVersaoAppViewModel` com `exigeBloqueioDuro` ou `exibirBannerSuave`, conta em exclusão agendada (`PortaoContaExclusaoAgendada`), ou `guardiaoSaidaExibidoNaTransicao == true` → suprime com motivo `modo_especial` ou `guardiao_saida`.
4. **Silêncio pós-clique manual**: se `agora - ultimoCliqueManual < silencioManualDias` → suprime com motivo `pos_clique_manual`.
5. **Trava de mesma versão**: se `bloquearMesmaVersao && versaoAtual == ultimaVersaoPedida` → suprime com motivo `mesma_versao`.
6. **Cooldown entre pedidos**: se `agora - ultimoPedido < cooldownDias` → suprime com motivo `cooldown`.
7. **Pausa de atrito recente**: se `agora - ultimoAtrito < cooldownAtritoDias` → suprime com motivo `atrito_recente`.
8. **Conectividade ativa**: checagem via `connectivity_plus` (injetável para testes); se sem rede → suprime com motivo `offline`.
9. **Disparo nativo**: coleta trilha compacta de breadcrumbs, registra `AppLogger.logInfo`, emite evento GA4 `solicitar_nativo`, persiste `ultimoPedidoMs` e `ultimaVersaoPedida`, e invoca o canal nativo.

### Pontos de gancho no `aresta_app`

- **Registro de dia de uso do app**: na inicialização/retomada de primeiro plano (`AppLifecycleState.resumed` em `main.dart`), gravando a data local apenas se ainda não constar no conjunto do dia.
- **Registro de dia de uso de croqui**: ao concluir abertura de croqui com sucesso nos pontos já centralizados que alimentam `RegistroPrimeiraVisita` (`OrquestradorSincronizacaoAberturaViewModel` e `BuscaGlobalViewModel`, além de `MeusCroquisPage`).
- **Gatilho `cadena`**: no callback de salvamento concluído de `ModalRegistroCadena` / `RegistroCadenaViewModel`, exclusivamente quando `cadenaOriginal == null && cadenaSalva.tipoAscensao.isCadena`, avaliado imediatamente após o fechamento do modal (`Navigator.pop()`).
- **Gatilho `retorno_croqui`**: na transição da árvore de navegação (`NavegadorArvore`) ao sair de um nó descendente de `PicoNode` para um nó raiz sem croqui (`HomeNode`, `BrowseNode`, `PerfilNode` ou `MeusCroquisNode`), propagando uma flag explícita informando se o `ModalConfirmacaoSaida` (Guardião de Saída) foi exibido nessa saída.
- **Registro de atrito (`registrarAtrito`)**:
  - Ao confirmar submissão no fluxo de feedback (`processFeedbackSubmission` em `biblioteca_funcoes_comuns.dart` / `CasoUsoEnviarFeedback`);
  - Ao ocorrer falha definitiva (não-offline) ao baixar ou abrir um croqui (`SyncService` / `OrquestradorSincronizacaoAberturaViewModel` / `MeusCroquisViewModel`).

---

## 4. Contrato do Canal Nativo (`MethodChannel`) e Links Diretos das Lojas

### Canal nativo: `app.escalada.croquis/avaliacao_loja`

- **Método**: `solicitarAvaliacaoNativa` (sem argumentos obrigatórios).
- **Retorno (`Map<String, Object?>`)**:
  - `status`: `'solicitado'` | `'indisponivel'` | `'erro'`
  - `codigoErro`: `String?` (presente em `'indisponivel'` ou `'erro'`)
  - `mensagemErro`: `String?` (presente em `'indisponivel'` ou `'erro'`)

### Implementação Android (`frontend/android/`)

- Adicionar em `frontend/android/app/build.gradle.kts`:
  `implementation("com.google.android.play:review-ktx:2.0.2")` (ou versão estável equivalente compatível com `compileSdk >= 37`, `minSdk 26`, AGP 9 e R8 Full Mode).
- Em `MainActivity.kt`, registrar o `MethodChannel("app.escalada.croquis/avaliacao_loja")`:
  - Bloquear retorno imediato como `'indisponivel'` (`codigoErro: 'ambiente_teste'`) quando `BuildConfig.ARESTA_SMOKE_CI` ou `firebase.test.lab == "true"`.
  - Executar `ReviewManagerFactory.create(this)` em coroutine (`escopoPrincipal`), chamando `requestReviewFlow()` e `launchReviewFlow(this, reviewInfo)`.
  - Se `ReviewException` indicar loja indisponível (`ReviewErrorCode.PLAY_STORE_NOT_FOUND` ou ausência de Google Play Services), responder `status: "indisponivel"`; demais exceções respondem `status: "erro"` para captura no Sentry pelo lado Dart.

### Implementação iOS (`frontend/ios/`)

- Em `AppDelegate.swift`, `import StoreKit` (framework nativo do sistema, mantendo Swift Package Manager puro sem dependências externas) e registrar `FlutterMethodChannel(name: "app.escalada.croquis/avaliacao_loja", ...)`:
  - Em `#if targetEnvironment(simulator)` quando `obterConfiguracaoSmokeSimulator() != nil`, responder `status: "indisponivel"` (`codigoErro: "ambiente_teste"`).
  - Na main queue, localizar a `UIWindowScene` ativa em primeiro plano (`UIApplication.shared.connectedScenes.first { $0.activationState == .foregroundActive } as? UIWindowScene`).
  - Se `iOS 16.0+`: `AppStore.requestReview(in: scene)`. Caso `iOS 15.x`: `SKStoreReviewController.requestReview(in: scene)`.
  - Se não houver `UIWindowScene` ativa, responder `status: "indisponivel"` (`codigoErro: "cena_indisponivel"`).

### Links diretos das lojas (Camada 1 — Passiva)

Centralizados em utilitário compartilhado com `VerificadorVersaoAppViewModel` para evitar duplicação:

- **Android**: tentar `market://details?id=app.escalada.croquis` com `LaunchMode.externalApplication`; se o SO recusar (ex.: ROM sem Play Store), tentar fallback `https://play.google.com/store/apps/details?id=app.escalada.croquis`.
- **iOS**: a partir de `RemoteConfigService.instance.storeUrlIos` (default `https://apps.apple.com/app/id6776467893`), garantir o parâmetro de query `action=write-review` via `Uri.replace(queryParameters: ...)` e abrir com `LaunchMode.externalApplication`.

---

## 5. Pontos Visuais Passivos (Camada 1) e Internacionalização (`slang`)

- **Seção 2 ("Aplicativo e Comunidade") da aba Perfil (`HubPerfilCadernetaPage` em `frontend/lib/pages/hub_perfil_caderneta.dart` + `HubPerfilCadernetaViewModel` / `ComunidadeViewModel`, alinhada à `PMA-0014`)**:
  - Como a `ComunidadePage` isolada deixou de existir com a integração da Comunidade à aba Perfil (`PMA-0014`), o novo cartão passivo *"Avaliar o Aresta"* entra diretamente na Seção 2 (**Aplicativo e Comunidade**) da `HubPerfilCadernetaPage` (ícone `Icons.star_outline_rounded`, cor coerente com a paleta `cores_app.dart`), acionando abertura direta da loja, registro de clique manual (`365` dias de silêncio automático) e telemetria `abrir_loja_manual` mantendo **`origem: 'comunidade'`**.
- **`ModalBetaAberto` (`frontend/lib/widgets/modal_beta_aberto.dart`)**:
  - Novo `OutlinedButton.icon` no mesmo estilo visual dos botões Instagram / WhatsApp / Enviar Sugestão, acionando a mesma ação com `origem: 'modal_beta'` (sem fechar ou quebrar o contexto montado, seguindo a regra de `State.mounted` e `rootNavigator: true`).
- **i18n nos 9 idiomas (`pt-BR`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar`)**:
  - Adicionar chaves em `comunidade.i18n.yaml` e `sistema.i18n.yaml` (título curto + subtítulo neutro sem mencionar "5 estrelas", sem `letterSpacing > 0`, validado por `paridade_i18n_test.dart`, `rtl_direcionalidade_test.dart` e `proibicao_letter_spacing_test.dart`).

---

## 6. Telemetria (GA4), Trilha Compacta de Breadcrumbs e Sentry

### Evento GA4: `acao_avaliacao_loja` (`TelemetryService`)

| Valor de `acao` | Parâmetros obrigatórios | Quando é emitido |
|---|---|---|
| `solicitar_nativo` | `gatilho` (`'cadena'` \| `'retorno_croqui'`), `trilha_acoes` (`<= 100 chars`), `dias_uso_app` (`int`), `dias_croqui` (`int`), `total_cadenas` (`int`), `versao_app` (`String`), `plataforma` (`'android'` \| `'ios'`) | Imediatamente antes da invocação do canal nativo quando todas as guardas passam. |
| `abrir_loja_manual` | `origem` (`'comunidade'` \| `'modal_beta'`), `plataforma` (`'android'` \| `'ios'`), `sucesso` (`'true'` \| `'false'`) | Ao tocar no atalho passivo da Camada 1. |
| `indisponivel_loja` | `gatilho`, `codigo_erro`, `plataforma` | Quando o canal nativo retorna `status == 'indisponivel'` (ex.: dispositivo sem Google Play). |
| `suprimido_elegivel` | `gatilho`, `motivo` (`'offline'` \| `'atrito_recente'` \| `'cooldown'` \| `'mesma_versao'` \| `'pos_clique_manual'` \| `'flag_desligada'` \| `'modo_especial'` \| `'guardiao_saida'`), `plataforma` | **Exclusivamente** quando `elegivel == true` e alguma guarda bloqueia o disparo (nunca para usuários ainda não elegíveis). |

### Algoritmo determinístico da `trilha_acoes` (`<= 100 chars`)

1. Ler as entradas mais recentes de `GravadorBreadcrumbs.instance.obterBreadcrumbs()` (excluindo o próprio evento `acao_avaliacao_loja`).
2. Para cada entrada, gerar um token curto no formato `evento` (ou `evento:acao` quando `parametros['acao']` existir e for curto), sanitizado sem espaços.
3. Juntar de trás para frente com separador `>` enquanto o comprimento total permanecer `<= 100` caracteres (se o último token sozinho exceder 100 caracteres, truncá-lo para 100).
4. Garantir resultado determinístico (`''` ou `'nenhuma'` se o buffer estiver vazio) e cobrir o formatador em teste unitário próprio (`formatador_trilha_breadcrumbs_test.dart`).

### Breadcrumbs locais e Sentry (`AppLogger`)

- **Fluxo normal**: registrar `AppLogger.instance.logInfo(...)` (antes do disparo com gatilho e trilha) e `AppLogger.instance.logAviso(...)` (em `indisponivel_loja`), alimentando `Sentry.addBreadcrumb` e `Crashlytics.log` sem abrir issues no Sentry.
- **Falhas inesperadas (*Fail-Fast*)**: quando o canal nativo retornar `status == 'erro'`, lançar `PlatformException` ou falhar ao ler/gravar preferências ou abrir a URL manual da loja, reportar obrigatoriamente via `AppLogger.instance.logError(..., error: e, stackTrace: st)`.

---

## 7. Estratégia de Testes e Fakes Determinísticos (TDD)

Seguindo os Princípios III, IV, V e X do `AGENTS.md`:

- **Fakes de fronteira testados 1:1** (proibido `mocktail`/`mockito`):
  - `CanalAvaliacaoLojaFake` (+ `canal_avaliacao_loja_fake_test.dart`) simulando retorno `'solicitado'`, `'indisponivel'` e `'erro'` de forma determinística.
  - `VerificadorConectividadeFake` (ou reutilização da fronteira existente) + `SharedPreferences.setMockInitialValues` + relógio injetável (`DateTime Function()`).
- **Cobertura 100% comportamental**:
  - Regra `OU` (`2+` dias de app + `2+` cadenas OU `3+` dias de croqui), resistência a `moveTaskToBack` com mudança de data local, não disparo em edição/tentativa de cadena, supressão pelo Guardião de Saída, pausa de 14 dias por feedback/erro, silêncio de 365 dias pós-clique manual, cooldown de 120 dias e trava de mesma versão.
  - Formatação da `trilha_acoes` (`<= 100 chars`) e emissão exata dos 4 tipos de `acao_avaliacao_loja` no `TelemetryService` (garantindo zero evento `suprimido_elegivel` quando `elegivel == false`).
  - Testes de widget na Seção 2 de `HubPerfilCadernetaPage` e em `ModalBetaAberto` validando toque, fallback HTTPS em ROM sem Play Store, layout sem overflow em `320 dp` e direção RTL em árabe (`ar`).
  - Verificação de build Android release (R8 Full Mode) e iOS SPM no CI antes do corte de versão.
