# PEA-0018 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0018](../PEA-0018-blindagem-seguranca-estabilidade-arquitetura-app.md) concentrando contratos exatos, módulos, caminhos de arquivos, invariantes de concorrência, proteções de navegação e alvos de cobertura de testes destinados à equipe de engenharia e à geração dos OpenSpecs em `aresta_api`, `aresta_backend` e `aresta_app`.

---

## 1. Contratos Canônicos em `aresta_api`

Nenhum arquivo `.proto` ou `.sql` é alterado (o mecanismo lógico `Indice.versao_catalogo` e a sincronização incremental por deltas do `catalogo.db` com o Cloudflare D1 permanecem intocados). Apenas dois contratos OpenAPI recebem refinamentos aditivos:

### 1.1 `openapi/perfil.yaml` (regeneração em `openapi/generated/{dart,ts,python}/perfil.*`)

- Nova operação `POST /auth/v1/logout` (`operationId: encerrar_sessao_auth`):
  - Query parameter opcional `scope` (`enum: [global, local, others]`, padrão `local`).
  - Header `Authorization: Bearer <access_token>`.
  - Resposta `204 No Content` (com tratamento tolerante a `401`/`403` quando o token já expirou no servidor, garantindo limpeza local incondicional em seguida).
  - Consumida por `ServicoAutenticacaoLocal.encerrarSessao()` via rota gerada em `openapi/generated/dart/perfil.dart` (zero string literal `/auth/v1/logout` em `frontend/lib/`).

### 1.2 `openapi/previa.yaml` e Worker `aresta_backend/cloudflare/previa` (Atalho Direto LAN vs. Fallback Cloudflare Relay)

- **Comportamento híbrido preservado**:
  1. O Editor Desktop anuncia opcionalmente seu IP/porta da placa de rede local ao criar ou registrar a sessão em `previa.arestaclimb.com`.
  2. Se `ipLocal`/`urlLocal` for um endereço IPv4 privado de LAN válido (RFC-1918) **e** o celular alcançar `GET $urlLocal/handshake` dentro do timeout curto (`1000 ms`, confirmando `"service": "aresta-editor"` na mesma rede doméstica/escritório sem isolamento de clientes), o app usa a conexão direta LAN para economizar banda do relay.
  3. Se o celular estiver em 4G/5G, em outra rede, em um Wi-Fi público com *AP/Client Isolation* (onde o handshake dá timeout), ou se o Editor não tiver anunciado um IP privado RFC-1918 válido, o app **mantém/faz fallback transparente para o túnel `https://previa.arestaclimb.com/{codigo}`** sem falhar a sessão.
- **Regras de validação anti-SSRF**:
  - Em `RequisicaoCriarSessaoPrevia` e `MetadadosSessaoPrevia` (`openapi/previa.yaml`):
    - `ipLocal`: restrito a IPv4 privado RFC-1918 (`10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`), rejeitando loopback do próprio aparelho (`127.0.0.0/8`, `localhost`), link-local/cloud metadata (`169.254.0.0/16`) e IPs/domínios públicos externos.
    - `portaLocal`: inteiro `1024..65535`.
    - `urlLocal`: estritamente `http://{ipLocal}:{portaLocal}` sem `userInfo`, `path`, `query` ou `fragment`.
  - Em `aresta_backend/cloudflare/previa/src/` (`gerenciador_sessao.ts` / `index.ts`): sanitiza `ipLocal` e `urlLocal` na entrada (`POST /sessoes` e frame WebSocket `registro`); caso o valor esteja fora de RFC-1918, descarta apenas o atalho local (`ipLocal = null`, `urlLocal = null`) mantendo a sessão funcionando normalmente via túnel `previa.arestaclimb.com`.
  - Em `aresta_app/frontend/lib/services/editor_croqui.dart`: substitui chamada manual a `/info` e `MetadadosPrevia` (`lib/services/editor_croqui/modelos/metadados_previa.dart`, removido em corte limpo) pelo consumo de `GET /{codigo}/meta` e DTO `MetadadosSessaoPrevia` gerados em `openapi/generated/dart/previa.dart`, reaplicando a validação RFC-1918 e verificação do corpo JSON de `/handshake` no cliente antes de ativar a URL LAN.

