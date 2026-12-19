---
name: implementar-pea
description: Implementa uma Proposta de Evolução do Aresta (PEA-NNNN) aprovada em todos os repositórios impactados do ecossistema: planejamento OpenSpec contínuo, implementação TDD estrita, validação adversarial em 2 portões com revisor independente via Swarm (Claude Opus com fallback automático para modelo Gemini equivalente), arquivamento do OpenSpec e abertura de 1 Pull Request por repositório aguardando confirmação final para merge. Use quando o usuário pedir para implementar uma PEA ou ao invocar /implementar-pea.
---

# Implementar Proposta de Evolução do Aresta (`/implementar-pea`)

Orquestra a implementação ponta a ponta de uma **PEA aprovada (`PEA-NNNN`)** em **todos os repositórios impactados** do ecossistema Aresta Climb (`aresta_api`, `aresta_backend`, `aresta_db`, `aresta_app`, `fixalog`, `arestaclimb.com`), entregando **1 Pull Request por repositório** com OpenSpec sincronizado e arquivado, TDD 100% coberto, revisão adversarial em 2 portões por modelo separado e CI verde — parando apenas para confirmação humana antes de executar o merge.

---

## Visão Geral do Fluxo por Repositório

```mermaid
flowchart TD
    Pre["1. Pré-voo: lê PEA-NNNN + Anexo Técnico na main do aresta_api e ordena repositórios"] --> Branch["2. Cria branch/worktree limpa (atualizando submódulo aresta_api se aplicável)"]
    Branch --> Plan["3. Fase A: Planejamento OpenSpec contínuo (ou plano de contratos no aresta_api)"]
    Plan --> G1["4. Fase B — Portão 1 (Swarm): Revisor adversarial audita o plano"]
    G1 --> G1Ok{"Achados BLOQUEANTES no plano?"}
    G1Ok -- "Sim (máx. 2 rodadas)" --> Plan
    G1Ok -- "PLANO_APROVADO" --> Apply["5. Fase C: Implementação TDD estrita (100% cobertura + build/lint/testes verdes)"]
    Apply --> G2["6. Fase D — Portão 2 (Swarm): Revisor adversarial caça bugs no código/diff"]
    G2 --> G2Ok{"Achados BLOQUEANTES no código?"}
    G2Ok -- "Sim (máx. 3 rodadas)" --> Fix["Implementador corrige em TDD ou contra-argumenta com evidência"]
    Fix --> G2
    G2Ok -- "Divergência após 3 rodadas" --> Escala["Pausa e pede decisão humana"]
    G2Ok -- "CODIGO_APROVADO" --> Kill["Encerra worker revisor do repositório"]
    Kill --> Archive["7. Fase E: Arquiva OpenSpec (sincroniza delta specs → main specs)"]
    Archive --> PR["8. Fase F: Commit DCO (-s), abre PR com Governança PEA e aguarda CI verde"]
    PR --> Confirma["9. Relatório consolidado de todos os PRs → aguarda OK humano para merge"]
```

---

## 1. Pré-Voo e Mapeamento Multi-Repositório (Obrigatório)

1. **Validar a PEA aprovada na `main` do `aresta_api`**:
   - Localize o repositório Git do `aresta_api` (raiz atual, submódulo `aresta_api` / `frontend/lib/aresta_api`, ou pasta irmã `../aresta_api`) e execute `git fetch origin main`.
   - Leia na íntegra `peas/PEA-NNNN-<slug>.md` **e**, se existir, `peas/anexos/PEA-NNNN-anexo-tecnico.md` diretamente a partir de `origin/main`.
   - Confirme que a PEA existe em `origin/main` e **não** possui `- **Status**: Rascunho`, `Rejeitada` ou `Substituída`. Caso contrário, interrompa imediatamente e conduza `/explorar-pea` → `/propor-pea`.
2. **Ordenar todos os repositórios impactados por dependência de camada**:
   - Extraia `Repositórios Impactados` do cabeçalho da PEA e ordene obrigatoriamente assim:
     1. **Camada 1 — Contratos**: `aresta_api` (sempre primeiro; não possui pasta `openspec/`).
     2. **Camada 2 — Infraestrutura e Dados**: `aresta_backend`, `aresta_db` (possuem `openspec/`).
     3. **Camada 3 — Clientes e Portal**: `aresta_app`, `fixalog`, `arestaclimb.com` (possuem `openspec/`).
   - **Descoberta local**: resolva repositórios irmãos a partir da pasta pai comum do workspace (`../aresta_app`, `../aresta_backend`, `../aresta_db`, `../arestaclimb.com`, `../fixalog`). Para `aresta_api` (quando existir localmente apenas como submódulo), crie uma **worktree Git isolada** em diretório temporário (`$env:TEMP` no Windows ou `/tmp` no Linux/macOS) para nunca corromper o submódulo do workspace principal.
