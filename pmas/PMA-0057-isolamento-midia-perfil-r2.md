# PMA-0057: Isolamento das Fotos de Perfil em Domínio e Armazenamento Dedicados (`perfil.arestaclimb.com`)

- **PMA**: PMA-0057
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app, fixalog, aresta_db

## 1. Resumo

Esta proposta separa fisicamente as fotos de perfil dos escaladores do servidor de arquivos que distribui os croquis e o catálogo do aplicativo, movendo toda a mídia de perfil para um espaço e endereço próprios (`perfil.arestaclimb.com`). Com essa separação, o servidor de croquis passa a guardar exclusivamente conteúdo aberto reconstruível a partir do nosso repositório comunitário no GitHub, enquanto o novo espaço de perfis recebe permissões isoladas — impedindo que a rotina de publicação de croquis ou a rotina de exclusão de contas jamais acessem os arquivos errados — e prepara uma fronteira limpa para os backups automáticos que virão na proposta seguinte. A migração é invisível para quem usa o aplicativo e não altera o funcionamento offline nem o visual das telas de perfil.

## 2. Problema e Motivação

Quando criamos a conta unificada do ecossistema Aresta (usada no **Aresta Climb**, no **Fixalog** e no **Editor Aresta**), optamos inicialmente por hospedar as fotos de perfil dentro de uma subpasta do mesmo armazenamento em nuvem que já servia os croquis, mapas e instaladores do Editor (`serving.arestaclimb.com`). Naquele momento, isso evitou criar mais um serviço enquanto a base de contas ainda estava sendo desenhada.

Ao estudarmos a arquitetura de backups automáticos e de segurança de credenciais do projeto, porém, ficou evidente que misturar **conteúdo reconstruível** com **dados enviados por usuários** dentro do mesmo repositório de arquivos cria três problemas práticos que custam muito menos para corrigir agora — antes de o recurso de perfis ser lançado ao público geral — do que depois.

