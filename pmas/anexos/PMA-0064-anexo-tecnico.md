# PMA-0064 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0064](../PMA-0064-evolucao-pma-leitura-humana.md) reunindo o contrato estrutural exato de `src/validador_pma.py`, os moldes `pmas/PMA-modelo.md` e `pmas/anexos/PMA-anexo-modelo.md`, as regras editoriais verificáveis para as skills em `aresta_api/skills/`, o mapeamento exato de arquivos nos 10 repositórios impactados, a estratégia de migração em 2 tempos para `validar-governanca-pma.yml` e GitHub Rulesets, e a suíte de testes com 100% de cobertura.

---

## 1. Fronteiras, Contratos e Ordem Topológica de Entrega

- **Contratos `aresta_api`**: nenhum arquivo em `proto/`, `sql/` ou `openapi/` é criado ou modificado.
- **Repositórios impactados (10)** e ordem obrigatória de entrega (4 fases para **zero downtime** de CI):
  1. **Fase 1 — Núcleo (`aresta_api`)** + atualização do Ruleset de `aresta-climb/aresta_api`.
  2. **Fase 2 — Governança Central (`aresta-climb/.github`, PR 1 aditivo)**: cria `validar-governanca-pma.yml` mantendo temporariamente `validar-governanca-pea.yml` no ar.
  3. **Fase 3 — Consumidores e Memória (8 repositórios em paralelo após Fases 1 e 2)**:
     - `aresta_app`
     - `aresta_db`
     - `aresta_backend`
     - `arestaclimb.com`
     - `fixalog`
     - `aresta_painel`
     - `umami`
     - `aresta_memoria` (repositório privado + sincronização do plugin local instalado)
     - Atualização dos GitHub Rulesets dos repositórios acima e de `aresta-climb/.github` para o check `governanca / Verificar Declaração de Governança PMA`.
  4. **Fase 4 — Corte Limpo Final (`aresta-climb/.github`, PR 2)**: remove definitivamente `.github/workflows/validar-governanca-pea.yml`.

---

## 2. Novo Formato Estrutural das PMAs (`aresta_api/pmas/`)

### 2.1 Estrutura de `pmas/PMA-modelo.md`

- **Cabeçalho obrigatório**:
  - Título `# PMA-0000: <Título Curto e Descritivo>`
  - `- **PMA**: PMA-0000`
  - `- **Autor**: <Seu Nome (@seu-usuario-github)>`
  - `- **Data**: AAAA-MM-DD`
  - `- **Repositórios Impactados**: <lista de repositórios>`
  - `- **Status**:` **omitido** em propostas completas; permitido apenas em exceções (`Rascunho`, `Rejeitada` ou `Substituída por PMA-NNNN`).
- **Camada 1 (Produto — inalterada)**:
  - `## 1. Resumo`
  - `## 2. Problema e Motivação`
  - `## 3. Experiência do Usuário e Operação Offline`
  - `## 4. Fora de Escopo`
- **Linha de corte (inalterada)**:
  - `---`
  - `> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.`
- **Link obrigatório do Anexo Técnico (para toda nova PMA completa)**:
  - `> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0000-anexo-tecnico.md](anexos/PMA-0000-anexo-tecnico.md).`
- **Camada 2 (Engenharia — reordenada e renomeada)**:
  - `## 5. Como Funciona por Baixo dos Panos`
    - Narrativa leve com tecnologias, bibliotecas e padrões conceituais; sem nomes de arquivo, funções, tabelas, colunas, rotas literais, códigos HTTP/exit nem repetição protocolar de invariantes do `AGENTS.md`.
    - Diagrama `mermaid` vertical (`flowchart TD`) enxuto (~5 a 8 caixas conceituais).
  - `## 6. Decisões, Alternativas e Riscos`
    - Trade-offs avaliados/descartados e riscos concretos desta entrega com suas mitigações.
  - `## 7. Repositórios e Contratos`
    - Inicia com a linha obrigatória `- **Contratos aresta_api**: <arquivos de contrato ou Nenhum>` (**único local** da Camada 2 onde citar caminhos de contrato do `aresta_api`, como `openapi/painel.yaml` ou `proto/croqui.proto`, é permitido).
    - Seguida de um mapa enxuto de 1–2 linhas por repositório impactado.

### 2.2 Molde Guia `pmas/anexos/PMA-anexo-modelo.md`