3. **Separar etapas diferidas pós-release**:
   - Verifique na PEA e no Anexo Técnico se existem passos explicitamente bloqueados por adoção em produção (por exemplo, remoção de tabela/rota antiga apenas após o release do novo aplicativo móvel). **Nunca** execute etapas pós-release antes da hora — registre-as explicitamente no relatório final como *Etapas diferidas pós-release*.
4. **Clarificar apenas ambiguidades materiais**:
   - Se a PEA + Anexo Técnico deixarem alguma ambiguidade real que afete contrato, comportamento externo ou critério de aceite, faça perguntas objetivas antes de escrever arquivos. Caso contrário, prossiga em fluxo contínuo sem pausas artificiais.

---

## 2. Isolamento Git e Encadeamento do Submódulo `aresta_api`

1. **Branch isolada por repositório**:
   - Em cada repositório impactado, execute `git fetch origin main` e trabalhe em uma branch `feat/pea-NNNN-<slug>` partindo de `origin/main`.
   - Se o checkout local do repositório já estiver em outra branch ou possuir alterações não comitadas, trabalhe em uma **worktree Git temporária** (`git worktree add -b feat/pea-NNNN-<slug> "<pasta-temp>/pea-NNNN-<repo>" origin/main`) para jamais interferir no trabalho local do usuário.
2. **Encadeamento quando `aresta_api` também é alterado**:
   - Conclua integralmente o PR do **`aresta_api` primeiro** (incluindo `python build.py`, testes, revisão adversarial, push e CI verde).
   - Em seguida, avance para os repositórios consumidores (`aresta_backend`, `aresta_db`, `aresta_app`, `fixalog`, `arestaclimb.com`), atualizando o submódulo `aresta_api` (`aresta_api` ou `frontend/lib/aresta_api`) na branch do repositório filho para o commit já enviado no PR do `aresta_api` (ou para `origin/main` se o PR do `aresta_api` já tiver sido mergeado).
   - Enquanto o PR do `aresta_api` ainda aguardar merge humano, **abra os PRs dos repositórios filhos como Draft PRs (`--draft`)** e inclua logo no topo da descrição:
     `> **Dependência de merge:** depende do merge de aresta-climb/aresta_api#NN. Após o merge do contrato na main, atualizar o ponteiro do submódulo aresta_api antes de marcar pronto para revisão e mergear.`

---

## 3. Política do Revisor Adversarial via `swarm` (2 Portões)

**Autorização explícita de uso do `swarm`:** esta skill instrui explicitamente o agente coordenador a utilizar a ferramenta `swarm` para rodar um revisor independente em modelo separado nos **Portões 1 e 2** de cada repositório.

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

- **Contexto limpo (sem viés de confirmação)**: dê um título limpo ao Swarm (`swarm(action="title", title="Implementação PEA-NNNN")`) e crie um worker dedicado por repositório com `swarm(action="add", name="revisor-<repo-curto>", model="<modelo>", workspace="inherit", brief="...")`, **sem** passar `fork` — o revisor não deve herdar as justificativas internas do implementador. Use nomes curtos válidos apenas com `a-z`, `0-9`, `-` e `_` até 24 caracteres (ex.: `revisor-api`, `revisor-backend`, `revisor-app`, `revisor-db`, `revisor-fixalog`, `revisor-site`).
- **Classificação objetiva dos achados**: exija que o revisor classifique cada apontamento como:
  - **`BLOQUEANTE`**: bug real, requisito da PEA/Anexo Técnico faltante ou distorcido, violação de princípio do `AGENTS.md` (ex.: mock proibido, *change-detector test*, fallback silencioso, falta de Sentry, bloqueio do UI Isolate, dado fabricado em produção, URL/DTO duplicado fora de `aresta_api`, identificador em inglês), falha de segurança, concorrência, fuso horário ou cobertura < 100%. Todo `BLOQUEANTE` exige evidência concreta (`arquivo:linha` + cenário de falha).
  - **`SUGESTÃO`**: melhoria opcional de estilo/clareza que não impede aprovação.