---

## 2. Onda 1 — Segurança, Sincronização Concorrente e Observabilidade Sentry (`aresta_app`)

### 2.1 Cofre de Credenciais, Ciclo de Sessão e Endurecimento Nativo
- **Cofre seguro (`lib/services/autenticacao/armazenamento_seguro_sessao.dart` + `test/.../armazenamento_seguro_sessao_fake.dart` + `*_fake_test.dart`)**:
  - Encapsula `flutter_secure_storage` (`EncryptedSharedPreferences` / Android Keystore; `KeychainAccessibility.first_unlock_this_device` no iOS).
  - Remove `access_token` e `refresh_token` de `PerfilEscalador.toMap()` (`lib/data/modelos/perfil_escalador.dart:117-128`).
  - Migração única no boot: `ArmazenamentoLocalCaderneta.carregarPerfil()` lê eventuais tokens legados do JSON em `SharedPreferences`, transfere para `ArmazenamentoSeguroSessao` e regrava o perfil limpo. Em caso de JSON corrompido (`armazenamento_local_caderneta.dart:93`), **não** sobrescreve silenciosamente o perfil salvo — reporta `AppLogger.logError` ao Sentry e preserva a chave bruta para recuperação/limpeza explícita.
- **Mutex de refresh e logout/exclusão limpos (`lib/services/autenticacao/servico_autenticacao.dart`)**:
  - Campo `Future<PerfilEscalador?>? _renovacaoEmAndamento` deduplicando chamadas concorrentes a `renovarSessaoComRefreshToken()` (evitando *Refresh Token Reuse Detection* no GoTrue) e passando `sincronizarCaderneta: false` na persistência interna do refresh (`linha 369`).
  - Correção de `renovado.accessToken!` nulo em `excluirConta` (`linha 488`).
  - `encerrarSessao()` e `excluirConta()` disparam `POST /auth/v1/logout` (melhor esforço com timeout curto) e limpam `ArmazenamentoFilaInteracoes` do `autorId` encerrado; `DespachanteFilaInteracoes._drenarInsercoes` (`linha 197`) jamais reatribui itens cujo `autorId` original autenticado divirja do usuário logado atual.
- **Configurações nativas**:
  - `frontend/android/app/src/main/AndroidManifest.xml`: `android:allowBackup="false"` e `android:fullBackupContent="false"` (ou `dataExtractionRules` excluindo `shared_prefs` e caderneta).
  - `frontend/android/app/build.gradle.kts`: `namespace = "app.escalada.croquis"` e falha explícita (`GradleException`) em `assembleRelease`/`bundleRelease` se `key.properties` estiver ausente (salvo flag explícita `-PallowDebugSignForCiSmoke=true`).
  - `frontend/ios/Runner/Info.plist`: remoção de `NSMicrophoneUsageDescription` e `NSLocationAlwaysAndWhenInUseUsageDescription`.

### 2.2 Jaula de Arquivos (`Path Traversal`), Integridade de Mídias/Snapshots SQLite e Sanitização de Transporte
- **Utilitário `ValidadorCaminhoConfinado` (`lib/utils/validador_caminho_confinado.dart` + teste 1:1)**:
  - Valida `picoId` contra `^[a-z0-9_-]+$` e caminhos relativos sem segmentos `..`, barras invertidas ou prefixos absolutos, confirmando `p.isWithin(raizCanonica, destinoNormalizado)`.
  - Aplicado obrigatoriamente em `SyncIsolate` (`sync_isolate.dart:98,288-316,338,377-383`), `SyncService.removeCrag` / limpeza de órfãos (`sync_service.dart:1322-1343`), `ServicoCroquiOnline` (`servico_croqui_online.dart:96,205,290-303`), `GerenciadorArquivosLocais` (`gerenciador_arquivos_locais.dart:62-64`) e resolução de imagens locais em `OfflineMarkdown` / `ProvedorImagemAresta._tentarResolverArquivoLocal`.
