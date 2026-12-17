# PEA-0017: Fundação de Dados Dinâmicos, Previsão Climática Multimodelo e Data Lake Histórico (R2)

- **PEA**: PEA-0017
- **Status**: Em Revisão
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-16
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app

## 1. Resumo

Esta proposta constrói a base invisível — coleta automática, distribuição rápida na nuvem e arquivo histórico privado — para trazer previsões do tempo confiáveis para cada pico de escalada no Aresta Climb. Reunimos **7 modelos meteorológicos globais independentes** (5 dias à frente, hora a hora), **alertas oficiais do INMET** e **medições físicas reais** (pluviômetros, radar e satélite), entregando tudo ao aplicativo sem custo de tráfego e guardando um histórico diário para, no futuro, medir com dados reais qual modelo acerta mais em cada pico. Nenhuma tela nova entra no aplicativo nesta etapa: primeiro colocamos os dados no ar e começamos a acumular histórico; a nova interface de previsão virá na proposta seguinte.

## 2. Problema e Motivação

Quem escala no Brasil conhece bem a rotina antes de pegar a estrada no fim de semana. Você abre a previsão do Google e ela promete sol; confere no Windy e aparece chuva forte à tarde; olha outro site e os horários não batem. No nosso clima tropical, pancadas convectivas variam muito de um modelo meteorológico para outro — em uma verificação real feita nos picos de Minas Gerais, modelos de referência chegaram a oscilar entre `0 mm` e `14 mm` de chuva para o mesmo dia e o mesmo pico.

A vontade natural é resolver isso dentro do próprio Aresta: juntar vários modelos confiáveis para cada pico e mostrar tanto um resumo claro de consenso ("quantos modelos concordam que vai chover?") quanto a comparação lado a lado.

Mas, ao amadurecer essa ideia, aparece uma segunda pergunta ainda mais interessante: **em qual desses modelos devemos confiar mais em cada pico?** Um modelo europeu pode acertar com muita precisão na Serra do Cipó e errar com frequência na serra do Rio de Janeiro. Hoje não temos como responder a isso — inclusive a tela de estatísticas de clima do aplicativo segue sem índices de precisão porque nunca guardamos um histórico comparável entre o que cada modelo previu de 1 a 5 dias antes e o que realmente choveu no local.

Histórico meteorológico não pode ser recuperado depois: cada dia em que não coletamos e arquivamos esses dados é um dia perdido de aprendizado. Por isso faz sentido separar o trabalho em duas fases e começar agora pela fundação de dados — assim o sistema já começa a registrar histórico real todos os dias enquanto desenhamos com calma as novas telas do aplicativo na próxima proposta.

Por fim, existe uma questão prática de escala. Hoje o aplicativo busca o clima ao vivo direto no nosso banco de dados principal (Supabase), cujo plano gratuito tem um teto mensal de `5 GB` de tráfego de saída. Para o mapa leve atual isso ainda atende, mas entregar séries horárias de 7 modelos para dezenas — e no futuro centenas — de picos faria esse limite estourar rapidamente. Precisamos de uma entrega desenhada desde o início para crescer sem custo de tráfego.

Tudo isso respeita integralmente a decisão recente da [PEA-0015](PEA-0015-historico-chuva-observada-sem-open-meteo.md), que tornou o histórico de chuva dos últimos 14 dias **100% baseado em medições reais** (pluviômetros e radar), sem misturar previsões numéricas. Nesta proposta, o passado observado permanece intocado; os modelos meteorológicos entram apenas para olhar para o futuro (os próximos 5 dias) e para o arquivo de pesquisa.

## 3. Experiência do Usuário e Operação Offline

**Nesta primeira entrega, nada muda visualmente na tela do aplicativo.** O Globo 3D, os selos de condição hídrica e o histórico observado de 14 dias continuam exatamente como o escalador já conhece. A única mudança perceptível por baixo dos panos é que o clima ao vivo passa a vir de um servidor de arquivos dedicado muito mais rápido, com verificação inteligente para não baixar novamente o que não mudou.

