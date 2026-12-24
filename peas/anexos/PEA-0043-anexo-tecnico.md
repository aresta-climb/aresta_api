# PEA-0043 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0043](../PEA-0043-protecao-schema-auto-merge-e-alertas-editor.md) reunindo os contratos operacionais exatos, alterações por módulo em `aresta_db`, `aresta_backend` e `aresta-climb/.github`, convenções de códigos de saída, regras de Git em clone raso e estratégia de testes determinísticos voltados à geração dos OpenSpecs e à implementação em TDD.

---

## 1. Fronteiras e Contratos Canônicos (`aresta_api`)

- **Contratos `aresta_api`**: nenhum arquivo em `proto/`, `sql/` ou `openapi/` é criado ou modificado.
- **`supabase/functions/create-pr` e `git-proxy`**: permanecem inalterados; `obterArquivosModificadosBranch` já utiliza `octokit.rest.repos.compareCommits` (comparação *three-dot* `main...branch`), o que é nativamente compatível com branches ancoradas em `commit_base_sha` anterior à `main`.
- **Confinamento de infraestrutura**: toda alteração do roteador de alertas reside exclusivamente em `aresta_backend/cloudflare/alertas/`.
- **Convenção cross-repositório de etapas de CI**: prefixos imutáveis `[VALIDACAO_PR]` e `[ERRO_INTERNO_CI]` nos nomes de etapas dos workflows de Pull Request em `aresta_db` e `aresta-climb/.github`, consumidos pelo `aresta-alertas-worker` em `aresta_backend`.

---

## 2. Frente A — Versão de Schema Embutida, Tags `schema-v{N}` e Sincronização Transparente (`aresta_db`)

### 2.1 `scripts/migrador.py`

- **Remoção do fallback para `base_repo/migracoes/`**:
  - `obter_caminho_migracoes()` deixa de consultar `_obter_caminho_repo_base_fallback()` (corte limpo, Princípio VIII).
  - Em aplicativo congelado (`sys.frozen == True`), resolve estritamente o diretório `migracoes/` empacotado junto ao executável (`Resources/migracoes` no macOS `.app` ou `sys._MEIPASS / "migracoes"`). Em desenvolvimento, resolve o diretório `migracoes/` relativo ao código-fonte em execução.
  - Expor função pura auxiliar `obter_versao_migracao_diretorio(diretorio_migracoes: Path) -> int` para inspecionar a maior versão `00XX_` presente em um diretório arbitrário (usada pelo `sync.py` para inspecionar `base_repo/migracoes/` **sem importar nem executar** os scripts do repositório).
  - Expor `obter_versao_migracao_croqui(caminho_croqui: Path) -> int` lendo `ultima_migracao` de `croqui.yaml` (retornando `0` se ausente).
  - Definir exceção tipada `ErroSchemaIncompativel(RuntimeError)` contendo `versao_croqui: int` e `versao_suportada: int`.

### 2.2 `editor/core/carregador_croqui.py`

- Em `carregar_pacote_croqui()`:
  - **Antes** de `aplicar_migracoes()` e de `json_format.ParseDict(croqui_data, Croqui(), ignore_unknown_fields=True)`, verificar:
    - `versao_croqui = obter_versao_migracao_croqui(caminho_db_path)`
    - `versao_editor = obter_ultima_versao_migracao()`
    - Se `versao_croqui > versao_editor`: lançar `ErroSchemaIncompativel` imediatamente (sem tocar no disco nem hidratar Protobuf).
  - A UI (`TarefaCarregamentoCroqui` / `TelaDeCarregamento`) trata `ErroSchemaIncompativel` exibindo mensagem clara em português orientando atualizar o Editor Aresta, sem reportar como bug interno quando disparado em Modo Local, e reportando ao Sentry se ocorrer inesperadamente dentro de `ExperimentalWorkspace`.

### 2.3 Workflow de Tags Automáticas `.github/workflows/etiquetar-schema-migracao.yml` (`aresta_db`)

- **Gatilho**:
  - `push` na branch `main` com `paths: ['migracoes/**']` (e `workflow_dispatch` manual opcional).
