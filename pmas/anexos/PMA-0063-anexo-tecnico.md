# PMA-0063 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0063](../PMA-0063-gestao-espaco-ordenacao-exclusao-lote-meus-croquis.md) reunindo toda a especificação técnica de baixo nível necessária para a geração dos OpenSpecs, revisão adversarial (Swarm) e implementação em TDD — mantendo o documento principal leve e agradável para leitura humana.

---

## 1. Contratos Canônicos e Fronteiras (`aresta_api`)

Nenhum arquivo em `proto/`, `sql/` ou `openapi/` é criado ou modificado. O `aresta_app` reaproveita diretamente o campo já compilado pelo `aresta_db` em `proto/indice.proto`:

- `ResumoCroqui.tamanho_bytes` (`Int64` / `fixnum`, exposto no modelo `Pico.tamanhoBytes` carregado por `DatasetRepository.loadIndiceToMemory`).

---

## 2. Alterações por Repositório e Módulo

### `aresta_app` (`frontend/`)

1. **`frontend/lib/services/repositorio_dataset.dart` e `frontend/lib/services/dataset/` (+ testes 1:1):**
   - **Resolução leve de tamanho por croqui (`obterTamanhoBytesCroquisSalvos`):**
     - Base `O(1)` em memória: lê `Pico.tamanhoBytes` (`ResumoCroqui.tamanho_bytes` vindo de `indice.binarypb`) para cada `cragId` em `activeDataset.value.picosBaixados` — **sem** executar `list()` ou `stat()` recursivo sobre as imagens e `.binarypb` do croqui;
     - Complemento leve opcional para traduções locais: verifica de forma assíncrona não bloqueante (fora da pintura de UI) apenas se existe o subdiretório `$downloadsPath/$cragId/traducoes/` (no máximo 8 arquivos `.binarypb` pequenos da `PMA-0023`) e soma seus bytes ao `tamanhoBytes` pré-computado. Se `Pico.tamanhoBytes <= 0` (ex.: sessão experimental sem índice compilado) e não houver medição válida, retorna `null` (proibido exibir `0,0 MB` fabricado).
   - **Exclusão em lote coalescida (`excluirCroquisEmLote`):**
     - Assinatura: `Future<ResultadoExclusaoLoteCroquis> excluirCroquisEmLote(Set<String> idsSelecionados, {Set<String> downloadsEmAndamento = const <String>{}})`;
     - Ignora preventivamente itens presentes em `downloadsEmAndamento`, remove `$downloadsPath/$id` e eventuais artefatos dinâmicos locais `$docsPath/dinamico/picos/$id`, atualiza `recent_picos.yaml` uma única vez e emite **uma única atribuição coalescida** em `activeDataset.value`.
2. **`frontend/lib/view/view_models/card_croqui_view_model.dart` e `frontend/lib/view/view_models/meus_croquis_view_model.dart` (+ testes 1:1):**
   - Adicionar `int? tamanhoBytes` e `String? tamanhoFormatado` em `CardCroquiViewModel`;
   - Em `MeusCroquisViewModel`: `OrdenacaoMeusCroquis { recentes, maiorTamanho, alfabetica }`, `int? totalBytesOcupados`, estado completo de seleção múltipla (`modoSelecaoAtivo`, `idsSelecionados`, `bytesSelecionadosParaLiberar`), escuta reativa de `syncService.downloadingCrags` para desmarcar/bloquear downloads em voo e método `excluirSelecionados()`.
3. **`frontend/lib/pages/meus_croquis.dart` e `frontend/lib/view/function_library/meus_croquis_functions.dart` (+ testes 1:1):**
   - Resumo de espaço total no cabeçalho, chips de ordenação, checkboxes no modo de seleção (com entrada por botão *"Selecionar"* ou *long-press* no `OfflineCragCard`), barra inferior com soma dinâmica a liberar, `PopScope` local que cancela o modo de seleção no primeiro Voltar antes de desempilhar `MeusCroquisNode`, e preservação intacta do botão `Icons.sync`.
