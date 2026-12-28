# PMA-0001: Processo de Propostas de Evolução do Aresta (PEAs)

- **PMA**: PMA-0001
- **Status**: Substituída por PMA-0064
- **Autor**: Renato Utsch (@RenatoUtsch), Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-06
- **Repositórios Impactados**: aresta_api, aresta_app, aresta_db, aresta_backend, arestaclimb.com, fixalog, .github

## 1. Resumo

Institui o processo oficial de **Propostas de Evolução do Aresta (PEAs)** centralizado em `aresta_api/peas/`, exigindo alinhamento prévio de produto e arquitetura de alto nível aprovado via Pull Request antes do planejamento técnico detalhado (OpenSpec) e da implementação de código para novas funcionalidades ou alterações de contratos no ecossistema Aresta Climb.

## 2. Problema e Motivação

Com suítes rigorosas de TDD (100% de cobertura e espelhamento 1:1) e uso intensivo de agentes autônomos de IA, implementar código tornou-se rápido, mas reimplementar funcionalidades construídas sem discussão prévia gera alto desperdício técnico e cognitivo. Além disso, concentrar decisões informalmente entre poucos mantenedores dificulta a participação aberta de conquistadores, escaladores e desenvolvedores externos.

## 3. Experiência do Usuário e Operação Offline

Para qualquer pessoa que deseje contribuir com o ecossistema:
- Ideias abertas podem ser debatidas livremente na aba **Discussions** da organização `aresta-climb` (hospedada em `aresta_api`) a partir das instruções unificadas em `https://arestaclimb.com/contribuir`.
- Novas funcionalidades nascem copiando `peas/PEA-modelo.md` em duas camadas: um colaborador focado em produto preenche apenas até a linha de corte da **Camada 1**, enquanto a **Camada 2** consolida a arquitetura técnica antes da aprovação final por um mantenedor (`@RenatoUtsch` ou `@eduardoutsch`).
- Como `aresta_api` é submódulo Git nos repositórios do ecossistema, todas as PEAs aprovadas ficam disponíveis offline no disco local para consulta imediata por desenvolvedores e agentes (`skills/explorar-pea` e `skills/propor-pea`).
- Correções de bugs, incidentes do Sentry, ajustes de performance, atualizações de croquis e refatorações internas sem mudança de comportamento observável seguem via rápida direta por Pull Request, dispensando PEA.

## 4. Fora de Escopo

- Unificação dos diretórios `openspec/` locais em um repositório único (cada repositório mantém seu próprio `openspec/` local para preservar PRs atômicos de código, testes e especificações).
- Exigência de PEA para correções de bugs, manutenção de croquis em `aresta_db/database/` ou refatorações internas puras.
- Automação obrigatória de `git worktree` local nesta versão inicial do processo.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum schema `.proto`, `.sql` ou `openapi/*.yaml` alterado (institui governança transversal em `peas/` e `skills/`).
- **`aresta_api`**: hospeda `peas/`, o validador `src/validador_pea.py`, `.github/CODEOWNERS` e as skills transversais `skills/explorar-pea/SKILL.md` e `skills/propor-pea/SKILL.md`.
- **`aresta-climb/.github`**: hospeda `CONTRIBUTING.md`, guia de GitHub Rulesets e o workflow reutilizável `.github/workflows/validar-governanca-pea.yml`.
- **`arestaclimb.com`**: publica `https://arestaclimb.com/contribuir` pré-renderizado via SSG no Vite e indexado no `sitemap.xml`.
- **`aresta_app`, `aresta_db`, `aresta_backend`, `arestaclimb.com` e `fixalog`**: conectam `aresta_api/skills` via `.agents/skills.json`, adotam `.github/pull_request_template.md` com declaração explícita de Governança PEA e validam cada Pull Request com `pr-code-validator.yml`.

## 6. Fluxo de Dados e Arquitetura

```mermaid
flowchart TD
    Ideia["Ideia em GitHub Discussions ou demanda interna"] --> Explorar["/explorar-pea (Inspeção multi-repositório somente-leitura)"]
    Explorar --> Sabatina["/grill-me (Sabatina de pontas soltas)"]
    Sabatina --> Propor["/propor-pea (PR em aresta_api/peas/ numerado como PEA-NNNN)"]
    Propor --> Revisao{"Revisão Cruzada CODEOWNERS"}
    Revisao -- "Aprovada na main" --> OpenSpec["OpenSpec local por repositório impactado"]
    OpenSpec --> PRCodigo["Implementação TDD + PR validado pelo pr-code-validator"]
```

Nos repositórios de código, os Rulesets da branch `main` bloqueiam pushes diretos para todos os usuários humanos, operando com `Role: Write` em modo `For pull requests only` (exigindo PR + CI verde sem travar bugfixes ou entregas já aprovadas em PEA, enquanto Forks externos exigem aprovação explícita de mantenedor).

## 7. Alternativas Descartadas e Riscos

- **Google Docs para propostas**: descartado por não possuir portão formal de aprovação versionado no Git, dificultar diagramas `mermaid` e isolar os documentos da leitura local por agentes e CI.
- **Incluir artefatos completos do OpenSpec (`specs/` e `tasks.md`) dentro da PEA antes da aprovação**: descartado porque gera retrabalho pesado caso a revisão altere a direção de produto ou a divisão de responsabilidades entre repositórios.
- **Consolidar todos os 236 OpenSpecs no `aresta_api`**: descartado por quebrar a atomicidade de PRs (código + teste + spec no mesmo commit) e exigir configuração manual de `openspec store` por contribuidores externos.