- **Verificação SHA-256 no cache de imagens online (`lib/widgets/provedor_imagem_aresta.dart:380-402`)**:
  - Calcula `sha256.convert(response.bodyBytes)` contra o `checksumSha256` já presente no `.binarypb` antes de gravar `.$hashEsperado`; em divergência, descarta os bytes, lança `StateError` e reporta via `AppLogger.logFalhaSyncOuDownload`.
- **Validação estrutural de snapshots completos do `catalogo.db` (`sync_service.dart:1077-1116`, `repositorio_catalogo.dart:526-545`)**:
  - Mantém inalterado o fluxo de sincronização incremental por deltas lógicos com o Cloudflare D1 (`versao_catalogo`).
  - Quando `substituirBancoCompleto` recebe os bytes de um download completo de `catalogo.db`, valida em `Isolate.run` sobre arquivo `.tmp` os 16 bytes do magic header (`"SQLite format 3\x00"`) e executa `PRAGMA quick_check` antes do rename atômico — impedindo que respostas truncadas ou HTML de portais cativos corrompam o banco local ou sejam abertas pelo FFI `sqlite3` na thread principal.
- **Transporte, URLs e configuração**:
  - Substituição de concatenação manual de filtros PostgREST e `mailto:` por `Uri.replace(queryParameters: ...)` em `cliente_fila_interacoes_supabase.dart:141-202`, `cliente_cadenas_supabase.dart:106-111,171-175`, `sincronizador_perfil_supabase.dart:146-148` e `subpaginas_pico_view_model.dart:108-119`.
  - Allowlist `https://` + sufixos `*.supabase.co` / `*.arestaclimb.com` em `RemoteConfigService.supabaseUrl` (`remote_config.dart:193-207`).
  - Allowlist de esquemas `{'https', 'http'}` em `OfflineMarkdown.onTapLink` (`markdown_offline.dart:64-67`) e codificação JSON segura de escalares em `EditorDeCroqui._writeConfig` (`editor_croqui.dart:488-496`).

### 2.3 Travas de Concorrência (Caderneta, Fila Comunitária, SyncIsolate) e Sentry
- **`RepositorioCadernetaLocal.sincronizarComNuvem` (`repositorio_caderneta.dart:204-285`)**:
  - Serialização por trava assíncrona única (`Future<void>? _sincronizacaoEmAndamento`) e preservação incondicional em `mescladasPorId` de todo registro local cujo `id` conste em `_idsUpsertPendentes` (e exclusão de qualquer linha remota cujo `id` conste em `_idsRemocaoPendentes`).
- **`DespachanteFilaInteracoes` (`despachante_fila_interacoes.dart:41-96,154-255`)**:
  - `Future<void>? _carregamentoInicial` evitando `_carregada = true` prematuro; mutex em `drenar()`; rastreamento de `idFila` em voo para converter edições/remoções concorrentes em operações `edicao`/`remocao` subsequentes; e remoção pontual por `idFila` sem `_filaPendente.clear()`.
- **`SincronizadorPerfilSupabase` (`sincronizador_perfil_supabase.dart:352,423,469`) e `SyncService`**:
  - Não marcar `perfilRemotoConfirmado: true` em `ServicoAutenticacaoLocal.atualizarPerfilRemoto` quando o `PATCH` remoto falhar.
  - Registrar portas `onError` e `onExit` em `Isolate.spawn(SyncIsolate.entryPoint, ...)` (`sync_service.dart:1466`) para destravar `completer` e `_downloadMutex` em falha abrupta do Isolate; atualizar `_config` *antes* de `_currentMode.value` em `EditorDeCroqui.activateExperimental` (`editor_croqui.dart:558-563`) e injetar `SyncService` existente em `DeepLinkNavigatorService` sem recriar o singleton (`servico_navegacao_deep_link.dart:93`).
- **Observabilidade Sentry (`main.dart` e `app_logger.dart`)**:
  - `SentryFlutter.init` movido para envolver todo o bootstrap de `main()` logo após `WidgetsFlutterBinding.ensureInitialized()`, com `sendDefaultPii = false`, `attachViewHierarchy = false` e callback `beforeSend` / `beforeBreadcrumb` redigindo tokens JWT, `refresh_token`, e-mails e códigos de `previa.arestaclimb.com`; `TelemetryService.logDeepLinkAberto` restrito a `utm_source`, `utm_medium`, `utm_campaign`.
  - `AppLogger.isFalhaConexaoOuTimeout` (`app_logger.dart:324-333`): remove hashes hexadecimais (`\b[0-9a-f]{32,64}\b`) antes da inspeção textual e exige padrão contextual (`\b(?:http|status|code|erro|error)\D{0,12}(?:429|502|503|504)\b`).

