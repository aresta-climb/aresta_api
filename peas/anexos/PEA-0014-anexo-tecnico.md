# PEA-0014 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0014](../PEA-0014-navegacao-quatro-abas-croquis-offline.md) registrando os identificadores exatos da árvore de navegação declarativa, módulos MVVM, chaves de internacionalização e invariantes de performance no repositório `aresta_app`.

---

## 1. Árvore de Navegação Declarativa (`frontend/lib/navigation/`)

- **`TreeNavigationWrapper` (`lib/navigation/wrapper_navegacao_arvore.dart`)**:
  - `IndexedStack` das abas primárias reduzido para **4 posições**:
    - Índice `0`: `HomeNode` (`HomePage`)
    - Índice `1`: `BrowseNode` (`ExplorarPage`)
    - Índice `2`: `ComunidadeNode` (`ComunidadePage`)
    - Índice `3`: `PerfilNode` (`HubPerfilCadernetaPage` quando autenticado; redireciona para `LoginNode` empilhado quando desautenticado; toque longo aciona `AppNav.toSettings(context)`).
  - Abas inativas ou cobertas por páginas empilhadas (`cobertaPorPilha: paginasEmpilhadas.isNotEmpty`) permanecem com `TickerMode(enabled: false)`.
- **`MeusCroquisNode` (`lib/navigation/arvore/nos_principais.dart` e `funcoes_navegacao.dart`)**:
  - Convertido em nó empilhado (`pushedNodes`) no `Navigator` declarativo via `AppNav.toMeusCroquis(context)`.
  - Preserva a regra de retorno `ArvoreNavegacao.voltar(pularPerfil: true)` quando empilhado a partir de `LoginNode` sem sessão ativa, devolvendo o escalador diretamente à aba base anterior sem passar por um `PerfilNode` vazio.

---

## 2. Módulos MVVM, Páginas e Widgets Impactados (`frontend/lib/`)

- **`lib/pages/meus_croquis.dart`**:
  - Inclusão de `BotaoVoltarComRetornoInicio` na `AppBar` (toque simples: `AppNav.back(context)`; toque longo: `AppNav.home(context)`).
  - Estado vazio (`0` croquis baixados) com CTA navegando para `BrowseNode` (`Explorar`).
- **`lib/pages/login.dart` e `lib/view/view_models/login_view_model.dart`**:
  - Comando declarativo e botão secundário `"Meus croquis offline"` ao lado de `"Abrir configurações do app"`, registrando telemetria de acesso offline sem exigir autenticação.
- **`lib/pages/hub_perfil_caderneta.dart`, `lib/view/function_library/funcoes_hub_perfil_caderneta.dart` e `lib/view/view_models/hub_perfil_caderneta_view_model.dart`**:
  - Novo cartão de menu `"Meus croquis offline"` escutando reativamente `DatasetRepository.activeDataset` para exibir a contagem exata de `downloadedPicos.length`.
- **`lib/view/function_library/funcoes_home.dart`, `lib/view/view_models/home_view_model.dart` e `lib/widgets/home/`**:
  - Seção condicional de acesso rápido aos croquis salvos exibida na `HomePage` exclusivamente quando `downloadedPicos.isNotEmpty`, com abertura direta via `handlePicoSelection` e atalho `"Ver todos"` para `AppNav.toMeusCroquis(context)`.
  - Quando `downloadedPicos.isEmpty`, a seção é omitida integralmente (zero dados mockados/placeholders, conforme Princípio XI).
- **`lib/idioma/`**:
  - Adição e revisão das chaves de rótulos e descrições nos 5 dicionários (`dicionario_pt.dart`, `dicionario_en.dart`, `dicionario_es.dart`, `dicionario_de.dart`, `dicionario_nl.dart`).

---

## 3. Performance e Observabilidade

- **Orçamento de Meio Frame (`< 4 ms` a 120 fps)**:
  - Contagem e listagem consomem `DatasetRepository.activeDataset.value?.downloadedPicos` em memória `O(1)` (`< 1 ms`), hidratado previamente pelo `SyncIsolate`, sem qualquer chamada síncrona de sistema de arquivos no UI Isolate.
- **Fail-Fast e Sentry (`AppLogger`)**:
  - Falha ao abrir ou desserializar um `.binarypb` listado como baixado reporta imediatamente `AppLogger.instance.logError` com `StackTrace` completo ao Sentry/Crashlytics e apresenta feedback explícito ao usuário.
