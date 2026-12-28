# PMA-0000 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0000](../PMA-0000-slug-kebab.md) reunindo toda a especificação técnica de baixo nível necessária para a geração dos OpenSpecs, revisão adversarial (Swarm) e implementação em TDD — mantendo o documento principal leve e agradável para leitura humana.

---

## 1. Contratos Canônicos e Fronteiras (`aresta_api`)

<!-- Liste exatamente os arquivos `.proto`, `.sql` e `openapi/*.yaml` criados ou modificados, enums, campos, payloads e bindings gerados (`generated/`), ou declare explicitamente que não há alterações de contrato. -->

## 2. Alterações por Repositório e Módulo

<!-- Liste por repositório os caminhos exatos de arquivos, classes, funções, workflows, variáveis de ambiente, flags e migrations. -->

## 3. Modelagem de Dados, Rotas, Payloads e Políticas de Acesso

<!-- Detalhe tabelas SQL, colunas, índices, políticas RLS, funções RPC, endpoints HTTP, status codes, cabeçalhos de segurança/cache e chaves de armazenamento (R2/D1/SQLite/Google Drive). -->

## 4. Comportamento Fail-Fast, Observabilidade (Sentry), Performance e Cotas

<!-- Detalhe exceções tipadas, eventos/tags/check-ins no Sentry, orçamento de meio frame na UI (< 4–8 ms), limites de CPU/RAM em Workers/Edge Functions e orçamento de cotas gratuitas. -->

## 5. Estratégia de Testes, Fakes Determinísticos e Plano de Migração/Rollout

<!-- Detalhe os cenários comportamentais de teste (100% cobertura), Fakes de fronteira (`*_fake`), jornadas ponta a ponta, ordem topológica de PRs/deploy, passos manuais de infraestrutura e eventuais etapas diferidas pós-release. -->