Novo arquivo auxiliar (ignorado pelo validador estrutural, sem impor cabeçalhos rígidos nos anexos) com esqueleto recomendado para consumo por LLMs e OpenSpec:

1. `## 1. Contratos Canônicos e Fronteiras (aresta_api)` (arquivos `.proto`, `.sql`, `openapi/*.yaml`, schemas, enums, bindings gerados).
2. `## 2. Alterações por Repositório e Módulo` (caminhos exatos de arquivos, classes, funções, workflows, variáveis de ambiente, flags e migrations).
3. `## 3. Modelagem de Dados, Rotas, Payloads e Políticas de Acesso` (tabelas SQL, RLS, RPCs, endpoints HTTP, status codes, cabeçalhos, chaves de armazenamento).
4. `## 4. Comportamento Fail-Fast, Observabilidade (Sentry), Performance e Cotas` (exceções tipadas, eventos/tags Sentry, check-ins Crons, orçamento de meio frame, limites de CPU/RAM/cotas).
5. `## 5. Estratégia de Testes, Fakes Determinísticos e Plano de Migração/Rollout` (testes de comportamento, Fakes de fronteira, jornadas E2E, ordem de deploy/PRs, passos manuais e etapas diferidas pós-release).

---

## 3. Especificação Exata de `src/validador_pma.py` (`aresta_api`)

Corte limpo: substituir `src/validador_pea.py` e `src/validador_pea_test.py` por `src/validador_pma.py` e `src/validador_pma_test.py` (100% de cobertura em Pytest, Ruff e Mypy estrito).

### 3.1 Constantes e Padrões

```python
PADRAO_NOME_ARQUIVO_PMA = re.compile(r"^PMA-(\d{4})-[a-z0-9-]+\.md$")
PADRAO_NOME_ANEXO_PMA = re.compile(r"^PMA-(\d{4})-anexo-tecnico\.md$")
PADRAO_DATA_ISO = re.compile(r"^\d{4}-\d{2}-\d{2}$")
PADRAO_STATUS_OPCIONAL = re.compile(r"^-\s+\*\*Status\*\*:\s*(.+?)\s*$", re.MULTILINE)
PADRAO_STATUS_SUBSTITUIDA = re.compile(r"^Substituída por PMA-\d{4}$")
PADRAO_COMENTARIO_HTML = re.compile(r"<!--[\s\S]*?-->")
PADRAO_LINK_PROVISORIO = re.compile(r"\b(?:PMA|PEA)-0000(?:-anexo-tecnico\.md)?\b")

STATUS_EXCECAO_PERMITIDOS = frozenset({"Rascunho", "Rejeitada"})
ARQUIVOS_AUXILIARES_IGNORADOS = frozenset({"README.md", "PMA-modelo.md"})
ARQUIVOS_AUXILIARES_ANEXOS_IGNORADOS = frozenset({"PMA-anexo-modelo.md"})

MARCADOR_LINHA_DE_CORTE = "Fim da Camada 1 (Produto):"
PADRAO_DIVISOR_CORTE = re.compile(
    r"(?:^---\s*\r?\n+)*^>\s*\*\*Fim da Camada 1 \(Produto\):[^\r\n]*",
    re.MULTILINE,
)

CAMPOS_METADADOS_OBRIGATORIOS = (
    "PMA",
    "Autor",
    "Data",
    "Repositórios Impactados",
)

SECOES_CAMADA_1 = (
    "1. Resumo",
    "2. Problema e Motivação",
    "3. Experiência do Usuário e Operação Offline",
    "4. Fora de Escopo",
)

SECOES_CAMADA_2 = (
    "5. Como Funciona por Baixo dos Panos",
    "6. Decisões, Alternativas e Riscos",
    "7. Repositórios e Contratos",
)

SECOES_CAMADA_2_LEGADAS = (
    "5. Impacto em Contratos e Repositórios",
    "6. Fluxo de Dados e Arquitetura",
    "7. Alternativas Descartadas e Riscos",
)

# Lista fechada de isenção estrutural: exclusivamente as 15 propostas já integradas na main.
# Os 8 PRs abertos (#5, #55, #56, #57, #58, #60, #61, #62) NÃO entram nesta lista e devem
# adotar o novo formato antes do merge. Esta própria proposta de virada também é adaptada
# aos novos títulos 5/6/7 durante a implementação no aresta_api.
CODIGOS_PMA_LEGADOS_ISENTOS = frozenset(
    {
        "PMA-0001",
        "PMA-0014",
        "PMA-0015",
        "PMA-0017",
        "PMA-0018",
        "PMA-0023",
        "PMA-0027",
        "PMA-0029",
        "PMA-0035",
        "PMA-0036",
        "PMA-0037",
        "PMA-0040",
        "PMA-0043",
        "PMA-0044",
        "PMA-0049",
    }
)

PADRAO_DECLARACAO_CONTRATOS = re.compile(
    r"^-\s+\*\*Contratos\s+`?aresta_api`?\*\*:\s*(.+?)\s*$",
    re.MULTILINE,
)
```