- **Lógica determinística** (extraída em biblioteca testável `scripts/etiquetar_schema_lib.py` + `scripts/etiquetar_schema_lib_test.py`):
  - Faz checkout com `fetch-depth: 2` (suficiente para inspecionar `HEAD` e `HEAD^1`) utilizando o GitHub App Token (`BOT_CLIENT_ID` / `BOT_PRIVATE_KEY` com permissão `contents: write`).
  - Compara `maior_migracao(HEAD^1)` (via `git ls-tree --name-only HEAD^1 migracoes/`) com `maior_migracao(HEAD)`.
  - Se `versao_atual > versao_anterior` e `versao_anterior > 0`:
    - Cria tag anotada `schema-v{versao_anterior}` apontando para `HEAD^1` caso ainda não exista (`git rev-parse --verify refs/tags/schema-v{versao_anterior}`), e executa `git push origin refs/tags/schema-v{versao_anterior}`.
    - Caso o commit tenha saltado múltiplas migrações de uma só vez (ex.: `10 → 12`), a tag criada é `schema-v10` (correspondendo exatamente ao último commit íntegro do schema `10`).
  - **Não** cria tags retroativas `schema-v5`..`schema-v9`; a série começa a partir da próxima migração após `0010` (`schema-v10`).

### 2.4 `editor/core/sync.py` e `editor/core/worker.py`

- **Novo método em `GerenciadorSincronizacao`**: `garantir_base_compativel(versao_editor: int, *, cliente_commits_github: ClienteCommitsGithubProtocolo | None = None, progresso_callback: ... = None) -> ResultadoCompatibilidadeBase` (executado em `TarefaInicializacao` logo após `clonar()` ou `fazer_fetch() + fazer_checkout_main_upstream()`):
  1. Lê `versao_repo = obter_versao_migracao_diretorio(self.caminho_repo / "migracoes")`.
  2. Se `versao_repo <= versao_editor`: retorna imediatamente (`compativel=True`, `origem="main"`).
  3. Se `versao_repo > versao_editor`:
     - **Caminho principal (transparente, sem UI extra)**:
       - Executa `remote.fetch([f"+refs/tags/schema-v{versao_editor}:refs/tags/schema-v{versao_editor}"], depth=1, callbacks=callbacks)`.
       - Se bem-sucedido: posiciona a branch local `main` (e checkout forçado do working tree) no commit da tag `schema-v{versao_editor}`.
       - Registra log informativo + breadcrumb Sentry (`etapa="sync_schema_compativel"`, `versao_editor`, `versao_repo`, `tag=f"schema-v{versao_editor}"`).
     - **Contingência explícita (tag ausente no remoto)**:
       - Reporta erro explícito ao Sentry (`reportar_erro`, `etapa="tag_schema_ausente"`, `contexto_extra={"versao_editor": versao_editor, "versao_repo": versao_repo}`).
       - Consulta a API REST pública do GitHub (`GET https://api.github.com/repos/aresta-climb/aresta_db/commits?path=migracoes&per_page=30`, timeout curto `5s`, injetável via protocolo para testes com Fake determinístico) e identifica o commit mais recente cujo conjunto de arquivos em `migracoes/` introduziu a primeira migração `> versao_editor`, extraindo seu `parents[0].sha`.
       - Se o commit pai for encontrado: faz `remote.fetch([f"+{sha_pai}:refs/remotes/origin/schema-compat"], depth=1)` (ou refspec direto do SHA suportado por Git protocol v2) e posiciona o `base_repo` nesse commit.
     - **Falha total (offline ou API indisponível)**:
       - Se o `base_repo` já possuía um commit anterior antes do `fetch` cuja versão de migração era `<= versao_editor`: restaura/mantém esse commit compatível local e reporta aviso ao Sentry.
       - Se for instalação limpa sem nenhuma base local compatível: sinaliza estado `base_incompativel` para impedir criação de cópias a partir de croquis oficiais `> versao_editor` (mantendo rascunhos locais já existentes acessíveis), exibindo mensagem clara ao tentar abrir croqui oficial.

---

## 3. Frente B1 — Auto-Merge 3-Way em Memória e `commit_base_sha` (`aresta_db`)

### 3.1 Correção de leitura/gravação de `commit_base_sha`

