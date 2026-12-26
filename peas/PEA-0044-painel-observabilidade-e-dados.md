# PEA-0044: Painel Unificado de Observabilidade, Métricas de Croquis e Explorador de Dados

- **PEA**: PEA-0044
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-24
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_painel, aresta_db

## 1. Resumo

Esta proposta cria o **Painel Aresta** (`painel.arestaclimb.com`), um portal web privado protegido por login e perfis de permissão que reúne, em um único lugar e a custo operacional zero, o monitoramento de uso do aplicativo, a saúde dos servidores, a taxa de erros, a inspeção visual e técnica de todo o histórico meteorológico e um visualizador de arquivos de dados abertos no próprio navegador. Com ele, aposentamos os relatórios manuais do Looker Studio, damos aos autores de croquis acesso transparente às métricas e feedbacks abertos dos seus próprios picos, passamos a acompanhar a disponibilidade histórica de toda a infraestrutura e eliminamos de vez os espelhos duplicados em texto nos servidores públicos, cortando pela metade as escritas de armazenamento na nuvem.

## 2. Problema e Motivação

Conforme o ecossistema Aresta Climb amadureceu — somando aplicativo móvel, editor desktop, site institucional, servidores em borda, banco de dados na nuvem, uma máquina dedicada para alertas e um motor meteorológico com 13 fontes —, acompanhar a saúde e o uso real do projeto ficou fragmentado em várias ferramentas desconectadas.

A primeira dor está na análise de uso do aplicativo. Hoje acompanhamos as métricas de engajamento em relatórios montados manualmente no Looker Studio. Qualquer mudança de telemetria — como a correção recente que eliminou contagens duplicadas nas versões antigas ou a separação entre croquis abertos online e baixados offline — exige remendos manuais em fórmulas e filtros. Além disso, quem conquista e mantém um croqui na comunidade não tem uma maneira simples e segura de ver quantos escaladores acessam o seu pico, quais setores são mais procurados ou quais correções foram reportadas pela comunidade.

A segunda dor é a falta de memória operacional consolidada. O nosso sistema de monitoramento de erros já nos avisa no celular quando algo quebra, mas ainda não temos uma linha do tempo única mostrando o percentual de disponibilidade de cada servidor ao longo das semanas, o consumo de memória e disco da nossa máquina de serviços nem a evolução da taxa de erros filtrada por serviço. No motor climático, o problema é ainda mais evidente: o painel interno atual sobrescreve o status das 13 fontes meteorológicas a cada 10 minutos, sem guardar um histórico de quedas e coletas, e não existe nenhuma tela para abrir e comparar graficamente o que cada modelo previu contra a chuva medida nos dias recentes ou nos arquivos históricos do Google Drive definidos na [PEA-0040](PEA-0040-datalake-climatico-escalavel-calibracao.md).

Por fim, existe um custo silencioso crescendo no armazenamento público na nuvem. Para conseguir inspecionar rapidamente os arquivos binários compactos que o aplicativo baixa (croquis, índices, previsões do tempo e interações comunitárias), hoje publicamos uma cópia espelho em texto legível ao lado de cada arquivo binário. Essa duplicação dobra o número de gravações no servidor de arquivos e, conforme o catálogo avançar de 32 para centenas de picos, passaria a pressionar as cotas gratuitas sem trazer nenhum benefício para o celular do escalador.

Avaliar ferramentas prontas de mercado mostrou rapidamente o limite delas para a nossa realidade: servidores tradicionais de gráficos não cabem na memória livre da nossa máquina gratuita, exigem infraestrutura paga para múltiplos usuários e não conseguem navegar pelo nosso arquivo climático em três camadas nem decodificar nossos arquivos binários sob medida. Construir um painel enxuto próprio na nuvem — reaproveitando os motores que já funcionam muito bem e jogando o trabalho pesado de decodificação para o próprio navegador de quem acessa — resolve todas essas dores de uma só vez mantendo custo mensal zero.

## 3. Experiência do Usuário e Operação Offline

O **Painel Aresta** vive em `painel.arestaclimb.com` e é **100% privado** — não existe nenhuma página pública nem indexação em buscadores. Todos entram usando a mesma conta do Aresta que já utilizam no aplicativo ou no Editor (por código enviado ao e-mail ou conta Google). Quem fizer login sem ter recebido permissão prévia vê apenas uma tela neutra informando que o acesso é restrito.

