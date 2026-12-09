# PEA-0000: <Título Curto e Descritivo>

- **PEA**: PEA-0000
- **Status**: Em Revisão
- **Autor**: <Seu Nome (@seu-usuario-github)>
- **Data**: AAAA-MM-DD
- **Repositórios Impactados**: <ex.: aresta_api, aresta_db, aresta_backend, aresta_app, fixalog, arestaclimb.com>

## 1. Resumo

<!-- Descreva a proposta em 1 parágrafo simples e direto, compreensível por qualquer escalador ou colaborador. -->

## 2. Problema e Motivação

<!-- Qual dor real do escalador, conquistador, mantenedor de setor ou equipe estamos resolvendo? Por que resolver isso agora? -->

## 3. Experiência do Usuário e Operação Offline

<!-- Como a funcionalidade opera na prática do ponto de vista de quem usa?
     IMPORTANTE: explique explicitamente o que acontece sem internet (offline no pé da via) e quando não houver dados medidos (lembrando que é proibido exibir dados simulados ou inventados). -->

## 4. Fora de Escopo

<!-- Liste explicitamente o que NÃO faz parte desta entrega para evitar retrabalho e expansão descontrolada de escopo. -->

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

## 5. Impacto em Contratos e Repositórios

<!-- Obrigatório antes de mudar Status para Aprovada.
     REGRA INEGOCIÁVEL: toda comunicação entre processos (HTTP, Edge Functions, Workers, PostgREST/RPC/Storage/Auth, WebSockets, binários CDN e SQLite/D1 compartilhados) e todo arquivo `.proto` DEVEM residir em `aresta_api` e ser consumidos pelos stubs gerados (`generated/`). Pastas `supabase/` e `cloudflare/` e migrations PostgreSQL residem exclusivamente em `aresta_backend`. -->
- **Contratos aresta_api**: <!-- ex.: `openapi/clima.yaml`, `proto/croqui.proto`, ou `Nenhum (sem comunicação nova ou alterada entre processos)` -->

## 6. Fluxo de Dados e Arquitetura

<!-- Obrigatório antes de mudar Status para Aprovada.
     Inclua um diagrama `mermaid` vertical (`flowchart TD`) ilustrando onde o dado nasce, como é validado/sincronizado e quais premissas de performance (ex.: orçamento de meio frame na UI) se aplicam. Nunca use ASCII art. -->

## 7. Alternativas Descartadas e Riscos

<!-- Obrigatório antes de mudar Status para Aprovada.
     Registre abordagens avaliadas e descartadas (com o motivo) e eventuais riscos técnicos ou de migração. -->