- **`editor/core/workspace.py`**:
  - Corrigir `ExperimentalWorkspace.obter_commit_base_sha()` para ler `commit_base_sha` de `self.caminho_raiz / "croqui_experimental.yaml"` (alinhado com `GerenciadorCroquiExperimental._criar_estrutura_croqui()`), removendo a leitura obsoleta de `metadados.json` (Princípio VIII — corte limpo).
  - Adicionar `ExperimentalWorkspace.atualizar_commit_base_sha(novo_sha: str) -> None` para atualizar `commit_base_sha` em `croqui_experimental.yaml`.

### 3.2 `editor/core/servico_submissao.py`

- **Nova rotina de preparação de árvore com auto-merge 3-way** (`_preparar_commit_com_auto_merge(...)`), chamada dentro de `submeter_sugestao()`:
  - **Entradas**: `repo`, `caminho_database_croqui`, `id_croqui`, `commit_base_sha: str | None`, `branch_existente: str | None`.
  - **Passo 1 — Resolver `Head` compatível**: obtém `commit_head = self._obter_commit_base(repo)` (que já está na `main` compatível ou em `schema-v{VERSAO_EDITOR}` graças à Frente A).
  - **Passo 2 — Casos triviais (sem auto-merge necessário)**:
    - Se `commit_base_sha` estiver vazio (rascunho legado) OU `id_croqui` ainda não existir em `database/` no `commit_head` (croqui novo do zero) OU `commit_base_sha == str(commit_head.id)`:
      - Cria o commit diretamente sobre `commit_head` (ou sobre o `tip` da `branch_existente`) com o conteúdo de `caminho_database_croqui`.
  - **Passo 3 — Obter `Base` em clone raso (`depth=1`)**:
    - Tenta resolver `repo.get(commit_base_sha)`. Se o objeto não estiver presente localmente, executa `origin.fetch([commit_base_sha], depth=1)` (com fallback explícito de erro reportado ao Sentry caso o SHA não possa ser baixado — nunca sobrescreve a `main` silenciosamente!).
  - **Passo 4 — Construir árvore `Local` sobre `Base` e executar `merge_trees` em memória**:
    - Monta em um `pygit2.Index` temporário em memória a árvore `tree_local` aplicando exclusivamente `database/<id_croqui>/` do rascunho sobre `commit_base.tree`.
    - Executa `idx_merge = repo.merge_trees(commit_base.tree, tree_local, commit_head.tree)`.
    - **Subcaso A — Sem conflitos (`idx_merge.conflicts is None`)**:
      - `tree_final = idx_merge.write_tree(repo)`.
      - **PR nova (`branch_existente is None`)**: cria commit de 1 pai `[commit_head.id]` com `tree_final` na nova branch `edicao-<id>-<uuid8>`.
      - **PR existente (`branch_existente` presente)**: após sincronizar com a branch remota da PR, cria commit de merge *fast-forward* com 2 pais `[commit_tip_pr.id, commit_head.id]` e `tree_final` (100% compatível com o `git-proxy`, sem force-push).
      - Espelha `database/<id_croqui>/` resultante de `tree_final` para `caminho_database_croqui`, atualiza `commit_base_sha = str(commit_head.id)` em `croqui_experimental.yaml` e sinaliza `houve_auto_merge = True` no `ResultadoSubmissao` para que `PublishController` recarregue o croqui na UI (se o conteúdo local tiver recebido novidades da `main`).
    - **Subcaso B — Com conflitos (`idx_merge.conflicts is not None`)**:
      - Descarta `idx_merge` em memória (nenhum arquivo local é tocado).
      - **PR nova**: cria a branch a partir de `commit_base` (1 pai `[commit_base.id]`) com `tree_local` — preservando diff limpo restrito às edições reais do autor.
      - **PR existente**: cria commit normal de 1 pai `[commit_tip_pr.id]` com as novas alterações do autor na branch da PR, mantendo `commit_base_sha` onde estava.
      - Nenhum diálogo de conflito é exibido ao escalador.

### 3.3 Proteção de schema e atualização de `commit_base_sha` em `sincronizar_pr_remota()`

