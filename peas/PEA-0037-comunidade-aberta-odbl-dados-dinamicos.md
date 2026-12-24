# PEA-0037: Comunidade Aberta (ODbL 1.0) em dinamico.arestaclimb.com e Unificação do Orquestrador Dinâmico

- **PEA**: PEA-0037
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-22
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app, aresta_db, arestaclimb.com

## 1. Resumo

Esta proposta leva votos de grau, comentários de beta e alertas de segurança da comunidade para o nosso servidor de arquivos dinâmicos na nuvem (`dinamico.arestaclimb.com`), publicando um pacote compacto por pico sob licença aberta **ODbL 1.0** (com versão binária para o celular e espelho legível para qualquer pessoa reutilizar). Com isso, o aplicativo passa a exibir toda a camada comunitária **100% offline** nos picos baixados e elimina praticamente todo o tráfego de leitura de terceiros no banco de dados principal, garantindo escala sem custo adicional. Para evitar disputas de escrita no servidor, unificamos a rotina periódica de clima e comunidade em um único orquestrador dinâmico e formalizamos a licença de cada arquivo publicado. Novos recursos de interação (como curtidas ou moderação) e a carência de exclusão de conta ficam fora desta proposta (esta última coberta na `PEA-0036`).

## 2. Problema e Motivação

Um dos pilares do Aresta Climb é manter o conhecimento coletivo da comunidade de escalada **aberto e acessível no pé da via, sem depender de internet**. Ao mesmo tempo, precisamos equilibrar essa abertura com privacidade real e sustentabilidade técnica do servidor.

No desenho inicial do projeto, planejávamos copiar periodicamente votos, comentários e alertas de segurança para o repositório Git de croquis (`aresta_db`). Porém, ao aprofundarmos a política de exclusão de conta na [PEA-0036](PEA-0036-carencia-exclusao-conta-e-purga-total.md), ficou evidente uma limitação prática: tudo o que entra em um repositório Git fica preservado permanentemente no histórico de versões, o que dificulta remover de verdade as contribuições de quem decide encerrar a conta — além de misturar textos comunitários efêmeros com o versionamento de croquis de rocha.

Por outro lado, manter o aplicativo consultando o banco de dados principal toda vez que alguém abre um mapa, setor ou via traz duas dores diretas:

1. **Experiência offline incompleta**: o escalador baixa os croquis do pico em casa, mas sem um pacote comunitário dedicado por pico não consegue garantir que todos os votos, comentários e alertas atualizados estejam prontos para consulta na rocha sem sinal.
2. **Limite de escala no banco principal**: cada abertura de mapa ou lista de vias gera dezenas de leituras no banco de dados, consumindo rapidamente a cota gratuita mensal conforme a comunidade cresce.

Com a entrada em produção do servidor de dados dinâmicos na borda (`dinamico.arestaclimb.com`, fundado na [PEA-0017](PEA-0017-fundacao-previsao-climatica-multimodelo.md)), surgiu uma solução muito mais elegante: esse servidor já distribui arquivos compactos por pico com tráfego gratuito, cache inteligente e download automático para os picos salvos no celular. Publicar a comunidade ali resolve o uso 100% offline, mantém os dados verdadeiramente abertos sob licença **ODbL 1.0**, preserva a remoção limpa quando uma conta é excluída e alivia quase 100% das leituras do banco principal.

## 3. Experiência do Usuário e Operação Offline

### Na base da falésia, 100% offline

Sempre que o aplicativo sincroniza com internet, ele confere rapidamente o índice dinâmico geral e baixa automaticamente o pacote comunitário atualizado apenas para os picos que o escalador salvou offline — e somente para os picos em que houve alguma mudança real. Ao chegar no setor sem sinal de celular, todos os consensos de grau, comentários de beta e alertas de segurança ativos abrem instantaneamente.

### Navegando online pelo catálogo

Quando o escalador abre um pico que não baixou para uso offline, o aplicativo busca o pacote comunitário daquele pico sob demanda diretamente do servidor rápido de borda (exatamente como já faz com a previsão do tempo), sem precisar consultar o banco principal.