### 3.2 Regras Estruturais de `validar_arquivo_pma()` e `validar_diretorio_pmas()`

1. **Validador estritamente estrutural**: nenhuma checagem heurística de estilo literário, contagem de crases ou filtro de keywords em texto livre.
2. **Cabeçalho e Camada 1**:
   - Nome do arquivo deve casar `PADRAO_NOME_ARQUIVO_PMA` (`PMA-NNNN-slug-kebab.md`).
   - Metadado `- **PMA**:` deve coincidir exatamente com `PMA-NNNN` do arquivo.
   - Metadado `- **Data**:` no formato `YYYY-MM-DD`; `- **Autor**:` e `- **Repositórios Impactados**:` não vazios.
   - `- **Status**:` ausente por padrão; se presente, apenas `Rascunho`, `Rejeitada` ou `Substituída por PMA-NNNN`.
   - Linha de corte `Fim da Camada 1 (Produto):` obrigatória.
   - Todas as 4 seções de `SECOES_CAMADA_1` obrigatórias e não vazias (após remover comentários HTML).
3. **Proibição de código provisório esquecido**:
   - Quando `codigo_esperado != "PMA-0000"`, qualquer ocorrência de `PMA-0000` ou `PEA-0000` (fora de comentários HTML) no conteúdo do documento lança `ErroValidacaoPma` (evita regressões como o link `anexos/PEA-0000-anexo-tecnico.md` que havia escapado na `0036`).
4. **Camada 2 e Anexo Técnico** (quando `status is None` ou `Substituída por PMA-NNNN`):
   - **Se `codigo_esperado in CODIGOS_PMA_LEGADOS_ISENTOS`**:
     - Aceita `SECOES_CAMADA_2` **ou** `SECOES_CAMADA_2_LEGADAS`;
     - Valida `PADRAO_DECLARACAO_CONTRATOS` na respectiva seção de contratos (`7. Repositórios e Contratos` ou `5. Impacto em Contratos e Repositórios`);
     - Não exige existência obrigatória de anexo (cobre `PMA-0001`).
   - **Se `codigo_esperado not in CODIGOS_PMA_LEGADOS_ISENTOS` (toda nova PMA completa)**:
     - Exige obrigatoriamente `SECOES_CAMADA_2` (`5. Como Funciona por Baixo dos Panos`, `6. Decisões, Alternativas e Riscos`, `7. Repositórios e Contratos`);
     - Exige `PADRAO_DECLARACAO_CONTRATOS` dentro de `7. Repositórios e Contratos`;
     - Exige o link exato `anexos/{codigo_esperado}-anexo-tecnico.md` dentro de `bloco_camada_2` (após remover comentários HTML);
     - Em `validar_diretorio_pmas()` (e também em `validar_arquivo_pma()` quando o diretório pai possui/espera `anexos/`): exige a existência física e conteúdo não vazio de `diretorio / "anexos" / f"{codigo_esperado}-anexo-tecnico.md"`.
5. **Validação de `pmas/anexos/`**:
   - Ignora exclusivamente `ARQUIVOS_AUXILIARES_ANEXOS_IGNORADOS` (`PMA-anexo-modelo.md`).
   - Todo arquivo `.md` em `pmas/anexos/` deve casar `PADRAO_NOME_ANEXO_PMA` (`PMA-NNNN-anexo-tecnico.md`), corresponder a uma PMA existente em `pmas/` (zero anexos órfãos) e ter conteúdo não vazio após remoção de comentários HTML.
   - Rejeita `PMA-0000` / `PEA-0000` em links de volta no anexo quando o código do anexo não for `PMA-0000`.

---

## 4. Migração das 15 Propostas Históricas e Adaptação desta Proposta (`aresta_api/pmas/`)

