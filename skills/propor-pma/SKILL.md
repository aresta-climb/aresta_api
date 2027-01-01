---
name: propor-pma
description: Redige uma Proposta de Melhoria do Aresta (PMA) voltada para leitura humana fluida (com Camada 2 narrativa leve e Anexo Técnico obrigatório para OpenSpec), valida a estrutura com validador_pma, abre o Pull Request numerado em aresta-climb/aresta_api e entrega mensagem pronta para compartilhamento no WhatsApp. Use quando o usuário pedir para criar, formalizar ou abrir o PR de uma PMA, ou ao invocar /propor-pma.
---

# Propor Melhoria do Aresta (`/propor-pma`)

Transforma uma ideia já discutida (idealmente após `/explorar-pma` e `/grill-me`) em um par oficial de documentos em **`aresta-climb/aresta_api`**:
- **`pmas/PMA-NNNN-<slug>.md`**: documento principal voltado para **leitura humana fluida no celular** (Camada 1 de Produto + Camada 2 narrativa leve de Engenharia);
- **`pmas/anexos/PMA-NNNN-anexo-tecnico.md`**: **Anexo Técnico obrigatório** (dispensado apenas em propostas comunitárias em `Status: Rascunho` só até a Camada 1) concentrando toda a especificação de baixo nível para LLMs, OpenSpec e TDD.

Abre o respectivo Pull Request numerado a partir de qualquer repositório do ecossistema e gera uma mensagem pronta para compartilhar no WhatsApp.

---

## 1. Verificar Clareza Antes de Escrever

1. Leia `pmas/PMA-modelo.md`, `pmas/anexos/PMA-anexo-modelo.md` e `pmas/README.md` no `aresta_api` local (`pmas/`, `aresta_api/pmas/` ou `frontend/lib/aresta_api/pmas/`).
2. Verifique se já há definição clara para os 4 blocos obrigatórios da **Camada 1 (Produto)**:
   - `1. Resumo`
   - `2. Problema e Motivação`
   - `3. Experiência do Usuário e Operação Offline`
   - `4. Fora de Escopo`
3. Se faltar informação essencial para a Camada 1, faça perguntas curtas e diretas antes de criar arquivos.
   - **Proposta completa (padrão)**: preencha a Camada 1, o link clicável para o Anexo Técnico (`[anexos/PMA-NNNN-anexo-tecnico.md](anexos/PMA-NNNN-anexo-tecnico.md)`), a **Camada 2 (Engenharia)** nas três seções narrativas (`5. Como Funciona por Baixo dos Panos`, `6. Decisões, Alternativas e Riscos` e `7. Repositórios e Contratos` iniciando com `- **Contratos aresta_api**: ...`) e crie o arquivo `pmas/anexos/PMA-NNNN-anexo-tecnico.md` — **sem linha `- **Status**:`**, pois o estado do Pull Request no GitHub (aberto vs. integrado na `main`) representa revisão vs. aprovação.
   - **Proposta comunitária inicial apenas de produto (sem Camada 2)**: adicione `- **Status**: Rascunho` no cabeçalho, pare na linha de corte (`Fim da Camada 1 (Produto):`) e dispense o Anexo Técnico (removendo a linha `Status` e adicionando Camada 2 + Anexo Técnico durante a revisão técnica).

---

## 2. Diretrizes Editoriais — Escrita para Humanos Primeiro (Obrigatório)

O público-alvo principal de uma PMA são **seres humanos** (escaladores, mantenedores e desenvolvedores que podem não ter contexto prévio sobre aquela área do sistema), muitas vezes lendo **pelo celular**. **Nunca** entregue uma especificação comprimida feita para LLMs no documento principal — tudo que for detalhe de máquina pertence ao Anexo Técnico obrigatório.

### 2.1 Fronteira Rígida entre PMA Principal e Anexo Técnico

