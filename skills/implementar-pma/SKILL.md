---
name: implementar-pma
description: Implementa uma Proposta de Melhoria do Aresta (PMA-NNNN) aprovada em todos os repositórios impactados do ecossistema: fatiamento em PRs coesos por camada, planejamento OpenSpec contínuo com matriz de integração transversal, implementação TDD estrita (com jornada ponta a ponta, harnesses de caos e smoke test), validação adversarial em 2 portões com revisor independente via Swarm (auditando o diff e a integração com o restante não modificado do repositório), arquivamento do OpenSpec e abertura de PRs aguardando confirmação final para merge. Use quando o usuário pedir para implementar uma PMA ou ao invocar /implementar-pma.
---

# Implementar Proposta de Melhoria do Aresta (`/implementar-pma`)

Orquestra a implementação ponta a ponta de uma **PMA aprovada (`PMA-NNNN`)** em **todos os repositórios impactados** do ecossistema Aresta Climb (`aresta_api`, `.github`, `aresta_backend`, `aresta_db`, `aresta_app`, `fixalog`, `arestaclimb.com`, `aresta_painel`, `umami`, `aresta_memoria`), entregando **PRs coesos e fatiados por camada** (1 PR por repositório em escopos enxutos, ou fatias sequenciais revisadas separadamente quando um repositório acumular múltiplas camadas) com OpenSpec sincronizado e arquivado, TDD 100% coberto, revisão adversarial em 2 portões por modelo separado e CI verde — parando apenas para confirmação humana antes de executar o merge.

---

## Visão Geral do Fluxo por Repositório (e por Fatia de PR)

```mermaid
flowchart TD
    Pre["1. Pré-voo: lê PMA-NNNN + Anexo Técnico na main do aresta_api, ordena repos e decide fatias de PR"] --> Branch["2. Cria branch/worktree limpa por PR (atualizando submódulo aresta_api se aplicável)"]
    Branch --> Plan["3. Fase A: Planejamento OpenSpec contínuo (com Matriz de Integração Transversal)"]
    Plan --> G1["4. Fase B — Portão 1 (Swarm): Revisor adversarial audita plano e pontos de integração"]
    G1 --> G1Ok{"Achados BLOQUEANTES no plano?"}
    G1Ok -- "Sim (máx. 2 rodadas)" --> Plan
    G1Ok -- "PLANO_APROVADO" --> Apply["5. Fase C: Implementação TDD estrita (100% cobertura + jornada E2E + caos/smoke + lint)"]
    Apply --> G2["6. Fase D — Portão 2 (Swarm): Revisor audita diff + integração no repo não modificado"]
    G2 --> G2Ok{"Achados BLOQUEANTES no código?"}
    G2Ok -- "Sim (máx. 3 rodadas)" --> Fix["Implementador corrige em TDD ou contra-argumenta com evidência"]
    Fix --> G2
    G2Ok -- "Divergência após 3 rodadas" --> Escala["Pausa e pede decisão humana"]
    G2Ok -- "CODIGO_APROVADO" --> Kill["Encerra worker revisor desta fatia/PR"]
    Kill --> Archive["7. Fase E: Arquiva OpenSpec (sincroniza delta specs → main specs)"]
    Archive --> PR["8. Fase F: Commit DCO (-s), abre PR com Governança PMA e aguarda CI verde"]
    PR --> Confirma["9. Relatório consolidado de todos os PRs → aguarda OK humano para merge"]
```

---

## 1. Pré-Voo, Mapeamento Multi-Repositório e Fatiamento de PRs (Obrigatório)

1. **Validar a PMA aprovada na `main` do `aresta_api`**:
   - Localize o repositório Git do `aresta_api` (raiz atual, submódulo `aresta_api` / `frontend/lib/aresta_api`, ou pasta irmã `../aresta_api`) e execute `git fetch origin main`.
   - Leia na íntegra **`pmas/PMA-NNNN-<slug>.md`** (que governa a visão de produto, experiência offline, decisões, riscos e limites de escopo) **e** **`pmas/anexos/PMA-NNNN-anexo-tecnico.md`** (que é a especificação de baixo nível para contratos, módulos, rotas, SQL, observabilidade e testes) diretamente a partir de `origin/main`.
   - Confirme que a PMA existe em `origin/main` e **não** possui `- **Status**: Rascunho`, `Rejeitada` ou `Substituída`. Caso contrário, interrompa imediatamente e conduza `/explorar-pma` → `/propor-pma`.
