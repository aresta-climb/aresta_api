# PEA-0035: Integração do Google DeepMind WeatherNext 3 no Data Lake Climático Privado

- **PEA**: PEA-0035
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-22
- **Repositórios Impactados**: aresta_api, aresta_backend

## 1. Resumo

Esta proposta adiciona o **Google DeepMind WeatherNext 3** — um modelo meteorológico de inteligência artificial de nova geração com resolução espacial de cerca de 11 km, atualizações horárias e faixas de incerteza pré-calculadas — ao nosso arquivo histórico privado de pesquisa climática construído na [PEA-0017](PEA-0017-fundacao-previsao-climatica-multimodelo.md). Nesta etapa, o modelo passa a ser coletado continuamente 24 vezes por dia a custo zero (dentro da cota gratuita do Google BigQuery) e arquivado de forma estritamente privada para medirmos, ao longo de 30 dias e nos meses seguintes, se ele realmente supera os 7 modelos abertos nos picos brasileiros — sem alterar nenhuma tela do aplicativo e sem expor nenhum dado meteorológico do WeatherNext em endereços públicos enquanto aguardamos o alinhamento de licença com a equipe do Google.

## 2. Problema e Motivação

Na [PEA-0017](PEA-0017-fundacao-previsao-climatica-multimodelo.md), colocamos no ar a fundação do nosso sistema climático: um orquestrador único que reúne 7 modelos meteorológicos globais abertos (como ECMWF, GFS, ICON e MET Norway), alertas oficiais do INMET e medições reais de chuva (pluviômetros CEMADEN, radar Doppler e satélite PARDIG), arquivando tudo diariamente para medir qual modelo acerta mais em cada pico de escalada.

Logo após concluirmos essa fundação, nossa solicitação de acesso ao **Google DeepMind WeatherNext 3** foi aprovada. Para quem escala no Brasil — onde pancadas convectivas variam muito de uma serra para outra — esse modelo chama atenção por três motivos concretos:

- **Grade mais fina:** cobre o planeta em células de cerca de `11 km` (mais de duas vezes mais detalhado que o ECMWF aberto de `28 km`) e passo nativo de `1 hora` (em vez de `3` ou `6 horas`).
- **Atualizações horárias com satélite:** além das quatro rodadas longas diárias de 15 dias, gera rodadas intermediárias de 48 horas a cada hora assimilando imagens de satélite geoestacionário.
- **Faixas de incerteza já calculadas:** em vez de dar apenas um número médio de chuva, entrega percentis de um conjunto de 64 simulações paralelas (mostrando desde o cenário mais seco até o cenário de chuva forte) e uma variável de chuva calibrada contra satélite.

Diante disso, surge uma pergunta natural: por que não exibir o WeatherNext 3 no aplicativo imediatamente? A leitura cuidadosa dos Termos de Uso oficiais do WeatherNext (versão de setembro de 2026) mostra uma fronteira jurídica clara. Usar as previsões internamente e arquivá-las para análise histórica — cuja licença passa automaticamente para aberta (*Creative Commons* CC BY 4.0) após 1 hora — é **100% permitido hoje**. Já exibir previsões futuras diretamente ao público em um aplicativo aberto exige cuidados específicos de licenciamento (inclusive sobre restrições em alguns países), que já consultamos por e-mail junto à equipe do Google DeepMind.

Ao mesmo tempo, histórico meteorológico perdido não pode ser recuperado depois: cada semana em que deixamos o acesso aprovado parado é uma semana a menos de dados reais para comparar o WeatherNext 3 contra os 7 modelos abertos e os pluviômetros brasileiros. Além disso, coletar todas as 24 rodadas diárias durante os primeiros 30 dias vai nos responder com números reais se as rodadas horárias intermediárias realmente melhoram a previsão para o escalador — ou se no futuro podemos reduzir a frequência para economizar recursos conforme o aplicativo crescer.

## 3. Experiência do Usuário e Operação Offline