O primeiro problema é o **raio de impacto de permissões**. Hoje, o serviço que grava novas fotos de perfil e a rotina automática que apaga fotos de contas excluídas (definida na [PMA-0036](PMA-0036-carencia-exclusao-conta-e-purga-total.md)) precisam de credenciais com permissão de escrita e remoção sobre o mesmo espaço onde vivem todos os croquis do aplicativo. Da mesma forma, o robô que publica atualizações do catálogo de croquis opera com permissão ampla de limpeza sobre esse mesmo espaço. Embora cada fluxo trabalhe em subpastas diferentes, um erro de configuração ou um bug futuro poderia cruzar essa fronteira.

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

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0057-anexo-tecnico.md](anexos/PMA-0057-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

A mudança substitui o armazenamento compartilhado por dois espaços fisicamente independentes no Cloudflare R2, aplicando o princípio do privilégio mínimo em cada serviço e credencial.

O armazenamento atual de distribuição pública (`serving.arestaclimb.com`) passa a guardar apenas o que nasce do GitHub: croquis compilados, catálogo e instaladores do Editor Desktop. Como somente a esteira oficial do `aresta_db` tem permissão para gravar ali, esse espaço se torna 100% reconstruível e dispensa cópias de segurança externas.

Em paralelo, nasce um novo armazenamento exclusivo para mídia de usuários, ligado ao domínio dedicado `perfil.arestaclimb.com`. Como nada mais divide esse espaço, as fotos deixam de precisar de uma subpasta extra para fugir de colisões e passam a viver diretamente sob o identificador público de cada conta. As leituras acontecem direto pela borda da Cloudflare com cache imutável versionado por hash criptográfico — sem consumir execuções de servidor.

Já o envio e a remoção de fotos pelo próprio titular, além da regra que bloqueia mecanismos de busca nesse domínio, seguem atendidos pelo Cloudflare Worker já existente — mas trocamos seu único vínculo de armazenamento para enxergar apenas o novo espaço de perfis, removendo qualquer acesso sobre os croquis. O mesmo recorte vale para a Edge Function diária de exclusão definitiva de contas (da [PMA-0036](PMA-0036-carencia-exclusao-conta-e-purga-total.md)), que passa a operar com um token S3 restrito exclusivamente ao novo armazenamento.

Para não quebrar nenhum avatar das contas internas de teste, um utilitário de migração copia cada foto conferindo igualdade criptográfica SHA-256 arquivo por arquivo (interrompendo imediatamente diante de qualquer divergência), uma migração no Supabase reescreve os endereços salvos nos perfis e marca os picos afetados para o orquestrador comunitário (da [PMA-0037](PMA-0037-comunidade-aberta-odbl-dados-dinamicos.md)) republicar os pacotes no ciclo seguinte de 10 minutos, e só após tudo confirmado os arquivos antigos são removidos da origem.

```mermaid
flowchart TD
    Git["Esteira do aresta_db\n(único escritor)"] --> Serving["Cloudflare R2 de Croquis\n(100% reconstruível pelo GitHub)"]
    Apps["Aresta Climb, Fixalog e Editor"] -->|"Envio e remoção autenticados"| Worker["Cloudflare Worker de borda\n(acesso restrito só a perfis)"]
    Worker --> Perfil["Cloudflare R2 de Perfis\n(perfil.arestaclimb.com + bloqueio a buscadores)"]
    Perfil -->|"Leitura direta com cache imutável"| Apps
    Purga["Rotina de exclusão de contas\n(token S3 restrito)"] -->|"Limpeza após 7 dias"| Perfil
    Backup["Próxima proposta de Backups\n(token S3 somente-leitura)"] -->|"Espelho incremental"| Perfil
```

## 6. Decisões, Alternativas e Riscos

### Alternativas avaliadas e descartadas

- **Manter as fotos no armazenamento de croquis e apenas filtrar por subpasta no futuro backup**: descartado porque mantém o serviço de avatares e a rotina de exclusão de contas com permissão de escrita e remoção sobre os croquis, preserva o risco de colisão com a rotina de limpeza do catálogo e obriga todo backup ou auditoria a depender de filtros manuais.
- **Criar um Cloudflare Worker separado só para envio e remoção de avatar**: descartado para não multiplicar serviços e deploys sem ganho real. Como o Worker atual já lê a vitrine pela rede pública sem vínculo direto com o armazenamento de croquis, trocar seu vínculo único para o espaço de perfis entrega isolamento completo com zero manutenção extra.
- **Manter a subpasta redundante dentro do novo domínio de perfis**: descartado porque o segmento extra só existia para separar fotos de croquis no domínio antigo. Como as contas ainda não foram lançadas ao público, fazer o corte limpo agora evita carregar redundância permanente no contrato.
- **Descartar as fotos das contas de teste sem migrar**: embora afete apenas contas internas, um script idempotente com verificação de integridade leva poucos minutos e preserva os ambientes de teste sem avatares quebrados.

### Riscos mapeados e proteções

- **Versões internas de teste ainda apontando para o endereço antigo**: como perfis ainda estão restritos a testes internos, atualizamos os clientes consumidores junto ao deploy do servidor e aplicamos corte limpo sem manter duas rotas paralelas.
- **Erro de escopo ao configurar o novo token de exclusão na Cloudflare**: validamos a credencial no teste de fumaça pós-deploy da rotina de exclusão, que confirma acesso exclusivo ao novo espaço e falha de forma visível caso a permissão esteja errada.
- **Links antigos residuais nos pacotes comunitários publicados**: a migração no Supabase atualiza os endereços salvos e coloca automaticamente os picos afetados na fila de republicação comunitária, atualizando os pacotes em até 10 minutos.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: atualização em corte limpo de `openapi/midia_perfil.yaml` e `src/identidade_perfil.py` (com regeneração dos bindings em Dart, Python e TypeScript) para apontar o servidor e o gerador de URLs de mídia de perfil exclusivamente para `https://perfil.arestaclimb.com`, sem prefixo redundante.

- **`aresta_api`**: atualiza o endereço base, o formato das chaves e os testes de contrato de mídia de perfil, regenerando os clientes consumidos por todo o ecossistema.
- **`aresta_backend`**: cria o novo armazenamento dedicado no Cloudflare R2 com domínio próprio, restringe o Worker de borda e a rotina de exclusão de contas apenas a esse espaço, e fornece o script idempotente de migração verificada junto à migração no Supabase.
- **`aresta_app`, `fixalog` e `aresta_db`**: atualizam a referência do `aresta_api` e seus testes para enviar, remover e ler fotos automaticamente pelo novo domínio, sem reescrever lógica de URL.
- **`arestaclimb.com`**: sem alterações nesta proposta.
