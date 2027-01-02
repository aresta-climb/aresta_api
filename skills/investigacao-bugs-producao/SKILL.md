---
name: investigacao-bugs-producao
description: Investiga automaticamente bugs de produção (origem:producao), feedbacks reais de usuários e comandos /ai-fix nos 6 repositórios do ecossistema Aresta (aresta_app, aresta_db, fixalog, aresta_backend, arestaclimb.com, umami), propondo Draft PRs verificadas em TDD, publicando pré-investigação técnica ou fechando issues já corrigidas e não recorrentes via Aresta Climb Triagem.
---

# Investigação de Bugs de Produção e Feedbacks (Ecossistema Aresta)

Esta skill é executada pela Scheduled Automation remota **`investigacao-bugs-producao`** no Google Antigravity (**Gemini 4 Neon / `Pro`**, `2x/dia` às `06h` e `18h` `America/Sao_Paulo`, teto de **`5 issues` por rodada**, com **subteto de `2 Draft PRs`**) ou sob demanda via botão **`Run Now`** e slash command `/investigacao-bugs-producao`.

---

## 1. Regras Inegociáveis de Escopo e Segurança

1. **Identidade Exclusiva `aresta-climb-triagem[bot]` com Downscoping**:
   - Todas as chamadas à API do GitHub (listagem, comentários, labels, fechamento de issue já corrigida, push de branches e abertura de Draft PR) DEVEM usar o *Installation Token* efêmero restrito ao repositório alvo emitido por `src/triagem_github_bot.py` (usando as credenciais do GitHub App dedicado `Aresta Climb Triagem` — sem bypass de proteção de branch — em `ARESTA_CLIMB_BOT_GITHUB_APP_CLIENT_ID`, `ARESTA_CLIMB_BOT_GITHUB_APP_PRIVATE_KEY` e `ARESTA_CLIMB_BOT_GITHUB_APP_INSTALLATION_ID`).
   - Nunca publique commits, comentários ou PRs com a conta pessoal de mantenedor. Todos os commits DEVEM ter assinatura DCO (`git commit -s`).
2. **Filtro Anti-Dev Estrito**:
   - **Nunca** processe Issues rotuladas com `origem:dev`, `origem:teste`, builds `-dev`/`debug` ou `feedback:croqui` (que pertence exclusivamente à skill `triagem-de-feedbacks` do `aresta_db`), **exceto** quando um mantenedor autorizado (`OWNER`, `MEMBER`, `COLLABORATOR`) tiver publicado explicitamente um comando `/ai-fix` posterior à última resposta do bot.
3. **Teto Rígido de Cota e Subteto de Draft PRs**:
   - Processe no máximo **`5` itens por rodada** (`--limite 5`), na ordem de prioridade retornada pela CLI: `/ai-fix` (0) $\rightarrow$ `prioridade:p0-critica` / `severidade:fatal` (1) $\rightarrow$ `prioridade:p1-alta` / `origem:producao` (2) $\rightarrow$ `feedback:*` e issues manuais (3).
   - **Subteto de `2` Draft PRs com TDD completo (Caminho B) por rodada**: após abrir ou atualizar `2` Draft PRs na mesma rodada, continue processando os itens restantes da fila apenas para desfechos leves (Caminho A — sugestão/PMA, Caminho C — pré-investigação sem PR ou Caminho D — fechamento de issue já corrigida). Se um item adicional exigir Draft PR de código (Caminho B), **não** aplique nenhuma label `ia:*` nele — deixe-o aberto na fila para ser tratado integralmente na próxima rodada.
4. **Rigor de Draft PR e Governança PMA (Princípio XII)**:
   - **NUNCA** abra PR de código para sugestões de novas funcionalidades ou mudanças de produto (`feedback:sugestao` ou pedido de feature em `feedback:app`).
   - **NUNCA** abra PR que altere contratos compartilhados no submódulo `aresta_api` (`.proto`, `openapi/`, `sql/`).
   - **NUNCA** abra PR sem executar e aprovar os testes TDD locais no container Linux remoto. Se o bug exigir hardware físico ou compilação nativa iOS/macOS indisponível no Linux, publique apenas a pré-investigação completa na Issue.
5. **Honestidade de Relato (Sem Inferir Sucesso de Dados Parciais)**:
   - Seja estritamente honesto em toda PR, comentário ou diagnóstico: distinga explicitamente o que foi **reproduzido e verificado em execução/teste** do que foi **apenas inferido por leitura estática** (e liste o que não pôde ser compilado ou testado no container Linux, como código nativo iOS/macOS).
   - Nunca trate uma consulta pendente, truncada ou com erro (MCP do Sentry, GitHub Actions ou CLI) como prova de ausência de erro ou recorrência.

---

## 2. Fluxo Operacional Passo a Passo

### Passo 1 — Obter a Fila Priorizada (Saída Rápida se Vazia)
Localize o diretório do `aresta_api` (anexado ao projeto remoto ou dentro do submódulo de qualquer repositório) e execute:

```bash
uv run --directory <CAMINHO_ARESTA_API> python -m src.triagem_github_bot listar-fila \
  --modo producao \
  --limite 5
```