1. **Renomeação em corte limpo (`git mv`)**:
   - Mover `peas/` → `pmas/`, `peas/PEA-modelo.md` → `pmas/PMA-modelo.md`, `peas/README.md` → `pmas/README.md`.
   - Renomear os 15 arquivos `PEA-NNNN-<slug>.md` → `PMA-NNNN-<slug>.md` e os 14 arquivos `anexos/PEA-NNNN-anexo-tecnico.md` → `anexos/PMA-NNNN-anexo-tecnico.md` preservando exatamente os números (`0001`, `0014`, `0015`, `0017`, `0018`, `0023`, `0027`, `0029`, `0035`, `0036`, `0037`, `0040`, `0043`, `0044`, `0049`).
2. **Escopo mínimo de edição nas 15 propostas históricas e seus 14 anexos** (preservando texto histórico):
   - Atualizar título `# PEA-NNNN:` → `# PMA-NNNN:` e metadado `- **PEA**: PEA-NNNN` → `- **PMA**: PMA-NNNN`.
   - Atualizar links Markdown internos entre propostas (`PEA-NNNN-<slug>.md` → `PMA-NNNN-<slug>.md`) e entre propostas e anexos (`anexos/PEA-NNNN-anexo-tecnico.md` → `anexos/PMA-NNNN-anexo-tecnico.md`, e links de volta `../PEA-NNNN-<slug>.md` → `../PMA-NNNN-<slug>.md` nos 14 anexos).
   - Corrigir especificamente na `PMA-0036` e na `PMA-0037` os links quebrados `anexos/PEA-0000-anexo-tecnico.md` → `anexos/PMA-0036-anexo-tecnico.md` e `anexos/PMA-0037-anexo-tecnico.md`.
   - Adicionar `- **Status**: Substituída por PMA-0064` no cabeçalho da `PMA-0001`.
3. **Adaptação desta própria proposta no PR de implementação do `aresta_api`**:
   - Renomear para `pmas/PMA-0064-evolucao-pma-leitura-humana.md` e `pmas/anexos/PMA-0064-anexo-tecnico.md`, reordenar e renomear sua Camada 2 para os novos títulos `5. Como Funciona por Baixo dos Panos`, `6. Decisões, Alternativas e Riscos` e `7. Repositórios e Contratos`, removendo a nota de bootstrap para servir como o primeiro exemplo vivo do novo formato.
4. **PRs abertos no `aresta_api` (`#5`, `#55`, `#56`, `#57`, `#58`, `#60`, `#61`, `#62`)**:
   - Não constam em `CODIGOS_PMA_LEGADOS_ISENTOS`; cada PR aberto deverá ser rebased após a Fase 1, movido para `pmas/PMA-NNNN` e ajustado para o novo formato leve da Camada 2 antes do merge.

---

## 5. Atualização das Skills Transversais (`aresta_api/skills/`)

Renomear diretórios e nomes de skill (atualizando frontmatter `name:` e `description:`):
- `skills/explorar-pea/` → `skills/explorar-pma/` (`/explorar-pma`)
- `skills/propor-pea/` → `skills/propor-pma/` (`/propor-pma`)
- `skills/implementar-pea/` → `skills/implementar-pma/` (`/implementar-pma`)
- Atualizar `skills/investigacao-bugs-producao/SKILL.md` (trocar referências a `PEA`, `/explorar-pea`, `## Governança PEA` e `Dispensa PEA` por `PMA`, `/explorar-pma`, `## Governança PMA` e `Dispensa PMA`).

### 5.1 Regras Editoriais Obrigatórias em `skills/propor-pma/SKILL.md`

1. **Tabela de Fronteira (obrigatória na skill)**:
   - **Permitido na Camada 2 (PMA principal):** visão arquitetural narrativa, tecnologias e bibliotecas (ex.: Cloudflare R2, Supabase Postgres, `pygit2`, `slang`, Protobuf, GitHub Actions, Sentry), técnicas conceituais (ex.: merge 3-way em memória, leitura parcial HTTP, RLS, cache de borda), trade-offs descartados, riscos concretos, mapa curto de repositórios (1–2 linhas cada) e — **exclusivamente** na linha `- **Contratos aresta_api**:` da Seção 7 — os nomes dos arquivos de contrato do `aresta_api`.
   - **Proibido na Camada 2 (vai exclusivamente para o Anexo Técnico):** caminhos de arquivos de código ou workflows, nomes de funções/métodos/classes, nomes de tabelas/colunas SQL e políticas RLS literais, campos `.proto`, rotas literais (`/api/v1/...`), chaves/prefixos de bucket (`v2/...`), códigos HTTP ou de saída (`exit 10`, `HTTP 426`), prefixos/labels internos (`[VALIDACAO_PR]`, `ia:*`) e parágrafos-checklist genéricos repetindo o `AGENTS.md` (só mencionar Sentry, performance ou Fail-Fast na PMA quando houver decisão específica daquela proposta).
