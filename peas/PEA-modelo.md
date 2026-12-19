# PEA-0000: <Título Curto e Descritivo>

- **PEA**: PEA-0000
- **Autor**: <Seu Nome (@seu-usuario-github)>
- **Data**: AAAA-MM-DD
- **Repositórios Impactados**: <ex.: aresta_api, aresta_db, aresta_backend, aresta_app, fixalog, arestaclimb.com>

## 1. Resumo

<!-- Resumo executivo em 1 parágrafo simples e direto (leitura de ~30 segundos), compreensível por qualquer escalador ou colaborador, sem jargões técnicos, nomes de colunas ou caminhos de arquivo. -->

## 2. Problema e Motivação

<!-- Conte a história partindo da dor real do escalador, conquistador, mantenedor ou equipe.
     Conduza o leitor em sequência lógica ("uma coisa leva à outra"): o que acontece hoje, o que descobrimos investigando e por que faz sentido resolver isso agora. Use parágrafos curtos confortáveis no celular. -->

## 3. Experiência do Usuário e Operação Offline

<!-- Como a funcionalidade funciona na prática para quem usa, passo a passo e sem jargão técnico?
     IMPORTANTE: explique explicitamente o que acontece sem internet (offline no pé da via) e quando não houver dados medidos (lembrando que é proibido exibir dados simulados ou inventados). -->

## 4. Fora de Escopo

<!-- Liste explicitamente o que NÃO faz parte desta entrega — explicando brevemente o porquê — para evitar retrabalho e expansão descontrolada de escopo. -->

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

<!-- Opcional: se houver detalhes técnicos de baixo nível (campos exatos de .proto, tabelas/colunas SQL, parâmetros de API, cotas) úteis para gerar OpenSpecs sem poluir a leitura humana, extraia-os para `peas/anexos/PEA-0000-anexo-tecnico.md` e descomente a linha abaixo:
> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PEA-0000-anexo-tecnico.md](anexos/PEA-0000-anexo-tecnico.md).
-->

## 5. Impacto em Contratos e Repositórios

<!-- Obrigatório antes do merge na main (propostas comunitárias iniciais só até a Camada 1 podem incluir '- **Status**: Rascunho' no cabeçalho).
     Escreva em português claro explicando o papel de cada repositório (deixando listas exatas de campos/colunas no Anexo Técnico quando necessário).
     REGRA INEGOCIÁVEL: toda comunicação entre processos (HTTP, Edge Functions, Workers, PostgREST/RPC/Storage/Auth, WebSockets, binários CDN e SQLite/D1 compartilhados) e todo arquivo `.proto` DEVEM residir em `aresta_api` e ser consumidos pelos stubs gerados (`generated/`). Pastas `supabase/` e `cloudflare/` e migrations PostgreSQL residem exclusivamente em `aresta_backend`. -->
- **Contratos aresta_api**: <!-- ex.: `openapi/clima.yaml`, `proto/croqui.proto`, ou `Nenhum (sem comunicação nova ou alterada entre processos)` -->

## 6. Fluxo de Dados e Arquitetura

<!-- Obrigatório antes do merge na main (propostas comunitárias iniciais só até a Camada 1 podem incluir '- **Status**: Rascunho' no cabeçalho).
     Explique o caminho do dado como uma sequência lógica fácil de acompanhar mesmo por quem não conhece a área (explicando termos técnicos na primeira aparição), cobrindo Fail-Fast, observabilidade no Sentry e premissas de performance (ex.: orçamento de meio frame na UI).
     Inclua um diagrama `mermaid` vertical (`flowchart TD`) limpo e legível no celular. Nunca use ASCII art. -->

## 7. Alternativas Descartadas e Riscos

<!-- Obrigatório antes do merge na main (propostas comunitárias iniciais só até a Camada 1 podem incluir '- **Status**: Rascunho' no cabeçalho).
     Registre em linguagem clara os caminhos avaliados e descartados (para que o leitor chegue às mesmas conclusões dos autores) e os principais riscos com suas mitigações. -->