**No pé da via, sem sinal de celular**, a experiência continua 100% funcional: o aplicativo preserva o último retrato salvo no aparelho e exibe claramente a data e a hora em que aqueles dados foram atualizados. Além disso, mantemos nossa regra de transparência total: se alguma fonte sair do ar ou não informar uma variável específica (como índice UV), o sistema nunca inventa estimativas nem preenche com valores padrão — simplesmente omite o campo ou indica a indisponibilidade.

Embora as novas telas fiquem para a próxima proposta, toda a estrutura de dados já nasce pronta para a experiência futura, seguindo o mesmo padrão que já funciona muito bem nos nossos guias de croquis:

- **Um resumo leve de todos os picos**, baixado rapidamente ao abrir o aplicativo, contendo o clima ao vivo do globo, os alertas oficiais ativos do INMET e um resumo objetivo dos próximos 5 dias por pico (quantos modelos preveem chuva, faixa de volume e temperatura). No futuro, isso permitirá inclusive filtrar ou ordenar picos na aba *Explorar* pelas condições climáticas.
- **Um detalhamento individual por pico**, baixado sob demanda ao abrir o pico online — e atualizado automaticamente para os picos que o escalador salvou para uso offline — trazendo a previsão hora a hora completa de cada um dos 7 modelos.

Enquanto não acumulamos histórico real suficiente para validar estatisticamente cada modelo em cada pico, todos os modelos operam com **pesos exatamente iguais**.

## 4. Fora de Escopo

Para manter esta entrega enxuta, segura e fácil de colocar no ar, deixamos explicitamente de fora agora:

- **Novas telas de previsão no aplicativo**: o cartão resumido no Hub do Pico, a tela detalhada comparando os 7 modelos (estilo Windy) e filtros climáticos na aba *Explorar* serão objeto da próxima proposta de produto.
- **Notas de precisão ou pesos diferentes por pico**: só faz sentido ponderar modelos depois de acumular meses de histórico real medido contra as previsões.
- **Câmeras ao vivo (webcams)**: medimos a distância das câmeras da *Windy* para todos os 32 picos publicados e a cobertura no Brasil ainda é muito esparsa (metade dos picos fica a mais de `55 km` da câmera mais próxima, chegando a `412 km`), além de os termos de uso proibirem salvar imagens em nossos servidores. Já o *Clima ao Vivo* não tem API pública e depende de parceria futura.
- **Google Maps Weather API**: apesar da qualidade, os termos de uso do Google proíbem guardar previsões horárias por mais de 1 hora (mesmo em servidor privado), o que impede justamente nossa meta de comparar previsões de 1 a 5 dias atrás com a chuva real.
- **Google DeepMind WeatherNext 3**: modelo de IA promissor cuja licença permite arquivamento aberto após 1 hora, mas que depende de liberação de acesso pelo Google Cloud (já solicitada). Quando aprovado, poderá ser encaixado na arquitetura criada agora sem retrabalho.
- **Outras fontes descartadas na primeira versão**: estações automáticas do INMET (exigem credencial fechada; usamos apenas os alertas oficiais do INMET, que são públicos), SONDA/INPE (sem API contínua de leitura) e Weather Underground (proíbe redistribuição em apps de terceiros).

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida e acessível, nomes exatos de campos binários, tabelas SQL, parâmetros de API, cotas e regras operacionais de baixo nível estão concentrados em [anexos/PEA-0017-anexo-tecnico.md](anexos/PEA-0017-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: criação do contrato binário Protobuf de dados dinâmicos (`proto/dinamico.proto`), evolução do gerador TypeScript (`src/gerador_proto_ts.py`) para permitir que o servidor também produza arquivos binários sem dependências externas, criação do contrato de rotas da entrega em borda e do formato versionado dos arquivos históricos (`openapi/clima_dinamico.yaml`), e posterior remoção das rotas antigas do clima ao vivo em `openapi/clima.yaml` após a adoção do novo aplicativo (detalhes campo a campo no [Anexo Técnico](anexos/PEA-0017-anexo-tecnico.md)).

Como a mudança atravessa desde o formato dos dados até a coleta no servidor e o transporte no celular, três repositórios participam de forma bem delimitada:

- **`aresta_api` (os contratos compartilhados)**: concentra o formato oficial dos arquivos binários (índice dinâmico e previsão detalhada por pico) e do arquivo histórico diário. Assim, o coletor no servidor (TypeScript), futuros scripts de análise científica (Python) e o aplicativo (Dart) consomem definições geradas de uma única fonte, sem duplicação manual.
- **`aresta_backend` (coleta, publicação e arquivamento)**: evolui a rotina agendada de clima que já existe hoje para um orquestrador unificado de fontes, cria duas pequenas tabelas internas privadas no banco (apenas para controle da coleta e rascunho do dia) e publica automaticamente os arquivos prontos no Cloudflare R2.
- **`aresta_app` (troca limpa do endereço de clima ao vivo)**: mantém toda a interface e o cache local intactos, alterando apenas o cliente de clima ao vivo para baixar o novo índice dinâmico em Protobuf no Cloudflare R2. Altimetria, malha viária e o histórico observado de 14 dias permanecem no Supabase.

## 6. Fluxo de Dados e Arquitetura

A arquitetura nasce respondendo a quatro perguntas práticas, uma levando naturalmente à seguinte.

### Passo 1 — Como coletar tantas fontes diferentes sem complicar o servidor?

Cada fonte meteorológica muda em um ritmo próprio: radar e pluviômetros mudam a cada poucos minutos, alertas oficiais mudam de meia em meia hora e modelos globais só recalculam a atmosfera a cada 6 ou 12 horas. Em vez de espalhar vários robôs independentes, mantemos **um único orquestrador** rodando a cada 10 minutos, no qual cada fonte é cadastrada de forma declarativa em uma de **4 categorias**:

| Categoria | Fontes na v1 | Ritmo | Papel no sistema |
|---|---|---|---|
| **Medição em tempo real** | RainViewer (radar), CEMADEN (pluviômetros) e NASA FIRMS/INPE (incêndios) | ~10 min | Alimenta o mapa ao vivo e preserva o histórico observado de 14 dias da `PEA-0015` |
| **Medição com atraso** | Google DeepMind PARDIG (satélite + chuva em grade) | Contínuo (chega com ~5–6 h de atraso) | Não serve para o "agora", mas valida no dia seguinte o quanto realmente choveu — inclusive longe de pluviômetros |
| **Previsão futura (5 dias, 1h)** | 6 modelos abertos via Open-Meteo (ECMWF IFS, ECMWF AIFS, GFS com UV, ICON, UKMO, GEM) + MET Norway (com neblina, ponto de orvalho e UV de céu limpo) | 6 h (GEM a cada 12 h) | Alimenta o futuro consenso multimodelo e comparador hora a hora, trazendo variáveis voltadas à escalada (chuva, temperatura, umidade, ponto de orvalho, vento, radiação solar e UV) |
| **Alerta oficial** | Avisos meteorológicos do INMET (polígonos oficiais) | ~30 min | Destaca alertas de perigo oficial válidos para a coordenada de cada pico |

Consultamos **cada pico individualmente** (sem tentar agrupar picos próximos) para preservar a altitude real de cada montanha. Como os modelos só são consultados quando há nova rodada, para os 32 picos atuais usamos apenas cerca de **7% da cota gratuita diária** do Open-Meteo — eliminando de vez o excesso de requisições relatado na `PEA-0015`.

Para respeitar com folga os limites de tempo e memória de uma função na nuvem, as fontes pesadas são **escalonadas em horários diferentes** dentro da hora (em vez de dispararem todas juntas), e os arquivos de satélite do PARDIG são lidos sequencialmente, poucos quadros por execução. E, como toda fonte segue o mesmo registro declarativo, integrar o *WeatherNext 3* quando for liberado será apenas adicionar mais uma entrada na lista.

### Passo 2 — Como entregar isso rápido aos celulares sem pagar tráfego?

Em vez de fazer cada celular consultar o banco de dados principal, o orquestrador publica arquivos binários compactos (Protobuf) em um servidor de arquivos público no **Cloudflare R2** (`dinamico.arestaclimb.com`), que oferece distribuição global em cache e **tráfego de saída gratuito e ilimitado**.

Seguindo exatamente a mesma divisão de responsabilidades que já funciona nos croquis, publicamos dois arquivos:

- **Um índice dinâmico geral** (~6 a 10 KB), atualizado a cada 10 minutos com o clima ao vivo do globo, a saúde de cada fonte, o nível máximo de alerta do INMET e o resumo diário de 5 dias de cada pico — junto com uma assinatura digital (checksum) que indica se a previsão detalhada daquele pico mudou.
- **Um arquivo de previsão detalhada por pico** (~8 a 12 KB), gravado **imediatamente** assim que uma nova rodada de modelo ou alerta altera os dados daquele pico (e nunca regravado quando nada mudou). Mesmo publicando sem atraso, com 32 picos isso usa apenas cerca de **3% da cota gratuita mensal de escritas** do R2, com folga para crescer até mais de mil picos no plano gratuito.

No aplicativo, a checagem do índice usa o mecanismo padrão de cache da web (`ETag`): se nada mudou, o servidor nem reenvia o arquivo. Quando há novidade, o app decodifica os dados em segundo plano em menos de meio milissegundo, mantendo a interface sempre lisa.

Uma escolha proposital: o arquivo detalhado do pico guarda a série horária de cada modelo separadamente (sem congelar um consenso horário único no servidor). Assim, na futura tela comparadora, o escalador poderá ocultar ou destacar modelos na hora, sem depender de recálculo no backend.

### Passo 3 — Como guardar o histórico para medir a precisão dos modelos?

Para conseguir responder no futuro *"qual modelo acertou mais a chuva com 3 dias de antecedência na Serra do Cipó?"*, precisamos arquivar não só o que realmente choveu, mas também o retrato exato do que cada modelo previu em cada rodada — junto com as coordenadas vigentes dos picos naquela data (caso algum pico seja ajustado no mapa depois).

Para evitar centenas de pequenos arquivos soltos no arquivo histórico, o orquestrador guarda os eventos do dia em uma tabela temporária privada no banco (menos de `5 MB` por dia). Na manhã seguinte (a partir das `08h UTC`, esperando até o teto de `12h UTC` caso o satélite PARDIG do fim do dia anterior atrase), o servidor compacta o dia inteiro em **dois arquivos imutáveis** em JSON comprimido — um de previsões e outro de observações — e os envia para um **segundo cofre R2 estritamente privado** (`aresta-clima-historico`).

Manter esse histórico privado evita qualquer conflito com regras de redistribuição em massa de terceiros e é praticamente de graça: comprimido, um ano inteiro de dados dos 32 picos ocupa menos de `0,5 GB` (contra `10 GB` gratuitos do R2).

### Passo 4 — Como o sistema se comporta quando algo falha?

- **Falha isolada e visível**: se uma fonte específica sair do ar (por exemplo, o site de alertas do INMET), ela é marcada como degradada no painel interno de saúde e reportada automaticamente ao Sentry; as demais fontes continuam rodando normalmente, sem jamais fabricar dados falsos.
- **Proteção contra indisponibilidade do R2 privado**: o rascunho diário no banco só é apagado depois que o R2 confirma o recebimento (`HTTP 200`). Se o R2 ficar fora do ar por vários dias, o banco segura até **7 dias acumulados** mantendo alerta contínuo no Sentry, protegendo o histórico sem nunca ameaçar o espaço das cadernetas dos usuários.
- **Proteção contra travamentos silenciosos**: o orquestrador monitora o próprio tempo de execução para encerrar novas coletas antes de atingir o limite do servidor, e reporta check-ins periódicos ao *Sentry Crons* para avisar automaticamente caso alguma execução seja interrompida de forma abrupta.

```mermaid
flowchart TD
    Cron["Agendamento a cada 10 min"] --> Orq["Orquestrador único de clima (aresta_backend)"]

    FontesReal["Tempo real (~10 min): Radar, Pluviômetros e Incêndios"] --> Orq
    FontesSat["Satélite com atraso: PARDIG (validação de chuva)"] --> Orq
    FontesPrev["Previsão (6h–12h): 7 modelos globais"] --> Orq
    FontesInmet["Alertas oficiais (~30 min): INMET"] --> Orq

    Orq <--> Estado["Controle privado no banco (~1,5 MB)"]
    Orq --> Buffer["Rascunho privado do dia (< 5 MB/dia)"]
    Orq --> Hist14["Histórico observado de 14 dias (PEA-0015 intacto)"]

    Orq -->|"Índice geral + previsões alteradas"| R2Pub["Cloudflare R2 Público (dinamico.arestaclimb.com)"]
    Buffer -->|"Fechamento diário comprimido (08h–12h UTC)"| R2Priv["Cloudflare R2 Privado (Data Lake histórico)"]
    R2Priv -->|"Confirmação salva -> limpa dia"| Buffer

    R2Pub -->|"Cache ETag + tráfego gratuito"| App["Aplicativo Aresta (leitura em segundo plano)"]
    Orq --> Sentry["Alertas de saúde e falhas (Sentry)"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Juntar o clima dentro do mesmo arquivo de índice dos croquis**: parecia tentador para reaproveitar o sincronizador atual do app, mas colocaria dois sistemas independentes escrevendo no mesmo arquivo (um robô do GitHub para croquis e o servidor de clima a cada 10 minutos), criando risco real de um sobrescrever o trabalho do outro, exigindo duplicar lógica em duas linguagens e acoplando atualizações climáticas frequentes ao fluxo pesado de download de guias. Manter um índice dinâmico separado deixa o desenho muito mais simples e seguro.
- **Servir previsões direto pelo banco de dados (Supabase, PowerSync ou Cloudflare D1)**: o plano gratuito do Supabase limita o tráfego de saída a `5 GB/mês`; o PowerSync exige usuário logado e foi desenhado para dados pessoais (perfil e caderneta); e o Cloudflare D1 gratuito limita escritas diárias por linha, que estourariam rapidamente com séries horárias de 7 modelos.
- **Arquivar o Data Lake histórico em formato binário (Protobuf) em vez de JSON comprimido**: binário é excelente para o celular economizar bytes e bateria, mas para pesquisa futura em Python ou DuckDB um arquivo JSON comprimido com schema versionado é muito mais fácil de inspecionar, exige menos CPU na hora do fechamento diário e já fica minúsculo.
- **Agrupar picos geograficamente próximos em "polos"**: testamos essa otimização nos 32 picos atuais e ela reduziria apenas de 32 para ~27 consultas — ganho pequeno demais para justificar perder precisão de altitude entre montanhas vizinhas e adicionar complexidade.
- **Windy Point Forecast API**: o plano gratuito embaralha os dados propositalmente (tornando a previsão inutilizável), e o plano comercial custa `990 €/ano` sem incluir o modelo ECMWF.

### Riscos mapeados e como protegemos o projeto

- **Licença não comercial do plano gratuito do Open-Meteo**: hoje o Aresta Climb é um projeto comunitário aberto sem monetização, e ficaremos em cerca de `7%` da cota gratuita diária. Se no futuro o aplicativo passar a gerar receita comercial ou ultrapassar ~`400` picos, o formato modular do orquestrador permite trocar de estratégia sem reescrever o sistema (contratar plano comercial, hospedar o Open-Meteo próprio ou operar apenas com fontes comerciais abertas como MET Norway e WeatherNext 3).
- **Limites de memória e tempo de execução da função na nuvem**: como a função tem teto rígido de CPU e RAM, a descompressão de arquivos do satélite PARDIG e o fechamento diário exigem cuidado. Mitigamos escalonando as fontes em horários distintos, limitando a leitura do PARDIG a poucos quadros por rodada, vigiando o tempo de execução internamente e monitorando via *Sentry Crons*.
- **Ordem de publicação na migração do clima ao vivo**: apagar a tabela antiga de clima no banco antes de os celulares atualizarem quebraria o mapa climático nas versões já instaladas. Por isso faremos a transição em duas etapas coordenadas (alinhadas à Etapa 2 da `PEA-0015`): primeiro colocamos `dinamico.arestaclimb.com` no ar e lançamos o aplicativo atualizado; somente após a adoção removemos a tabela antiga.
- **Instabilidade de fontes públicas (INMET e PARDIG)**: serviços governamentais e datasets experimentais podem mudar formato ou sair do ar temporariamente. O isolamento completo por fonte e os alertas imediatos no Sentry garantem que nenhuma falha externa derrube o restante da coleta nem gere dados falsos no aplicativo.