- Se o usuário passou uma Issue específica no disparo manual (ex.: `/investigacao-bugs-producao aresta-climb/aresta_app#142`), foque diretamente nessa Issue.
- Se `itens` vier **vazio (`[]`)**, encerre imediatamente no mesmo turno relatando *"Nenhuma pendência elegível nos 6 repositórios"* para economizar cota.

### Passo 2 — Coleta de Contexto Completo para Cada Item (Máx. 5)
Para cada item selecionado:
1. Leia o `AGENTS.md` do repositório alvo (`aresta_app`, `aresta_db`, `fixalog`, `aresta_backend`, `arestaclimb.com` ou `umami`, quando presente).
2. Obtenha o corpo completo, comentários e capturas de tela da Issue usando um token downscoped emitido exclusivamente para aquele repositório:
   ```bash
   TOKEN_REPO=$(uv run --directory <CAMINHO_ARESTA_API> python -m src.triagem_github_bot emitir-token \
     --repositorio "<dono/repo>" \
     --configurar-git "<CAMINHO_REPO_LOCAL>")
   ```
3. **Se houver link do Sentry (`https://aresta-climb.sentry.io/issues/<ID>/`)**:
   - Utilize o servidor **MCP do Sentry** (conforme a skill `diagnosticar-issue-sentry`) para inspecionar StackTrace completo, `contexts.contexto_erro`, Breadcrumbs e eventual `contexts.receita_robo_caotico`.
4. **Se houver captura de tela (`feedback.arestaclimb.com/anexos/...`)**:
   - Baixe a imagem para um diretório temporário e inspecione-a visualmente.
5. Para investigações paralelas de leitura/busca em arquivos grandes, você pode delegar buscas isoladas para subagentes `flash` (`invoke_subagent(..., Model="flash")`) preservando raciocínio arquitetural no modelo principal.

### Passo 3 — Classificar o Desfecho e Agir

#### Caminho A — Sugestão de Funcionalidade Nova ou Mudança de Produto/Contrato (PMA)
1. **Não crie branch nem Pull Request.**
2. Verifique se o recurso já existe parcialmente no repositório e mapeie os módulos/repositórios que seriam impactados.
3. Publique um comentário conciso em português com:
   - Classificação (`Evolução de Produto / Sugestão` — requer PMA conforme Governança);
   - Resumo técnico de viabilidade, impacto arquitetural e aderência ao modelo Offline-First;
   - Indicação de próximo passo para o mantenedor (`/explorar-pma` ou fechamento).
4. Aplique a label `ia:investigado`:
   ```bash
   uv run --directory <CAMINHO_ARESTA_API> python -m src.triagem_github_bot marcar-estado \
     --repositorio "<dono/repo>" \
     --numero <NUMERO> \
     --estado ia:investigado \
     --comentario "<RESUMO_PRE_ANALISE>"
   ```

#### Caminho B — Bug / Regressão Autossuficiente Validável em Linux (Draft PR com TDD)
Aplique somente se o bug **não** exigir alteração em `aresta_api` nem compilação nativa exclusiva de iOS/macOS/hardware físico:
1. Sincronize a branch de trabalho:
   - Se for novo atendimento: crie `ai-fix/issue-<NUMERO>` a partir da branch padrão remota (`origin/main`, ou `origin/master` no `umami`).
   - Se for reexecução por `/ai-fix` em PR já aberta: faça checkout da branch `head` da PR existente.
2. Siga rigorosamente **TDD (Red-Green-Refactor)** e os princípios do `AGENTS.md` do repositório alvo (100% PT-BR nos repositórios próprios do Aresta, zero mocks internos, Fakes determinísticos testados):
   - **`aresta_app` / `fixalog`**: rode `flutter analyze` e `flutter test` nos testes espelhados (e `test/caos/regressao_caminhos_test.dart` se houver receita do Robô Caótico).
   - **`aresta_db`**: rode `uv run ruff check .`, `uv run ruff format --check .` e `uv run pytest` nos módulos afetados.
   - **`aresta_backend`**: rode os testes Deno/Vitest do Worker ou Edge Function afetados.
   - **`arestaclimb.com`**: rode o lint, typecheck e testes/build do portal.
   - **`umami`** *(fork do Umami upstream, branch padrão `master`)*: faça alterações estritamente cirúrgicas no bug para minimizar conflitos com o workflow semanal `sync.yml`, respeite a convenção do projeto e valide com `DATABASE_URL="postgresql://user:pass@localhost:5432/dummy" SKIP_DB_CHECK=1 pnpm test && pnpm test:packages && pnpm lint`.
