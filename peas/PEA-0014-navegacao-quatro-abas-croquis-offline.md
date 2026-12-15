# PEA-0014: Barra Inferior de 4 Abas e Acesso Multi-Ponto a Croquis Offline

- **PEA**: PEA-0014
- **Status**: Em Revisão
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-15
- **Repositórios Impactados**: aresta_app

## 1. Resumo

Reduz a barra de navegação inferior principal do aplicativo Aresta Climb de 5 para 4 abas (`Início`, `Explorar`, `Comunidade` e `Perfil`), convertendo a tela `Meus Croquis` em página empilhada na árvore de navegação acessível por três pontos complementares e 100% offline: uma seção contextual de acesso rápido na tela `Início` (exibida quando houver ao menos um croqui baixado), um cartão dedicado no menu do `Perfil` e um botão direto na tela de `Login` para escaladores sem conta autenticada.

## 2. Problema e Motivação

Feedback direto de usuários apontou que 5 botões simultâneos na barra de navegação inferior comprimem as áreas de toque para o polegar e apertam os rótulos traduzidos nos 5 idiomas suportados pelo aplicativo (especialmente em alemão e holandês). Ao mesmo tempo, o acesso rápido aos croquis salvos localmente para uso sem sinal de celular no pé da via é essencial tanto para escaladores autenticados quanto para escaladores que utilizam o aplicativo sem conta.

## 3. Experiência do Usuário e Operação Offline

Do ponto de vista do escalador, toda a descoberta e abertura de guias salvos permanece **100% funcional offline** e sem exigir criação de conta:

- **Barra inferior enxuta com 4 abas**: apresenta apenas `Início` (índice 0), `Explorar` (índice 1), `Comunidade` (índice 2) e `Perfil` (índice 3, preservando o avatar/ícone de estado e o atalho de toque longo para `Configurações`).
- **Acesso contextual em 1 toque na tela `Início`**: quando o dispositivo possuir 1 ou mais croquis salvos localmente (`downloadedPicos.isNotEmpty`), a tela `Início` exibe uma seção dedicada aos guias salvos offline com abertura direta dos croquis e atalho `"Ver todos"` para `MeusCroquisPage`. Quando nenhum guia estiver baixado (`0` croquis locais), a seção é omitida integralmente sem exibir dados simulados ou placeholders artificiais.
- **Acesso no Hub de `Perfil` (usuário autenticado)**: o menu vertical do `Perfil` passa a exibir o cartão `"Meus croquis offline"` (com contagem real dos guias salvos em disco) logo junto a `"Minha caderneta"`.
- **Acesso na tela de `Login` (usuário desautenticado)**: ao tocar na 4ª aba (`Perfil`) sem sessão ativa, a `LoginPage` exibe o botão `"Meus croquis offline"` junto ao atalho `"Abrir configurações do app"`, empilhando `MeusCroquisNode` sem exigir login ou conexão de rede e retornando diretamente à aba anterior ao voltar (saltando `PerfilNode`).
- **Cabeçalho de retorno em `MeusCroquisPage`**: por deixar de ser aba raiz da barra inferior, `MeusCroquisPage` passa a incluir `BotaoVoltarComRetornoInicio` em seu topo (toque simples volta um nível na árvore; toque longo retorna imediatamente à `HomeNode`) e ação de estado vazio para abrir a aba `Explorar` quando não houver downloads locais.

## 4. Fora de Escopo