---

## 3. Onda 2 — Árvore de Navegação (`ArvoreNavegacao`), Ciclos de Vida e Guardas de Layout

- **Confirmação de Modo Experimental e cold start (`servico_navegacao_deep_link.dart`, `inicializacao_app.dart`, `main.dart`, `funcoes_configuracoes.dart`)**:
  - Se `acceptedLegalVersion < kLegalVersion`, retém `initialUri` sem executar I/O remoto até `_onTermsAccepted()`.
  - Links `previa.arestaclimb.com/<codigo>`, `aresta://previa/<codigo>` e URLs de servidor escaneadas no `QRScannerPage` exibem modal de confirmação com código/host antes de invocar `activateExperimental`.
  - No `QRScannerPage` (`funcoes_configuracoes.dart:350-362`), se `DeepLinkRouteParser.parse(urlEscaneada)` reconhecer rota oficial (`aresta.cc` / `arestaclimb.com`), delega diretamente ao `DeepLinkNavigatorService`.
- **Spinners, Root Navigator e `GlobalSearch` (`funcoes_home.dart:197-210`, `busca_global.dart:265-364`)**:
  - `handlePicoSelection` envolve o diálogo em `PopScope(canPop: false)` e fecha exatamente a `DialogRoute` criada (via `NavigatorState` capturado e flag `dialogoAberto` em `try/finally`), jamais dando `.pop()` na rota `'/'` (`TreeNavigationWrapper`).
  - `GlobalSearch` aguarda ou delega a abertura de pico ao `Navigator` raiz sem depender de `GlobalSearch.context.mounted` após `_fecharModalSePossivel()`, cancela `timerCarregamento` no `dispose()`, checa `if (!mounted) return;` dentro do callback de `150 ms` e remove `&& mounted` do fechamento de `navegadorRaiz.pop()` no `finally`.
- **Interceptadores por nó, `MapasCarrosselNode`, `BetterFeedback` e `PageListenableBuilder`**:
  - `NavegadorArvore` vincula interceptadores de saída ao `NavNode` proprietário (evitando que `PicoDetailsPage` apague seu `onBackInterceptor` ao voltar de `ViaNode`/`SetorNode`/`ControlesNode` com `staysInSameCroqui == true` em `pico.dart:149-151` e consultando o interceptador também em `AppNav.home`).
  - `MapasCarrosselNode` (`nos_modais.dart:90-128`): `toString()` passa a incluir `mapaCaminhoImagem` relativo completo (eliminando colisão de `ValueKey` entre pastas distintas com `mapa.webp`), `isSameNode` preserva `ViaNode` intermediário quando o contexto de via muda, e `MapasCarrosselPage.didUpdateWidget` compara `widget.initialIndex != _viewModel.indiceAtual`.
  - `PopScope` global acima de modais (ou interceptador de botão Voltar no topo de `BetterFeedback`) garante que Voltar feche `BetterFeedback` antes de desempilhar `ModalBottomSheetRoute`/`DialogRoute`.
  - Warm-start em `DeepLinkNavigatorService.processarLink` fecha rotas imperativas ativas em `appNavigatorKey` (`popUntil((r) => r.isFirst)`) antes de `treeController.navigateTo(...)`; `LocalizadorDestinoUid` retorna diagnóstico explícito de `semConexao` quando `sync.syncStatus.value == SyncStatus.offline`; `DatasetResolver.resolve` permite busca de `escaladaNome` mesmo quando `ViaNode.setorNome == null`.
  - `PageListenableBuilder` (`construtor_reativo_pagina.dart:141-207`) deduplica chamadas pós-frame a `getCroqui` por `cragId` e, em erro de resolução em background, poda especificamente o nó inválido da `ArvoreNavegacao` em vez de `AppNav.back(context)` no topo.
  - `LoginPage._concluirFluxoPosAutenticacao` (`login.dart:83-85`): quando `LoginNode.parent` for nó de conteúdo (ex.: `ViaNode`), executa `goBack()` retornando à origem; só navega para `PerfilNode` quando originado de aba base/login direto. Unifica injeção de `datasetRepo` na aba `PerfilPage` (`wrapper_navegacao_arvore.dart:408`).