- Em `ServicoSubmissao.sincronizar_pr_remota()`:
  - Após `fetch` da branch remota da PR e antes de espelhar `database/<id_croqui>/` para `caminho_database_croqui`:
    - Ler `ultima_migracao` do arquivo `database/<id_croqui>/croqui.yaml` no `commit_remoto.tree` (sem tocar no disco do rascunho).
    - Se `versao_remota > obter_ultima_versao_migracao()`: retornar `StatusSincronizacao.ATUALIZADO` (ou novo status `SCHEMA_INCOMPATIVEL`) **sem sobrescrever** `caminho_database_croqui`, preservando o rascunho local intacto até o usuário atualizar o aplicativo.
  - Quando o *fast-forward* ou merge remoto concluir com sucesso e `commit_remoto` for um merge commit integrando `main` (2 pais), atualizar `commit_base_sha` em `croqui_experimental.yaml` para o novo commit base quando disponível.

### 3.4 Endurecimento de `serving/pr_db_validator.py`

- Em `validar_versoes_migracao()`:
  - Validar `not isinstance(versao_croqui, int) or isinstance(versao_croqui, bool) or versao_croqui != esperada` (bloqueando tanto `versao_croqui < esperada` quanto valores corrompidos ou `> esperada`).

---

## 4. Triagem Automática de PRs com Conflito ou Migração Defasada (`aresta_db`)

### 4.1 `serving/agente_feedback/` e `serving/resolver_feedback_ia.py`

- **Detecção em `listar-pendentes`**:
  - Além de Issues `feedback:croqui` e comentários `/ai-fix`, passa a consultar Pull Requests abertas cujo `headRefName` inicie por `edicao-` (ou `sugestao-` / `proposta-`), excluindo PRs já marcadas com `ia:aguardando-humano`.
  - Critérios de elegibilidade para entrada automática na fila (com novo `motivo_entrada: "reconciliacao_pr"`):
    1. `mergeable == "CONFLICTING"` na API do GitHub; **ou**
    2. Falha recente do check `Validador do Database (PR)` causada por `ultima_migracao` desatualizada (detectável comparando `ultima_migracao` de `croqui.yaml` na PR contra a `main`).
  - Limite global de 5 itens por rodada mantido (`--limite 5`), priorizando feedbacks/comandos explícitos e preenchendo a fila com reconciliações de PR.
- **Execução na skill `.agents/skills/triagem-de-feedbacks/SKILL.md`**:
  - Faz checkout da branch remota da PR (`git checkout -B <branch> origin/<branch>`).
  - Executa **`git merge --no-ff --no-commit origin/main`** (ou `git merge origin/main` tratando conflitos em `database/<croqui_id>/`). **Regra inegociável:** nunca usar `git rebase` nem `git push --force` / `--force-with-lease` sobre histórico reescrito em PRs de colaboradores; o push DEVE ser estritamente *fast-forward* preservando o commit original do autor como 1º pai (`parents = [commit_pr_autor, commit_main]`) para garantir compatibilidade com `sincronizar_pr_remota()` no Editor.
  - Em caso de migração pendente, executa `aplicar_migracoes()` e reconcilia via `SessaoEditorHeadless` preservando todas as edições intencionais do autor (novas vias, graus, fotos, traçados) e todas as novidades da `main` (`mapa_navegacao.yaml`, `paginas`, `i18n/`, `malha_estrada.yaml`).
  - Valida com `Hard Jail` (estritamente dentro de `database/<croqui_id>/`), cabeçalhos SPDX, `ultima_migracao == esperada` e compilação limpa (`deploy_generated`).
  - Em caso de sucesso: cria o commit de merge assinado com DCO (`-s`), faz `git push origin HEAD:refs/heads/<branch>` (sem `--force`), comenta na PR explicando o merge/migração realizado e aplica label de rastreio (ex.: `ia:pr-reconciliada`).
  - Em caso de conflito semântico ambíguo (dois autores alteraram o mesmo valor de forma contraditória): aborta (`git merge --abort`), comenta na PR detalhando a ambiguidade e aplica `ia:aguardando-humano`.

---

## 5. Frente D1 — Contrato `[VALIDACAO_PR]` / Código de Saída `10` (`aresta_db`, `.github`, `aresta_backend`)

### 5.1 Códigos de saída dedicados (`aresta_db`)