### Suas ações aparecem na hora; novidades de terceiros chegam a cada 10 minutos

Quando a pessoa registra um voto de grau, escreve um comentário, cria ou confirma um alerta de segurança, a mudança aparece **imediatamente** na própria tela graças à fila local do aplicativo (enviada ao servidor assim que há conexão).

Já as contribuições feitas por **outros escaladores** chegam ao aplicativo no próximo ciclo de publicação do servidor, que roda a cada **10 minutos**. Em troca dessa janela curta de atualização, o aplicativo ganha carregamento instantâneo, funcionamento offline completo e capacidade de crescer para milhares de escaladores sem sobrecarregar o banco.

A tela *"Meus Alertas"* na Caderneta continua sincronizando diretamente com a conta autenticada do próprio escalador, permitindo acompanhar alertas criados ou confirmados mesmo em picos que não estejam mais baixados no aparelho.

### Identidade sempre atualizada e respeito à privacidade

Se um escalador mudar seu nome de exibição, trocar de foto ou remover sua foto de perfil, todos os seus comentários passam a mostrar a identidade atual no próximo ciclo de 10 minutos — acabando com nomes desatualizados ou fotos quebradas.

Da mesma forma, se alguém agendar ou concluir a exclusão da conta (`PEA-0036`), suas contribuições somem do pacote daquele pico no próximo ciclo de 10 minutos — confortavelmente dentro da janela *"em até 30 minutos"* adotada com margem de segurança na tela de exclusão de conta e na Política de Privacidade da `PEA-0036`. Se um pico ficar sem nenhuma contribuição após remoções, o servidor retira o arquivo do ar e o aplicativo remove o cache antigo do celular, sem deixar vestígios.

### Transparência e dados abertos para a comunidade

Se um pico ainda não tiver nenhum voto, comentário ou alerta, nenhum arquivo vazio é publicado e o aplicativo mostra claramente que ainda não há contribuições. Se o aparelho estiver sem internet em um pico que nunca foi baixado, o aplicativo informa a ausência de dados offline sem jamais exibir valores fictícios.

Para quem quiser analisar, pesquisar ou construir ferramentas sobre os dados comunitários, cada arquivo binário de comunidade tem um **espelho idêntico em texto legível (YAML)** disponível publicamente no mesmo endereço sob licença aberta **ODbL 1.0**, acompanhado de um aviso explícito de licenciamento na raiz do domínio.

## 4. Fora de Escopo

Para manter a proposta focada e fácil de entregar com qualidade, ficam explicitamente de fora agora:

- **Entrega em tempo real (WebSockets ou atualização instantânea de comentários de terceiros)**: a janela de até 10 minutos é uma decisão proposital para manter escala sustentável e tráfego gratuito.
- **Exportação de interações comunitárias para o Git do `aresta_db`**: descartada definitivamente em favor da publicação aberta e revogável em `dinamico.arestaclimb.com`.
- **Novas mecânicas sociais ou redesenho visual**: curtidas, respostas encadeadas, anexos de foto em comentários ou ferramentas de moderação pertencem a propostas futuras.
- **Carência de 7 dias e exclusão definitiva de conta**: cobertas pela proposta anterior (`PEA-0036`).

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida e acessível, definições exatas de campos Protobuf, migração e índices SQL, triggers de picos alterados, políticas RLS, etapas do orquestrador unificado e texto de licenciamento estão concentrados em [anexos/PEA-0037-anexo-tecnico.md](anexos/PEA-0037-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução de `proto/dinamico.proto` (novo tipo de artefato `COMUNIDADE` e mensagens tipadas do pacote comunitário por pico), evolução em corte limpo de `openapi/interacoes_comunidade.yaml` (renomeação do recurso para `interacoes_comunidade`, inclusão de `pico_id` obrigatório e remoção da coluna obsoleta `status`), evolução de `openapi/clima_dinamico.yaml` (rota do arquivo comunitário por pico e do documento de licença) e atualização de `openapi/clima.yaml` refletindo a renomeação do orquestrador para `atualizar-dados-dinamicos`. Detalhes campo a campo no [Anexo Técnico](anexos/PEA-0000-anexo-tecnico.md).

Cinco repositórios participam de forma coordenada, preservando o contrato único em `aresta_api` e toda infraestrutura de servidor em `aresta_backend`:

- **`aresta_api`**: define e compila para Dart, Python e TypeScript o formato binário do pacote comunitário, o novo tipo de artefato dinâmico e o contrato limpo da tabela viva de interações.
- **`aresta_backend`**: renomeia a tabela de interações removendo o conceito antigo de fila temporária, adiciona o identificador do pico obrigatório com índice e gatilhos leves de picos alterados, restringe a leitura direta no banco apenas ao próprio autor autenticado, renomeia o orquestrador de clima para `atualizar-dados-dinamicos` incorporando o módulo de publicação comunitária no Cloudflare R2 (com espelho YAML e limpeza de picos zerados) e publica o arquivo oficial de licenciamento na raiz do domínio dinâmico.
- **`aresta_app`**: passa a enviar o identificador do pico em cada interação, habilita o novo tipo de artefato no sincronizador dinâmico (incluindo limpeza automática de cache local quando um pico deixar de ter arquivo comunitário), migra toda a leitura pública de comunidade para `dinamico.arestaclimb.com` combinada com a fila local do próprio usuário e mantém no banco apenas a sincronização autenticada de *"Meus Alertas"*.
- **`aresta_db`**: atualiza o resumo oficial de licenças documentando que as contribuições comunitárias abertas são distribuídas via `dinamico.arestaclimb.com` sob **ODbL 1.0** (e não mais no diretório Git).
- **`arestaclimb.com`**: atualiza a documentação institucional de dados abertos e licenças explicando onde consumir os dados comunitários em ODbL 1.0 e como eles se diferenciam das camadas meteorológicas.

## 6. Fluxo de Dados e Arquitetura

A arquitetura reaproveita integralmente a fundação construída na `PEA-0017` e resolve quatro pontos-chave sem duplicar infraestrutura.

### Passo 1 — Tabela viva de interações indexada por pico e detecção de mudanças

Como o banco de dados principal deixa de ser uma "fila temporária esvaziada para o Git" e se torna a fonte viva das contribuições, fazemos um corte limpo: renomeamos a tabela para refletir seu papel real (`interacoes_comunidade`), removemos o marcador obsoleto de processamento e adicionamos a coluna obrigatória de **identificador do pico** com índice.

Guardar o identificador do pico diretamente em cada interação evita consultas cruzadas caras contra o catálogo (que vive em outro banco) e permite buscar todas as interações de um pico em milissegundos. Para não reprocessar picos intocados a cada 10 minutos, gatilhos leves no banco anotam apenas quais picos sofreram alterações — seja por novo voto, comentário, alerta, edição, exclusão, troca de nome/foto de perfil ou agendamento/cancelamento de exclusão de conta (`PEA-0036`).

### Passo 2 — Um único orquestrador dinâmico (`atualizar-dados-dinamicos`)

Renomeamos a função agendada de clima para `atualizar-dados-dinamicos` e adicionamos o publicador comunitário como um módulo interno independente dentro da mesma execução de 10 minutos, rodando antes das tarefas climáticas mais pesadas sob o mesmo controle de tempo e CPU.

Manter clima e comunidade no mesmo orquestrador traz uma vantagem decisiva: **existe apenas um único escritor do índice dinâmico global**. Isso elimina qualquer necessidade de travas distribuídas entre funções concorrentes e impede que uma publicação de clima sobrescreva a assinatura digital (checksum) recém-gravada da comunidade ou vice-versa.

Para cada pico alterado, o módulo consulta as interações cruzando com os perfis ativos (ignorando contas em carência da `PEA-0036` e trazendo nome e foto sempre atualizados):

- **Votos de grau**: publicados deduplicados por via e identificador público (sem nome nem foto), permitindo que o aplicativo deduplicar com a fila local e terceiros recalculem consensos.
- **Comentários**: publicados com identificador público, nome atual, foto atual, estilo de ascensão, texto e data.
- **Alertas de segurança**: apenas episódios **ativos** entram no pacote público, já consolidados com a lista de identificadores de quem confirmou (`+1`); episódios já encerrados ficam de fora do arquivo público.

Se o pico tiver interações visíveis, o servidor grava a versão binária compacta e o espelho legível em YAML no Cloudflare R2 (somente quando o checksum mudar) e atualiza a referência daquele pico no índice dinâmico. Se todas as interações de um pico forem removidas, o servidor apaga os arquivos antigos do R2 e retira a referência do índice.

### Passo 3 — Leitura 100% em borda no aplicativo e fechamento do banco

No aplicativo móvel, toda leitura de comunidade de terceiros (mapas, listas de vias, modo offline e picos explorados online) vem exclusivamente de `dinamico.arestaclimb.com`, decodificada em segundo plano fora da thread principal da interface (respeitando o orçamento de meio frame) e mesclada em memória com as ações recentes da fila local do próprio escalador. Quando um pico deixa de listar o arquivo comunitário no índice, o sincronizador remove automaticamente o arquivo antigo do aparelho.

Com isso, podemos **fechar completamente a leitura pública (`anon`) e a leitura de linhas de terceiros** na tabela `interacoes_comunidade` do Supabase: apenas o próprio usuário autenticado consegue consultar suas próprias linhas (exclusivamente para manter *"Meus Alertas"* sincronizado entre dispositivos), blindando o banco contra raspagem abusiva e economizando quase 100% do tráfego de leitura.

### Passo 4 — Licenciamento explícito, Fail-Fast e observabilidade no Sentry

Como o domínio `dinamico.arestaclimb.com` serve dados com licenças diferentes, o orquestrador garante a publicação de um documento explícito de licenciamento na raiz (`https://dinamico.arestaclimb.com/LICENCA.txt`), separando de forma inequívoca:

- **Camada comunitária (`comunidade.binarypb` e `comunidade.yaml`)**: licença aberta **ODbL 1.0**.
- **Camada climática (`previsao.*` e `indice.*`)**: sujeita às licenças e atribuições de cada fonte meteorológica externa.

Qualquer quebra de contrato, divergência de integridade SHA-256, falha de publicação no R2 ou erro definitivo na consulta ao banco falha de forma ruidosa e é reportada imediatamente ao Sentry, mantendo a marcação do pico pendente no banco para nova tentativa automática no ciclo seguinte sem perda silenciosa.

```mermaid
flowchart TD
    AppWrite["Escalador envia voto, comentário ou alerta"] --> DB["Supabase: interacoes_comunidade (com pico_id) + perfis"]
    AppWrite --> Outbox["Fila local no aparelho (efeito imediato na própria UI)"]

    DB -->|"Trigger leve (inserção, edição, perfil ou exclusão)"| Sujos["Picos pendentes de republicação"]

    Cron["Agendamento a cada 10 min"] --> Orq["Orquestrador único: atualizar-dados-dinamicos"]
    Sujos --> Orq
    DB -->|"JOIN perfis ativos (ignora contas em carência PEA-0036)"| Orq

    Orq -->|"Publica apenas picos alterados (.binarypb + .yaml) ou limpa zerados"| R2["Cloudflare R2 Público (dinamico.arestaclimb.com + LICENCA.txt)"]
    Orq -->|"Atualiza índice único (sem disputa de escrita)"| R2
    Orq --> Sentry["Alertas e check-ins (Sentry)"]

    R2 -->|"100% da leitura pública (offline nos picos baixados / sob demanda online)"| AppRead["Aresta App (SyncDinamicoService em Isolate)"]
    Outbox --> AppRead
    DB -->|"Apenas próprias linhas autenticadas (Meus Alertas)"| AppRead
    R2 -->|"Espelhos .yaml abertos sob ODbL 1.0"| Comunidade["Comunidade, associações e projetos externos"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Exportar interações comunitárias para o Git do `aresta_db`**: descartado porque o histórico imutável do Git entra em conflito direto com a remoção completa de contribuições na exclusão de conta (`PEA-0036`), além de misturar dados sociais dinâmicos com croquis de escalada.
- **Criar uma segunda Edge Function independente só para publicar comunidade**: exigiria coordenar duas funções escrevendo no mesmo arquivo `v1/indice.binarypb`, criando risco de sobrescrita concorrente e necessidade de travas distribuídas. Unificar em `atualizar-dados-dinamicos` torna a escrita no índice naturalmente atômica.
- **Manter consulta ao vivo no Supabase toda vez que o escalador abre uma via online**: duplicaria caminhos de leitura, continuaria consumindo cota do banco conforme a base cresce e exigiria manter a leitura pública aberta no banco. Usar 100% `dinamico.arestaclimb.com` + fila local do autor é mais simples, mais rápido e escala gratuitamente.
- **Não adicionar `pico_id` na tabela de interações e cruzar os dados contra o catálogo D1 a cada ciclo**: exigiria consultas entre bancos separados e alto acoplamento no orquestrador. Armazenar o identificador de 14 caracteres na própria linha ocupa espaço irrisório (~`6 MB` a cada 100 mil interações) e torna o agrupamento por pico imediato.
- **Publicar apenas estatísticas agregadas sem votos individuais nem comentários**: quebraria tanto a experiência offline do aplicativo quanto o valor do conjunto de dados aberto em ODbL 1.0 para a comunidade.
- **Manter o nome antigo `fila_interacoes` e a coluna `status`**: perpetuaria conceitos mortos de uma arquitetura abandonada. O corte limpo mantém o esquema honesto e fácil de entender.

### Riscos mapeados e como protegemos o projeto

- **Versões antigas do aplicativo diante do corte limpo da tabela e do fechamento de leitura anônima**: como a camada comunitária ainda não foi lançada em produção (operou apenas em ambiente interno de testes), renomear `fila_interacoes` para `interacoes_comunidade` e revogar o acesso anônimo no banco não interrompe nenhum usuário na rua. Para evoluções futuras após o lançamento público, o aplicativo já dispõe de controle de versão mínima via Firebase Remote Config (como documentado na `PEA-0036`).
- **Migração de interações já existentes sem `pico_id`**: linhas gravadas antes desta mudança ainda não têm o identificador do pico. Executamos um preenchimento único usando o catálogo oficial antes de aplicar a restrição obrigatória no banco, evitando qualquer inconsistência.
- **Renomeação da função agendada em produção**: rodar a função antiga (`sincronizar-clima-picos`) e a nova (`atualizar-dados-dinamicos`) simultaneamente causaria disputa no índice. A transição no deploy substitui o agendamento no banco e remove a função antiga de forma coordenada.
- **Cache antigo no celular quando o último conteúdo de um pico é apagado**: se o servidor apenas parasse de atualizar o arquivo, quem já tinha o pacote salvo continuaria vendo comentários removidos. Por isso o orquestrador exclui o arquivo do R2 e remove a entrada do índice, e o aplicativo apaga o arquivo local obsoleto ao sincronizar.
- **Confusão jurídica entre dados comunitários (ODbL 1.0) e dados climáticos de terceiros**: misturar tudo sob um aviso genérico violaria termos das fontes meteorológicas. O documento `LICENCA.txt` na raiz do domínio dinâmico, espelhado em `aresta_db` e `arestaclimb.com`, delimita expressamente o escopo da ODbL 1.0 exclusivamente aos arquivos `comunidade.*`.
- **Orçamento de tempo e CPU do orquestrador unificado**: um pico com volume súbito de mudanças poderia competir com tarefas climáticas pesadas. Mitigamos processando apenas picos marcados como alterados (com limite de lote por ciclo) antes das etapas pesadas de satélite, sob o mesmo guarda de orçamento já validado na `PEA-0017` e monitorado via *Sentry Crons*.