2. **Orçamento de leitura e diagrama**:
   - Parágrafos curtos (2–4 linhas), quase zero crases na prosa narrativa.
   - Diagrama Mermaid vertical (`flowchart TD`) conceitual na Seção 5 com **5 a 8 caixas** em português simples (diagramas detalhados ficam no Anexo Técnico).
3. **Exemplo calibrado "Antes × Depois"** (trecho da `PMA-0043`) embutido diretamente na skill para ancorar o tom da LLM.
4. **Passo obrigatório de revisão editorial ("des-keywordização")** antes de rodar `validador_pma` e commitar: reler a Camada 2 inteira e mover para o Anexo Técnico qualquer caminho de arquivo (exceto a linha `- **Contratos aresta_api**:`), rota literal, nome de função, tabela ou sigla sem contexto.
5. **Convenções Git e WhatsApp**:
   - Worktree/branch `pma/<slug-kebab>` (substituindo `pea/<slug-kebab>`).
   - Arquivos iniciais `pmas/PMA-0000-<slug-kebab>.md` e `pmas/anexos/PMA-0000-anexo-tecnico.md` (obrigatório quando houver Camada 2; dispensado em `Status: Rascunho`), renomeados após criação do PR para `PMA-NNNN`.
   - Validação via `uv run python -m src.validador_pma pmas/`.
   - Link de leitura no PR e na mensagem de WhatsApp: `https://github.com/aresta-climb/aresta_api/blob/pma/<slug-kebab>/pmas/PMA-NNNN-<slug-kebab>.md`.

### 5.2 Ajustes em `skills/implementar-pma/SKILL.md`

- Ler obrigatoriamente `pmas/PMA-NNNN-<slug>.md` (visão de produto, decisões, escopo e riscos) **e** `pmas/anexos/PMA-NNNN-anexo-tecnico.md` (especificação de baixo nível para OpenSpec, contratos, módulos, observabilidade e testes) a partir de `origin/main` do `aresta_api`.
- Passar ambos os caminhos aos revisores Swarm nos Portões 1 e 2.
- Branches de implementação: `feat/pma-NNNN-<slug>` (e `feat/pma-NNNN-<slug>-<fatia>`).
- Preencher `## Governança PMA` (`[x] **Funcionalidade nova / mudança de contrato** — PMA aprovada: \`PMA-NNNN\`` ou `[x] **Dispensa PMA**`).

---

## 6. Mapeamento Exato de Arquivos de Infraestrutura por Repositório

### 6.1 Fase 1 — `aresta_api`

| Arquivo | Mudança |
| :--- | :--- |
| `peas/` → `pmas/` | Migração completa + `PMA-modelo.md` + `anexos/PMA-anexo-modelo.md` + `pmas/README.md` |
| `src/validador_pea.py` / `src/validador_pea_test.py` | Removidos e substituídos por `src/validador_pma.py` e `src/validador_pma_test.py` (100% cobertura) |
| `.github/workflows/pr-pea-validator.yml` | Renomeado para `.github/workflows/pr-pma-validator.yml`; nome do workflow `Validador de PMAs e Contratos (Pull Request)`; nome do job `Validar PMAs, Contratos, Ruff, Mypy e Pytest`; executa `uv run python -m src.validador_pma pmas/`; valida correspondência de `PR_NUMBER` tanto para novas `pmas/PMA-*.md` quanto para novos `pmas/anexos/PMA-*-anexo-tecnico.md` (excluindo `PMA-modelo.md` e `PMA-anexo-modelo.md`) |
| `.github/CODEOWNERS` | `/pmas/ @RenatoUtsch @eduardoutsch` |
| `.github/workflows/pr-approve.yml` | `caminhos_bloqueados: "pmas/"` |
| `.github/pull_request_template.md` | Atualizar opções de submissão para `PMA` (`pmas/PMA-NNNN-<slug>.md` e `PMA-0000`) |
| `AGENTS.md`, `README.md` | Atualizar seção de Governança, comandos `/explorar-pma`, `/propor-pma`, `/implementar-pma` e caminhos `pmas/` |
| **Ruleset no GitHub (`aresta-climb/aresta_api`)** | Atualizar required check de `Validar PEAs, Contratos, Ruff, Mypy e Pytest` → `Validar PMAs, Contratos, Ruff, Mypy e Pytest` (via `gh api` com confirmação do mantenedor) |