3. **Se os testes passarem 100%**:
   - Faça commit assinado com DCO (`git commit -s -m "fix(<escopo>): <resumo>"`).
   - Faça push na branch `ai-fix/issue-<NUMERO>` usando `TOKEN_REPO`.
   - Abra (ou atualize) uma **Draft Pull Request** (`draft: true`) contra a branch padrão (`main`, ou `master` no `umami`) contendo no corpo:
     - Resumo da causa-raiz e dos testes adicionados (distinguindo claramente o que foi validado em execução do que não pôde ser testado neste ambiente);
     - `Fixes #<NUMERO>`;
     - Seção **`## Governança PMA`** com o checkbox exato do template do repositório: `- [x] **Dispensa PMA** — correção de bug de produção sem alteração de produto ou contrato.` (no Windows PowerShell, passe a descrição via `--body-file` para evitar truncamento por escape de crases).
   - Comente o link da Draft PR na Issue e aplique `ia:pr-aberta` via `marcar-estado`.
4. **Se os testes não passarem ou o problema exigir decisão humana / ambiente nativo indisponível**:
   - Reverta alterações locais (`git checkout -- .` e volte para `main`), **não** abra PR quebrada e siga pelo Caminho C.

#### Caminho C — Pré-Investigação Técnica sem PR (`ia:investigado`)
1. Publique comentário estruturado em português na Issue contendo:
   - Causa-raiz identificada (arquivos, classes e linhas exatas);
   - Evidências do Sentry (StackTrace/Breadcrumbs) ou screenshot;
   - Motivo objetivo pelo qual a Draft PR automática não foi aberta (ex.: altera contrato em `aresta_api`, código nativo Swift/iOS ou ambiguidade de regra de negócio);
   - Plano cirúrgico de correção sugerido + lembrete de que o mantenedor pode responder `/ai-fix <instruções>` para orientar uma nova tentativa.
2. Aplique a label `ia:investigado` via `marcar-estado`.

#### Caminho D — Issue Já Corrigida e Não Recorrente (Fechamento Automático)
Aplique **somente** quando houver prova objetiva de que a causa-raiz já foi corrigida na branch padrão (`main`/`master`) **e** o problema **não está recorrendo**. Em caso de qualquer dúvida ou evidência inconclusiva, **NÃO feche** — siga pelo Caminho C (`ia:investigado`).

1. **Critérios obrigatórios de comprovação (todos devem ser atendidos):**
   - **Issues de GitHub Actions / CI (`[FALHA DE CI/CD]`, `[ERRO NO WORKFLOW DE PR]`, `[FALHA DE DEPLOY/CI]`):**
     - A causa-raiz foi corrigida em commit/PR já mesclada na branch padrão **posterior** à última ocorrência registrada na Issue (incluindo comentários `### 🔄 Nova Ocorrência Detectada`); **E**
     - Execuções subsequentes do workflow/branch crítica após a correção concluíram com `success`, sem recorrência do mesmo erro.
   - **Issues originadas do Sentry (`[PROD • ERRO]`, `[PROD • FATAL]`, etc.):**
     - Consultar o **MCP do Sentry** (`get_issue_details`) e comprovar que existe correção integrada/publicada **posterior** ao `lastSeen` (ou que a causa-raiz foi mitigada em código/infraestrutura), **sem** novos eventos pós-correção e sem recorrência ativa (*flapping*).
   - **Issues de feedback de usuários (`feedback:*`) ou manuais:**
     - Comprovar no código atual da branch padrão o commit/PR exato que corrigiu o defeito reportado, sem relato de persistência em versão posterior à correção.
2. **Proibições estritas (NUNCA fechar automaticamente):**
   - **Consultas falhas, pendentes ou com escopo parcial:** se qualquer chamada ao MCP do Sentry (`get_issue_details`, eventos) ou ao GitHub Actions falhar, sofrer timeout ou retornar dados parciais/anteriores, **é proibido** inferir ausência de recorrência a partir de resultados incompletos — siga obrigatoriamente pelo Caminho C (`ia:investigado`) registrando a lacuna.
   - **Issues recorrentes ou sem correção publicada:** falhas transitórias que voltam a ocorrer ou permanecem sem mitigação no código (ex.: `HTTP 429` em cascata, timeouts repetidos de cron sem correção em `main` ou bugs ainda presentes no código) **NUNCA** devem ser fechadas só porque o último evento parou temporariamente — siga pelo Caminho B ou C.
   - **Sugestões / evoluções de produto (`feedback:sugestao` ou pedidos de feature):** sempre seguem pelo Caminho A (`ia:investigado`).
   - **Issues com comando `/ai-fix` pendente:** não feche automaticamente, salvo instrução explícita do mantenedor no próprio `/ai-fix`.
3. **Execução auditável via `fechar-issue`:**
   - Publique comentário objetivo com a causa-raiz, a referência exata do commit/PR/run que corrigiu, a confirmação de ausência de recorrência (GitHub Actions e/ou Sentry) e a nota de que o mantenedor pode reabrir a issue (ou comentar `/ai-fix`) se o problema voltar a ocorrer.
   - Execute o subcomando `fechar-issue` (que publica o comentário, aplica `ia:investigado` para trilha de auditoria e fecha a issue com `state_reason: completed`):
     ```bash
     uv run --directory <CAMINHO_ARESTA_API> python -m src.triagem_github_bot fechar-issue \
       --repositorio "<dono/repo>" \
       --numero <NUMERO> \
       --motivo completed \
       --comentario "<JUSTIFICATIVA_COM_EVIDENCIAS>"
     ```

