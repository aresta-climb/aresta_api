# PEA-0057: Isolamento das Fotos de Perfil em Domínio e Armazenamento Dedicados (`perfil.arestaclimb.com`)

- **PEA**: PEA-0057
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app, fixalog, aresta_db

## 1. Resumo

Esta proposta separa fisicamente as fotos de perfil dos escaladores do servidor de arquivos que distribui os croquis e o catálogo do aplicativo, movendo toda a mídia de perfil para um espaço e endereço próprios (`perfil.arestaclimb.com`). Com essa separação, o servidor de croquis passa a guardar exclusivamente conteúdo aberto reconstruível a partir do nosso repositório comunitário no GitHub, enquanto o novo espaço de perfis recebe permissões isoladas — impedindo que a rotina de publicação de croquis ou a rotina de exclusão de contas jamais acessem os arquivos errados — e prepara uma fronteira limpa para os backups automáticos que virão na proposta seguinte. A migração é invisível para quem usa o aplicativo e não altera o funcionamento offline nem o visual das telas de perfil.

## 2. Problema e Motivação

Quando criamos a conta unificada do ecossistema Aresta (usada no **Aresta Climb**, no **Fixalog** e no **Editor Aresta**), optamos inicialmente por hospedar as fotos de perfil dentro de uma subpasta do mesmo armazenamento em nuvem que já servia os croquis, mapas e instaladores do Editor (`serving.arestaclimb.com`). Naquele momento, isso evitou criar mais um serviço enquanto a base de contas ainda estava sendo desenhada.

Ao estudarmos a arquitetura de backups automáticos e de segurança de credenciais do projeto, porém, ficou evidente que misturar **conteúdo reconstruível** com **dados enviados por usuários** dentro do mesmo repositório de arquivos cria três problemas práticos que custam muito menos para corrigir agora — antes de o recurso de perfis ser lançado ao público geral — do que depois.

O primeiro problema é o **raio de impacto de permissões**. Hoje, o serviço que grava novas fotos de perfil e a rotina automática que apaga fotos de contas excluídas (definida na [PEA-0036](PEA-0036-carencia-exclusao-conta-e-purga-total.md)) precisam de credenciais com permissão de escrita e remoção sobre o mesmo espaço onde vivem todos os croquis do aplicativo. Da mesma forma, o robô que publica atualizações do catálogo de croquis opera com permissão ampla de limpeza sobre esse mesmo espaço. Embora cada fluxo trabalhe em subpastas diferentes, um erro de configuração ou um bug futuro poderia cruzar essa fronteira.

O segundo problema é a **complexidade dos backups**. Os croquis, mapas e o catálogo publicado em `serving.arestaclimb.com` são 100% reconstruíveis a qualquer momento a partir do nosso repositório público no GitHub — fazer cópia de segurança diária de gigabytes já versionados no Git seria desperdício. Já as fotos de perfil **não existem no Git** e precisam de backup contínuo. Mantê-las misturadas dentro do mesmo armazenamento obriga qualquer rotina de backup a depender de filtros manuais de subpasta e a carregar credenciais com visibilidade sobre todo o acervo público.

O terceiro problema é a **higiene do endereço público**. Por dividir o mesmo domínio dos croquis, cada foto hoje precisa carregar um segmento extra no caminho para não colidir com pastas de croquis, além de exigir regras específicas de bloqueio em mecanismos de busca dentro de um domínio que precisa ser indexado para os guias públicos. Separar em um domínio próprio (`perfil.arestaclimb.com`) resolve as três frentes de uma só vez com um corte limpo.

## 3. Experiência do Usuário e Operação Offline

**Para o escalador, a mudança é completamente transparente:** enviar, atualizar ou remover a foto de perfil nos aplicativos do ecossistema continua seguindo exatamente o mesmo fluxo, com o mesmo formato otimizado de imagem e carregamento instantâneo pela rede de distribuição rápida na borda.

Os benefícios sentidos indiretamente são de segurança e privacidade:

- **Proteção contra indexação em buscadores:** como o novo domínio `perfil.arestaclimb.com` existe exclusivamente para mídia de contas, ele declara bloqueio total para robôs de busca na raiz, sem interferir na visibilidade pública dos croquis.
- **Preservação automática das contas de teste existentes:** quaisquer fotos já enviadas durante os testes internos da equipe são migradas automaticamente para o novo endereço com verificação de integridade, atualizando também os pacotes comunitários sem deixar imagens quebradas.

**No pé da via, sem internet (operação 100% offline):** nada muda na experiência offline. Os croquis baixados continuam independentes das fotos de perfil; fotos já carregadas em cache local continuam exibidas quando disponíveis e, se uma foto ainda não tiver sido baixada sem sinal de celular (ou se o endereço retornar indisponível), o aplicativo exibe o avatar padrão neutro sem travar nem inventar imagens.

## 4. Fora de Escopo

Para manter esta entrega enxuta, segura e rápida de integrar antes do lançamento de perfis e dos backups automáticos, ficam explicitamente fora desta proposta:

- **Sistema de backups automáticos criptografados para o Google Drive:** será tratado na proposta dedicada logo em seguida, consumindo o novo armazenamento de perfis já isolado.
- **Mudanças visuais nas telas de perfil, recorte de imagem ou novos tipos de anexo de conta:** o limite de tamanho, formato e resolução do avatar permanecem idênticos.
- **Alterações na Política de Privacidade institucional:** os documentos legais já descrevem o armazenamento das fotos em "nossos servidores" com proteção contra indexação, sem citar o nome interno do subdomínio; a atualização legal será feita na proposta de backups.
- **Retrocompatibilidade permanente com o endereço antigo de fotos:** como o sistema de perfis ainda não foi aberto ao público em produção, aplicamos um corte limpo completo sem manter dois endereços paralelos.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida e confortável no celular, detalhes exatos de contrato OpenAPI, funções geradas, rotas do Worker, credenciais R2 de privilégio mínimo, migração SQL e algoritmo do script idempotente estão concentrados em [anexos/PEA-0057-anexo-tecnico.md](anexos/PEA-0057-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: atualização em corte limpo de `openapi/midia_perfil.yaml` e `src/identidade_perfil.py` (com regeneração dos artefatos canônicos em Dart, Python e TypeScript) para apontar o servidor e o gerador de endereços de mídia de perfil exclusivamente para `https://perfil.arestaclimb.com`, removendo o prefixo redundante `/perfil/` das chaves e URLs públicas.

Cinco repositórios participam desta evolução de forma coordenada, mantendo os contratos centralizados em `aresta_api` e toda a infraestrutura de borda e banco confinada em `aresta_backend`:

- **`aresta_api` (contrato único):** atualiza o endereço base, o formato da chave de objeto e os testes de contrato de mídia de perfil, regenerando os bindings consumidos por todos os clientes e pelo servidor sem duplicação manual.
- **`aresta_backend` (bucket, Worker, purga e migração):** provisiona o novo armazenamento de objetos na nuvem da Cloudflare sem cobrança de tráfego (*Cloudflare R2*, bucket `aresta-perfil` conectado ao domínio personalizado `perfil.arestaclimb.com`); substitui o vínculo de armazenamento do Worker de borda para acessar exclusivamente `aresta-perfil` (removendo qualquer vínculo de escrita ao bucket de croquis); restringe as credenciais S3 da rotina diária de exclusão de contas ([PEA-0036](PEA-0036-carencia-exclusao-conta-e-purga-total.md)) apenas ao bucket `aresta-perfil`; fornece o script único idempotente de migração de eventuais fotos existentes e a migração SQL que atualiza os links salvos no banco e sinaliza a republicação da camada comunitária.
- **`aresta_app`, `fixalog` e `aresta_db` (clientes consumidores):** atualizam o submódulo `aresta_api` e seus testes, passando automaticamente a enviar, remover e ler fotos de perfil a partir de `https://perfil.arestaclimb.com` sem precisar reescrever lógica de URL.
- **`arestaclimb.com`:** sem alterações nesta proposta.

## 6. Fluxo de Dados e Arquitetura

A arquitetura substitui o compartilhamento de armazenamento por uma separação física estrita em dois armazenamentos independentes na Cloudflare (R2), aplicando o princípio do **privilégio mínimo** em cada credencial:

### Passo 1 — Dois armazenamentos independentes e papéis sem sobreposição

- **`aresta-serving` (`serving.arestaclimb.com`):** passa a guardar **exclusivamente** artefatos gerados pelo pipeline automatizado do repositório `aresta_db` (croquis compilados, catálogo e instaladores do Editor Desktop). O único processo com credencial de escrita nesse armazenamento passa a ser o deploy oficial do `aresta_db`, tornando o bucket 100% reconstruível a partir do GitHub e dispensando backups externos.
- **`aresta-perfil` (`perfil.arestaclimb.com`):** guarda **exclusivamente** mídias enviadas por usuários autenticados, organizadas diretamente pela chave `{autor_id_publico}/avatar.webp` (eliminando o segmento duplicado `/perfil/` que existia apenas para evitar colisão com croquis).

### Passo 2 — Roteamento na borda e privilégio mínimo nas credenciais

As leituras públicas das fotos (`GET https://perfil.arestaclimb.com/{autor_id_publico}/avatar.webp?v={sha256}`) são entregues diretamente pela rede de borda do novo domínio personalizado, sem consumir execuções de Worker e com cache imutável versionado por hash criptográfico.

Já as operações autenticadas de envio e remoção pelo titular (`PUT` e `DELETE` sob `perfil.arestaclimb.com/api/v1/perfil/midia*`) e o arquivo `perfil.arestaclimb.com/robots.txt` (declarando bloqueio total a buscadores) continuam atendidos pelo Worker existente (`aresta-app-links`), cujo vínculo de armazenamento passa a apontar **exclusivamente** para `aresta-perfil` — retirando desse Worker qualquer permissão sobre o bucket `aresta-serving`. Da mesma forma, a função diária de exclusão definitiva de contas (`processar-exclusoes-agendadas`) passa a usar um token S3 com escopo restrito ao único bucket `aresta-perfil`.

### Passo 3 — Migração idempotente e comportamento *Fail-Fast* com Sentry

Para que nenhuma foto já enviada durante os testes internos se quebre, executamos uma sequência determinística e verificável em quatro passos:

1. **Cópia verificada:** um script idempotente único lista objetos sob `perfil/*` em `aresta-serving`, copia cada arquivo para a chave limpa `{autor_id_publico}/{arquivo}` em `aresta-perfil` preservando cabeçalhos HTTP e confirma que o resumo criptográfico SHA-256 gravado no destino é 100% idêntico ao da origem. Qualquer divergência ou falha HTTP interrompe imediatamente o processo (*Fail-Fast*) antes de qualquer remoção.
2. **Atualização transacional no banco:** uma migração SQL reescreve URLs antigas em `public.perfis` para o novo formato em `https://perfil.arestaclimb.com/...` e marca na fila de picos pendentes (`picos_comunidade_pendentes`) todos os picos que possuem interações desses autores, fazendo o orquestrador dinâmico ([PEA-0037](PEA-0037-comunidade-aberta-odbl-dados-dinamicos.md)) atualizar os pacotes comunitários no ciclo seguinte de 10 minutos.
3. **Limpeza da origem:** somente após confirmar integridade da cópia e atualização do banco, o script remove o prefixo legado `perfil/*` de `aresta-serving`, encerrando o corte limpo.
4. **Observabilidade no Sentry:** qualquer falha de credencial ausente, erro S3/R2, inconsistência de SHA-256 ou tentativa de acesso com credenciais apontando para o bucket errado é reportada imediatamente ao **Sentry** pelo relator oficial (`relator_sentry.ts`), sem fallbacks silenciosos para o bucket antigo.

```mermaid
flowchart TD
  GIT["Pipeline CI do aresta_db (único escritor)"] -->|"Croquis, catálogo e releases"| SERV["R2 aresta-serving (serving.arestaclimb.com — 100% reconstruível)"]

  APP["Apps: Aresta Climb, Fixalog e Editor"] -->|"PUT / DELETE avatar (JWT verificado)"| WKR["Worker aresta-app-links (somente binding PERFIL_BUCKET)"]
  WKR -->|"Grava/remove {autor_id}/avatar.webp"| PERF["R2 aresta-perfil (perfil.arestaclimb.com — 100% mídia de contas)"]
  PERF -->|"GET direto na CDN (?v=sha256) + robots.txt Disallow: /"| APP

  PURGA["Edge Function processar-exclusoes-agendadas (token S3 restrito)"] -->|"Remove {autor_id}/* após 7 dias"| PERF
  BKP["Futura PEA de Backups PQC (token S3 somente-leitura)"] -->|"Espelho incremental 100% do bucket"| PERF

  WKR -.->|"Erro R2/auth/config (Fail-Fast)"| SENTRY["Sentry (observabilidade)"]
  PURGA -.->|"Erro S3/R2 (adia conta sem órfãos)"| SENTRY
```

## 7. Alternativas Descartadas e Riscos

### Alternativas avaliadas e descartadas

- **Manter as fotos em `aresta-serving/perfil/` e apenas filtrar o prefixo no script de backup:** descartado porque mantém o Worker de mídia e o token de exclusão de contas com acesso de escrita/remoção ao bucket de croquis, mantém risco de colisão com a rotina de limpeza do `aresta_db` e obriga todo futuro backup ou auditoria a depender de filtros manuais de subpasta.
- **Criar um novo Cloudflare Worker separado exclusivamente para dois endpoints de avatar:** descartado para evitar proliferar serviços e deploys desnecessários; como `aresta-app-links` não acessa o bucket `aresta-serving` por binding em nenhuma outra rota (lendo a vitrine pela borda pública), trocar seu único binding para `PERFIL_BUCKET` já entrega isolamento completo de permissões com custo zero de manutenção extra.
- **Manter o segmento `/perfil/` dentro de `perfil.arestaclimb.com/perfil/{id}/avatar.webp`:** descartado por ser redundante agora que o domínio e o bucket são exclusivos de perfis; como o recurso de contas ainda não foi lançado ao público, fazer o corte limpo da URL agora evita carregar redundância permanente no contrato.
- **Zerar as fotos existentes sem migrar:** embora afetasse apenas contas internas de teste, um script idempotente simples com verificação SHA-256 leva poucos minutos para implementar e evita quebrar avatares de contas já usadas no desenvolvimento do ecossistema.

### Riscos mapeados e mitigações

- **Apps de teste em versão antiga apontando para `serving.arestaclimb.com/api/v1/perfil/midia`:** como o sistema de perfis ainda está restrito a ambientes internos (não lançado em produção), coordenamos a atualização dos clientes (`aresta_app`, `fixalog` e `aresta_db`) junto ao deploy do backend e removemos a rota legada em corte limpo, sem manter dois caminhos paralelos.
- **Erro de digitação no escopo do token S3 durante a configuração na Cloudflare:** validamos o token restrito no *smoke test* pós-deploy (`dry_run` de `processar-exclusoes-agendadas`), que verifica acesso ao novo bucket `aresta-perfil` e falha explicitamente no Sentry se a credencial estiver ausente ou sem permissão.
- **Fotos órfãs ou links antigos residuais nos pacotes comunitários (`dinamico.arestaclimb.com`):** a migração SQL reescreve todas as URLs em `public.perfis` e enfileira os picos afetados em `picos_comunidade_pendentes`, garantindo atualização automática dos pacotes comunitários em até 10 minutos após o corte.