### 6.2 Fase 2 (`aresta-climb/.github` — PR 1 Aditivo) e Fase 4 (PR 2 Corte Limpo)

| Arquivo | Mudança |
| :--- | :--- |
| `.github/workflows/validar-governanca-pma.yml` *(novo na Fase 2)* | Clona estrutura de códigos de saída `0` / `10` (`[VALIDACAO_PR]`) / outro (`[ERRO_INTERNO_CI]`); workflow `Validar Governança PMA (Reutilizável)`, job `governanca-pma`, name `Verificar Declaração de Governança PMA`; exige checkbox `Funcionalidade nova` + código `PMA-NNNN` (≠ `PMA-0000`) ou `Dispensa PMA`; consulta `https://api.github.com/repos/aresta-climb/aresta_api/contents/pmas?ref=main`, verifica `PMA-NNNN-*.md` e ausência de `- **Status**: Rascunho | Em Revisão | Rejeitada` |
| `.github/workflows/validar-governanca-pea.yml` | **Preservado durante a Fase 3** para zero downtime; **removido definitivamente na Fase 4 (PR 2)** após todos os repos e Rulesets migrarem |
| `.github/workflows/pr-code-validator.yml` | Passa a chamar `./.github/workflows/validar-governanca-pma.yml` |
| `.github/workflows/auto-merge-approve.yml` | Atualizar descrição do input `caminhos_bloqueados` (`ex.: pmas/`) |
| `.github/pull_request_template.md`, `CONTRIBUTING.md`, `README.md`, `profile/README.md`, `docs/configuracao_rulesets_github.md` | Atualizar todas as referências de governança, links `aresta_api/tree/main/pmas` e nomes de checks de Ruleset |
| `src/auto_merge_pr.py`, `src/auto_merge_pr_test.py` | Atualizar docstrings e exemplos `peas/` → `pmas/` mantendo 100% de cobertura |

### 6.3 Fase 3 — 7 Repositórios Consumidores + `aresta_memoria`

| Repositório | Arquivos alterados |
| :--- | :--- |
| **`aresta_app`** | `.github/workflows/pr-code-validator.yml`, `.github/pull_request_template.md`, `AGENTS.md`, `CONTRIBUTING.md`, `README.md`, `openspec/config.yaml`, ponteiro submódulo `frontend/lib/aresta_api` |
| **`aresta_db`** | `.github/workflows/pr-code-validator.yml`, `.github/pull_request_template.md`, `AGENTS.md`, `README.md`, `openspec/config.yaml`, ponteiro submódulo `aresta_api` (se presente) |
| **`aresta_backend`** | `.github/workflows/pr-code-validator.yml`, `.github/pull_request_template.md`, `AGENTS.md`, `README.md`, `openspec/config.yaml`, ponteiro submódulo `aresta_api` |
| **`arestaclimb.com`** | `.github/workflows/pr-code-validator.yml`, `.github/pull_request_template.md`, `AGENTS.md`, `README.md`, `openspec/config.yaml`, `public/docs/contribuir.md`, `src/estruturaDom.test.js` (url `.../tree/main/pmas` e textos de PMA), rebuild SSG de `contribuir.html` se versionado |
| **`fixalog`** | `.github/workflows/pr-code-validator.yml`, `.github/pull_request_template.md`, `AGENTS.md`, `README.md`, `openspec/config.yaml`, ponteiro submódulo `aresta_api` |
| **`aresta_painel`** | `.github/workflows/pr-code-validator.yml`, `.github/pull_request_template.md`, `AGENTS.md`, `README.md`, `openspec/config.yaml`, ponteiro submódulo `aresta_api` |
| **`umami`** | `.github/workflows/pr-code-validator.yml` (`validar-governanca-pma.yml@main`) |
| **`aresta_memoria`** | `plugin/rules/AGENTS.md`, `plugin/skills/lembrar/SKILL.md`, `.agents/skills/promotor-boletins-nuvem/SKILL.md` (`## Governança PMA` / `Dispensa PMA`), `.agents/skills/consolidador-semanal-nuvem/SKILL.md`, `AGENTS.md`, `scripts/mcp_servidor.py`, `INDICE.md`, notas-âncora curadas que referenciam `aresta_api/peas/` ou `governanca-pea`, `tests/` pertinentes, além de sincronizar a cópia instalada do plugin local (`~/.gemini/config/plugins/aresta-memoria`) |
| **Rulesets GitHub (todos os 8 repos acima exceto `aresta_memoria`, mais `.github`)** | Atualizar o required status check `governanca / Verificar Declaração de Governança PEA` → `governanca / Verificar Declaração de Governança PMA` via `gh api` coordenadamente com a Fase 3 |