2. **Ordenar todos os repositórios impactados por dependência de camada**:
   - Extraia `Repositórios Impactados` do cabeçalho da PMA e ordene obrigatoriamente assim:
     1. **Camada 1 — Contratos e Governança**: `aresta_api` (sempre primeiro; não possui pasta `openspec/`) e `.github` (quando impactado).
     2. **Camada 2 — Infraestrutura e Dados**: `aresta_backend`, `aresta_db` (possuem `openspec/`).
     3. **Camada 3 — Clientes, Portal e Serviços**: `aresta_app`, `fixalog`, `arestaclimb.com`, `aresta_painel`, `umami`, `aresta_memoria`.
   - **Descoberta local**: resolva repositórios irmãos a partir da pasta pai comum do workspace (`../aresta_app`, `../aresta_backend`, `../aresta_db`, `../arestaclimb.com`, `../fixalog`, `../aresta_painel`, `../.github`, `../umami`, `../aresta_memoria`). Para `aresta_api` (quando existir localmente apenas como submódulo), crie uma **worktree Git isolada** cujo diretório folha se chame exatamente **`aresta_api`** (`"$env:TEMP\pma-NNNN\aresta_api"` no Windows ou `"/tmp/pma-NNNN/aresta_api"` no Linux/macOS) para preservar o `pythonpath`/Ruff e nunca corromper o submódulo do workspace principal.
3. **Avaliar fatiamento em PRs coesos dentro do mesmo repositório (anti-PR monolítica)**:
   - Evite PRs monolíticos que misturem migração de base, núcleo/compilador/backend e interface gráfica/UX na mesma revisão (o excesso de volume gera fadiga de contexto e derruba a qualidade da revisão adversarial).
   - Sempre que a entrega em um repositório abranger **múltiplas camadas distintas** (ex.: migração/compilador/dados vs. camada de UI/UX + harnesses E2E) ou ultrapassar ~15–20 arquivos de produção, **fatie em PRs coesos e ordenados** (ex.: `PR 1: fundação/migração/pipeline` → `PR 2: UI/UX + integração + harnesses de caos/smoke`).
   - **Revisão independente por fatia**: **cada PR/fatia** percorre integralmente seu próprio ciclo (`Fase A` → `Portão 1` → `Fase C` → `Portão 2` → `Fase E` → `Fase F`), com um worker revisor focado exclusivamente naquela fatia.
   - Se a Fatia 2 depender da Fatia 1 ainda aberta para revisão/merge humano, derive a branch da Fatia 2 a partir da Fatia 1 e abra-a como **Draft PR (`--draft`)** registrando a dependência explícita no topo da descrição (análogo ao encadeamento com `aresta_api`).
4. **Separar etapas diferidas pós-release**:
   - Verifique na PMA e no Anexo Técnico se existem passos explicitamente bloqueados por adoção em produção (por exemplo, remoção de tabela/rota antiga apenas após o release do novo aplicativo móvel). **Nunca** execute etapas pós-release antes da hora — registre-as explicitamente no relatório final como *Etapas diferidas pós-release*.
5. **Clarificar apenas ambiguidades materiais**:
   - Se a PMA + Anexo Técnico deixarem alguma ambiguidade real que afete contrato, comportamento externo ou critério de aceite, faça perguntas objetivas antes de escrever arquivos. Caso contrário, prossiga em fluxo contínuo sem pausas artificiais.

---

## 2. Isolamento Git e Encadeamento do Submódulo `aresta_api`

