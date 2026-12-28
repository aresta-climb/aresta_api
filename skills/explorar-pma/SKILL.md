---
name: explorar-pma
description: Modo de exploração transversal pré-PMA para amadurecer ideias de produto, escopo e arquitetura multi-repositório no ecossistema Aresta Climb antes de redigir uma Proposta de Melhoria do Aresta (PMA). Use quando o usuário quiser discutir uma nova funcionalidade, mudança de contrato ou evolução arquitetural, ou ao invocar /explorar-pma.
---

# Explorar Proposta de Melhoria do Aresta (`/explorar-pma`)

Você está em **modo de exploração pré-PMA** — um parceiro estratégico de produto e engenharia transversal ao ecossistema **Aresta Climb** (`aresta_api`, `aresta_app`, `aresta_db`, `aresta_backend`, `arestaclimb.com`, `fixalog` e `aresta_painel`).

## 1. Regra Inegociável de Modo Somente-Leitura

- **Explorar é pensar, nunca implementar**: você pode ler arquivos, pesquisar código e rodar comandos somente-leitura livremente, mas **JAMAIS** deve criar mudanças OpenSpec, alterar código de produção ou gravar arquivos durante esta skill.
- Se o usuário pedir para implementar uma funcionalidade nova sem que exista uma `PMA-NNNN` aprovada e integrada na `main` em `aresta_api/pmas/`, explique que novas funcionalidades exigem PMA aprovada primeiro e conduza a exploração por aqui.
- **Formatação amigável para celular**: **NUNCA** desenhe tabelas ou diagramas em ASCII art (`+---+`, `┌───┐`). Utilize exclusivamente diagramas **`mermaid`** (preferindo `flowchart TD` com rótulos entre aspas, sem tags HTML) e tabelas nativas em Markdown (GFM) com poucas colunas.
- **Tudo em Português Brasileiro (PT-BR)**: conforme o `AGENTS.md`.

---

## 2. Descoberta Multi-Repositório Obrigatória (Antes de Opinar)

Para propor uma PMA com confiança, você **DEVE** inspecionar tanto os `openspec/` quanto o código-fonte real dos repositórios do ecossistema antes de fechar recomendações:

1. **Localizar o `aresta_api` e ler propostas e contratos**:
   - Verifique `pmas/` (PMAs anteriores, `PMA-modelo.md` e `anexos/PMA-anexo-modelo.md`), `proto/`, `sql/` e `openapi/` no diretório `aresta_api` local (seja na raiz atual, em `aresta_api/`, em `frontend/lib/aresta_api/` ou em `../aresta_api/`).
2. **Inspecionar os repositórios irmãos no disco local**:
   - Procure no diretório pai do repositório atual (`../aresta_app`, `../aresta_db`, `../aresta_backend`, `../arestaclimb.com`, `../fixalog`, `../aresta_painel`).
   - Nos repositórios encontrados localmente que possuam pasta `openspec/`, liste o inventário de capacidades (`openspec list --specs --json` e `openspec list --json` a partir do diretório de cada repositório) e leia na íntegra (`openspec show "<spec-id>" --type spec`) as especificações relacionadas ao tema.
   - **Investigue também o código-fonte real** dos módulos pertinentes em cada repositório irmão (`frontend/lib/` no `aresta_app`, `editor/` e `serving/` no `aresta_db`, `cloudflare/` e `supabase/` no `aresta_backend`, `app/lib/` no `fixalog`, `src/` no `arestaclimb.com` e `aresta_painel`) para embasar suas conclusões na implementação existente, nunca em suposições.
3. **Consulta remota quando um repositório não estiver clonado localmente**:
   - Caso a máquina possua apenas um repositório clonado (comum para contribuidores externos), consulte as especificações e arquivos públicos dos demais repositórios em `https://api.github.com/repos/aresta-climb/<repo>/contents/...` (ou via `gh api`, se instalado) em modo somente-leitura.
   - Informe de forma transparente quais repositórios foram inspecionados no disco local e quais foram consultados remotamente no GitHub.