| Fica na PMA principal (`pmas/PMA-NNNN-<slug>.md`) | Vai exclusivamente para o Anexo Técnico (`pmas/anexos/PMA-NNNN-anexo-tecnico.md`) |
| :--- | :--- |
| Resumo executivo (~30s), dor real, experiência offline e fora de escopo (Camada 1) | Caminhos de arquivos de código ou workflows (`frontend/lib/...`, `.github/workflows/...`) |
| História técnica leve citando **tecnologias, bibliotecas e padrões conceituais** (ex.: Cloudflare R2, Supabase Postgres, Protobuf, `pygit2`, `slang`, GitHub Actions, merge 3-way em memória, cache de borda) | Nomes de funções, métodos, classes, variáveis de ambiente, flags e constantes internas |
| Trade-offs avaliados/descartados e riscos concretos desta proposta com suas proteções | Tabelas/colunas SQL, políticas RLS literais, RPCs, campos `.proto`, rotas literais (`/api/v1/...`), chaves de bucket (`v2/...`), status codes/exit codes (`HTTP 403`, `exit 10`) e prefixos/labels internos (`[VALIDACAO_PR]`, `ia:*`) |
| Diagrama Mermaid **conceitual** vertical (`flowchart TD`) enxuto com **5 a 8 caixas** em português simples | Diagramas detalhados de sequência, contratos completos, payloads, orçamento exato de cotas e plano de Fakes/testes |
| Mapa curto de 1–2 linhas por repositório e a declaração `- **Contratos aresta_api**: ...` na Seção 7 (**único lugar** da Camada 2 onde é permitido citar caminhos dos arquivos de contrato do `aresta_api`, como `openapi/painel.yaml` ou `proto/croqui.proto`) | Especificação completa de Fail-Fast, eventos/tags Sentry, check-ins Crons, limites de CPU/RAM/meio frame e passos exatos de migração/rollout |

### 2.2 Regras Práticas de Redação e Ritmo

1. **Resumo executivo no topo (`## 1. Resumo`)**: 1 parágrafo simples e completo (~30 segundos), sem siglas obscuras, nomes de colunas ou caminhos de arquivo.
2. **Arco lógico honesto em ambas as camadas ("uma coisa leva à outra", sem viés persuasivo)**:
   - Camada 1: dor real → o que descobrimos (incluindo limitações e resultados negativos relevantes) → experiência prática (incluindo offline) → limites de escopo.
   - Camada 2: **como funciona por baixo dos panos** (explicação leve de lousa em 2–4 minutos, citando tecnologias e técnicas sem sopa de código) → **decisões, alternativas e riscos** (dando destaque honesto a trade-offs negativos, contraevidências e fragilidades conhecidas, jamais ocultando-os para fazer a proposta parecer mais forte) → **repositórios e contratos**.
3. **Orçamento de simplicidade**: parágrafos curtos (2–4 linhas) confortáveis no celular e **quase zero crases** na prosa narrativa da Camada 2 (use crases apenas para nomes de bibliotecas/ferramentas quando ajudar na leitura e na linha `- **Contratos aresta_api**:` da Seção 7).
4. **Sem repetir o `AGENTS.md` em piloto automático**: não cole parágrafos protocolares repetindo regras globais (*"orçamento de meio frame de 4 a 8 ms"*, *"Fail-Fast sem engolir exceções"*, *"observabilidade no Sentry"*). Mencione falhas, Sentry ou performance na PMA principal **apenas** quando houver uma decisão arquitetural específica daquela proposta (detalhes operacionais vão no Anexo Técnico).

### 2.3 Exemplo Calibrado (Antes × Depois — trecho da `PMA-0043`)

> **Evite (denso e "keywordy"):**
> *Na inicialização, o sincronizador faz `shallow fetch` da `main`, baixa a tag `schema-v{VERSAO_EDITOR}`, lê `commit_base_sha` de `croqui_experimental.yaml`, executa `merge_trees` 3-way em memória (`Base`, `Local`, `Head`) e cria commit `fast-forward` em `edicao-*`, retornando `exit 10` em `[VALIDACAO_PR]`...*

> **Faça assim (história leve com tecnologias, sem nomes de arquivo/rotas/código):**
> *Sempre que uma mudança no banco avança a versão do formato dos croquis, um workflow no GitHub Actions cria automaticamente uma tag Git marcando o último estado compatível com a versão anterior. Quando um Editor mais antigo abre — por exemplo, enquanto a atualização ainda aguarda aprovação na Microsoft Store —, ele detecta que o banco andou na frente e baixa apenas aquela tag compatível (com plano B via API de commits do GitHub e aviso ao Sentry se a tag faltar), permitindo continuar editando sem risco de apagar campos desconhecidos.*
>
> *Na hora de enviar um rascunho, o Editor lembra de qual versão do banco aquele trabalho nasceu e usa o `pygit2` para tentar um merge de três vias em memória comparando o ponto original, as mudanças locais e a versão mais recente compatível. Se outra pessoa editou um setor diferente no meio tempo, tudo é combinado de forma invisível; só quando há conflito real no mesmo trecho o envio fica ancorado no ponto original para a automação de triagem — ou um mantenedor — conciliar no GitHub sem reescrever o histórico.*