- **`serving/pr_db_validator.py`**:
  - Constante `CODIGO_SAIDA_RECUSA_VALIDACAO = 10`.
  - `0`: validação/limpeza bem-sucedida.
  - `10`: recusa legítima de dados da PR (licenças SPDX, `ultima_migracao != esperada`, erro de validação/compilação do croqui).
  - `1` / `2` / qualquer outro: erro interno, exceção não tratada (`Traceback`), invocação inválida ou falha de infraestrutura/R2.
- **`serving/integrador_pr_lib.py`**:
  - Alinhar retorno dedicado (`10`) para recusas legítimas previstas (checks pendentes/falhos na PR ou DCO não assinado), reservando `1`/`2` para erros inesperados da API ou bugs internos.

### 5.2 Steps sentinela com prefixo `[VALIDACAO_PR]` e `[ERRO_INTERNO_CI]`

Aplicar em todos os workflows de PR vigiados:
1. **`aresta_db/.github/workflows/pr-db-validator.yml`**:
   - Step de execução grava `codigo_saida` com `continue-on-error: true`.
   - Step `[VALIDACAO_PR] Recusa na Validação do Database`: executa `if: steps.validacao_pr.outputs.codigo_saida == '10'` → `exit 1`.
   - Step `[ERRO_INTERNO_CI] Erro Interno no Validador do Database`: executa `if: steps.validacao_pr.outputs.codigo_saida != '' && steps.validacao_pr.outputs.codigo_saida != '0' && steps.validacao_pr.outputs.codigo_saida != '10'` → `exit 2`.
2. **`aresta_db/.github/workflows/pr-code-validator.yml`**:
   - Steps de lint/formatação Ruff e Pytest passam a expor falhas esperadas (`exit 1` do Ruff/Pytest) sob steps `[VALIDACAO_PR] Qualidade de Código (Ruff)` e `[VALIDACAO_PR] Testes Unitários (Pytest)`, e erros de ferramenta/infra (`>= 2` ou erro de coleta/crash) sob `[ERRO_INTERNO_CI] Erro Interno no Validador de Código`.
3. **`aresta_db/.github/workflows/pr-integrator.yml`**:
   - Recusas legítimas de checks pendentes/falhos ou DCO ausente caem em `[VALIDACAO_PR] Checagens ou DCO Pendentes`; erros internos em `[ERRO_INTERNO_CI] Erro Interno no Integrador de PR`.
4. **`aresta-climb/.github/.github/workflows/validar-governanca-pea.yml`**:
   - Renomear o step de validação para `[VALIDACAO_PR] Validar Declaração no Corpo do Pull Request` (separando erro de script/API caso ocorra).

### 5.3 Remoção de `STEPS_RECUSA_LEGITIMA_PR` em `aresta_backend/cloudflare/alertas/src/index.ts`

- Substituir o conjunto hardcoded `STEPS_RECUSA_LEGITIMA_PR` pela constante `PREFIXO_STEP_VALIDACAO_PR = "[VALIDACAO_PR]"`.
- Em `classificarWebhookGithub()` para workflows de PR (`ehPrDb`):
  ```ts
  const apenasRecusaLegitima =
    conclusao !== "startup_failure" &&
    conclusao !== "timed_out" &&
    nomesStepsFalhos.length > 0 &&
    nomesStepsFalhos.every((nome) => nome.startsWith(PREFIXO_STEP_VALIDACAO_PR));
  ```
- Se `apenasRecusaLegitima === true`: retorna `null` (nenhuma Issue nem alerta).
- Caso contrário (qualquer step sem o prefixo, `startup_failure`, `timed_out` ou lista vazia): dispara alerta `P0` em `incidentes_prod` com criação/deduplicação de Issue.

---

## 6. Frente D2 — Monitor Diário de Atraso de Release do Editor (> 24h) (`aresta_db`, `aresta_backend`)

### 6.1 Biblioteca e Workflow em `aresta_db`