- **Guardas de ciclo de vida e matemática de layout**:
  - Checagens `if (!mounted) return;` em `_MyAppState._onTermsAccepted` (`main.dart:310`) e `_TermsOfUsePageState._loadDocuments` (`termos_de_uso.dart:98,109`); flag `_descartado` em `EdicaoPerfilViewModel` e `HubPerfilCadernetaViewModel`; `dispose()` de `urlController` (`funcoes_configuracoes.dart:210`), flag `_possuiViewModelProprio` em `PicoDetailsPage`, `didUpdateWidget` em `NearbyCragsCarousel`/`BannerModoExperimental`/`SecaoCadernetaVia` e remoção de `Future`/notifiers recriados dentro de `build()` (`markdown_offline.dart`, `pico.dart:466`, `funcoes_home.dart:301`).
  - Helper `clampSeguro(min, max)` e guardas `.isFinite` / `scale > 0` em `camada_marcadores_globo_explorar.dart:235-236,401`, `gaveta_deslizante_explorar.dart:176,280`, `superficie_globo_explorar.dart:290`, `modelos_clima_pico.dart`, `mapas_carrossel_view_model.dart:133`, `setor.dart:354`, `grupo.dart:376` e `unawaited(...)` encapsulados com captura para `AppLogger`.

---

## 4. Onda 3 — Princípio XI (Zero Dados Inventados) e Princípio IX (Orçamento de Meio Frame)

- **Remoção de dados sintéticos/placeholders em produção (`frontend/lib/`)**:
  - `MarcadorPicoGlobo`: `altitudePicoMetros` e `altitudeBaseMetros` passam a `int?` (`null` quando `CotaAltimetricaPico` ausente em `funcoes_explorar.dart:70-71`), omitindo o badge de metros em `componentes_marcador_globo.dart:264,351-354`.
  - `MalhaRelevoLod.gerarAmostrasPico` (`malha_relevo_lod.dart:258-346`) e `PintorCurvasNivelGlobo` (`pintor_curvas_nivel_globo.dart:78-115`): quando `!pico.temGradeDemReal`, renderizam superfície plana sem colinas gaussianas procedurais e sem rótulos `"400 m"`/`"600 m"`.
  - `extrairSiglaUfPico` (`funcoes_explorar.dart:31-57`): consome `ResumoCroqui.estado` propagado do índice/catálogo (removendo os retângulos aproximados de latitude/longitude que rotulavam SC/PR como `RS` e Norte/Nordeste como `BA`).
  - `AppVersionChecker.getStoreUrl` (`verificador_versao_app.dart:46-49`): retorna `null`/vazio no iOS quando `remoteConfig.storeUrlIos` estiver vazio, ocultando o botão de loja em vez de abrir `'https://apps.apple.com/app/idXXXXXXXXX'`.
- **Execução fora do UI Isolate (`< 4 ms` a 120 fps / `< 8 ms` a 60 fps)**:
  - Migração de `readAsBytesSync`/`listSync`/`readAsStringSync` + `sha256.convert` + `fromBuffer` para I/O assíncrono e `Isolate.run` em `feedback_metadata_collector.dart:278,371,413`, `imagem_arquivo_aresta.dart:123`, `provedor_imagem_aresta.dart:525`, `armazenamento_clima_local.dart:94,126` e `gerenciador_arquivos_locais.dart:26,34`.
  - Extração de isolinhas `ExtratorCurvasNivelMundo` (`superficie_globo_explorar.dart:248`) movida para `Isolate.run` assíncrono com swap atômico de resultado; bitmask terra/oceano pré-computado uma única vez para substituir os `1.564` raycasts por quadro em `pintor_terreno_vetores_globo.dart:81-110`.
  - Debounce + memoização de `Fuzzy` em `busca_global.dart:789-859` e `ExplorarViewModel.picosFiltrados` (`explorar_view_model.dart:431-565`); virtualização `CustomScrollView` + `SliverList.builder` em `setores_page.dart:489-590`; e query única `WHERE uid IN (...)` em `catalogo_vias_caderneta.dart:92-111`.