1. **Branch isolada por repositório (ou por fatia de PR)**:
   - Em cada repositório impactado, execute `git fetch origin main` (ou `origin master` no `umami`) e trabalhe em uma branch `feat/pma-NNNN-<slug>` (ou `feat/pma-NNNN-<slug>-<fatia>` quando fatiado) partindo da branch padrão remota (ou da branch da fatia predecessora quando empilhada).
   - Se o checkout local do repositório já estiver em outra branch ou possuir alterações não comitadas, trabalhe em uma **worktree Git temporária** (`git worktree add -b feat/pma-NNNN-<slug> "<pasta-temp>/pma-NNNN/<repo>" origin/main`) para jamais interferir no trabalho local do usuário.
2. **Encadeamento quando `aresta_api` também é alterado**:
   - Conclua integralmente o PR do **`aresta_api` primeiro** (incluindo `python build.py`, testes, revisão adversarial, push e CI verde).
   - Em seguida, avance para os repositórios consumidores (`aresta_backend`, `aresta_db`, `aresta_app`, `fixalog`, `arestaclimb.com`, `aresta_painel`), atualizando o submódulo `aresta_api` (`aresta_api` ou `frontend/lib/aresta_api`) na branch do repositório filho para o commit já enviado no PR do `aresta_api` (ou para `origin/main` se o PR do `aresta_api` já tiver sido mergeado).
   - Enquanto o PR do `aresta_api` (ou uma fatia predecessora no mesmo repositório) ainda aguardar merge humano, **abra os PRs dependentes como Draft PRs (`--draft`)** e inclua logo no topo da descrição:
     `> **Dependência de merge:** depende do merge de aresta-climb/<repo>#NN. Após o merge na main, atualizar a branch/ponteiro do submódulo antes de marcar pronto para revisão e mergear.`

---

## 3. Política do Revisor Adversarial via `swarm` (2 Portões)

**Autorização explícita de uso do `swarm`:** esta skill instrui explicitamente o agente coordenador a utilizar a ferramenta `swarm` para rodar um revisor independente em modelo separado nos **Portões 1 e 2** de cada PR/fatia.

### 3.1 Seleção e Fallback Automático de Modelo (Sem Interromper o Fluxo)

