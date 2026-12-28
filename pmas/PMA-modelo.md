# PMA-0000: <Título Curto e Descritivo>

- **PMA**: PMA-0000
- **Autor**: <Seu Nome (@seu-usuario-github)>
- **Data**: AAAA-MM-DD
- **Repositórios Impactados**: <ex.: aresta_api, aresta_db, aresta_backend, aresta_app, fixalog, arestaclimb.com, aresta_painel>

## 1. Resumo

<!-- Resumo executivo em 1 parágrafo simples e direto (leitura de ~30 segundos), compreensível por qualquer escalador ou colaborador, sem jargões técnicos, nomes de colunas ou caminhos de arquivo. -->

## 2. Problema e Motivação

<!-- Conte a história partindo da dor real do escalador, conquistador, mantenedor ou equipe.
     Conduza o leitor em sequência lógica ("uma coisa leva à outra"): o que acontece hoje, o que descobrimos investigando e por que faz sentido resolver isso agora. Use parágrafos curtos confortáveis no celular. -->

## 3. Experiência do Usuário e Operação Offline

<!-- Como a melhoria funciona na prática para quem usa, passo a passo e sem jargão técnico?
     IMPORTANTE: explique explicitamente o que acontece sem internet (offline no pé da via) e quando não houver dados medidos (lembrando que é proibido exibir dados simulados ou inventados). -->

## 4. Fora de Escopo

<!-- Liste explicitamente o que NÃO faz parte desta entrega — explicando brevemente o porquê — para evitar retrabalho e expansão descontrolada de escopo. -->

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0000-anexo-tecnico.md](anexos/PMA-0000-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

<!-- Obrigatório antes do merge na main (propostas comunitárias iniciais só até a Camada 1 podem incluir '- **Status**: Rascunho' no cabeçalho e dispensam a Camada 2 e o Anexo Técnico).
     Conte a arquitetura como uma história leve de engenharia (como explicaria na lousa em 3 minutos):
     - PODE citar tecnologias, bibliotecas e técnicas conceituais (ex.: Cloudflare R2, Supabase Postgres, Protobuf, pygit2, slang, GitHub Actions, merge de três vias em memória, cache de borda).
     - PROIBIDO citar caminhos de arquivos de código/workflows, nomes de funções/classes/tabelas/colunas/campos .proto, rotas literais (/api/...), códigos HTTP/exit ou repetir regras gerais do AGENTS.md (só mencione Sentry, performance ou Fail-Fast quando houver decisão específica desta proposta).
     - Inclua um diagrama `mermaid` vertical (`flowchart TD`) conceitual enxuto (5 a 8 caixas em português claro). Nunca use ASCII art. -->

## 6. Decisões, Alternativas e Riscos

<!-- Obrigatório antes do merge na main.
     Registre em linguagem clara os caminhos avaliados e descartados (para que o leitor chegue às mesmas conclusões dos autores) e os principais riscos concretos desta entrega com suas proteções. -->

## 7. Repositórios e Contratos

<!-- Obrigatório antes do merge na main.
     ÚNICO local da Camada 2 onde é permitido citar os caminhos dos arquivos de contrato do `aresta_api` (na linha `- **Contratos aresta_api**:` abaixo). No restante desta seção, descreva o papel de cada repositório em 1–2 linhas em português claro, deixando detalhes de arquivos, rotas, SQL e testes no Anexo Técnico obrigatório.
     REGRA INEGOCIÁVEL: toda comunicação entre processos (HTTP, Edge Functions, Workers, PostgREST/RPC/Storage/Auth, WebSockets, binários CDN e SQLite/D1 compartilhados) e todo arquivo `.proto` DEVEM residir em `aresta_api` e ser consumidos pelos stubs gerados (`generated/`). Pastas `supabase/` e `cloudflare/` e migrations PostgreSQL residem exclusivamente em `aresta_backend`. -->
- **Contratos aresta_api**: <!-- ex.: `openapi/clima.yaml`, `proto/croqui.proto`, ou `Nenhum (sem comunicação nova ou alterada entre processos)` -->
