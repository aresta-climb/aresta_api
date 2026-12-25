# PEA-0029 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0029](../PEA-0029-padronizacao-feedback-e-fechamento-ios.md) detalhando o inventário exato de arquivos, componentes declarativos (Dumb UI), regras de foco de teclado no iOS, propagação contextual de `cragId` no feedback e testes arquiteturais obrigatórios em `aresta_app`.

---

## 1. Componente Compartilhado de Cabeçalho e Descarte de Modais (`frontend/lib/widgets/`)

- **Novo widget modular `CabecalhoModalAresta` (`lib/widgets/bottom_sheets/cabecalho_modal_aresta.dart` + `cabecalho_modal_aresta_test.dart` espelhado 1:1)**:
  - Renderiza de forma padronizada e fixa (fora do `SingleChildScrollView` interno do modal):
    1. Alça visual superior centralizada (`36x4 dp`, `ashGrey` 40%).
    2. Linha de cabeçalho com botão explícito de voltar/fechar (`IconButton` com alvo mínimo de toque `48x48 dp`, tooltip localizado `ChaveTexto.comumVoltar` / `ChaveTexto.comumFechar`, acionando `aoFechar` / `Navigator.of(context).maybePop()`), coluna flexível de `titulo` e `subtitulo` opcional (com `TextOverflow.ellipsis`) e `acoes` opcionais à direita (ex.: botão `"Limpar"` e/ou `buildFeedbackButton`).
  - **Descarte ergonômico do teclado no iOS**:
    - Nas folhas com `TextField` (`ModalRegistroCadena`, `_FormularioAlertaViaSheet`, `_FormularioEditarComentarioVia`, seletor pesquisável de clubes em `dialogos_hub_perfil.dart`), configurar `onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus()` nos `TextField`s (ou contêiner `GestureDetector(behavior: HitTestBehavior.translucent, onTap: () => FocusScope.of(context).unfocus())`), recolhendo o teclado virtual do iOS ao tocar fora sem perder o rascunho digitado e sem interferir em gestos de scroll.

---

## 2. Inventário de Modais Padronizados com Saída Explícita no iOS

Aplicação obrigatória de `CabecalhoModalAresta` (ou botão explícito equivalente no cabeçalho fixo com `Key` semântica testável):

1. **Submissão e Edição de Ascensão (`lib/widgets/caderneta/modal_registro_cadena.dart`)**:
   - Substituir `_AlcaArrasteModal` + `_CabecalhoModal` por `CabecalhoModalAresta` com botão explícito de voltar/fechar (`Key('btn_fechar_modal_registro_cadena')`) visível acima do `Flexible(child: SingleChildScrollView(...))` mesmo com teclado aberto.
   - Habilitar recolhimento do teclado ao tocar fora de `CampoNotasPrivadasAscensao` e do campo de comentário público em `SecaoContribuicaoPublicaAscensao`.
2. **Inspeção de Alerta de Segurança na Via (`exibirModalInspecaoAlertaVia` em `lib/widgets/via/bolha_alerta_seguranca_via.dart`)**:
   - Adicionar botão explícito de fechar (`Key('btn_fechar_modal_inspecao_alerta')`) no topo direito ao lado do cabeçalho da categoria do alerta (garantindo saída clara no iOS inclusive quando o usuário está deslogado ou já confirmou o alerta).
3. **Formulários de Reporte/Edição de Alerta e Edição de Comentário (`lib/widgets/via/modais_edicao_interacao_via.dart`)**:
   - Adicionar `CabecalhoModalAresta` com botão de voltar/fechar no topo (visível acima do teclado do iOS) + `onTapOutside` de `unfocus` nos campos de texto.
4. **Seletor Pesquisável de Clubes e Modal de Dados e Privacidade (`lib/widgets/perfil/dialogos_hub_perfil.dart`)**:
   - Adicionar `CabecalhoModalAresta` com botão de voltar/fechar no seletor de clubes (`Key('btn_fechar_seletor_clube_perfil')`) + `onTapOutside` no `campo_pesquisar_clube_perfil`, mantendo consistência com os demais modais do perfil.
