---
name: propor-pea
description: Redige uma Proposta de Evolução do Aresta (PEA) seguindo o modelo em duas camadas (Produto e Engenharia), valida a estrutura com validador_pea e abre o Pull Request numerado em aresta-climb/aresta_api a partir de qualquer repositório do ecossistema. Use quando o usuário pedir para criar, formalizar ou abrir o PR de uma PEA, ou ao invocar /propor-pea.
---

# Propor Evolução do Aresta (`/propor-pea`)

Transforma uma ideia já discutida (idealmente após `/explorar-pea` e `/grill-me`) em um arquivo oficial `peas/PEA-NNNN-<slug>.md` e abre o respectivo Pull Request em **`aresta-climb/aresta_api`**, independentemente de qual repositório o usuário esteja com o workspace aberto.

---

## 1. Verificar Clareza Antes de Escrever

1. Leia `peas/PEA-modelo.md` e `peas/README.md` no `aresta_api` local (`peas/`, `aresta_api/peas/` ou `frontend/lib/aresta_api/peas/`).
2. Verifique se já há definição clara para os 4 blocos obrigatórios da **Camada 1 (Produto)**:
   - `1. Resumo`
   - `2. Problema e Motivação`
   - `3. Experiência do Usuário e Operação Offline`
   - `4. Fora de Escopo`
3. Se faltar informação essencial para a Camada 1, faça perguntas curtas e diretas antes de criar arquivos.
   - Se o autor for técnico (ou se a arquitetura já foi explorada), preencha também integralmente a **Camada 2 (Engenharia)** (`5. Impacto em Contratos e Repositórios` iniciando obrigatoriamente por `- **Contratos aresta_api**:` com os arquivos `proto/`, `sql/` ou `openapi/*.yaml` criados/alterados para toda comunicação entre processos — ou declarando ausência explícita de IPC — e respeitando o confinamento de `supabase/` e `cloudflare/` em `aresta_backend`; `6. Fluxo de Dados e Arquitetura` com diagrama `mermaid` sem ASCII art, detalhando comportamento *Fail-Fast* e como erros inesperados ou contingências autorizadas serão reportados ao Sentry sem degradação silenciosa; e `7. Alternativas Descartadas e Riscos`).
   - Se for uma proposta inicial apenas de produto, mantenha `Status: Em Revisão` e deixe a Camada 2 sinalizada para preenchimento conjunto na revisão técnica.

---

## 2. Criar Branch Isolada no `aresta_api` Sem Sujar o Workspace Atual

Nunca deixe alterações soltas ou troque a branch de trabalho principal do repositório onde o usuário está trabalhando:

1. Crie uma **worktree Git temporária** do `aresta_api` em diretório temporário do sistema (`$env:TEMP` no Windows ou `/tmp` no Linux/macOS) apontando para `origin/main` de `https://github.com/aresta-climb/aresta_api.git`:
   - Localize o repositório Git do `aresta_api` (raiz atual se já for `aresta_api`, submódulo `aresta_api` / `frontend/lib/aresta_api`, ou pasta irmã `../aresta_api`).
   - Execute `git fetch origin main` nesse repositório `aresta_api`.
   - Crie a worktree isolada na branch `pea/<slug-kebab>`:
     `git worktree add -b pea/<slug-kebab> "<pasta-temp>/pea-<slug-kebab>" origin/main`
2. Redija inicialmente o documento como `peas/PEA-0000-<slug-kebab>.md` com `- **PEA**: PEA-0000` e `- **Status**: Em Revisão`.
3. Valide o rascunho executando o validador oficial do `aresta_api`:
   `uv run python -m src.validador_pea peas/` (ou `python -m src.validador_pea peas/`).

---

## 3. Abrir o Pull Request e Numerar Definitivamente (`PEA-NNNN`)

Para evitar conflitos entre propostas simultâneas, o número definitivo `NNNN` é sempre o número de 4 dígitos do Pull Request em `aresta-climb/aresta_api`:

1. Faça o commit assinado com DCO (`-s`) na worktree temporária e envie a branch:
   ```bash
   git add peas/PEA-0000-<slug-kebab>.md
   git commit -s -m "docs(pea): propor <título curto>"
   git push -u origin pea/<slug-kebab>
   ```
2. Abra o Pull Request para `main` em `aresta-climb/aresta_api`:
   - **Caminho preferencial (automático)**: use `gh pr create --repo aresta-climb/aresta_api` (se `gh` estiver instalado e autenticado) ou a API REST do GitHub (`POST https://api.github.com/repos/aresta-climb/aresta_api/pulls`) caso haja token disponível no ambiente, capturando o `number` retornado (ex.: `42` → `0042`).
   - Assim que obtiver o número `NNNN`:
     1. Renomeie `peas/PEA-0000-<slug-kebab>.md` para `peas/PEA-NNNN-<slug-kebab>.md` (`git mv`);
     2. Atualize o título `# PEA-NNNN: ...` e o metadado `- **PEA**: PEA-NNNN` dentro do arquivo;
     3. Revalide com `uv run python -m src.validador_pea peas/`;
     4. Faça `git commit -s --amend` (ou novo commit assinado) + `git push` atualizando o PR e seu título para `PEA-NNNN: <Título>`.
   - **Caso não haja credencial de API para abrir o PR automaticamente**: forneça ao usuário o link direto `https://github.com/aresta-climb/aresta_api/pull/new/pea/<slug-kebab>`, peça o número do PR gerado e, assim que informado, renomeie `PEA-0000` para `PEA-NNNN` e faça push.
3. Remova a worktree temporária ao concluir (`git worktree remove "<pasta-temp>/pea-<slug-kebab>"`).
4. Apresente o link do Pull Request aberto e lembre que **nenhum OpenSpec ou código de funcionalidade nova deve ser iniciado antes de a PEA receber aprovação (`Approve`) e merge na `main` com `Status: Aprovada`**.