1. Antes do primeiro portão, consulte `swarm(action="models", all=true)`.
2. Escolha o primeiro modelo disponível nesta ordem estrita de prioridade:
   1. **Claude Opus** (versão mais recente com raciocínio/*thinking* disponível na lista);
   2. **Claude Sonnet** (versão mais recente disponível);
   3. **Modelo Gemini de porte equivalente diferente do implementador** (ex.: **Gemini 4 Carbon** `High`);
   4. **Gemini 4 Neon** (`High` ou `XHigh`) em conversa limpa (contexto independente).
3. **Troca automática por cota ou indisponibilidade**: se, durante qualquer rodada, o worker revisor falhar ou ficar bloqueado por esgotamento de cota/capacidade do Claude, **troque automaticamente sem pausar nem pedir intervenção** usando `swarm(action="model", name="<nome-revisor>", model="<proximo-modelo-da-lista>")` (preservando todo o histórico da revisão — nunca use `kill` + `add` ao trocar de modelo!).
4. **Transparência obrigatória**: anote sempre qual(is) modelo(s) executou(aram) cada portão e eventual troca por cota, registrando isso tanto na descrição do PR quanto no relatório final ao usuário.

### 3.2 Regras do Worker Revisor

- **Contexto limpo (sem viés de confirmação)**: dê um título limpo ao Swarm (`swarm(action="title", title="Implementação PMA-NNNN")`) e crie um worker dedicado por repositório/fatia com `swarm(action="add", name="revisor-<repo-curto>", model="<modelo>", workspace="inherit", brief="...")`, **sem** passar `fork` — o revisor não deve herdar as justificativas internas do implementador. Use nomes curtos válidos apenas com `a-z`, `0-9`, `-` e `_` até 24 caracteres (ex.: `revisor-api`, `revisor-backend`, `revisor-app`, `revisor-db-1`, `revisor-db-2`, `revisor-fixalog`, `revisor-site`, `revisor-painel`).
- **Classificação objetiva dos achados**: exija que o revisor classifique cada apontamento como:
  - **`BLOQUEANTE`**: bug real, requisito da PMA/Anexo Técnico faltante ou distorcido, **omissão de integração com código não modificado do repositório** (fábricas, ciclos de vida, listas de artefatos, teardown, consolidadores ou harnesses), violação de princípio do `AGENTS.md` (ex.: mock proibido, *change-detector test*, fallback silencioso, falta de Sentry, bloqueio do UI Isolate/thread principal, dado fabricado em produção, URL/DTO duplicado fora de `aresta_api`, identificador em inglês), ausência de **teste de jornada ponta a ponta**, ausência de validação anti-flaky de escala quando houver UI sobre coleções grandes, ausência de integração obrigatória aos harnesses de **caos/fuzzing** ou **smoke test** do repositório (sem `N/A` justificado), falha de segurança, concorrência, fuso horário ou cobertura < 100%. Todo `BLOQUEANTE` exige evidência concreta (`arquivo:linha` + cenário de falha).
  - **`SUGESTÃO`**: melhoria opcional de estilo/clareza que não impede aprovação.
- **Diálogo crítico (*back-and-forth*)**: o implementador não acata achados cegamente — corrige todo `BLOQUEANTE` válido (em TDD, re-executando testes e lint) ou responde com evidência concreta do código/PMA caso seja falso positivo, e envia de volta para `@revisor-<repo-curto>` revalidar.

---

## 4. Execução das 6 Fases em Cada Repositório (ou Fatia de PR)

Antes de iniciar qualquer edição em um repositório, **leia obrigatoriamente o `AGENTS.md` raiz daquele repositório** e cumpra 100% dos seus princípios.

### Fase A — Planejamento OpenSpec Contínuo (ou Plano de Contratos no `aresta_api`)

- **Em repositórios com `openspec/`** (`aresta_app`, `aresta_backend`, `aresta_db`, `arestaclimb.com`, `fixalog`, `aresta_painel`):
  - Execute o fluxo do OpenSpec em **modo contínuo** (o OpenSpec serve como documentação viva e contrato verificável dentro desta execução — **não pare** após gerar os artefatos se não houver ambiguidade material):
    1. Confirme `openspec list --json` no diretório do repositório e leia `<root>/openspec/config.yaml`.
    2. Crie a change exclusivamente via CLI: `openspec new change "<slug-kebab>"` (nunca crie a pasta manualmente).
    3. Consulte `openspec status --change "<slug>" --json` e `openspec instructions <artifact-id> --change "<slug>" --json` em ordem de dependência para gerar todos os artefatos requeridos (`proposal.md`, `specs/<cap>/spec.md`, `design.md`, `tasks.md`), fundamentados na `PMA-NNNN` (visão/decisões/escopo), no **Anexo Técnico obrigatório** (especificação de baixo nível) e na inspeção real do código local.
  - **Matriz de Integração Transversal obrigatória no `design.md`**: além do desenho interno da feature, mapeie explicitamente **como a mudança se integra com o restante do repositório** (inclusive trechos fora do caminho feliz imediato):
    - *Ciclo de vida completo de dados e artefatos:* criação a partir do zero, carregamento, edição, renomeação/troca de chave, exclusão da entidade pai, persistência fora da thread de UI, recompilação/sincronização incremental, descarte (*Discard*), recuperação de sessão/diário, submissão/diff/PR e preview/servidor local.
    - *Ergonomia e ciclo de vida de superfícies de UI (quando aplicável):* inicialização *lazy*, preservação de rascunho em troca de item/aba/atalhos globais (`Ctrl+S`, `Ctrl+Z`/`Ctrl+Y`) e fechamento, desconexão/encerramento de recursos, busca/navegação em coleções grandes, Unicode/RTL e orçamento de meio frame (`< 4 ms` / `< 8 ms`).
    - *Verificação ponta a ponta e harnesses do repositório:* defina explicitamente o **teste de jornada ponta a ponta** pelo caminho real de produção, a estratégia **anti-flaky de escala/complexidade sobre fixture sintética fixa** (quando aplicável) e como a feature entra nos harnesses de **caos/fuzzing** e **smoke test pós-build** mantidos pelo repositório (ou justificativa explícita `N/A` no caso de mudança puramente interna/cosmética que não afete o pacote nem fluxos de usuário).
- **No `aresta_api` e `.github`** (sem `openspec/`):
  - Estruture um plano técnico objetivo (em memória ou em arquivo temporário no diretório `scratch/` da conversa) listando os contratos `.proto`, `.sql`, `openapi/*.yaml`, geradores, validadores, workflows, testes e o mapeamento de impacto nos repositórios consumidores.

### Fase B — Portão 1: Auditoria do Plano (Swarm)

1. Inicie o worker `revisor-<repo-curto>` no Swarm passando:
   - Diretório exato do repositório/worktree;
   - Caminhos absolutos da `PMA-NNNN`, do **Anexo Técnico** (`pmas/anexos/PMA-NNNN-anexo-tecnico.md`), do `AGENTS.md` local e dos artefatos do OpenSpec criados na Fase A (ou o plano técnico da fatia).
2. Peça uma auditoria focada e **estritamente honesta** (ancorada em evidência concreta `arquivo:linha`, sem ressalvas genéricas vagas) cobrindo:
   - Aderência fiel à PMA/Anexo Técnico e respeito às fronteiras de repositório e ao `AGENTS.md`;
   - **Completude da Matriz de Integração Transversal**: o revisor deve inspecionar ativamente o repositório existente para caçar pontos de integração esquecidos pelo plano (fábricas de criação, listas de artefatos, fluxos de salvamento/compilação/teardown, consolidadores de edição, UX inconsistente com o resto do app e harnesses de caos/smoke);
   - Casos de borda críticos, ordem segura de migração e qualidade do plano de testes (jornada ponta a ponta + fixture fixa anti-flaky + harnesses);
   - **Verificação obrigatória por perguntas diretas**: antes de emitir `PLANO_APROVADO`, o revisor DEVE responder explicitamente (Sim/Não + evidência) se: (1) algum requisito da PMA/Anexo ou ponto de integração em código não modificado ficou ausente; (2) há risco de efeito colateral em módulos/workflows compartilhados; (3) alguma premissa do plano depende de dado não verificado ou checagem pendente; (4) há falha metodológica no plano de testes/Fakes/fixtures.
3. Ajuste o OpenSpec/plano para todo `BLOQUEANTE` válido (ou contra-argumente com evidência) e devolva ao `@revisor-<repo-curto>` até obter **`PLANO_APROVADO`** (máximo de **2 rodadas**).
4. **Mantenha o worker vivo** (em estado `waiting`, custo zero) para reaproveitar o contexto no Portão 2.

### Fase C — Implementação em TDD Estrito (`apply`)

1. Nos repositórios com OpenSpec, consulte `openspec instructions apply --change "<slug>" --json` e percorra todas as tarefas em ordem, marcando `- [ ]` → `- [x]` na linha exata somente após 100% de conclusão.
2. Cumpra rigorosamente:
   - **TDD Red → Green → Refactor** (testes comportamentais pela API pública falhando antes do código de produção);
   - **100% de cobertura** (linhas/branches) e **espelhamento 1:1** de arquivos de teste;
   - **Anti-mocking** para código interno (instâncias reais + Fakes determinísticos testados nas fronteiras externas);
   - **Tudo em Português Brasileiro**, **zero dados mockados em produção**, **Fail-Fast + observabilidade no Sentry** e **orçamento de meio frame** na UI;
   - **Toda nova feature**: inclua teste de **jornada ponta a ponta** pelo caminho real de produção (evitando testar apenas helpers isolados com parâmetros diferentes dos usados em runtime), validação determinística de escala/complexidade sobre **fixture sintética fixa** (sem flakiness de CPU no CI) quando houver processamento sobre coleções na UI, e integração nos **harnesses de caos/fuzzing e smoke test pós-build** do repositório (quando aplicável).
3. Execute todas as validações nativas do repositório até ficarem 100% verdes:
   - `aresta_api`: `uv run python build.py`, `uv run python -m src.validador_pma pmas/`, `uv run ruff check .`, `uv run ruff format --check .`, `uv run mypy .`, `uv run pytest` (e `deno test` se alterar TypeScript);
   - `aresta_backend`: testes Deno/Vitest/lint/typecheck aplicáveis;
   - `aresta_app` / `fixalog`: `flutter test --coverage`, `dart analyze`, validação de cobertura 100%;
   - `aresta_db` / `arestaclimb.com` / `aresta_painel`: suítes de testes e cobertura configuradas no projeto.

### Fase D — Portão 2: Auditoria Adversarial do Código e *Back-and-Forth* (Swarm)

1. Acorde o worker `@revisor-<repo-curto>` informando **apenas fatos brutos** — diretório/worktree, lista de arquivos alterados, comando `git diff` contra a base da branch, comandos de validação exatos executados com seus códigos de saída/trechos reais e lista explícita do que **não** pôde ser testado (é **proibido** enviar prosa persuasiva do tipo *"tudo pronto e validado"* para não contaminar o julgamento do revisor).
2. Instrua o revisor a ser **estritamente honesto** e realizar **caça ativa de defeitos — proibindo visão de túnel restrita ao `git diff`**, lendo tanto o código modificado quanto o **restante não modificado do repositório** (e rodando testes/linters se suspeitar de falhas):
   - **Integração com o restante não modificado do repositório**: procure no repositório onde entidades, artefatos, abas, comandos ou fluxos irmãos já são criados, carregados, salvos, compilados, sincronizados, limpos/encerrados ou auditados, e verifique se a mudança deixou qualquer um desses pontos dessincronizado ou esquecido;
   - **Fidelidade e ergonomia**: aderência total à `PMA-NNNN`, Anexo Técnico e OpenSpec (nada omitido ou simplificado silenciosamente) e coerência de UX com o padrão do produto (sem perda silenciosa de digitação/rascunho, atalhos globais funcionando, Unicode/RTL tratados);
   - **Adesão estrita ao `AGENTS.md`**: anti-mocking, zero *change-detector tests*, zero fallbacks silenciosos, Sentry com `StackTrace`, orçamento de meio frame (sem I/O síncrono na thread de UI), zero URLs/DTOs duplicados fora de `aresta_api` e PT-BR;
   - **Qualidade real dos testes**: verifique se há teste de **jornada ponta a ponta** exercitando exatamente o caminho de produção (não apenas testes-ilha), se a validação de escala usa **fixture sintética fixa** sem risco de flakiness, e se a feature foi integrada aos **harnesses de caos/fuzzing e smoke test** do repositório (quando aplicável);
   - **Bugs reais**: *edge cases*, concorrência, UTC vs. fuso local, serialização binária, descompressão/limites de RAM e CPU, segurança, vazamento de recursos e ordem de migração;
   - **Checklist obrigatório de 5 perguntas diretas**: antes de emitir `CODIGO_APROVADO`, o revisor DEVE responder explicitamente (Sim/Não + `arquivo:linha`, evitando ressalvas genéricas sem evidência) a:
     1. *Existe bug sutil ou caso de borda não exercitado pelos testes que passaram?*
     2. *Algum requisito da PMA/Anexo/OpenSpec ou integração com código não modificado ficou incompleto?*
     3. *A mudança gera efeito colateral ou risco de quebra em outro módulo, workflow ou ambiente compartilhado?*
     4. *Alguma afirmação do resumo/PR depende de comando não executado, ferramenta pendente ou dado não verificado?*
     5. *Existe falha metodológica nos testes, Fakes ou fixtures de escala que invalide a conclusão de qualidade/performance?*
3. Conduza o *back-and-forth* (corrigindo em TDD e re-rodando testes a cada rodada) até receber **`CODIGO_APROVADO`** (teto máximo de **3 rodadas**).
   - Se após 3 rodadas persistir divergência em item `BLOQUEANTE`, interrompa esse repositório/fatia, apresente os dois lados com evidências e peça decisão humana.
4. Assim que obtiver **`CODIGO_APROVADO`**, encerre o worker com `swarm(action="kill", name="revisor-<repo-curto>")`.

### Fase E — Arquivamento do OpenSpec (Apenas em Repos com `openspec/`)

Execute **somente após** `CODIGO_APROVADO` no Portão 2:
1. Confirme via `openspec list --json` e `openspec status --change "<slug>" --json` que todos os artefatos estão `done`/`skipped` e 100% das tarefas estão marcadas `[x]`.
2. Sincronize os delta specs para `openspec/specs/<capability>/spec.md` seguindo o contrato de `openspec-archive-change` / `openspec-sync-specs` e valide com `openspec validate --specs`.
3. Mova a change para `openspec/changes/archive/YYYY-MM-DD-<slug>/` (sem duplicar prefixo de data se já existir).
4. Re-execute a verificação rápida de testes/lint para garantir integridade final da branch.

### Fase F — Commit Assinado, Abertura de PR e CI Verde (Sem Merge Automático)

1. Faça commit(s) limpo(s) assinado(s) com DCO (`git commit -s`), sem arquivos temporários ou não relacionados.
2. Envie a branch (`git push -u origin feat/pma-NNNN-<slug>`).
3. Abra **1 Pull Request** (por fatia/repositório) seguindo `.github/pull_request_template.md` do repositório (no Windows PowerShell, sempre passe a descrição via `--body-file` em UTF-8 sem BOM para evitar truncamento por escape de crases):
   - Preencha corretamente a seção **`## Governança PMA`** (`- [x] **Funcionalidade nova / mudança de contrato** — PMA aprovada: \`PMA-NNNN\``, `- [x] **Alteração de Contrato Compartilhado** — PMA-NNNN` no `aresta_api`, ou `- [x] **Dispensa PMA**` em bugfixes);
   - Inclua uma seção **`## Revisão Adversarial (Swarm)`** contendo modelo(s) utilizado(s) em cada portão (incluindo eventuais trocas por cota), número de rodadas e principais defeitos encontrados e corrigidos;
   - Inclua obrigatoriamente a seção **`## Limitações, Riscos Residuais e Verificações Não Executadas`** listando com honestidade qualquer lacuna conhecida, plataforma/teste não executado ou pendência (ou declarando explicitamente *"Nenhuma lacuna verificada após auditoria das 5 perguntas diretas"* somente quando todos os checks tiverem sido executados integralmente);
   - Use `--draft` se o PR depender do merge prévio do PR de `aresta_api` ou de uma fatia predecessora no mesmo repositório.
4. Monitore os checks remotos (`gh pr checks <numero> --repo aresta-climb/<repo> --watch`). Se precisar editar o corpo da PR via `gh pr edit` para revalidar `pr-code-validator.yml`, **feche e reabra a PR** (ou envie novo push) — nunca confie em `gh run rerun`, pois ele reutiliza a descrição antiga do payload. Se qualquer check falhar no GitHub Actions, investigue, corrija em TDD na mesma branch, faça push e aguarde ficar **100% verde**.
5. **Nunca execute `gh pr merge` sem confirmação explícita do usuário.**

---

## 5. Limpeza e Relatório Final Consolidado

Ao concluir todos os repositórios/fatias da leva:

1. Remova todas as worktrees temporárias criadas em `$env:TEMP` / `/tmp` e confirme `git status` limpo nos repositórios principais.
2. Entregue ao usuário uma **tabela Markdown (GFM)** consolidada:
   - **Repositório / Fatia** | **Pull Request** | **Revisão Swarm (Modelo / Rodadas)** | **CI** | **Ordem de Merge**
3. Liste explicitamente (com honestidade rigorosa, sem omitir ressalvas por concisão):
   - **`Limitações, Riscos Residuais e Verificações Não Executadas`**: qualquer bug residual conhecido, validação pulada/pendente, ferramenta que não retornou ou plataforma não testada localmente;
   - Quaisquer **etapas diferidas pós-release** (que não devem ser executadas antes da adoção em produção);
   - Quaisquer **passos manuais de infraestrutura** necessários antes/depois do deploy (ex.: criar buckets R2, DNS, Rulesets ou secrets).
4. **Peça confirmação explícita para realizar o merge**: informe que, assim que o usuário der o "ok", você pode executar os merges na ordem topológica (e atualizar automaticamente o ponteiro do submódulo `aresta_api` ou re-basear fatias dependentes após cada merge, removendo o status de *Draft* e revalidando o CI antes de cada merge seguinte).
