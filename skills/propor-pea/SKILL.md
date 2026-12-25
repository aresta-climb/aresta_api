---
name: propor-pea
description: Redige uma Proposta de Evolução do Aresta (PEA) voltada para leitura humana fluida (com anexo técnico opcional para OpenSpec), valida a estrutura com validador_pea, abre o Pull Request numerado em aresta-climb/aresta_api e entrega mensagem pronta para compartilhamento no WhatsApp. Use quando o usuário pedir para criar, formalizar ou abrir o PR de uma PEA, ou ao invocar /propor-pea.
---

# Propor Evolução do Aresta (`/propor-pea`)

Transforma uma ideia já discutida (idealmente após `/explorar-pea` e `/grill-me`) em um arquivo oficial `peas/PEA-NNNN-<slug>.md` (mais um anexo técnico opcional em `peas/anexos/`), abre o respectivo Pull Request em **`aresta-climb/aresta_api`** a partir de qualquer repositório do ecossistema e gera uma mensagem pronta para compartilhar no WhatsApp.

---

## 1. Verificar Clareza Antes de Escrever

1. Leia `peas/PEA-modelo.md` e `peas/README.md` no `aresta_api` local (`peas/`, `aresta_api/peas/` ou `frontend/lib/aresta_api/peas/`).
2. Verifique se já há definição clara para os 4 blocos obrigatórios da **Camada 1 (Produto)**:
   - `1. Resumo`
   - `2. Problema e Motivação`
   - `3. Experiência do Usuário e Operação Offline`
   - `4. Fora de Escopo`
3. Se faltar informação essencial para a Camada 1, faça perguntas curtas e diretas antes de criar arquivos.
   - Se o autor for técnico (ou se a arquitetura já foi explorada), preencha também a **Camada 2 (Engenharia)** (`5. Impacto em Contratos e Repositórios` iniciando obrigatoriamente por `- **Contratos aresta_api**: ...` e respeitando o confinamento de `supabase/` e `cloudflare/` em `aresta_backend`; `6. Fluxo de Dados e Arquitetura` com diagrama `mermaid` vertical sem ASCII art, detalhando comportamento *Fail-Fast* e observabilidade no Sentry sem degradação silenciosa; e `7. Alternativas Descartadas e Riscos`) — **sem linha `- **Status**:`**, pois o próprio estado do Pull Request no GitHub (aberto vs. integrado na `main`) representa se a proposta está em revisão ou aprovada.
   - Se for uma proposta comunitária inicial apenas de produto (sem Camada 2 preenchida), adicione `- **Status**: Rascunho` no cabeçalho e deixe a Camada 2 sinalizada para preenchimento conjunto na revisão técnica (removendo a linha `Status` ao concluir a Camada 2).

---

## 2. Diretrizes Editoriais — Escrita para Humanos Primeiro (Obrigatório)

O público-alvo principal de uma PEA são **seres humanos** (escaladores, mantenedores e desenvolvedores que podem não ter contexto prévio sobre aquela área do sistema), muitas vezes lendo **pelo celular**. **Nunca** entregue uma especificação compactada feita apenas para LLMs.

Siga rigorosamente estas regras ao redigir `peas/PEA-NNNN-<slug>.md`:

1. **Resumo executivo no topo (`## 1. Resumo`)**: explique em 1 parágrafo simples e completo (leitura de ~30 segundos) o que estamos propondo, por que importa na prática e o que fica para depois — **sem siglas obscuras, nomes de colunas ou caminhos de arquivo**.
2. **Narrativa em arco lógico ("uma coisa leva à outra")**: construa o texto como uma história coesa em que cada parágrafo prepara naturalmente o próximo, conduzindo o leitor a chegar às mesmas conclusões dos autores:
   - Comece pela dor real do dia a dia →
   - Mostre o que descobrimos investigando alternativas e limitações →
   - Apresente cada peça da proposta como resposta natural a um problema recém-explicado →
   - Feche deixando nítidos os limites de escopo e os próximos passos.