### 2.4 Passo Obrigatório de Revisão Editorial ("Des-keywordização")

Antes de validar e commitar, **releia a Camada 2 inteira** verificando:
1. Ficou algum caminho de arquivo de código, rota `/api/...`, nome de função, tabela SQL, coluna, campo `.proto`, código HTTP/exit ou prefixo interno fora da linha `- **Contratos aresta_api**:`? **Mova para o Anexo Técnico e reescreva a frase contando a ideia em português.**
2. O diagrama Mermaid tem mais de ~8 caixas ou siglas/extensões poluindo os rótulos? **Simplifique para o fluxo conceitual na PMA e mova o diagrama técnico completo para o Anexo Técnico.**
3. Alguém que não participou da conversa consegue ler do começo ao fim no celular em poucos minutos sem travar?

---

## 3. Anexo Técnico Obrigatório (`pmas/anexos/PMA-NNNN-anexo-tecnico.md`)

Para toda nova PMA completa (com Camada 2), crie obrigatoriamente o arquivo `pmas/anexos/PMA-0000-anexo-tecnico.md` seguindo o guia `pmas/anexos/PMA-anexo-modelo.md` (renomeado depois junto com a PMA para `PMA-NNNN-anexo-tecnico.md`):

1. Concentre no anexo 100% da especificação de baixo nível para que `/implementar-pma` gere OpenSpecs e código em TDD sem ambiguidade: contratos exatos (`.proto`, `.sql`, `openapi/*.yaml`), caminhos de módulos/arquivos por repositório, tabelas/colunas SQL e RLS, rotas/payloads/headers, exceções tipadas e eventos Sentry, cotas/limites, estratégia de testes/Fakes e ordem de rollout.
2. Na PMA principal, mantenha logo abaixo da linha de corte o link clicável exato:
   `> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-NNNN-anexo-tecnico.md](anexos/PMA-NNNN-anexo-tecnico.md).`
3. O validador oficial (`src.validador_pma`) verifica estruturalmente a existência do arquivo `pmas/anexos/PMA-NNNN-anexo-tecnico.md`, conteúdo não vazio, o link clicável na Camada 2 e a ausência de referências provisórias `PMA-0000`/`PEA-0000`.
4. **Atenção ao Ruff em blocos Python de Markdown**: o CI do `aresta_api` executa `uv run ruff format --check .`, que formata inclusive blocos ```` ```python ```` dentro de arquivos `.md`. Rode sempre `uv run ruff format --check pmas/` antes de commitar.

---

## 4. Criar Branch Isolada no `aresta_api` Sem Sujar o Workspace Atual

Nunca deixe alterações soltas ou troque a branch de trabalho principal do repositório onde o usuário está trabalhando:

1. Crie uma **worktree Git temporária** do `aresta_api` cujo diretório folha se chame **`aresta_api`** (ex.: `"<pasta-temp>/pma-<slug-kebab>/aresta_api"` — exigência do `pythonpath` e do `ruff` no `pyproject.toml`) apontando para `origin/main` de `https://github.com/aresta-climb/aresta_api.git`:
   - Localize o repositório Git do `aresta_api` (raiz atual se já for `aresta_api`, submódulo `aresta_api` / `frontend/lib/aresta_api`, ou pasta irmã `../aresta_api`).
   - Execute `git fetch origin main` nesse repositório `aresta_api`.
   - Crie a worktree isolada na branch `pma/<slug-kebab>`:
     `git worktree add -b pma/<slug-kebab> "<pasta-temp>/pma-<slug-kebab>/aresta_api" origin/main`
2. Redija inicialmente `pmas/PMA-0000-<slug-kebab>.md` (com `- **PMA**: PMA-0000`, sem linha `- **Status**:` quando completa; ou `- **Status**: Rascunho` se apenas Camada 1) e `pmas/anexos/PMA-0000-anexo-tecnico.md` (obrigatório quando completa).
3. Valide o rascunho executando:
   - `uv run python -m src.validador_pma pmas/`
   - `uv run ruff format --check pmas/` (se houver blocos Python em Markdown, formate com `uv run ruff format pmas/`).

---

## 5. Abrir o Pull Request e Numerar Definitivamente (`PMA-NNNN`)