Dentro do painel, a interface se adapta automaticamente a três perfis claros:

- **Administrador:** enxerga todos os módulos do painel e pode liberar, editar ou revogar o acesso de desenvolvedores e autores de croqui, informando apenas o e-mail da pessoa e (no caso de autores) a quais croquis ela tem acesso. Assim que o convidado faz o primeiro login com aquele e-mail verificado, a permissão é ativada automaticamente e toda alteração fica registrada em histórico de auditoria.
- **Desenvolvedor:** tem exatamente o mesmo acesso completo do administrador a todos os gráficos, métricas, erros, logs de servidores, dados climáticos (incluindo estações privadas de calibração) e visualizador de dados abertos — exceto a tela de gestão de contas e permissões.
- **Autor de Croqui:** entra diretamente em uma área limpa dedicada exclusivamente aos seus croquis vinculados. Ali ele consulta os indicadores de engajamento do seu pico (escaladores ativos, tempo no croqui, ações por visita, acessos corrigidos, setores e vias mais consultados, evolução de sessões, novos downloads offline, divisão entre acessos online e offline e origens de descoberta) e vê a lista dos feedbacks abertos pela comunidade para aquele croqui, com link direto para responder no GitHub — sem enxergar dados de outros croquis, informações pessoais de usuários, erros internos de servidores ou arquivos privados de clima.

Para administradores e desenvolvedores, o painel organiza o dia a dia em seis seções integradas:

1. **Panorama Geral:** substitui integralmente a visão principal do Looker Studio (com os mesmos cartões comparativos em relação ao período anterior, linha do tempo de sessões, ranking de picos, novos escaladores, plataformas e versões), já corrigindo automaticamente o período histórico duplicado e acrescentando uso das abas, acessos online versus offline, origens na tela inicial, velocidade de carregamento por porte de aparelho e visitas do site institucional.
2. **Detalhes por Croqui:** substitui a segunda página do Looker Studio com seletor de qualquer pico do catálogo e a lista de feedbacks abertos correspondentes.
3. **Saúde e Uptime dos Servidores:** linha do tempo de disponibilidade e latência de todos os serviços de borda, funções de servidor, distribuição de arquivos, banco de dados e métricas de memória, disco, carga e contêineres da máquina de serviços.
4. **Taxa de Erros:** gráficos de volume e taxa de erros ao longo do tempo filtráveis por serviço, aplicativo e ambiente (produção, teste ou desenvolvimento), listando os incidentes abertos com atalho direto para o relatório técnico e a discussão no GitHub.
5. **Clima e Explorador de Epochs:** histórico de disponibilidade e ritmo de coletas das 13 fontes meteorológicas, somado a um explorador unificado que permite escolher qualquer data e ponto (pico de escalada ou estação de calibração) — seja no estado ao vivo, na janela recente de 14 dias ou no arquivo histórico do Google Drive — para comparar graficamente as previsões dos 8 modelos (incluindo as faixas de incerteza) contra a chuva realmente medida, além de inspecionar e baixar os dados brutos.
6. **Explorador de Dados Abertos:** navegação por pastas nos servidores de distribuição de croquis e dados dinâmicos. Ao clicar em qualquer arquivo binário, o próprio navegador decodifica o conteúdo na hora e oferece tanto uma visualização estruturada fácil de ler quanto o texto completo reconstruído pronto para copiar ou baixar.

### Operação offline e transparência de dados

Como o Painel Aresta é uma ferramenta administrativa web voltada para computador e navegador móvel conectado, ele não substitui nem altera em nada o funcionamento **100% offline no pé da via** do aplicativo móvel Aresta Climb.

Seguindo a regra inegociável de **zero dados inventados**, se qualquer integração externa (Google Analytics, Sentry, GitHub, Google Drive ou alguma fonte climática) estiver momentaneamente fora do ar ou sem registros para o período escolhido, o painel nunca fabrica médias, zeros artificiais nem gráficos preenchidos — exibe explicitamente o estado de indisponibilidade, o horário da última leitura válida e o motivo do erro.

## 4. Fora de Escopo

Para entregar valor real rapidamente e sem sobrecarregar a manutenção do ecossistema, ficam deliberadamente fora desta proposta:

- **Relatório de buscas sem resultado:** os termos digitados na busca ainda não estão cadastrados como dimensões no Google Analytics (e exigem cuidado com alta cardinalidade); serão avaliados em evolução futura após o painel base estar em operação.
- **Páginas públicas de status ou dados abertos no painel:** o subdomínio nasce 100% restrito a contas autorizadas. Os dados públicos comunitários continuam abertos diretamente nos servidores de distribuição e no repositório de contratos.
- **Edição de croquis, moderação comunitária ou administração de banco:** continuam no Aresta Editor, no GitHub e no console do Supabase.
- **Sistema paralelo de alertas ou visualizador próprio de stack traces:** os alertas imediatos continuam centralizados exclusivamente no Sentry, no Discord e no `ntfy`, evitando notificações duplicadas; o painel exibe tendências e direciona o clique para o incidente completo no Sentry ou no GitHub.
- **Cópia local persistida de dados de usuários do Google Analytics:** todas as métricas de engajamento são consultadas ao vivo sob demanda, sem armazenar histórico comportamental de usuários nos nossos servidores.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida e confortável no celular, os contratos OpenAPI exatos, tabelas SQL com políticas de isolamento, formato dos logs operacionais, estrutura do mini-índice do arquivo frio, consultas exatas ao Google Analytics e orçamento de cotas estão concentrados em [anexos/PEA-0044-anexo-tecnico.md](anexos/PEA-0044-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: criação do contrato REST canônico do painel (`openapi/painel.yaml`) com geração automática de bindings TypeScript para servidor e cliente; consumo do mini-índice `IndiceTarArquivoFrio` definido em `openapi/clima_dinamico.yaml` pela `PEA-0040` e, na Fase 4, atualização de `openapi/clima_dinamico.yaml` para formalizar a remoção dos espelhos `.yaml` públicos (atualizando a diretriz de espelhos da `PEA-0037`).

Esta proposta assume como pré-requisito arquitetural o formato `v2` do arquivo histórico climático, o arquivamento frio no Google Drive e o mini-índice leve `IndiceTarArquivoFrio` já gerados desde a primeira versão na [PEA-0040](PEA-0040-datalake-climatico-escalavel-calibracao.md). Quatro repositórios participam com fronteiras estritas:

- **`aresta_api` (contratos compartilhados):** fonte única de verdade das rotas, payloads e papéis do painel (`openapi/painel.yaml`), do contrato de remoção dos espelhos `.yaml` em `openapi/clima_dinamico.yaml` e dos decodificadores TypeScript de binários Protobuf já gerados em `proto/generated/ts/`.
- **`aresta_backend` (API de borda, sondas, RBAC e limpeza do R2 dinâmico):** hospeda o novo Worker de API do painel (`cloudflare/painel-api/`), o agendamento de sondas de uptime a cada 5 minutos, o recebimento autenticado das métricas da máquina GCP (`gcp/vm-servicos/monitor_saude.ts`), as migrações PostgreSQL/RLS de papéis e auditoria no Supabase, o registro histórico de saúde das 13 fontes climáticas e, na etapa final, a remoção definitiva dos espelhos `.yaml` publicados em `dinamico.arestaclimb.com`.
- **`aresta_painel` (novo repositório dedicado de interface web):** aplicação web SPA em React, TypeScript, Vite, Tailwind CSS e Apache ECharts publicada em `painel.arestaclimb.com` via Cloudflare Workers Static Assets, conectada diretamente à API do `aresta_backend` por Service Binding (sem CORS e sem exposição de subdomínio extra) e monitorada por um projeto dedicado no Sentry.
- **`aresta_db` (limpeza dos espelhos públicos de croquis):** na fase final, após validação do visualizador no navegador, remove a geração e o envio dos arquivos `.yaml` espelho no pipeline de publicação de `serving.arestaclimb.com`.

## 6. Fluxo de Dados e Arquitetura

A arquitetura foi desenhada em torno de três princípios práticos: **custo mensal zero**, **mínima superfície de dados sensíveis** e **processamento pesado transferido para o navegador** para operar com folga dentro dos limites gratuitos de CPU (`10 ms`) e memória (`128 MB`) dos Workers em borda.

### Passo 1 — Autenticação unificada, pré-cadastro e isolamento rigoroso no servidor

O navegador autentica o usuário diretamente no **Supabase Auth** (código por e-mail ou Google) e envia o token JWT em cada chamada para `/api/v1/*` sob `painel.arestaclimb.com` (roteada internamente ao Worker `painel-api` via Cloudflare Service Binding, sem CORS). O primeiro administrador é cadastrado uma única vez diretamente no banco em produção.

A partir daí, administradores liberam novos `dev` ou `autor_croqui` pelo e-mail normalizado. No primeiro acesso em que aquele e-mail estiver verificado pelo provedor de autenticação, o servidor amarra definitivamente o vínculo ao identificador único da conta e grava o evento na trilha de auditoria imutável. Toda regra de permissão é imposta **no servidor**: um `autor_croqui` recebe erro de autorização em qualquer rota administrativa ou em qualquer `id_croqui` fora da sua lista vinculada, e seus feedbacks abertos são lidos diretamente das Issues públicas `[Croqui]` do repositório `aresta-climb/aresta_db` na API do GitHub — sem jamais tocar na tabela privada de diagnósticos técnicos (que guarda endereços IP e metadados de aparelho).

### Passo 2 — Métricas de uso 100% ao vivo (sem duplicar dados de usuários)

Em vez de criar bancos ou rotinas copiando dados do Google Analytics para a nossa infraestrutura, o `painel-api` consulta a API oficial de dados do GA4 sob demanda (usando conta de serviço somente leitura na propriedade do aplicativo como mecanismo primário) e aplica um cache efêmero curto apenas na memória da borda para evitar chamadas repetidas ao trocar de aba.

Antes de devolver os números ao gráfico, o servidor aplica duas correções automáticas: divide por dois os eventos historicamente duplicados nas versões `0.6.0` a `0.7.3` (preservando intactos os dados limpos a partir da `0.7.4`) e usa métricas de engajamento compatíveis com filtro de evento na tela de detalhes por croqui, evitando as distorções de escopo de sessão comuns no Looker Studio. Os números de tráfego web do site vêm ao vivo da API do Umami já hospedado pela equipe.

### Passo 3 — Memória operacional sem banco extra (logs diários em arquivos no R2)

Para guardar o histórico de uptime dos servidores, as métricas da máquina no Google Cloud e a saúde das 13 fontes meteorológicas sem consumir espaço do banco principal nem criar um banco D1 separado, adotamos o mesmo padrão simples e barato da `PEA-0040`: arquivos diários de log em formato texto linha-a-linha no cofre privado do Cloudflare R2 (compactados automaticamente ao encerrar o dia).

Para eliminar qualquer risco de disputa de escrita concorrente, cada fonte de telemetria escreve exclusivamente no seu próprio arquivo diário: o cron de 5 minutos do Worker registra os pings HTTP dos serviços e a auditoria de tamanho do banco; o monitor da máquina GCP envia um resumo autenticado a cada 5 minutos com memória, disco, carga e contêineres; e o orquestrador dinâmico registra um resumo enxuto das 13 fontes climáticas a cada ciclo de 10 minutos. Todos os alertas ativos continuam exclusivamente no Sentry, sem duplicação. A taxa de erros ao longo do tempo é consultada ao vivo na API REST do nosso plano patrocinado do Sentry, filtrável por serviço e ambiente.

### Passo 4 — Explorador climático em 3 camadas e visualizador binário no navegador

Ao inspecionar dados meteorológicos, o painel consulta de forma transparente as três camadas da `PEA-0040`:

- **Estado atual:** lê o resumo ao vivo e as séries quentes vigentes diretamente da borda pública e das tabelas de estado no Supabase.
- **Janela quente (14 dias no R2 Privado):** o Worker lista os micro-arquivos do dia por acesso nativo ao bucket e transmite os bytes comprimidos diretamente ao navegador, que descomprime localmente e desenha os gráficos comparativos (Apache ECharts) ou o JSON bruto.
- **Arquivo frio (acima de 14 dias no Google Drive):** para não estourar os `128 MB` de memória do Worker abrindo pacotes diários de dezenas de megabytes, o painel consome diretamente o mini-índice leve `IndiceTarArquivoFrio` (`indice_AAAA-MM-DD.json`) já gerado desde a primeira versão pela `PEA-0040` (sem dupla compressão nos pacotes `.tar`). Quando o usuário clica em um epoch antigo, o Worker faz uma única leitura parcial por intervalo de bytes na API do Google Drive — baixando apenas algumas dezenas de quilobytes — e entrega o micro-arquivo comprimido para o navegador descomprimir. Tanto na janela quente quanto no arquivo frio, ao consultar um ponto privado de calibração (que pode compartilhar célula de grade com um pico público próximo), o explorador resolve a célula nos dois escopos (`previsoes` e `calibracao`), consultando primeiro o escopo indicado no catálogo do dia com verificação automática no escopo complementar caso não esteja lá.

O mesmo princípio move o **Explorador de Dados Abertos**: o Worker apenas lista as pastas dos buckets públicos de croquis e dados dinâmicos, e o navegador baixa o arquivo `.binarypb` e o decodifica localmente usando os decodificadores TypeScript gerados pelo `aresta_api`, reconstruindo a visão amigável ou o texto YAML sob demanda sem gastar CPU no servidor. Com essa visualização garantida em produção, desligamos a geração de 100% dos espelhos `.yaml` públicos e limpamos os antigos dos buckets.

### Passo 5 — Observabilidade *Fail-Fast* e entrega em 4 fases incrementais

O painel segue estritamente a filosofia *Fail-Fast*: qualquer erro de autenticação, contrato inválido, falha na consulta às APIs externas ou inconsistência no mini-índice do arquivo frio é reportado imediatamente ao Sentry e sinalizado com clareza na tela, sem engolir exceções nem exibir valores sintéticos. O frontend `aresta_painel` envia erros de interface e mapas de código para um projeto próprio no Sentry, enquanto o Worker `painel-api` se reporta ao projeto de backend com identificação dedicada e check-ins periódicos no Sentry Crons para o agendador de uptime.

Para colocar o painel em produção cedo e reduzir risco, a implementação segue **4 fases sequenciais**:

1. **Fase 1 — Fundação e Operação:** contratos iniciais, login/RBAC no Supabase, criação do repositório `aresta_painel`, Worker `painel-api`, sonda de uptime de 5 minutos, envio de métricas da VM GCP e painel de erros do Sentry.
2. **Fase 2 — Analytics ao Vivo e Portal do Autor:** integração GA4 ao vivo (com normalização e correção de escopo), Umami web, páginas Panorama Geral e Detalhes por Croqui e listagem de feedbacks `[Croqui]` via GitHub API.
3. **Fase 3 — Saúde e Explorador de Epochs Climáticos (após PEA-0040):** histórico das 13 fontes no R2, consumo do mini-índice `.tar` (`IndiceTarArquivoFrio`) já produzido pela PEA-0040 e explorador visual e bruto nas três camadas (resolvendo células compartilhadas de pontos privados nos dois escopos).
4. **Fase 4 — Explorador de Binários e Corte Limpo dos `.yaml`:** árvore de arquivos e decodificação `.binarypb` no navegador seguida pela remoção completa dos espelhos `.yaml` em `aresta_backend`, `aresta_db` e limpeza dos objetos legados nos buckets públicos.

```mermaid
flowchart TD
    User["Equipe e Autores (painel.arestaclimb.com)"] -->|"Login OTP / Google"| Auth["Supabase Auth"]
    User --> Spa["aresta_painel (Workers Static Assets: React + ECharts + decoders Protobuf)"]
    Spa -->|"Service Binding /api/v1/* (zero CORS)"| Bff["painel-api (aresta_backend Worker + Cron 5 min)"]

    Bff -->|"JWT + RBAC + Auditoria"| SupaRbac["Supabase Postgres (RLS estrito)"]
    Bff -->|"Live + normalizacao 2x->1x"| Ga4["GA4 Data API (Service Account) + Umami API"]
    Bff -->|"Live por servico/ambiente"| SentryApi["Sentry Business REST API"]
    Bff -->|"Issues [Croqui] abertas (zero PII)"| GhApi["GitHub API (aresta_db)"]

    Vm["VM GCP monitor-saude (POST 5 min)"] --> Bff
    ClimaOrq["Orquestrador Dinamico (tick 10 min)"] --> R2Priv["R2 Privado: logs .ndjson + Clima Hot v2 (14d)"]
    Bff <-->|"Binding R2 nativo (stream .gz)"| R2Priv
    Bff -->|"GET Range via mini-indice .tar"| Drive["Google Drive: Clima Cold v2 (>14d)"]
    Bff -->|"Listagem pastas (decodificacao no browser)"| R2Pub["R2 Publico: serving e dinamico (somente .binarypb)"]

    Spa -.->|"Erros UI + Source Maps"| SentryObs["Sentry (aresta-painel e aresta-backend + Crons)"]
    Bff -.->|"Falhas Fail-Fast + Crons"| SentryObs
```

## 7. Alternativas Descartadas e Riscos

| Alternativa avaliada | Por que foi descartada |
| :--- | :--- |
| **Hospedar Grafana, Metabase ou Uptime Kuma na VM GCP** | A máquina gratuita de `1 GB` já tem `736 MiB` comprometidos pelos serviços essenciais; subir uma pilha de BI causaria falta de memória, exigiria servidor pago e ainda não resolveria o explorador climático em 3 camadas nem a decodificação de `.binarypb`. |
| **Criar banco Cloudflare D1 para séries de uptime e saúde** | Introduziria mais um banco, migrações e limites de linhas sem necessidade; logs diários `.ndjson` compactados no R2 Privado consomem menos de `1%` da cota de escrita gratuita e poucos megabytes por ano. |
| **Copiar snapshots do GA4 para armazenamento próprio** | Aumentaria a superfície de privacidade e manutenção de sincronização para uma ferramenta de uso manual baixo; a consulta ao vivo na API do GA4 entrega dados mais frescos, zero dado comportamental salvo em disco e folga acima de `99%` na cota gratuita. |
| **Baixar arquivos `.tar` inteiros do Google Drive no Worker** | Com o crescimento para 500 picos, um único pacote diário pode alcançar ~`100 MB`, estourando o teto de `128 MB` de RAM do Worker gratuito; o mini-índice com leitura parcial por intervalo de bytes reduz o tráfego a ~`50 KB`. |
| **Publicar o frontend no Cloudflare Pages em vez de Workers Static Assets** | A Cloudflare está convergindo o Pages para dentro do Workers Assets, que oferece estáticos gratuitos ilimitados, padroniza o deploy com a mesma ferramenta dos demais Workers e permite comunicação direta via Service Binding sem CORS. |
| **Ler `feedback_diagnosticos` do Supabase para o `autor_croqui`** | Essa tabela contém endereços IP e dados técnicos de aparelho e não registra fechamento de Issues; consultar diretamente as Issues públicas `[Croqui]` no GitHub elimina qualquer risco de exposição de PII e garante status aberto em tempo real. |
| **Manter espelhos `.yaml` nos servidores públicos** | Duplica todas as escritas Class A no R2 Público e já representa risco de cota acima de `150` picos; com o decodificador no navegador e os schemas `.proto` públicos no `aresta_api`, o corte limpo simplifica o pipeline e reduz escritas pela metade. |

### Principais riscos e mitigações

- **Bloqueio de Service Account na interface web do GA4 em conta pessoal:** caso o Google continue recusando o cadastro da conta de serviço pela interface gráfica, o vínculo será criado via API administrativa do Google Analytics ou reutilizando a conta de serviço já vinculada ao projeto Firebase; somente se o próprio servidor do Google recusar contas de serviço nessa propriedade será acionada a contingência explícita de OAuth em modo produção com escopo restrito somente leitura.
- **Vazamento de dados privados do WeatherNext 3 ou coordenadas residenciais:** a checagem de papel (`admin` ou `dev`) ocorre exclusivamente no servidor antes de qualquer leitura de bucket privado, tabela de calibração ou arquivo no Google Drive; testes automatizados de fronteira garantirão que um token de `autor_croqui` ou de usuário sem papel sempre receba recusa imediata (`HTTP 403`).
- **Remoção prematura dos `.yaml` antes de o visualizador estar maduro:** o corte dos espelhos `.yaml` está isolado na **Fase 4** e condicionado à validação prática em produção do explorador de `.binarypb` tanto para `serving` quanto para `dinamico`.
- **Distorção de métricas por croqui na migração do Looker Studio:** o anexo técnico define as consultas exatas por evento e sessão na API do GA4, com validação cruzada contra os números do relatório atual antes de aposentar o Looker Studio.
- **Limites de taxa da API do GitHub ao listar feedbacks para autores:** o `painel-api` usará autenticação do bot já existente (ou token de leitura dedicado com limite de `5.000` requisições/hora) somada a cache volátil curto de alguns minutos na borda.