---

## 5. Onda 4 — Limpeza de Código Morto, Modularidade MVVM (`<= 650` Linhas) e Suíte Determinística

- **Remoção imediata de código morto (`~1.450+` linhas)**:
  - Exclusão integral de `lib/view/function_library/grupo_functions.dart`, `lib/services/http/baixador_atualizacoes.dart`, `lib/pages/gps.dart`, `lib/view/function_library/gps_functions.dart` e `lib/widgets/sobreposicao_link.dart`.
  - Remoção de `EstadoFiltrosIndice`, `PainelFiltrosIndice.exibir` e ramo `_modoLegado` em `painel_filtros_indice.dart` (`~445` linhas), dos builders sem chamadores em `setor_functions.dart` (`~343` linhas) e `biblioteca_funcoes_comuns.dart` (`~270` linhas), de `_pendenciasAtomicas` inerte em `sync_service.dart:99-128` e dos métodos duplicados `@visibleForTesting` em `carrossel_picos_proximos.dart:202-236`.
- **Isolamento MVVM ("Dumb UI") e quebra dos 13 monólitos `> 650` linhas**:
  - Expansão de `test/arquitetura/isolamento_mvvm_modulos_test.dart` para varrer **100%** dos arquivos de `lib/pages/`, `lib/widgets/`, `lib/view/function_library/` e `lib/view/view_models/` sem isenções `continue`.
  - Realocação de `provedor_imagem_aresta.dart`, `imagem_arquivo_aresta.dart` e `dados_cartao_compartilhamento.dart` de `lib/widgets/` para `lib/services/`.
  - Remoção de `package:flutter/material.dart` e `BuildContext` de `meus_croquis_view_model.dart`, `home_view_model.dart` e `configuracoes_view_model.dart`, e gerenciamento correto de ciclo de vida (`initState`/`dispose`) nos ViewModels hoje instanciados em `build()` (`comunidade.dart`, `explorar_local_page.dart`, `regras_pico_page.dart`, `comunidade_pico_page.dart`).
  - Decomposição modular abaixo de `650` linhas (com espelhamento 1:1 de testes e docstrings em PT-BR) para: `mapa_interativo.dart` (`2.636L`), `painel_filtros_indice.dart` (`1.736L`), `sync_service.dart` (`1.651L`), `funcoes_configuracoes.dart` (`1.212L`), `busca_global.dart` (`1.116L`), `comunidade_functions.dart` (`941L`), `repositorio_dataset.dart` (`927L`), `filtro_grau_escalada.dart` (`858L`), `biblioteca_funcoes_comuns.dart` (`812L`), `repositorio_catalogo.dart` (`777L`), `via_functions.dart` (`722L`), `grupo.dart` (`706L`) e `editor_croqui.dart` (`652L`).
- **Confiabilidade da suíte de testes, espelhamento 1:1 e fim de `mocktail`**:
  - Correção da intermitência em `test/view/view_models/explorar_view_model_test.dart:451,547-573,951-979` (aguardar `Future` determinístico de inicialização do `ServicoClimaAltimetria` em vez de `Future.delayed(25ms)`, injetar `relogioAgora` fixo e isolar `ServicoClimaAltimetria.instancia` no `tearDown`).
  - Alinhamento dos caminhos espelhados 1:1 em `test/` (`pagina_modal_bottom_sheet_test.dart`, `cores_app_test.dart`, subpastas `services/dataset/...` e consolidação dos 3 pares de testes duplicados).
  - Remoção de `mocktail` do `pubspec.yaml` e migração das 9 suítes restantes + 4 arquivos de `test/mocks/` para bibliotecas `*_fake.dart` determinísticas com seus respectivos `*_fake_test.dart`, elevando os arquivos ativos de produção a **100% de cobertura comportamental LCOV**.
