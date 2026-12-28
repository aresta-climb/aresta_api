# PEA-0061: Diretório Web Centralizado de Manutenções de Vias Integrando Fixalog e Catálogo Aresta

- **PEA**: PEA-0061
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_api, aresta_db, aresta_backend, fixalog, arestaclimb.com

## 1. Resumo

Esta proposta cria um **diretório público e pesquisável na web (`fixalog.app`)**, acessível a partir do portal institucional do Aresta Climb, que reúne em uma única linha do tempo todas as manutenções de vias e ancoragens realizadas na comunidade — combinando os **laudos periciais assinados digitalmente no Fixalog** com as **datas históricas de manutenção já registradas nos croquis do Aresta**, cada um com seu selo claro de origem. Para amarrar um novo laudo a uma via ou setor oficial sem complicar o trabalho na rocha nem embutir bancos pesados no aplicativo de campo, o mantenedor passa a poder **ler o QR Code ou colar o link de compartilhamento da via no Aresta** totalmente sem internet durante o registro no Fixalog, mantendo ambos os aplicativos móveis enxutos e sem novas abas de feed nesta primeira versão.

## 2. Problema e Motivação

Quem mantém vias de escalada no Brasil — trocando chapeletas oxidadas, revisando paradas duplas ou reequipando setores inteiros em mutirões de clubes e associações — produz um trabalho vital para a segurança de todos, mas que hoje fica espalhado e difícil de consultar.

De um lado, o **Fixalog** já permite que o mantenedor registre a intervenção em campo sem internet, assine criptograficamente o laudo com fotos e materiais utilizados e gere um endereço público individual para aquele relatório. Porém, quem não tem o link direto de um laudo específico não consegue descobrir o que já foi feito em um pico ou região: o aplicativo mostra apenas os laudos criados pela própria pessoa, e o site hoje só abre relatórios individuais quando você já conhece o código deles.

Do outro lado, os **croquis do Aresta** já guardam a data da última manutenção conhecida de várias vias históricas — muitas delas revisadas antes mesmo de o Fixalog existir ou documentadas em planilhas antigas de clubes. Só que essas datas vivem isoladas dentro de cada via individual e ainda não conversam com os laudos assinados do Fixalog, apesar de os dois sistemas já compartilharem o mesmo banco de catálogo na nuvem.

O resultado prático aparece na demanda levantada pela própria equipe na issue `fixalog#11`: falta **um lugar único e confiável para enxergar tudo o que já foi feito**, cruzando os laudos técnicos assinados com o nome oficial do pico, setor, via e cidade do catálogo Aresta.

Ao desenhar como entregar essa visão centralizada sem inflar os aplicativos móveis, três escolhas deixam a solução muito mais simples e rápida de colocar no ar:

1. **Centralizar a consulta na web em `fixalog.app` (com atalho direto em `arestaclimb.com`):** um diretório web rápido funciona tanto no celular quanto no computador de clubes, federações e gestores de parques, sem adicionar novas telas de feed público dentro do aplicativo Aresta nem dentro do aplicativo Fixalog.
2. **Vincular a via lendo o QR Code ou colando o link curto do Aresta (`aresta.cc`), sem sincronizar o catálogo inteiro dentro do Fixalog:** todo link ou QR Code do Aresta já carrega no próprio endereço o código único de 14 caracteres da via ou setor. Isso permite extrair e assinar esse vínculo na base da falésia 100% offline, sem obrigar o Fixalog a baixar e manter uma cópia do banco de croquis.
3. **Unir laudos assinados e datas históricas dos croquis na mesma linha do tempo com selos transparentes:** em vez de esconder o histórico antigo dos croquis ou misturá-lo como se fosse laudo pericial, mostramos os dois lado a lado com identificação honesta da origem de cada registro.

## 3. Experiência do Usuário e Operação Offline

### Para o mantenedor na base da via (100% offline no aplicativo Fixalog)