Para evitar conflitos entre propostas simultâneas, o número definitivo `NNNN` é sempre o número de 4 dígitos do Pull Request em `aresta-climb/aresta_api`:

1. Faça o commit assinado com DCO (`-s`) na worktree temporária e envie a branch:
   ```bash
   git add pmas/PMA-0000-<slug-kebab>.md pmas/anexos/PMA-0000-anexo-tecnico.md
   git commit -s -m "docs(pma): propor <título curto>"
   git push -u origin pma/<slug-kebab>
   ```
2. Abra o Pull Request para `main` em `aresta-climb/aresta_api` (no Windows PowerShell, sempre passe a descrição via `--body-file` em UTF-8 sem BOM para evitar corrupção por escape de crases):
   - **Caminho preferencial (automático)**: use `gh pr create --repo aresta-climb/aresta_api --body-file ...` capturando o número retornado (ex.: `72` → `0072`).
   - Assim que obtiver o número `NNNN`:
     1. Renomeie `pmas/PMA-0000-<slug-kebab>.md` para `pmas/PMA-NNNN-<slug-kebab>.md` (`git mv`);
     2. Se houver anexo técnico (obrigatório em propostas completas), renomeie `pmas/anexos/PMA-0000-anexo-tecnico.md` para `pmas/anexos/PMA-NNNN-anexo-tecnico.md` (`git mv`) e atualize seu título e link de volta;
     3. Atualize o título `# PMA-NNNN: ...`, o metadado `- **PMA**: PMA-NNNN` e o link clicável para `anexos/PMA-NNNN-anexo-tecnico.md` dentro da PMA principal (garantindo zero referências `PMA-0000` esquecidas), e adicione a nova linha no índice em `pmas/README.md`;
     4. Revalide com `uv run python -m src.validador_pma pmas/` e `uv run ruff format --check pmas/`;
     5. Faça commit assinado (`git commit -s`) + `git push`, atualizando o título do PR para `PMA-NNNN: <Título>` e colocando logo no topo da descrição do PR os **links diretos de leitura renderizada (`/blob/pma/<slug-kebab>/pmas/PMA-NNNN-<slug-kebab>.md`)** e do anexo técnico (`/blob/pma/<slug-kebab>/pmas/anexos/PMA-NNNN-anexo-tecnico.md`).
   - **Caso não haja credencial de API para abrir o PR automaticamente**: forneça ao usuário o link direto `https://github.com/aresta-climb/aresta_api/pull/new/pma/<slug-kebab>`, peça o número do PR gerado e, assim que informado, renomeie `PMA-0000` para `PMA-NNNN` e faça push.
3. Remova a worktree temporária ao concluir (`git worktree remove "<pasta-temp>/pma-<slug-kebab>/aresta_api"`).

---

## 6. Entrega Final e Mensagem Pronta para WhatsApp (Obrigatório)

Ao concluir o PR (e confirmar checks de CI verdes), entregue sempre ao usuário:

1. O **link do Pull Request**, o **link direto de leitura formatada** da PMA e o link do Anexo Técnico;
2. O lembrete explícito de governança: **nenhum OpenSpec ou código de funcionalidade nova deve ser iniciado antes de a PMA receber aprovação (`Approve`) e merge na `main`** — lembrando que PRs em `aresta_api/pmas/` bloqueiam intencionalmente `/approve` / `/aprovar` (`CODEOWNERS`) e exigem revisão cruzada humana;
3. Um **bloco pronto para copiar e colar no WhatsApp** (em bloco de texto simples, sem Markdown que quebre no WhatsApp — usando apenas `*negrito*` e parágrafos curtos), seguindo este formato:
   - **Gancho curto (2–4 linhas)** em linguagem cotidiana explicando qual dor estamos resolvendo e qual é a ideia principal;
   - **Link direto de leitura bonita** (`https://github.com/aresta-climb/aresta_api/blob/pma/<slug-kebab>/pmas/PMA-NNNN-<slug-kebab>.md`) — **nunca** envie apenas o link `/pull/NNNN`, pois no celular o link de PR abre a aba de conversa/diff e esconde o texto da proposta;
   - **2 a 3 perguntas objetivas** para estimular feedback e sugestões do pessoal no grupo;
   - **Convite claro de como opinar**: "Quem quiser dar pitaco ou sugerir mudança, pode responder aqui no WhatsApp mesmo (ou comentar direto no PR: `https://github.com/aresta-climb/aresta_api/pull/NNNN`)."
