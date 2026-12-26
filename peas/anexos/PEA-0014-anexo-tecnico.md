# PEA-0014 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0014](../PEA-0014-navegacao-quatro-abas-croquis-offline.md) registrando os identificadores exatos da árvore de navegação declarativa, módulos MVVM, telemetria, chaves de internacionalização e invariantes de performance no repositório `aresta_app`.

---

## 1. Árvore de Navegação Declarativa (`frontend/lib/navigation/`)

- **`TreeNavigationWrapper` (`lib/navigation/wrapper_navegacao_arvore.dart`)**:
  - `IndexedStack` das abas primárias reduzido para **3 posições**:
    - Índice `0`: `HomeNode` (`HomePage` — recomendações + carrossel horizontal `SecaoCroquisSalvosHome`)
    - Índice `1`: `BrowseNode` (`ExplorarPage` — descoberta por mapa/globo e filtros fora das recomendações)
    - Índice `2`: `PerfilNode` (`HubPerfilCadernetaPage` acessível tanto autenticado quanto desautenticado; toque longo na aba continua acionando `AppNav.toSettings(context)`).
  - Remoção de `ComunidadeNode` do `IndexedStack` da barra inferior (eliminando `ComunidadePage` como aba primária isolada e integrando seus cartões à segunda seção de `HubPerfilCadernetaPage`).
  - Abas inativas ou cobertas por páginas empilhadas (`cobertaPorPilha: paginasEmpilhadas.isNotEmpty`) permanecem com `TickerMode(enabled: false)`.
- **`MeusCroquisNode` e `LoginNode` (`lib/navigation/arvore/nos_principais.dart` e `funcoes_navegacao.dart`)**:
  - `MeusCroquisNode` opera como nó empilhado (`pushedNodes`) no `Navigator` declarativo via `AppNav.toMeusCroquis(context)`.
  - `LoginNode` é empilhado apenas sob ação explícita de autenticação (ex.: botão `"Entrar na conta"` no topo do `HubPerfilCadernetaPage` deslogado ou tentativa de interação comunitária autenticada na via), sem bloquear o acesso à aba `PerfilNode`.

---

## 2. Módulos MVVM, Páginas e Widgets Impactados (`frontend/lib/`)

- **`lib/pages/hub_perfil_caderneta.dart`, `lib/view/function_library/funcoes_hub_perfil_caderneta.dart` e `lib/view/view_models/hub_perfil_caderneta_view_model.dart`**:
  - Estruturação visual declarativa (Dumb UI) da página em **2 seções distintas**:
    1. **Seção 1 — Conta e Escaladas do Usuário**:
       - Quando autenticado: cabeçalho do atleta (avatar, nome, clube/associação e edição de perfil) + barra de 4 métricas esportivas.
       - Quando desautenticado: cartão claro de convite para entrar/sincronizar conta (`AppNav.toLogin(context)`), sem esconder o restante da página.
       - Cartões de ação esportiva/offline: `"Minha caderneta"` (`AppNav.toCaderneta(context)`) e `"Meus croquis offline"` (`AppNav.toMeusCroquis(context)`, escutando reativamente `DatasetRepository.activeDataset` com a contagem `downloadedPicos.length`).
    2. **Seção 2 — Aplicativo e Comunidade**:
       - Cartão `"Configurações"` (`AppNav.toSettings(context)`).
       - Cartões institucionais e comunitários migrados de `ComunidadeViewModel`: `"Sobre o Time"` (`SobreTimeNode`), canais oficiais (*WhatsApp*, *Instagram*, *LinkedIn*, *Discord*, *GitHub* via `acionarLinkComunidade`), `"Termos de Uso e Privacidade"` (`TermsOfUseNode`) e rodapé de versão do aplicativo.
- **`lib/widgets/home/secao_croquis_salvos_home.dart`, `lib/view/function_library/funcoes_home.dart` e `lib/view/view_models/home_view_model.dart`**:
  - Carrossel horizontal `SecaoCroquisSalvosHome` exibido na `HomePage` exclusivamente quando `downloadedPicos.isNotEmpty`, com abertura direta em 1 toque via `handlePicoSelection(..., source: 'home_salvos_offline')` e atalho `"Ver todos"` para `AppNav.toMeusCroquis(context)`.
  - Quando `downloadedPicos.isEmpty`, retorna `SizedBox.shrink()` (zero placeholders ou dados mockados, conforme Princípio XI).
- **`lib/pages/meus_croquis.dart` e `lib/pages/login.dart`**:
  - `MeusCroquisPage` mantém `BotaoVoltarComRetornoInicio` na `AppBar` e CTA de estado vazio apontando para `BrowseNode` (`Explorar`).
  - `LoginPage` preserva os atalhos secundários `"Meus croquis offline"` e `"Abrir configurações do app"` para fluxos iniciados a partir de ações autenticadas em campo sem internet.
- **Telemetria (`lib/services/firebase/telemetria.dart`)**:
  - Evento `navegar_aba` (`inicio`, `explorar`, `perfil`) e origens de abertura de croquis offline (`home_salvos_offline`, `perfil_meus_croquis`, `login_offline`) permitem acompanhar empiricamente a frequência de uso de cada ponto de entrada.

---

## 3. Performance e Observabilidade

- **Orçamento de Meio Frame (`< 4 ms` a 120 fps)**:
  - O carrossel `SecaoCroquisSalvosHome` e o contador em `HubPerfilCadernetaViewModel` consomem `DatasetRepository.activeDataset.value?.downloadedPicos` em memória `O(1)` (`< 1 ms`), hidratado previamente pelo `SyncIsolate`, sem qualquer leitura síncrona de disco no UI Isolate.
- **Fail-Fast e Sentry (`AppLogger`)**:
  - Qualquer falha ao abrir ou desserializar um `.binarypb` listado como baixado reporta imediatamente `AppLogger.instance.logError` com `StackTrace` completo ao Sentry/Crashlytics e apresenta feedback explícito ao escalador.