5. **Filtros e Ordenação da Aba Explorar (`lib/widgets/explorar/modal_filtros_ordenacao_explorar.dart`)**:
   - Integrar botão explícito de fechar (`Key('btn_fechar_filtros_explorar')`) e `buildFeedbackButton` no cabeçalho fixo ao lado da ação `"Limpar"` (espelhando a ergonomia já adotada em `lib/widgets/painel_filtros_indice.dart`).

---

## 3. Restauração Contextual do Botão de Feedback (`buildFeedbackButton`)

- **`ViaPage` (`lib/pages/via.dart`)**:
  - Incluir `buildFeedbackButton(context, color: cores.ashGrey)` em `AppBar.actions` (ao lado de `btn_reportar_alerta_via` e do botão de compartilhamento).
  - Validar em teste de integração/widget que acionar o feedback dentro da `ViaPage` resolve `cragId` ativo na árvore (`ViaNode` / `TreeNavigationController`), exibindo o `SegmentedButton` contextual (`"Sobre o Croqui"` vs `"Sobre o App"`) conforme `openspec/specs/in-app-feedback-categorizacao/spec.md`.
  - Validar ausência de `RenderFlex overflow` em largura compacta (`320 px`) nos idiomas suportados quando os três ícones de `actions` e o título do pico estão visíveis simultaneamente.
- **`LoginPage` (`lib/widgets/autenticacao/componentes_login.dart` — `BarraTopoLogin`)**:
  - Incluir `buildFeedbackButton(context, color: cores.ashGrey)` alinhado à extremidade final da `BarraTopoLogin` (com `MainAxisAlignment.spaceBetween` / `Spacer`), abrindo em modo neutro (`tipoFeedback: "app"`, sem `SegmentedButton`).
- **`ModalFiltrosOrdenacaoExplorar` (`lib/widgets/explorar/modal_filtros_ordenacao_explorar.dart`)**:
  - Incluir `buildFeedbackButton(context, color: colors.ashGrey)` no cabeçalho do modal (fechando ou preservando o contexto limpo para captura via `BetterFeedback` e emitindo telemetria `acao_feedback`).

---

## 4. Guarda Automatizada no CI e Observabilidade

- **Novo teste arquitetural `frontend/test/architecture/conformidade_feedback_e_fechamento_ios_test.dart`**:
  1. **Cobertura de `buildFeedbackButton` em páginas (`frontend/lib/pages/**/*.dart`)**:
     - Varre todos os arquivos `.dart` em `lib/pages/` e exige que cada página utilize `buildCommonAppBar`, `AppBarHomeAresta`, `BarraBuscaFiltrosExplorar`, `BarraTopoLogin` (com `buildFeedbackButton`) ou invoque `buildFeedbackButton` diretamente.
     - Allowlist estrita e documentada apenas para telas transitórias/bloqueantes de sistema onde captura de feedback não se aplica: `tela_splash_inicial.dart`, `tela_migracao_banco.dart` e `perfil.dart` (wrapper/redirecionador legado, caso ainda presente).
  2. **Cobertura de controle explícito de fechamento em `showModalBottomSheet`**:
     - Varre todos os arquivos em `lib/` que invocam `showModalBottomSheet` e verifica que o arquivo constrói `CabecalhoModalAresta` ou expõe controle explícito de fechamento/cancelamento (`Icons.close`, `BotaoVoltarComRetornoInicio` ou botão dedicado com `Navigator.pop` / `maybePop`), impedindo novos bottom sheets sem saída no iOS.
- **Performance e Sentry**:
  - Zero trabalho síncrono pesado no UI Isolate (`< 1 ms`, dentro do orçamento de `< 4 ms` a 120 fps).
  - Falhas inesperadas no fluxo de captura/compressão/persistência do feedback continuam obrigatoriamente reportadas via `AppLogger.instance.logError` com `StackTrace` completo ao Sentry.