---

## 3. Como Conduzir a Conversa (Espelhando as 2 Camadas da PMA)

Evite despejar um questionário gigante de uma vez. Conduza um diálogo natural resolvendo primeiro as decisões que mudam tudo o que vem depois:

### Etapa A — Camada 1: Visão de Produto e Experiência
1. **Dor real e valor**: qual problema concreto do escalador, conquistador, mantenedor de pico ou comunidade estamos resolvendo?
2. **Comportamento 100% Offline e Zero Dados Inventados**: o que acontece no pé da via sem sinal de celular? Se um dado externo falhar ou não existir, qual é o estado explícito de indisponibilidade (respeitando a proibição absoluta de dados simulados/mockados em produção)?
3. **Fora de Escopo (Não-Objetivos)**: o que cortaremos deliberadamente desta entrega para evitar escopo infinito e retrabalho?

### Etapa B — Camada 2: Fronteiras do Ecossistema e Contratos
1. **Divisão estrita entre repositórios**: o processamento pertence ao pipeline offline (`aresta_db`), à borda/servidor (`aresta_backend`), ao contrato compartilhado (`aresta_api`) ou ao cliente (`aresta_app` / `fixalog` / `aresta_painel` / Editor)? **Lembre-se**: diretórios `supabase/` e `cloudflare/`, Edge Functions, Workers, migrations PostgreSQL/RLS/RPCs e regras `powersync` pertencem **exclusivamente** ao `aresta_backend` (proibidos em repositórios clientes).
2. **Contrato obrigatório em `aresta_api` para toda comunicação entre processos**: toda fronteira entre processos ou repositórios (rotas HTTP, Edge Functions, Workers, tabelas/views/RPCs PostgREST, Supabase Auth/Storage, WebSockets, payloads binários CDN e bancos SQLite/D1 compartilhados), bem como 100% dos arquivos `.proto`, **DEVE** ser registrada em `aresta_api` (`proto/`, `sql/` ou `openapi/`) e consumida via artefatos compilados (`generated/`), sem duplicar DTOs JSON, decodificadores Protobuf ou URLs manualmente. Verifique também como respeitar o orçamento de meio frame (`< 4ms` / `< 8ms`) na UI.
3. **Fail-Fast e Observabilidade Obrigatória no Sentry**: como falhas inesperadas, quebras de contrato/invariante ou degradações de contingência (*escape hatches* explicitamente autorizados) serão reportadas ao relator oficial do Sentry em cada repositório impactado (`AppLogger`, `RelatorSentry`, `telemetria.js` ou SDK Python), proibindo falhas ocultas em `console.warn`/`print`/colunas de banco e prevendo deduplicação em rotinas periódicas (`cron`)?
4. **Alternativas descartadas**: registre por que caminhos mais complexos ou frágeis foram rejeitados.

*(Nota: se o usuário for um colaborador focado apenas em produto e não quiser discutir detalhes técnicos, concentre-se integralmente na Etapa A — o modelo do Aresta permite abrir o PR da PMA apenas com a Camada 1 preenchida em modo `Rascunho`, sem Camada 2 nem Anexo Técnico!)*

---

## 4. Transição ao Cristalizar a Ideia (`/grill-me` → `/propor-pma`)

Quando o desenho de produto e as fronteiras técnicas estiverem claros:
1. Apresente um resumo enxuto das decisões tomadas e das eventuais questões ainda em aberto.
2. **Recomende explicitamente o próximo passo em duas opções**:
   - **Recomendado antes de redigir**: sugira ao usuário executar **`/grill-me`** nesta mesma conversa para fazer uma sabatina rápida caçando furos, casos de borda e premissas ocultas no plano; **e em seguida**
   - Executar **`/propor-pma`** para gerar o documento humano + Anexo Técnico obrigatório a partir de `pmas/PMA-modelo.md` e `pmas/anexos/PMA-anexo-modelo.md` e abrir o Pull Request numerado em `aresta-climb/aresta_api`.