- **Diálogo crítico (*back-and-forth*)**: o implementador não acata achados cegamente — corrige todo `BLOQUEANTE` válido (em TDD, re-executando testes e lint) ou responde com evidência concreta do código/PEA caso seja falso positivo, e envia de volta para `@revisor-<repo-curto>` revalidar.

---

## 4. Execução das 6 Fases em Cada Repositório

Antes de iniciar qualquer edição em um repositório, **leia obrigatoriamente o `AGENTS.md` raiz daquele repositório** e cumpra 100% dos seus princípios.

### Fase A — Planejamento OpenSpec Contínuo (ou Plano de Contratos no `aresta_api`)

- **Em repositórios com `openspec/`** (`aresta_app`, `aresta_backend`, `aresta_db`, `arestaclimb.com`, `fixalog`):
  - Execute o fluxo do OpenSpec em **modo contínuo** (o OpenSpec serve como documentação viva e contrato verificável dentro desta execução — **não pare** após gerar os artefatos se não houver ambiguidade material):
    1. Confirme `openspec list --json` no diretório do repositório e leia `<root>/openspec/config.yaml`.
    2. Crie a change exclusivamente via CLI: `openspec new change "<slug-kebab>"` (nunca crie a pasta manualmente).
    3. Consulte `openspec status --change "<slug>" --json` e `openspec instructions <artifact-id> --change "<slug>" --json` em ordem de dependência para gerar todos os artefatos requeridos (`proposal.md`, `specs/<cap>/spec.md`, `design.md`, `tasks.md`), fundamentados na `PEA-NNNN`, no Anexo Técnico e na inspeção real do código local.
- **No `aresta_api`** (sem `openspec/`):
  - Estruture um plano técnico objetivo (em memória ou em arquivo temporário no diretório `scratch/` da conversa) listando os contratos `.proto`, `.sql`, `openapi/*.yaml`, geradores e testes de ida e volta (*round-trip*) a criar/alterar.

### Fase B — Portão 1: Auditoria do Plano (Swarm)

1. Inicie o worker `revisor-<repo-curto>` no Swarm passando:
   - Diretório exato do repositório/worktree;
   - Caminhos absolutos da `PEA-NNNN`, do Anexo Técnico (se houver), do `AGENTS.md` local e dos artefatos do OpenSpec criados na Fase A (ou o plano de contratos do `aresta_api`).
2. Peça uma auditoria focada: aderência fiel à PEA/Anexo Técnico, lacunas de requisitos, respeito às fronteiras de repositório e ao `AGENTS.md`, casos de borda críticos e ordem segura de migração.
3. Ajuste o OpenSpec/plano para todo `BLOQUEANTE` válido (ou contra-argumente com evidência) e devolva ao `@revisor-<repo-curto>` até obter **`PLANO_APROVADO`** (máximo de **2 rodadas**).
4. **Mantenha o worker vivo** (em estado `waiting`, custo zero) para reaproveitar o contexto no Portão 2.

### Fase C — Implementação em TDD Estrito (`apply`)

1. Nos repositórios com OpenSpec, consulte `openspec instructions apply --change "<slug>" --json` e percorra todas as tarefas em ordem, marcando `- [ ]` → `- [x]` na linha exata somente após 100% de conclusão.
2. Cumpra rigorosamente:
   - **TDD Red → Green → Refactor** (testes comportamentais pela API pública falhando antes do código de produção);
   - **100% de cobertura** (linhas/branches) e **espelhamento 1:1** de arquivos de teste;
   - **Anti-mocking** para código interno (instâncias reais + Fakes determinísticos testados nas fronteiras externas);
   - **Tudo em Português Brasileiro**, **zero dados mockados em produção**, **Fail-Fast + observabilidade no Sentry** e **orçamento de meio frame** na UI.
3. Execute todas as validações nativas do repositório até ficarem 100% verdes:
   - `aresta_api`: `uv run python build.py`, `uv run ruff check .`, `uv run ruff format --check .`, `uv run mypy .`, `uv run pytest` (e `deno test` se alterar TypeScript);
   - `aresta_backend`: testes Deno/Vitest/lint/typecheck aplicáveis;
   - `aresta_app` / `fixalog`: `flutter test --coverage`, `dart analyze`, validação de cobertura 100%;
   - `aresta_db` / `arestaclimb.com`: suítes de testes e cobertura configuradas no projeto.

### Fase D — Portão 2: Auditoria Adversarial do Código e *Back-and-Forth* (Swarm)