**Congelados (não alterar):** `openspec/changes/archive/` em todos os repositórios, comentários históricos em código-fonte mencionando `PEA-00XX`, `aresta_memoria/docs/boletim-promocoes-*.md`, `aresta_memoria/inbox/` passados e PRs/Issues já fechados no GitHub.

---

## 7. Estratégia de Testes e Verificação

1. **`aresta_api` (`src/validador_pma_test.py` — TDD Red-Green-Refactor, 100% de cobertura)**:
   - Aceita nova PMA completa no novo formato (`5/6/7`) com `- **Contratos aresta_api**:` na Seção 7, link exato na Camada 2 e arquivo `anexos/PMA-NNNN-anexo-tecnico.md` não vazio.
   - Rejeita nova PMA completa que use títulos legados (`5. Impacto em Contratos e Repositórios`, etc.) quando o código não está em `CODIGOS_PMA_LEGADOS_ISENTOS` (garantindo que os 8 PRs abertos não passem no formato antigo).
   - Aceita qualquer uma das 15 propostas em `CODIGOS_PMA_LEGADOS_ISENTOS` com títulos legados e dispensa obrigatoriedade de anexo para `PMA-0001`.
   - Aceita `Status: Rascunho` preenchida apenas até a Camada 1, sem Camada 2 e sem Anexo Técnico.
   - Aceita `Status: Substituída por PMA-NNNN` validando Camada 2 (e anexo se não legada).
   - Rejeita nova PMA completa sem `anexos/PMA-NNNN-anexo-tecnico.md` no disco, com anexo vazio, ou sem link exato `anexos/PMA-NNNN-anexo-tecnico.md` na Camada 2.
   - Rejeita presença de `PMA-0000` ou `PEA-0000` em documento ou anexo já numerado (regressão da `0036`).
   - Rejeita anexo com nome fora de `PMA-NNNN-anexo-tecnico.md` ou anexo órfão; ignora `PMA-modelo.md`, `README.md` e `anexos/PMA-anexo-modelo.md`.
   - Rejeita ausência de `- **Contratos aresta_api**:` na Seção 7 (novas) ou Seção 5 (legadas).
   - Valida o diretório real `pmas/` do próprio `aresta_api` (todas as 15 propostas migradas + esta proposta já no formato novo).
   - Executa `uv run ruff check .`, `uv run ruff format --check .`, `uv run mypy .` e `uv run pytest`.
2. **`.github`**: `uv run pytest --cov=src --cov-fail-under=100`, `uv run ruff check .`, `uv run mypy src` + verificação de CI real no PR usando `validar-governanca-pma.yml` (cobrindo tanto `PMA-NNNN` aprovada quanto `Dispensa PMA`).
3. **`arestaclimb.com`**: `npm test` (validando `src/estruturaDom.test.js` com o novo conteúdo e URL `.../tree/main/pmas`) e validação de build SSG.
4. **`aresta_memoria`**: `uv run pytest` (ou suíte configurada) garantindo integridade do índice FTS, hook `SessionStart`, servidor MCP e evolução de agentes.
5. **Jornada de verificação pós-virada**: validar que (a) abrir PR em `aresta_api` tocando `pmas/` bloqueia `/approve` e exige `CODEOWNERS`, (b) abrir PR em repositório consumidor com `PMA-NNNN` válida passa verde em `governanca / Verificar Declaração de Governança PMA`, (c) PR sem declaração falha apenas no step `[VALIDACAO_PR]` (sem incidente `P0`) e (d) nenhum repositório referencia `validar-governanca-pea.yml` antes da Fase 4.