**Nesta entrega, nada muda visualmente no aplicativo Aresta Climb.** As telas de exploração, o Globo 3D, o histórico de chuva medida e os arquivos públicos de previsão distribuídos aos celulares permanecem exatamente como hoje, sem incluir nenhum dado meteorológico do WeatherNext 3.

**No pé da via, sem internet**, a experiência offline dos guias e do clima continua 100% inalterada.

A única visibilidade externa planejada é o **indicador operacional de saúde da fonte** (apenas se a coleta está saudável, parcial ou indisponível — sem nenhum número de temperatura, chuva ou previsão), acompanhado junto ao painel de saúde das outras 12 fontes do sistema.

Mantendo nossa regra absoluta de transparência e proibição de dados inventados: se o serviço do Google atrasar, ficar fora do ar ou estiver sem credencial configurada, o sistema jamais fabrica valores nem interrompe a coleta das outras 12 fontes — apenas sinaliza a indisponibilidade de forma explícita, envia alerta para o nosso monitoramento de erros e preserva intacto o restante da operação.

## 4. Fora de Escopo

Para começar a acumular histórico real rapidamente e com risco jurídico e financeiro zero, deixamos deliberadamente fora desta proposta:

- **Exibição do WeatherNext 3 no aplicativo (linha comparadora ou consenso público):** depende da resposta da equipe do Google DeepMind e fará parte da próxima proposta de interface e consenso de previsão.
- **Filtro geográfico na borda pública da Cloudflare:** só será necessário caso a equipe do Google exija bloquear usuários localizados em países restritos na futura etapa de exposição pública (a estratégia técnica sem custo adicional já está documentada na Seção 7 para consulta futura).
- **Tabela secundária de alta resolução (`0,05°` / ~5,5 km):** nossos testes reais mostraram que ela consome 70% mais cota de consulta no BigQuery e traz apenas temperatura e ponto de orvalho (sem chuva, vento, nuvens ou radiação solar), enquanto a tabela principal de `0,1°` já entrega todas as variáveis relevantes para escalada.
- **Redução ou ajuste fino da cadência de 24 rodadas por dia:** o objetivo inicial é coletar todas as 24 rodadas ao vivo por 30 dias para medir o atraso real de chegada e o ganho efetivo de cada rodada antes de otimizar a frequência.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida e acessível, nomes exatos de campos do contrato, consulta SQL otimizada, conversões de unidades, caixas geográficas de países restritos, cotas e regras operacionais de baixo nível estão concentrados em [anexos/PEA-0035-anexo-tecnico.md](anexos/PEA-0035-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução aditiva do contrato do arquivo histórico diário em `openapi/clima_dinamico.yaml` (mantendo a versão `1` do schema), acrescentando campos opcionais de distribuição do ensemble (percentis de temperatura, chuva e vento, chuva calibrada por satélite, cobertura de nuvens, radiação solar direta e pressão ao nível do mar) e o indicador opcional de completude diária do WeatherNext, com regeneração automática dos bindings em TypeScript, Python e Dart. Nenhum contrato de comunicação com o aplicativo (`proto/dinamico.proto`) é alterado.

A mudança envolve exclusivamente dois repositórios, sem exigir nenhuma nova migração de banco de dados nem alterações no aplicativo móvel:

- **`aresta_api` (contrato do arquivo histórico):** registra os novos campos opcionais que enriquecem o arquivo diário de previsões para futura análise científica, garantindo compatibilidade total com os arquivos já arquivados na `PEA-0017` e com os 7 modelos existentes.
- **`aresta_backend` (coleta, isolamento e arquivamento):** adiciona o novo coletor autenticado na API REST do Google BigQuery dentro da rotina climática existente (`sincronizar-clima-picos`), introduz uma separação declarativa entre fontes públicas e fontes restritas ao arquivo privado, integra o acompanhamento de completude no fechamento diário e adiciona o monitoramento mensal da cota gratuita do BigQuery no Sentry.
- **`aresta_app`, `aresta_db`, `arestaclimb.com` e `fixalog`:** sem alterações.

## 6. Fluxo de Dados e Arquitetura

A solução nasce de quatro perguntas práticas verificadas diretamente com testes reais contra o banco de dados do WeatherNext 3 no Google BigQuery.

### Passo 1 — Como consultar um banco global de terabytes ficando no plano gratuito?

O Google disponibiliza o WeatherNext 3 já pré-processado em tabelas do **Google BigQuery** (serviço de consulta analítica em nuvem que oferece **1 TiB gratuito por mês** para qualquer projeto). Em vez de baixar arquivos globais gigantescos para o nosso servidor, enviamos uma consulta SQL filtrada para os nossos picos: o BigQuery faz o trabalho pesado dentro dos servidores do Google e devolve para a nossa função na nuvem apenas um pequeno pacote JSON (`~150 KB` nas rodadas de 48h a `~1 MB` nas rodadas principais de 15 dias) com as horas previstas dos nossos picos.

Durante a exploração, descobrimos nos testes reais um detalhe decisivo: juntar nossa lista de picos com a tabela do Google usando uma junção tradicional (`JOIN`) quebra a organização geográfica interna do BigQuery e faz a consulta ler **682 vezes mais dados** (estourando a cota gratuita em poucos dias). Já arredondando as coordenadas dos picos para o centro da grade do modelo e filtrando com um único conjunto de pontos geográficos (`MULTIPOINT`), o BigQuery descarta **99,96%** do planeta antes de ler o disco — reduzindo cada consulta de 32 picos para cerca de `800–850 MB` lidos internamente no Google (com as 21 métricas completas), ou cerca de **60% da cota gratuita mensal** mesmo coletando 24 rodadas por dia.

### Passo 2 — Como capturar as 24 rodadas por dia com horário real de chegada sem desperdiçar cota?

O WeatherNext 3 parte da análise atmosférica global do ECMWF combinada com satélite geoestacionário, por isso cada rodada fica pronta no BigQuery entre **7 horas e 25 minutos** (rodadas horárias de 48h) e **8 horas e 10 minutos** (rodadas principais de 15 dias) após o horário nominal — exatamente o mesmo atraso natural do ECMWF que escaladores já veem em apps como o Windy.

Outro achado prático dos nossos testes: consultar as 21 colunas de uma hora que ainda não foi publicada dentro de um dia já existente continua lendo os blocos daquele dia inteiro (~800 MB desperdiçados a cada tentativa). Para eliminar esse desperdício, a coleta opera em **duas etapas simples**:

1. **Verificação leve (10 MB):** a partir da janela mínima esperada para a próxima rodada pendente, o servidor consulta apenas o carimbo de horário em um único ponto geográfico. Esse "ping" custa o mínimo cobrável do BigQuery (`10 MB`, 80× mais barato) e se repete a cada 10 minutos enquanto a rodada atrasada ainda não apareceu, registrando com precisão de 10 minutos o momento real em que ela fica disponível.
2. **Coleta completa (só quando há novidade):** assim que a verificação confirma uma ou mais rodadas novas publicadas, uma única consulta busca as 21 métricas completas para todos os picos elegíveis (se duas rodadas do mesmo dia atrasarem e saírem juntas, ambas vêm na mesma consulta pelo mesmo custo). No primeiro dia após o deploy, o ponteiro começa pela rodada mais recente já disponível para evitar rajadas de consultas atrasadas; e, assim como no satélite PARDIG, existe proteção automática para pular lacunas permanentes acima de 12 horas sem nunca travar o sistema.

### Passo 3 — Como garantir que nenhum dado do WeatherNext vaze para o bucket público?

Hoje, toda série salva no estado por pico do orquestrador é publicada automaticamente no endereço público de dados dinâmicos (`dinamico.arestaclimb.com`). Para eliminar qualquer risco de vazamento acidental por erro humano ou refatoração futura, introduzimos uma **fronteira estrutural no registro de fontes**: cada fonte declara explicitamente se sua exposição é **pública** (vai para o aplicativo) ou **privada no Data Lake** (vai apenas para o arquivo histórico).

O WeatherNext 3 nasce marcado como **exclusivamente privado**: suas rodadas nunca entram no estado público dos picos, nunca são gravadas nos arquivos binários ou YAML do bucket público e nunca alteram o consenso visto pelo celular. Cada rodada é encaminhada para o rascunho diário privado do dia correspondente ao horário da própria rodada do modelo (preservando o carimbo real de quando chegou) e compactada junto com os outros modelos no fechamento diário imutável (`08h–12h UTC` do dia seguinte) no cofre privado do Cloudflare R2.

### Passo 4 — Isolamento de falhas, observabilidade no Sentry e proteção legal proativa

A autenticação no BigQuery usa uma conta de serviço dedicada do Google Cloud com permissões estritamente mínimas (apenas executar consultas e ler o dataset do WeatherNext 3, sem acesso a nenhum outro dado do projeto).

- **Falha isolada e visível:** se a credencial estiver ausente, expirar ou o BigQuery responder erro, o WeatherNext 3 é marcado como indisponível, o erro é reportado imediatamente ao **Sentry** e entra em espera exponencial — sem jamais derrubar os outros 7 modelos, o radar, os pluviômetros ou a publicação para o aplicativo.
- **Vigilância da cota gratuita:** o orquestrador soma continuamente os bytes cobrados informados pelo próprio BigQuery em cada resposta, reinicia o contador na virada do mês e dispara um **alerta deduplicado no Sentry ao atingir 80% do 1 TiB gratuito** (sem pausar a coleta automaticamente, permitindo decidir com calma se reduzimos a cadência).
- **Filtro proativo de países restritos:** antes de montar qualquer consulta ao BigQuery, um filtro local de dupla camada (identificador de país no nome do pico e caixas geográficas conservadoras sobre latitude/longitude) exclui automaticamente eventuais picos futuros nos países restritos pelos termos do WeatherNext, sem depender de serviços externos.

```mermaid
flowchart TD
    Cron["Orquestrador a cada 10 min (aresta_backend)"] --> Filtro["Filtro local: exclui picos em paises restritos"]
    Filtro --> Janela{"Ja passou janela minima da proxima rodada?"}
    Janela -->|"Nao"| Fim["0 bytes lidos no BigQuery"]
    Janela -->|"Sim"| Ping["Passo 1: Ping leve de 1 ponto (10 MB)"]
    Ping -->|"Ainda nao saiu"| TentarDepois["Mantem ponteiro e tenta no proximo tick"]
    Ping -->|"Nova rodada publicada"| Query["Passo 2: Consulta completa 21 metricas (~850 MB, ~150 KB a ~1 MB JSON)"]

    Query -->|"Erro auth ou HTTP"| SentryErro["Backoff exponencial + alerta Sentry (outras 12 fontes intactas)"]
    Query -->|"Sucesso"| Cota["Soma bytes do mes -> alerta Sentry em 80% de 1 TiB"]
    Query -->|"Barreira PRIVADO_DATALAKE"| Buffer["Rascunho privado diario (data da rodada, preservando hora real de chegada)"]

    Buffer -->|"Fechamento 08h-12h UTC (D+1)"| R2Priv["Cofre R2 Privado (previsoes_AAAA-MM-DD.json.gz)"]
    Cron -->|"Apenas fontes PUBLICO_DINAMICO + status de saude"| R2Pub["R2 Publico (0 dados climaticos do WeatherNext)"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos avaliados e descartados

- **Google Earth Engine REST API:** exigiria habilitar outra plataforma, passar por triagem não comercial separada (arriscando cobrança se o projeto monetizar no futuro) e construir grafos JSON complexos sem biblioteca oficial em Deno, enquanto o BigQuery já está ativo, oferece 1 TiB/mês gratuito para qualquer uso e responde em uma única requisição SQL.
- **Google Cloud Storage (arquivos Zarr brutos):** os buckets de conjunto completo operam em modo *Requester Pays* (cobrando tráfego de saída fora da mesma região do Google Cloud) e exigiriam descomprimir gigabytes de matrizes na função de 256 MB de RAM.
- **Coleta 4×/dia + backfill em lote no dia seguinte:** economizaria parte da cota gratuita agora (~12% em vez de ~60%), mas abriria mão de medir o horário real de chegada das 20 rodadas intermediárias e adicionaria um fluxo extra de mesclagem no fechamento diário. Como temos folga ampla na cota gratuita com 32 picos, coletar as 24 rodadas ao vivo por 30 dias simplifica o código e entrega dados mais precisos para a futura calibração.
- **Abortar todo o ciclo climático (`HTTP 500`) se faltar a credencial do Google:** ao contrário do Cloudflare R2 (essencial para o app funcionar), o WeatherNext 3 é uma fonte adicional de pesquisa. Tratar sua credencial com falha isolada impede que uma chave expirada ou um deploy antes da configuração do segredo tire do ar o radar e os alertas do aplicativo.
- **Subir a versão do schema do Data Lake para `2`:** como todos os novos campos são opcionais, manter a versão `1` permite ler os arquivos antigos e os novos juntos em uma única consulta de análise sem criar bifurcações desnecessárias.

### Riscos mapeados, conformidade legal e evolução futura

- **Crescimento do número de picos acima da cota gratuita do BigQuery:** com 32 picos e 24 rodadas/dia usamos cerca de `60%` do `1 TiB/mês` gratuito (o excedente custaria `US$ 6,25` por TiB adicional). O alerta preventivo no Sentry em `80%` avisa com antecedência, e após os 30 dias iniciais podemos reduzir a cadência (por exemplo, para 4 ou 11 rodadas/dia ou menos colunas) mudando apenas a configuração declarativa do coletor — com 4 rodadas/dia, mesmo 150 células geográficas (~250 picos) seguem dentro do gratuito.
- **Crescimento do rascunho diário no banco Supabase:** somando as 24 rodadas completas do WeatherNext 3 (15 dias nas 4 rodadas principais e 48h nas 20 intermediárias) e a captura dos horizontes máximos dos outros 7 modelos no Data Lake, o rascunho diário fica em torno de `14–16 MB/dia` (~`110 MB` na retenção de emergência de 7 dias caso o R2 privado fique fora do ar — cerca de `22%` dos `500 MB` gratuitos, além do alerta já existente de `80%` de ocupação do banco).
- **Licença de exposição pública e países restritos (decisão documentada para a próxima etapa):** Japão, Coreia do Sul e Indonésia possuem leis meteorológicas nacionais rígidas (junto aos territórios sancionados pelos EUA), motivo pelo qual constam como *Restricted Countries* nos termos do WeatherNext. Nesta proposta, o dado fica 100% privado e eventuais picos nessas regiões já são bloqueados na coleta. Para a futura proposta de exposição no aplicativo (após a resposta do e-mail enviado a `weathernext@google.com`), caso o Google exija filtrar também usuários acessando o app a partir desses países, já temos mapeada a solução a **custo zero** sem retirar o aplicativo das lojas globais: uma regra gratuita de reescrita de URL na borda da Cloudflare (`Transform Rule` usando o país do IP) redirecionando apenas os acessos desses países para um Worker gratuito que lê direto do R2 e remove/recalcula o WeatherNext sem impactar os 99,99% restantes do tráfego.

---

### Adendo (aprovado pelo mantenedor em 2026-12-23) — Horizontes Máximos no Data Lake Privado

Para viabilizar estudos futuros de acurácia de médio prazo (planejamento de viagens de 7 a 15 dias) e estender a cobertura definida originalmente na `PEA-0017` (5 dias), o Data Lake histórico privado passa a arquivar o **horizonte máximo nativo** de todos os 8 modelos — `15 dias` (`360h`) nas 4 rodadas principais do WeatherNext 3 (`0 MB` extras no BigQuery), até `15–16 dias` nos modelos globais do Open-Meteo (incluindo nuvens totais/baixas, radiação solar direta e pressão ao nível do mar, consumindo apenas ~`10,5%` da cota gratuita diária) e o horizonte completo (~`9–10 dias`, com nuvens e pressão) já retornado gratuitamente pelo MET Norway. O arquivo público servido aos celulares (`dinamico.arestaclimb.com`) permanece estritamente recortado em **`120 horas` (5 dias)** e com **zero** dados meteorológicos do WeatherNext 3.