1. Acorde o worker `@revisor-<repo-curto>` informando o diretório/worktree, a lista de arquivos alterados, o comando `git diff` contra `origin/main` e o resumo das validações executadas.
2. Instrua o revisor a realizar **caça ativa de defeitos** lendo o código real (e rodando testes/linters se suspeitar de falhas):
   - Fidelidade total à `PEA-NNNN`, Anexo Técnico e OpenSpec (nada omitido ou simplificado silenciosamente);
   - Adesão estrita ao `AGENTS.md` (anti-mocking, zero *change-detector tests*, zero fallbacks silenciosos, Sentry com `StackTrace`, orçamento de meio frame, zero URLs/DTOs duplicados fora de `aresta_api`, PT-BR);
   - Bugs reais: *edge cases*, concorrência, UTC vs. fuso local, serialização binária, descompressão/limites de RAM e CPU, segurança, vazamento de recursos e ordem de migração.
3. Conduza o *back-and-forth* (corrigindo em TDD e re-rodando testes a cada rodada) até receber **`CODIGO_APROVADO`** (teto máximo de **3 rodadas**).
   - Se após 3 rodadas persistir divergência em item `BLOQUEANTE`, interrompa esse repositório, apresente os dois lados com evidências e peça decisão humana.
4. Assim que obtiver **`CODIGO_APROVADO`**, encerre o worker com `swarm(action="kill", name="revisor-<repo-curto>")`.

### Fase E — Arquivamento do OpenSpec (Apenas em Repos com `openspec/`)

Execute **somente após** `CODIGO_APROVADO` no Portão 2:
1. Confirme via `openspec list --json` e `openspec status --change "<slug>" --json` que todos os artefatos estão `done`/`skipped` e 100% das tarefas estão marcadas `[x]`.
2. Sincronize os delta specs para `openspec/specs/<capability>/spec.md` seguindo o contrato de `openspec-archive-change` / `openspec-sync-specs` e valide com `openspec validate --specs`.
3. Mova a change para `openspec/changes/archive/YYYY-MM-DD-<slug>/` (sem duplicar prefixo de data se já existir).
4. Re-execute a verificação rápida de testes/lint para garantir integridade final da branch.

### Fase F — Commit Assinado, Abertura de PR e CI Verde (Sem Merge Automático)

1. Faça commit(s) limpo(s) assinado(s) com DCO (`git commit -s`), sem arquivos temporários ou não relacionados.
2. Envie a branch (`git push -u origin feat/pea-NNNN-<slug>`).
3. Abra **1 Pull Request** seguindo `.github/pull_request_template.md` do repositório:
   - Preencha corretamente a seção **Governança PEA** (`[x] **Funcionalidade nova / mudança de contrato** — PEA-NNNN`, ou `[x] **Alteração de Contrato Compartilhado** — PEA-NNNN` no `aresta_api`);
   - Inclua uma seção **`## Revisão Adversarial (Swarm)`** contendo modelo(s) utilizado(s) em cada portão (incluindo eventuais trocas por cota), número de rodadas e principais defeitos encontrados e corrigidos;
   - Use `--draft` se o PR depender do merge prévio do PR de `aresta_api`.
4. Monitore os checks remotos (`gh pr checks <numero> --repo aresta-climb/<repo> --watch`). Se qualquer check falhar no GitHub Actions, investigue, corrija em TDD na mesma branch, faça push e aguarde ficar **100% verde**.
5. **Nunca execute `gh pr merge` sem confirmação explícita do usuário.**

---

## 5. Limpeza e Relatório Final Consolidado

Ao concluir todos os repositórios da leva:

1. Remova todas as worktrees temporárias criadas em `$env:TEMP` / `/tmp` e confirme `git status` limpo nos repositórios principais.
2. Entregue ao usuário uma **tabela Markdown (GFM)** consolidada:
   - **Repositório** | **Pull Request** | **Revisão Swarm (Modelo / Rodadas)** | **CI** | **Ordem de Merge**
3. Liste explicitamente:
   - Quaisquer **etapas diferidas pós-release** (que não devem ser executadas antes da adoção em produção);
   - Quaisquer **passos manuais de infraestrutura** necessários antes/depois do deploy (ex.: criar buckets R2, DNS ou secrets).
4. **Peça confirmação explícita para realizar o merge**: informe que, assim que o usuário der o "ok", você pode executar os merges na ordem topológica (e atualizar automaticamente o ponteiro do submódulo `aresta_api` nos PRs filhos após o merge do `aresta_api`, removendo o status de *Draft* e revalidando o CI antes de cada merge seguinte).