- Sincronização em nuvem da lista de croquis baixados vinculada à conta do usuário.
- Alterações em contratos compartilhados (`proto/`, `sql/` ou `openapi/`) ou em serviços de `aresta_backend` e `aresta_db`.
- Redesenho interno das páginas `ComunidadePage`, `CadernetaPage` ou `ExplorarPage`.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (sem comunicação nova ou alterada entre processos; mudança restrita à árvore de navegação declarativa e camada de apresentação MVVM local em `aresta_app`).
- **`aresta_app`**:
  - `lib/navigation/`: `TreeNavigationWrapper` passa a manter 4 abas base no `IndexedStack` (`HomeNode`, `BrowseNode`, `ComunidadeNode` e `PerfilNode` autenticado, com `TickerMode` pausado nas abas inativas/cobertas); `MeusCroquisNode` passa a ser tratado como nó empilhado (`pushedNodes`) no `Navigator` declarativo via `AppNav.toMeusCroquis(context)`, preservando a regra de `ArvoreNavegacao.voltar(pularPerfil: true)` quando acionado a partir de `LoginNode` sem sessão ativa.
  - `lib/pages/meus_croquis.dart`: adição de `BotaoVoltarComRetornoInicio` no cabeçalho e botão de estado vazio navegando para `BrowseNode`.
  - `lib/pages/login.dart` e `lib/view/view_models/login_view_model.dart`: inclusão do comando e botão declarativo `"Meus croquis offline"` com telemetria.
  - `lib/pages/hub_perfil_caderneta.dart`, `lib/view/function_library/funcoes_hub_perfil_caderneta.dart` e `lib/view/view_models/hub_perfil_caderneta_view_model.dart`: adição do item de menu `"Meus croquis offline"` refletindo reativamente a contagem real de `DatasetRepository.activeDataset`.
  - `lib/view/function_library/funcoes_home.dart`, `lib/view/view_models/home_view_model.dart` e `lib/widgets/home/`: adição da seção condicional de croquis salvos offline na `HomePage` quando `downloadedPicos.isNotEmpty`.
  - `lib/idioma/`: chaves traduzidas nos 5 idiomas (`pt`, `en`, `es`, `de`, `nl`).
- **`aresta_backend`, `aresta_db`, `arestaclimb.com` e `fixalog`**: sem impacto.

## 6. Fluxo de Dados e Arquitetura

```mermaid
flowchart TD
    Barra4Abas["Barra Inferior (4 Abas: Início, Explorar, Comunidade, Perfil)"] --> AbaInicio["Aba Início (HomePage)"]
    Barra4Abas --> AbaPerfil{"Aba Perfil tocada"}
    AbaPerfil -- "Autenticado" --> HubPerfil["HubPerfilCadernetaPage"]
    AbaPerfil -- "Desautenticado" --> TelaLogin["LoginPage (sem exigir conta)"]
    AbaInicio -- "Seção condicional (>= 1 croqui salvo)" --> RotaCroquis["AppNav.toMeusCroquis -> MeusCroquisNode"]
    HubPerfil -- "Cartão Meus croquis offline" --> RotaCroquis
    TelaLogin -- "Botão Meus croquis offline (salta PerfilNode)" --> RotaCroquis
    RotaCroquis --> PaginaCroquis["MeusCroquisPage (com BotaoVoltarComRetornoInicio)"]
    PaginaCroquis --> LeituraLocal["DatasetRepository.activeDataset (memória O(1) < 1ms)"]
    LeituraLocal -- "Integridade OK" --> AbrirPico["AppNav.toPico -> PicoNode (100% Offline)"]
    LeituraLocal -- "Arquivo local corrompido/ausente" --> ErroSentry["Fail-Fast: AppLogger.logError no Sentry + SnackBar"]
```

- **Orçamento de Meio Frame (`< 4ms` a 120fps)**: a listagem e a contagem de croquis salvos consomem diretamente `DatasetRepository.activeDataset.value?.downloadedPicos` já hidratado em memória pelo `SyncIsolate` / inicialização offline-first, sem qualquer I/O síncrono de disco no UI Isolate.
- **Fail-Fast e Observabilidade Obrigatória no Sentry**: nenhuma lista fictícia ou fallback silencioso é exibido. Caso um croqui listado como baixado falhe ao carregar seu `.binarypb` local, `handlePicoSelection` e `DatasetRepository` reportam imediatamente a quebra de integridade via `AppLogger.instance.logError` (com `StackTrace` completo enviado ao Sentry/Crashlytics) e informam o usuário de forma explícita.

## 7. Alternativas Descartadas e Riscos

- **Manter 5 abas na barra inferior reduzindo tipografia e espaçamento**: descartado por prejudicar ergonomia de toque com uma mão e manter truncamento em idiomas com palavras longas (`Deutsch` / `Nederlands`).
- **Restringir `Meus Croquis` apenas ao menu interno do `Perfil` autenticado**: descartado por bloquear ou confundir escaladores sem conta no pé da via sem sinal de celular.
- **Remover `Comunidade` em vez de `Meus Croquis` da barra inferior**: avaliado durante a exploração pré-PEA e descartado em favor de manter `Comunidade` visível na barra principal enquanto os croquis baixados ganham destaque contextual direto na tela `Início` (quando existentes) além dos atalhos permanentes em `Perfil` e `Login`.