3. **Acessível sem contexto prévio**: explique todo conceito técnico na primeira vez em que aparecer (por exemplo, "armazenamento de arquivos na nuvem sem cobrança de tráfego" em vez de jogar siglas soltas).
4. **Camada 2 também legível por humanos**: na seção de engenharia, explique o raciocínio arquitetural, o caminho do dado passo a passo e os trade-offs em português claro, acompanhado de um diagrama `mermaid` vertical (`flowchart TD`) fácil de ler em tela estreita.
5. **Regra anti-"sopa de código"**: proibido empilhar listas longas de nomes de campos `.proto`, colunas SQL, flags, endpoints ou parâmetros de API dentro dos parágrafos narrativos. Use parágrafos curtos (3–4 linhas) confortáveis no celular.
6. **Teste de leitura**: antes de abrir o PR, releia o documento inteiro perguntando-se se alguém que não participou da conversa conseguiria lê-lo do começo ao fim sem travar nem pesquisar jargões internos.

---

## 3. Anexo Técnico Opcional para Implementação e OpenSpec (`peas/anexos/`)

Quando a proposta tiver especificações técnicas de baixo nível que não cabem na narrativa humana, mas são valiosas para a LLM e para a equipe gerarem os OpenSpecs e o código sem ambiguidade:

1. Crie um segundo documento em `peas/anexos/PEA-0000-anexo-tecnico.md` (que será renomeado junto com a PEA para `peas/anexos/PEA-NNNN-anexo-tecnico.md` após a abertura do PR).
2. Concentre no anexo os detalhes exatos de baixo nível: estruturas e campos `.proto`, nomes de tabelas/colunas SQL e políticas RLS, rotas/DTOs OpenAPI, tabelas completas de provedores/parâmetros/cotas, limites de CPU/memória, orçamento de requisições e passos detalhados de migração.
3. Na PEA principal, insira um link discreto logo no início da Camada 2 apontando para o anexo (`> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PEA-NNNN-anexo-tecnico.md](anexos/PEA-NNNN-anexo-tecnico.md).`), mantendo na seção `5` a declaração obrigatória `- **Contratos aresta_api**: ...` escrita de forma legível em alto nível.
4. O validador oficial (`src.validador_pea`) verifica automaticamente que todo arquivo em `peas/anexos/` segue `PEA-NNNN-<slug>.md`, não está vazio e corresponde a uma PEA existente.

---

## 4. Criar Branch Isolada no `aresta_api` Sem Sujar o Workspace Atual

Nunca deixe alterações soltas ou troque a branch de trabalho principal do repositório onde o usuário está trabalhando:

1. Crie uma **worktree Git temporária** do `aresta_api` em diretório temporário do sistema (`$env:TEMP` no Windows ou `/tmp` no Linux/macOS) apontando para `origin/main` de `https://github.com/aresta-climb/aresta_api.git`:
   - Localize o repositório Git do `aresta_api` (raiz atual se já for `aresta_api`, submódulo `aresta_api` / `frontend/lib/aresta_api`, ou pasta irmã `../aresta_api`).
   - Execute `git fetch origin main` nesse repositório `aresta_api`.
   - Crie a worktree isolada na branch `pea/<slug-kebab>`:
     `git worktree add -b pea/<slug-kebab> "<pasta-temp>/pea-<slug-kebab>" origin/main`
2. Redija inicialmente o documento principal como `peas/PEA-0000-<slug-kebab>.md` com `- **PEA**: PEA-0000` (sem linha `- **Status**:` quando as duas camadas estiverem preenchidas; adicione `- **Status**: Rascunho` apenas se for proposta inicial somente da Camada 1), além de `peas/anexos/PEA-0000-anexo-tecnico.md` se aplicável.
3. Valide o rascunho executando o validador oficial do `aresta_api`:
   `uv run python -m src.validador_pea peas/` (ou `python -m src.validador_pea peas/`).

---

## 5. Abrir o Pull Request e Numerar Definitivamente (`PEA-NNNN`)

Para evitar conflitos entre propostas simultâneas, o número definitivo `NNNN` é sempre o número de 4 dígitos do Pull Request em `aresta-climb/aresta_api`:

1. Faça o commit assinado com DCO (`-s`) na worktree temporária e envie a branch:
   ```bash
   git add peas/PEA-0000-<slug-kebab>.md
   # se houver anexo técnico: git add peas/anexos/PEA-0000-anexo-tecnico.md
   git commit -s -m "docs(pea): propor <título curto>"
   git push -u origin pea/<slug-kebab>
   ```
2. Abra o Pull Request para `main` em `aresta-climb/aresta_api`:
   - **Caminho preferencial (automático)**: use `gh pr create --repo aresta-climb/aresta_api` (se `gh` estiver instalado e autenticado) ou a API REST do GitHub (`POST https://api.github.com/repos/aresta-climb/aresta_api/pulls`) caso haja token disponível no ambiente, capturando o `number` retornado (ex.: `42` → `0042`).
   - Assim que obtiver o número `NNNN`:
     1. Renomeie `peas/PEA-0000-<slug-kebab>.md` para `peas/PEA-NNNN-<slug-kebab>.md` (`git mv`);
     2. Se houver anexo técnico, renomeie `peas/anexos/PEA-0000-anexo-tecnico.md` para `peas/anexos/PEA-NNNN-anexo-tecnico.md` (`git mv`) e atualize seu título/link de volta;
     3. Atualize o título `# PEA-NNNN: ...`, o metadado `- **PEA**: PEA-NNNN` e o link para o anexo dentro da PEA principal, e adicione a nova linha no índice em `peas/README.md`;
     4. Revalide com `uv run python -m src.validador_pea peas/`;
     5. Faça `git commit -s --amend` (ou novo commit assinado) + `git push`, atualizando o título do PR para `PEA-NNNN: <Título>` e colocando logo no topo da descrição do PR os **links diretos de leitura renderizada (`/blob/pea/<slug-kebab>/peas/PEA-NNNN-<slug-kebab>.md`)** e do anexo técnico (se houver).
   - **Caso não haja credencial de API para abrir o PR automaticamente**: forneça ao usuário o link direto `https://github.com/aresta-climb/aresta_api/pull/new/pea/<slug-kebab>`, peça o número do PR gerado e, assim que informado, renomeie `PEA-0000` para `PEA-NNNN` e faça push.
3. Remova a worktree temporária ao concluir (`git worktree remove "<pasta-temp>/pea-<slug-kebab>"`).

---

## 6. Entrega Final e Mensagem Pronta para WhatsApp (Obrigatório)

Ao concluir o PR, entregue sempre ao usuário:

1. O **link do Pull Request** e o **link direto de leitura formatada** da PEA;
2. O lembrete explícito de governança: **nenhum OpenSpec ou código de funcionalidade nova deve ser iniciado antes de a PEA receber aprovação (`Approve`) e merge na `main`** — lembrando que PRs em `aresta_api/peas/` bloqueiam intencionalmente `/approve` / `/aprovar` (`CODEOWNERS`) e exigem revisão cruzada humana;
3. Um **bloco pronto para copiar e colar no WhatsApp** (em bloco de texto simples, sem Markdown que quebre no WhatsApp — usando apenas `*negrito*` e parágrafos curtos), seguindo este formato:
   - **Gancho curto (2–4 linhas)** em linguagem cotidiana explicando qual dor estamos resolvendo e qual é a ideia principal;
   - **Link direto de leitura bonita** (`https://github.com/aresta-climb/aresta_api/blob/pea/<slug-kebab>/peas/PEA-NNNN-<slug-kebab>.md`) — **nunca** envie apenas o link `/pull/NNNN`, pois no celular o link de PR abre a aba de conversa/diff e esconde o texto da proposta;
   - **2 a 3 perguntas objetivas** para estimular feedback e sugestões do pessoal no grupo;
   - **Convite claro de como opinar**: "Quem quiser dar pitaco ou sugerir mudança, pode responder aqui no WhatsApp mesmo (ou comentar direto no PR: `https://github.com/aresta-climb/aresta_api/pull/NNNN`)."