Durante o preenchimento de um registro de manutenção no aplicativo Fixalog, o formulário ganha um campo simples e opcional de **Vínculo com o Aresta**:

- O mantenedor pode **apontar a câmera para um QR Code do Aresta** (seja da tela do celular de um parceiro de cordada ou de uma placa física instalada no setor) ou **colar o link de compartilhamento** copiado do aplicativo Aresta (`aresta.cc/...` ou `arestaclimb.com/croquis/...`).
- O Fixalog valida o formato do link instantaneamente **sem precisar de sinal de celular**, extrai o código único da via ou setor e grava esse vínculo dentro do próprio documento assinado digitalmente — garantindo que ninguém possa adulterar depois a qual via aquele laudo pertence.
- Se a manutenção estiver sendo feita em uma via nova que ainda não entrou no catálogo do Aresta (ou se o mantenedor preferir não vincular na hora), o campo pode ficar em branco normalmente: o laudo continua sendo emitido e publicado com o título e as coordenadas informadas pelo autor.

### Para escaladores, clubes e comunidade (Diretório Web em `fixalog.app`)

Qualquer pessoa pode abrir o novo diretório público de manutenções em `fixalog.app/manutencoes` (também destacado no portal `arestaclimb.com`):

- **Busca e filtros práticos:** permite pesquisar por nome da via, setor, pico, cidade/estado ou nome do mantenedor/clube, além de filtrar por tipo de origem (*Todos*, *Apenas Laudos Assinados Fixalog* ou *Registros Históricos do Croqui*).
- **Linha do tempo unificada com selos claros de origem:**
  - **Selo "Laudo Assinado Fixalog":** exibe a data da intervenção, o título do trabalho, o nome do mantenedor e clube verificados, e — quando vinculado ao Aresta — o caminho completo do catálogo (*Pico › Setor › Nome da Via e Grau*, com link para a página da via na vitrine do Aresta). Ao clicar no cartão, abre o laudo completo assinado com fotos, materiais rastreados e barra de verificação criptográfica.
  - **Selo "Registro Histórico do Croqui":** exibe as vias que possuem data de manutenção catalogada nos guias abertos do Aresta mas ainda não têm um laudo correspondente no Fixalog, mostrando *Pico › Setor › Via*, a data registrada pelos autores do croqui e o link direto para a via na vitrine do Aresta.
- **Sem duplicação visual quando os dois existirem:** quando uma via já possui um laudo assinado ativo no Fixalog para a mesma intervenção (ou mais recente), o diretório prioriza o laudo assinado e agrupa ou indica a data anterior do croqui sem poluir a listagem com linhas repetidas confusas.
- **Respeito rigoroso à moderação e zero dados inventados:** laudos recém-enviados que ainda estejam na fila automática de verificação de segurança de mídia (ou que tenham sido suspensos/bloqueados) **jamais** aparecem no diretório público. Da mesma forma, se um laudo não tiver vínculo com o Aresta ou se uma data histórica do croqui informar apenas mês e ano, o diretório exibe exatamente o dado real disponível — sem chutar coordenadas, dias fictícios nem vínculos aproximados por proximidade geográfica.

## 4. Fora de Escopo

Para manter esta primeira versão enxuta, segura e fiel ao foco definido, ficam explicitamente fora desta proposta:

- **Novas telas ou abas de listagem pública dentro dos aplicativos móveis (`aresta_app` e `fixalog`):** ambos os aplicativos continuam simples; o `aresta_app` não sofre nenhuma alteração nesta entrega e o `fixalog` recebe apenas a captura offline do link/QR Code no formulário de registro.
- **Embutir ou sincronizar o banco de croquis (`catalogo.db`) dentro do aplicativo Fixalog:** descartado em favor da leitura direta do link ou QR Code do Aresta, mantendo o aplicativo de campo leve e independente.
- **Vincular automaticamente laudos antigos por proximidade de GPS:** em falésias onde dezenas de vias ficam a poucos metros umas das outras, adivinhar a via pela coordenada do celular geraria vínculos errados. O vínculo com o catálogo é sempre explícito (ou atualizado pelo próprio autor ao publicar uma nova versão `v2` do seu laudo).
- **Exibir itens de estoque/materiais avulsos na listagem pública de manutenções:** cadastros internos de lotes de chapeletas, colas e parabolts (`categoria = 'material'`) continuam visíveis apenas quando referenciados dentro de um laudo de manutenção, sem poluir a linha do tempo de vias mantidas.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** alterações exatas em `sql/catalogo.sql`, `sql/fixalog_d1.sql` e `openapi/fixalog.yaml`, formato de metadados assinados no EPUB, regras de extração offline de UIDs `aresta.cc`, consulta unificada em D1 e observabilidade no Sentry estão detalhados em [anexos/PEA-0061-anexo-tecnico.md](anexos/PEA-0061-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução de `sql/catalogo.sql` (adição da coluna opcional `data_manutencao` em `catalogo_aresta` para indexar no D1 as datas históricas compiladas dos croquis), evolução de `sql/fixalog_d1.sql` (índice composto para listagem pública paginada de laudos ativos por data e vínculo com `catalogo_aresta.uid`) e evolução de `openapi/fixalog.yaml` (rotas públicas `GET /manutencoes` e `GET /api/v1/manutencoes`, DTOs da linha do tempo unificada e especificação canônica das metatags assinadas de vínculo Aresta e coordenadas no pacote EPUB), com regeneração automática de bindings em TypeScript, Python e Dart.

Cinco repositórios participam com responsabilidades estritamente separadas (e o `aresta_app` permanece intocado):

- **`aresta_api` (fonte única dos contratos):** versiona esta PEA e os esquemas compartilhados de SQLite/D1 e OpenAPI 3.1 consumidos pelo compilador do catálogo, pelo servidor de borda e pelos clientes.
- **`aresta_db` (compilador do catálogo):** preenche o novo campo `data_manutencao` em `catalogo_aresta` ao compilar `catalogo.db` a partir dos campos `data_manutencao` já existentes nas vias e highlines dos arquivos `.binarypb` (deixando `NULL` quando ausente).
- **`fixalog` (aplicativo de campo offline-first):** adiciona o leitor offline de QR Code / colagem de link do Aresta no fluxo de manutenção, extraindo o identificador canônico de 14 caracteres, gravando-o no registro local e embutindo-o nas metatags do `OEBPS/relatorio.xhtml` cobertas pela assinatura criptográfica XML-DSig.
- **`aresta_backend` (Worker Cloudflare `fixalog` e banco D1 `aresta-catalogo`):** aplica a migração D1, passa a extrair e persistir o identificador da entidade Aresta e as coordenadas GPS reais do XHTML assinado no momento do upload (`PUT /api/v1/laudos/{id}`) e serve tanto a API JSON paginada (`GET /api/v1/manutencoes`) quanto a página web pública pesquisável (`GET /manutencoes`) com cache de borda.
- **`arestaclimb.com` (portal institucional):** adiciona o atalho de navegação para o diretório público de manutenções em `fixalog.app/manutencoes`.

## 6. Fluxo de Dados e Arquitetura

A arquitetura tira proveito de uma convergência que já existe na nossa infraestrutura: tanto as tabelas do **Fixalog** quanto as tabelas do **Catálogo Aresta** já residem dentro do **mesmo banco de dados Cloudflare D1 (`aresta-catalogo`)** na borda.

### Passo 1 — Captura offline e assinatura criptográfica do vínculo no Fixalog

Todo link oficial de compartilhamento ou placa QR do Aresta (`https://aresta.cc/s/<uid>`, `https://aresta.cc/q/<uid>` ou `https://arestaclimb.com/croquis/<uid>/...`) traz no próprio caminho o identificador imutável de 14 caracteres da entidade (ou uma das 8 rotas legadas fixas das placas físicas de Igarapé).

Quando o mantenedor lê o QR Code ou cola o link em campo sem internet:

1. Um analisador puro no Fixalog valida o domínio e extrai o identificador de 14 caracteres em menos de `1 ms`, rejeitando imediatamente links inválidos com aviso claro na tela;
2. Ao finalizar o laudo, o empacotador grava esse identificador (e as coordenadas GPS colhidas no formulário, quando presentes) em metatags explícitas dentro de `OEBPS/relatorio.xhtml` **antes** de calcular os hashes SHA-256 e a assinatura ECDSA XML-DSig;
3. Assim, o vínculo com a via ou setor torna-se parte inseparável da cadeia de custódia criptográfica do arquivo `.epub`.

### Passo 2 — Indexação automática no upload e enriquecimento histórico pelo `aresta_db`

Em paralelo, duas pontes alimentam o banco D1 compartilhado `aresta-catalogo`:

- **No upload de novos laudos (ou novas versões `v2+`) para o `aresta_backend`:** após validar a assinatura XML-DSig do `.epub`, o Worker `fixalog` extrai o identificador Aresta e as coordenadas GPS das metatags assinadas do XHTML e os grava nas colunas já existentes de `laudos_fixalog` (que até hoje ficavam preenchidas com `null`). Se o XHTML trouxer um identificador malformado fora do padrão canônico, o upload falha imediatamente (*HTTP 400*) em vez de gravar lixo silencioso.
- **Na publicação de croquis pelo `aresta_db`:** o compilador de `catalogo.db` copia o texto de `data_manutencao` de cada via ou highline para a tabela `catalogo_aresta`, mantendo o catálogo D1 sincronizado automaticamente a cada atualização de croqui.

### Passo 3 — Consulta unificada em milissegundos e diretório web leve em `fixalog.app`

Como os dois lados estão indexados no mesmo banco D1 na borda:

- A rota `GET /api/v1/manutencoes` (e a página renderizada no servidor `GET /manutencoes`) executa uma consulta SQL única e paginada que une:
  1. Os laudos de manutenção (`categoria = 'manutencao'`) cuja versão vigente possui **`status_moderacao = 'ativo'`**, fazendo `LEFT JOIN` com `catalogo_aresta` e `catalogo_croquis` para hidratar automaticamente nome da via/setor, grau, nome do pico, cidade e UF (resolvendo inclusive vínculos feitos no nível de setor ou pico quando o mantenedor escaneou uma placa de setor);
  2. As entradas históricas de `catalogo_aresta` com `data_manutencao` preenchida que não sejam sombra redundante de um laudo ativo daquela mesma via.
- A resposta pública recebe cache curto na borda da Cloudflare (invalidado ou expirado rapidamente após aprovação na moderação), entregando carregamento instantâneo em celulares com 3G/4G e custo zero de leitura no armazenamento R2 (já que nenhum `.epub` precisa ser aberto para montar a listagem).

### Passo 4 — Filosofia *Fail-Fast* e observabilidade obrigatória no Sentry

- Qualquer falha de consulta ao D1, erro de parsing de metatags assinadas, violação de schema nos contratos gerados do `aresta_api` ou exceção no renderizador SSR falha de forma explícita e é reportada imediatamente ao **Sentry** pelo relator oficial de cada repositório (`RelatorSentry` no Worker do `aresta_backend` e `AppLogger` / `SentryFlutter` no `fixalog`) com `StackTrace` completo — sem `catch (_) {}` silenciosos nem respostas vazias mascarando erro de banco.
- Se um `escalada_uid` assinado em um laudo não for encontrado em `catalogo_aresta` (por exemplo, uma via recém-removida ou ainda em PR aberto no `aresta_db`), o laudo continua listado honestamente com seu título original e um aviso discreto de *"Vínculo de catálogo pendente/não localizado"*, sem omitir o laudo nem fabricar nomes.

```mermaid
flowchart TD
    QR["Mantenedor lê QR Code ou cola link aresta.cc (100% offline no Fixalog)"] --> Assinatura["EPUB assinado (XML-DSig inclui UID Aresta + GPS no XHTML)"]
    Assinatura -->|"Upload quando houver rede"| Worker["Worker fixalog (aresta_backend): valida assinatura + moderação"]
    Worker -->|"Persiste escalada_uid, lat/lon"| D1Laudos["D1 aresta-catalogo: laudos_fixalog + versoes_laudo_fixalog (ativo)"]

    Croquis["Croquis abertos (aresta_db: campo data_manutencao)"] --> Compilador["Compilador catalogo.db"]
    Compilador -->|"Sincroniza catálogo"| D1Cat["D1 aresta-catalogo: catalogo_aresta + catalogo_croquis"]

    D1Laudos --> Uniao["Consulta Unificada + Cache de Borda (GET /manutencoes e /api/v1/manutencoes)"]
    D1Cat --> Uniao

    Uniao --> Web["Diretório Público Pesquisável em fixalog.app (selos: Laudo Assinado vs. Histórico do Croqui)"]
    Portal["Portal arestaclimb.com"] -->|"Atalho direto"| Web
    Worker -.->|"Falha D1, contrato ou parsing"| Sentry["Sentry (observabilidade Fail-Fast)"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Sincronizar o banco `catalogo.db` do Aresta para dentro do aplicativo Fixalog:** exigiria implementar todo o motor de atualização incremental do catálogo dentro de um segundo aplicativo móvel apenas para preencher um campo opcional, aumentando consumo de dados em campo e manutenção duplicada. Ler o QR Code ou colar o link `aresta.cc` resolve o vínculo 100% offline com zero peso extra.
- **Construir telas nativas de feed público de manutenções dentro do `aresta_app` e do `fixalog` já nesta etapa:** multiplicaria o esforço por três plataformas (dois apps Flutter + web) antes mesmo de termos volume expressivo de laudos vinculados. Uma página web rápida e responsiva em `fixalog.app/manutencoes` atende imediatamente celular e desktop e prepara a API caso desejemos exibir resumos dentro do `aresta_app` em proposta futura.
- **Consultar os arquivos `.binarypb` ou `.epub` no Cloudflare R2 a cada abertura da listagem:** seria lento e inviabilizaria busca textual por pico, cidade ou mantenedor. Indexar `data_manutencao` em `catalogo_aresta` e extrair os metadados do `.epub` uma única vez no upload mantém toda a busca em SQL puro no D1.
- **Associar laudos a vias automaticamente pela distância das coordenadas GPS:** paredes verticais concentram dezenas de vias separadas por apenas 1 a 2 metros horizontais (muito abaixo da margem de erro de `5–15 m` do GPS de celular junto à rocha), o que atribuiria manutenções à via errada.

### Riscos mapeados e como protegemos o projeto

- **Formatos variados nas datas históricas `data_manutencao` já existentes nos croquis (`AAAA-MM-DD`, `MM/AAAA` ou `AAAA`):** o compilador do `aresta_db` normaliza uma chave auxiliar de ordenação ISO (`AAAA-MM-DD`, usando o início do período apenas para ordenação interna) mas preserva e exibe ao leitor **exatamente a precisão original declarada no croqui** (por exemplo, `"2023"` ou `"07/2024"`), sem fingir um dia exato que não foi registrado.
- **Exposição acidental de mídias ainda não moderadas:** toda consulta da rota pública filtra obrigatoriamente `versoes_laudo_fixalog.status_moderacao = 'ativo'` na versão vigente, coberta por teste de segurança automatizado garantindo que registros `em_analise`, `suspenso` ou `bloqueado` jamais vazem na listagem ou na busca.
- **Mantenedor escanear a placa QR de um setor inteiro em vez de uma via individual:** como `catalogo_aresta` armazena tanto vias quanto setores, grupos e picos sob o mesmo formato de UID de 14 caracteres, a consulta resolve perfeitamente vínculos em nível de setor ou pico (exibindo *Pico › Setor* no cartão de manutenção em vez de falhar).