4. **`frontend/lib/i18n/<9-idiomas>/meus_croquis.i18n.yaml`:**
   - Chaves novas traduzidas nos 9 idiomas (`pt-BR`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ar`, `ja`) via `slang`.

---

## 3. Modelagem de Dados, Ordenação e Formatação

- **Cálculo de tamanho por `cragId`:**
  - `tamanhoTotalCroqui(cragId) = pico.tamanhoBytes + bytesTraducoesLocais(cragId)` (quando `pico.tamanhoBytes > 0`);
  - Formatação localizada: `< 1024 * 1024` em `KB` inteiros; `>= 1 MB` e `< 1024 MB` em `MB` com 1 casa decimal; `>= 1024 MB` em `GB` com 2 casas decimais.
- **Regras determinísticas de `OrdenacaoMeusCroquis`:**
  1. `recentes`: preserva a ordem de `activeDataset.value.picosBaixados` já ordenada por `gerenciadorPrioridade` (`recent_picos.yaml`, atualizada em `updatePriorityAfterNavigation`), com desempate alfabético estável;
  2. `maiorTamanho`: decrescente por `tamanhoBytes ?? -1`, com desempate alfabético pelo `titulo`;
  3. `alfabetica`: crescente normalizado sem diacríticos pelo `titulo`.

---

## 4. Comportamento Fail-Fast, Observabilidade (Sentry), Performance e Cotas

- **Orçamento de meio frame (`< 4 ms` a 120fps) e custo de I/O mínimo:**
  - Como o tamanho base vem direto de `ResumoCroqui.tamanho_bytes` em RAM (`O(1)`, zero `stat()` nas milhares de imagens `.webp`), o cabeçalho e os selos aparecem imediatamente já no primeiro quadro; a verificação opcional de `$downloadsPath/$cragId/traducoes/` inspeciona apenas até 8 arquivos por croqui fora de bloqueios síncronos.
  - Na exclusão em lote de `N` croquis, `activeDataset.value` notifica **exatamente 1 vez** (Princípio IX — Coalescência de Notificações).
- **Fail-Fast e Sentry:** qualquer `FileSystemException` inesperada ao excluir um diretório ou ler `traducoes/` é reportada imediatamente via `AppLogger.instance.logError` com `StackTrace` completo ao Sentry, mantendo o `cragId` em `activeDataset` caso seu diretório não tenha sido removido.

---

## 5. Estratégia de Testes, Fakes Determinísticos e Plano de Migração/Rollout

- **100% de cobertura LCOV** e espelhamento 1:1 em `frontend/test/` com instâncias reais e `Directory.systemTemp` (zero mocks internos):
  1. Testes unitários confirmando que o tamanho exibido usa `Pico.tamanhoBytes` do `indice.binarypb` somado aos bytes reais de `traducoes/*.binarypb` quando presentes (sem varrer imagens e sem exibir `0,0 MB` quando `tamanhoBytes == 0`);
  2. Testes de ordenação (*Recentes* via `updatePriorityAfterNavigation`, *Maior tamanho* e *A–Z*);
  3. Testes de `excluirCroquisEmLote` validando remoção física de `$downloadsPath/<id>` + `$docsPath/dinamico/picos/<id>`, proteção de itens em `downloadingCrags`, contagem exata de **1 única notificação** em `activeDataset` e reporte ao `AppLoggerFake` em falha de I/O;
  4. Teste de jornada ponta a ponta (`testWidgets`) em `MeusCroquisPage` cobrindo ordenação, seleção múltipla, soma de `MB` a liberar, cancelamento via botão Voltar sem fechar a tela, exclusão confirmada, largura `320 px` e RTL (`ar`), além de teste determinístico de escala com fixture fixa de `120` croquis.