- **Biblioteca pura `scripts/monitor_release_editor_lib.py` (+ `scripts/monitor_release_editor_lib_test.py`)**:
  - Recebe o diretório do repositório Git, tolerância em horas (`padrao = 24.0`) e relógio injetável (`agora_utc: datetime`) para 100% de determinismo em testes.
  - Identifica a última tag semântica `editor-v*` (ordenação por versão semântica `packaging.version.Version`, não apenas alfabética).
  - Calcula `versao_tag = maior_migracao(arvore_da_tag)` e `versao_main = maior_migracao(HEAD)`.
  - Se `versao_main <= versao_tag`: retorna `em_dia=True` (exit code `0`).
  - Se `versao_main > versao_tag`:
    - Identifica o menor arquivo de migração com versão `> versao_tag` presente em `HEAD` (ex.: `0006_*.py`) e obtém a data de commit (`%cI`) em que esse arquivo foi adicionado na `main` (`git log --diff-filter=A --format=%cI --reverse -- migracoes/<arquivo>`).
    - Calcula `horas_atraso = (agora_utc - data_primeira_migracao).total_seconds() / 3600`.
    - Se `horas_atraso <= tolerancia_horas`: retorna `em_dia=True` com log informativo do tempo restante (exit code `0`).
    - Se `horas_atraso > tolerancia_horas`: imprime relatório objetivo (tag atual, versão de migração da tag, versão de migração na `main`, lista de migrações sem release e horas de atraso) e retorna exit code `1`.
- **Workflow `.github/workflows/monitor-release-editor.yml`**:
  - Nome: `Monitor de Release do Editor`.
  - Gatilhos:
    - `schedule`: `cron: '0 12 * * *'` (1x/dia às 09h BRT).
    - `push`: `branches: [main]`, `paths: ['editor/core/version.py']` (executa imediatamente quando `release-editor.yml` corta uma nova versão e faz push atômico na `main`, disparando o encerramento automático da Issue `P0`).
    - `workflow_dispatch`.
  - Checkout leve na `main` com histórico de commits e tags sem baixar blobs pesados (`fetch-depth: 0`, `filter: 'blob:none'`, `sparse-checkout: scripts migracoes editor/core/version.py`).

### 6.2 Classificação `P0` e auto-fechamento em `aresta_backend/cloudflare/alertas/src/index.ts`

- Incluir `monitor-release-editor.yml` / `"Monitor de Release do Editor"` em `ehWorkflowCriticoArestaDb()` (junto com `deploy.yml`), garantindo:
  - Na falha na `main`: alerta no canal `incidentes_prod`, `prioridadeNtfy: 5`, Issue com labels `emergencia`, `origem:producao`, `prioridade:p0-critica` e deduplicação pelo título.
  - No sucesso subsequente na `main` (acionado pelo push de `editor/core/version.py` no `release-editor.yml`): fechamento automático imediato da Issue operacional aberta pelo Worker com comentário contendo o link da execução verde.

---

## 7. Estratégia de Testes e Qualidade (TDD, 100% Cobertura, Anti-Mocking)

Conforme os Princípios III, IV e V do `AGENTS.md` (em `aresta_db` e `aresta_backend`):

- **Espelhamento 1:1 obrigatório** para todo novo módulo e biblioteca (`scripts/etiquetar_schema_lib_test.py`, `scripts/monitor_release_editor_lib_test.py`, além dos testes existentes em `scripts/migrador_test.py`, `editor/core/sync_test.py`, `editor/core/carregador_croqui_test.py`, `editor/core/servico_submissao_test.py`, `editor/core/workspace_test.py`, `serving/pr_db_validator_test.py`, `serving/resolver_feedback_ia_test.py` e `cloudflare/alertas/src/index_test.ts`).
- **Repositórios Git reais em `tmp_path` (`pygit2`)**: testar integralmente `schema-v{N}`, clone raso (`depth=1`), `merge_trees` limpo e com conflito, `commit_base_sha`, *fast-forward* da triagem e trava de `sincronizar_pr_remota` contra repositórios Git bare reais criados em `tmp_path` (zero `MagicMock`/`patch` em código interno).
- **Fakes determinísticos de primeira classe (`*_fake.py` + `*_fake_test.py`)**: criar Fake determinístico apenas para a fronteira externa HTTP da API de commits do GitHub (plano B de `sync.py`) e reaproveitar os Fakes já existentes de Sentry, GitHub Feedback e Worker de Alertas.
- **Orçamento de UI (`< 8 ms`)**: `garantir_base_compativel()` e `_preparar_commit_com_auto_merge()` executam 100% nas `QThread`s existentes (`TarefaInicializacao` e `TarefaPublicacao`), sem bloqueios na thread principal Qt.
