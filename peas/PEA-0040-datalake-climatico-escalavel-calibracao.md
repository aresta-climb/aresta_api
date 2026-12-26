# PEA-0040: Data Lake Climático Escalável (500 Picos), Pontos Privados de Calibração e Arquivo Frio no Google Drive

- **PEA**: PEA-0040
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-23
- **Repositórios Impactados**: aresta_api, aresta_backend

## 1. Resumo

Esta proposta evolui a fundação do nosso sistema climático ([PEA-0017](PEA-0017-fundacao-previsao-climatica-multimodelo.md) e [PEA-0035](PEA-0035-integracao-weathernext-3-bigquery-datalake.md)) para cumprir dois objetivos que andam juntos: **preparar o backend para escalar com folga de 32 para 500 picos de escalada no Brasil** nos próximos meses (mantendo custo operacional zero) e **coletar medições reais de chuva e clima em pontos estratégicos de calibração** para descobrirmos, com rigor estatístico, qual dos nossos 8 modelos meteorológicos acerta mais em cada região do país. Para isso, substituímos o armazenamento temporário monolítico no banco de dados por micro-arquivos gravados diretamente na nuvem, agrupamos consultas pela grade geográfica nativa de cada modelo (aproveitando para melhorar o ECMWF IFS de `25 km` para `9 km`), passamos a registrar toda a rede nacional ativa de pluviômetros do CEMADEN e os arquivos mensais do INMET, cadastramos pontos privados de calibração isolados das rotas públicas e integramos o Google Drive como camada fria de armazenamento de longo prazo — incluindo uma migração única dos dados já coletados até aqui.

## 2. Problema e Motivação

Nas propostas [PEA-0017](PEA-0017-fundacao-previsao-climatica-multimodelo.md) e [PEA-0035](PEA-0035-integracao-weathernext-3-bigquery-datalake.md), construímos o motor que coleta 8 modelos meteorológicos (7 abertos mais o Google DeepMind WeatherNext 3) e guarda o histórico diário para futuro estudo de precisão. Assim que essa coleta entrou em operação com horizontes completos (até 16 dias), a prática revelou quatro limitações concretas que precisam ser resolvidas agora antes de o catálogo crescer para centenas de picos.

A primeira limitação é **onde temos chuva medida de verdade**. Um levantamento ao vivo na rede oficial do CEMADEN mostrou que, das `6.055` estações cadastradas como ativas no Brasil, apenas `3.477` (~57%) estavam realmente transmitindo dados naquele dia — muitas estações próximas a serras famosas estão silenciosamente paradas há anos. Como consequência, apenas **3 dos nossos 32 picos atuais** tinham leitura ativa de pluviômetro próximo. Pior ainda: mesmo estações ativas sofrem com entupimento mecânico por folhas ou insetos e passam a reportar `0,0 mm` debaixo de temporal. Hoje, nosso coletor baixa milhares de leituras do CEMADEN a cada 10 minutos, escolhe apenas a estação mais próxima de cada pico e descarta todas as demais — perdendo justamente os vizinhos necessários para detectar sensores entupidos e deixando de acumular histórico para os picos que ainda vamos cadastrar.

A segunda limitação é **o gargalo de banco de dados que já apareceu com 32 picos**. No desenho original, todas as rodadas de previsão do dia eram concatenadas em um único registro gigante no banco de dados (Supabase Postgres) para só serem compactadas e enviadas ao arquivo privado na manhã seguinte. No próprio primeiro dia em produção da `PEA-0035`, esse registro único cresceu a dezenas de megabytes e estourou o limite de tempo de execução do banco de dados (exigindo um ajuste emergencial). Projetando para **500 picos** (quase 16 vezes mais volume), um único dia de previsões chegaria a centenas de megabytes — inviável tanto para a memória da função em nuvem (`256 MB`) quanto para o limite gratuito do banco (`500 MB`).

A terceira limitação é **o desperdício de consultas em picos vizinhos**. Modelos meteorológicos globais calculam a atmosfera em quadrados ("células de grade") que vão de `9 km` a `28 km` de lado — cada modelo com sua própria resolução. Vários dos nossos croquis em regiões como Ouro Preto, Arcos, Caeté ou Lagoa Santa ficam a menos de `4 km` uns dos outros e caem exatamente no mesmo quadrado do modelo, mas hoje pedimos a mesma previsão repetidas vezes para cada pico. Em 500 picos, isso estouraria a cota diária gratuita da API Open-Meteo (`10.000` requisições ponderadas por dia) sem trazer nenhum ganho físico real de precisão.

A quarta limitação é **o espaço de armazenamento de longo prazo**. O serviço Cloudflare R2 (armazenamento de arquivos na nuvem sem cobrança de tráfego) oferece `10 GB` gratuitos — ótimo como área rápida de entrada, mas que encheria em cerca de 3 a 4 meses quando estivermos gravando 500 picos mais a rede nacional do CEMADEN (~`2,5` a `3 GB` por mês). Manter o histórico crescendo por anos sem custo recorrente exige mover automaticamente os dias antigos para um arquivo frio de alta capacidade (no caso, os `28 TB` já disponíveis na conta Google Drive da manutenção).

## 3. Experiência do Usuário e Operação Offline

**Para quem usa o aplicativo Aresta Climb no celular, esta etapa é uma evolução invisível de infraestrutura:** nenhuma tela muda, nenhum endereço público muda e o formato baixado pelos celulares permanece idêntico.

**No pé da via, sem internet**, a leitura offline de croquis, mapas e previsões previamente sincronizadas continua funcionando exatamente como hoje.

Os benefícios sentidos indiretamente pelos escaladores vêm em duas frentes:

- **Mais precisão e estabilidade imediata:** o modelo europeu ECMWF IFS servido ao aplicativo passa da versão de `25 km` para a versão de **`9 km`** (quase três vezes mais fina, mantendo a correção de temperatura para a altitude real de cada pico), enquanto a remoção do gargalo de banco impede quedas na rotina climática mesmo quando o catálogo atingir 500 picos.
- **Privacidade e transparência intactas:** os pontos privados de calibração (incluindo endereços residenciais reservados para validação futura com câmeras) e as previsões do WeatherNext 3 **jamais** entram nos arquivos públicos distribuídos ao aplicativo. E, seguindo nossa regra absoluta contra dados inventados, qualquer falha em fonte externa ou no arquivamento frio é registrada explicitamente no monitoramento de erros (Sentry), sem fabricar valores nem apagar dados sem confirmação.

## 4. Fora de Escopo

Para entregar uma base limpa e começar imediatamente a acumular medições confiáveis sem inflar o escopo desta proposta, ficam deliberadamente fora desta entrega:

- **Pipeline offline de limpeza e nota de confiabilidade das estações:** a análise periódica com janelas móveis (ex.: 30 dias) para detectar pluviômetros entupidos, classificar cada estação como aprovada, em quarentena ou reprovada e eventualmente gerar relatórios de manutenção para a Defesa Civil será construída *offline* após acumulamos 15 a 30 dias de dados brutos no novo formato.
- **Umidade do solo das estações CEMADEN Acqua:** as `476` estações Acqua medem umidade do solo além de chuva, mas esse dado exige um token gratuito na API oficial PED do CEMADEN (`sws.cemaden.gov.br/PED/`). O contrato já prevê a extensão sem quebra assim que o token for emitido.
- **Câmeras meteorológicas e detecção visual de chuva:** seguem tratadas em proposta própria ([PEA-0005](https://github.com/aresta-climb/aresta_api/pull/5)); esta proposta apenas prepara o cadastro privado de pontos onde essas câmeras poderão ser associadas depois.
- **Estudo retroativo (*backfill*) de meses anteriores:** cruzar históricos de 2024–2026 do Open-Meteo, WeatherNext e INMET é um estudo exploratório opcional e totalmente *offline*, sem impacto no backend em produção.
- **Otimização do teto de escritas no bucket público acima de ~150 picos:** hoje publicamos arquivos binários e de depuração YAML por pico no bucket público; quando o catálogo crescer acima de ~150 picos, uma evolução menor tornará os arquivos YAML de depuração sob demanda para manter as escritas públicas confortavelmente dentro da cota gratuita.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** contratos exatos da versão `2` no OpenAPI, tabela de grade nativa por modelo, definição das tabelas SQL com RLS, lista inicial de estações de calibração (MG Central + Brasil), desenho dos workflows do Google Drive e do INMET e algoritmo detalhado da migração *one-off* de `v1` para `v2` estão concentrados em [anexos/PEA-0040-anexo-tecnico.md](anexos/PEA-0040-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução estrutural em `openapi/clima_dinamico.yaml` para a **versão `2` do schema do Data Lake** (arquivo histórico privado de dados brutos), substituindo o envelope monolítico diário por contratos leves de micro-arquivos imutáveis por rodada de previsão (indexados por célula de grade de cada modelo), snapshot nacional compacto do CEMADEN (todas as 27 UFs com acumulados completos), catálogo diário de pontos e células (incluindo o escopo de armazenamento por modelo nos pontos privados), observações de tempo real/PARDIG/INMET separadas por fronteira de privacidade, mini-índice de posições em bytes dos pacotes `.tar` do arquivo frio (`IndiceTarArquivoFrio`, com `SHA-256`) e metadados de controle da camada fria no Google Drive e da sincronização do INMET — com regeneração automática dos bindings em TypeScript, Python e Dart. Nenhuma alteração em `proto/dinamico.proto` nem em `openapi/clima.yaml`.

A entrega impacta apenas dois repositórios:

- **`aresta_api` (contratos canônicos):** define e gera os novos tipos da versão `2` do Data Lake em `openapi/clima_dinamico.yaml` (incluindo `IndiceTarArquivoFrio`), mantendo a compatibilidade dos contratos públicos de entrega ao aplicativo.
- **`aresta_backend` (coleta, banco quente, micro-arquivos R2, camada fria no Google Drive, INMET e migração *one-off*):** reestrutura a rotina `atualizar-dados-dinamicos` para trabalhar por grade nativa de cada modelo, grava micro-arquivos imutáveis direto no R2 Privado, migra o estado quente do Postgres para linhas granulares por célula, cria a tabela privada de pontos de calibração com acesso restrito ao servidor, adiciona os dois workflows automatizados no GitHub Actions (arquivamento diário para o Google Drive já gravando o mini-índice `.tar` desde a primeira versão e checagem diária do arquivo anual do INMET) e fornece o script único de migração dos dados `v1` já coletados.
- **`aresta_app`, `aresta_db`, `arestaclimb.com` e `fixalog`:** sem alterações.

## 6. Fluxo de Dados e Arquitetura

A arquitetura organiza os dados climáticos em **três camadas especializadas**, usando cada serviço exatamente para o que ele faz melhor e mantendo o custo em zero mesmo com 500 picos.

### Passo 1 — Separar "estado quente" (Postgres) de "Data Lake" (R2 Privado)

O termo **Data Lake** ("lago de dados") significa simplesmente o nosso arquivo histórico de dados brutos — onde despejamos tudo o que foi coletado, sem resumir nem descartar detalhes, para análise científica posterior. Esse fluxo é volumoso e imutável (nunca editamos o passado), enquanto o banco relacional (Supabase Postgres) brilha para estado pequeno e mutável.

Por isso, cortamos definitivamente o buffer histórico monolítico do Postgres:

1. **Data Lake direto no R2 Privado:** toda vez que um modelo de previsão termina uma rodada (ou a cada tick de 10 minutos de observação), a função compacta **apenas aquele pacote** em gzip e grava um micro-arquivo imutável direto no bucket privado (`v2/...`). Mesmo gravando cada rodada e cada tick de 10 minutos separadamente, somamos cerca de `13.400` escritas por mês — pouco mais de **1,3%** do limite gratuito de `1.000.000` de escritas mensais do R2 — com consumo praticamente zero de memória RAM e zero espaço histórico no Supabase.
2. **Estado quente granular no Postgres:** para montar o resumo de 5 dias no aplicativo (`dinamico.arestaclimb.com`), o orquestrador ainda precisa lembrar a última previsão dos 7 modelos públicos (já que eles não rodam no mesmo minuto). Em vez de espremer todos os picos em um único campo JSONB gigante, passamos a armazenar **uma linha pequena por par `(modelo, célula)`** em uma tabela relacional dedicada. Mesmo com 500 picos, isso ocupa cerca de `4 MB` no total (menos de 1% do banco gratuito) e cada rodada atualiza apenas as linhas daquele modelo. Os pontos privados de calibração **nunca** entram nessa tabela.

### Passo 2 — Deduplicação pela grade nativa de cada modelo (com altitude local preservada)

Cada um dos 8 modelos meteorológicos declara no registro de fontes a sua resolução espacial nativa em graus — desde **`0,09°` (~9–10 km)** no ECMWF IFS (atualizado nesta proposta de `25 km` para `9 km`), UKMO e MET Norway, passando por **`0,10°` (~11 km)** no WeatherNext 3, **`0,125°` (~13 km)** no ICON e GFS, **`0,15°` (~15 km)** no GEM, até **`0,25°` (~28 km)** no ECMWF AIFS.

Antes de chamar cada fonte, o orquestrador arredonda as coordenadas de todos os picos públicos e pontos privados de calibração pela grade própria daquele modelo. Picos próximos que caem na mesma célula geram uma única consulta externa; na montagem das previsões para o aplicativo, a temperatura e o ponto de orvalho continuam ajustados individualmente para a **altitude SRTM exata de cada pico** (gradiente atmosférico de `-0,65 °C` a cada `100 m`). Para facilitar o cruzamento *offline* e a leitura direta sem duplicar células compartilhadas, gravamos diariamente um catálogo leve que associa cada pico e ponto de calibração às suas chaves de célula em todos os 8 modelos — anotando também, nos pontos privados, se a célula de cada modelo foi armazenada no pacote público ou no de calibração.

### Passo 3 — Pontos privados de calibração, CEMADEN Brasil completo e INMET diário

- **Cadastro privado de calibração:** uma nova tabela no Supabase (acessível exclusivamente pela credencial interna do servidor, jamais exposta em repositórios públicos ou no bucket público) reúne cerca de 50 estações vivas de referência — dando atenção especial a MG Central (15 estações próximas aos nossos croquis atuais mais 3 pares colados em estações do INMET) e distribuindo o restante proporcionalmente aos grandes polos de escalada do Brasil — além de 2 a 3 endereços residenciais para futuras câmeras.
- **Segregação rigorosa de privacidade no Data Lake:** células usadas por picos públicos ficam em `v2/previsoes/` (100% livres de endereços residenciais); células exclusivas de pontos privados e o catálogo privado ficam isolados sob `v2/calibracao/`.
- **Rede CEMADEN completa (27 UFs):** a cada 10 minutos, o coletor consulta todas as 27 UFs e salva um snapshot compacto de **todas as ~3.477 estações vivas do Brasil** (~`40–60 KB` em gzip), preservando os acumulados completos (`10 min` a `96 h`) e o cadastro diário com tipo de estação (`G2`, `Acqua`, etc.). Isso libera validação cruzada *offline* contra qualquer vizinho e acumula chuva medida retroativa para os futuros 500 picos.
- **INMET histórico automático (checagem a cada 24h):** um workflow diário no GitHub Actions envia apenas uma consulta leve de cabeçalho (`HEAD`) ao arquivo anual aberto do portal do INMET (`2026.zip`, sem token). Somente quando a data de modificação muda (cerca de 1× por mês), ele baixa os ~`90 MB` e envia direto para o Google Drive, garantindo referência oficial horária de chuva, temperatura, umidade, vento, pressão e radiação solar.

### Passo 4 — Camada fria no Google Drive (`28 TB`) e comportamento *Fail-Fast*

Para que o bucket privado do R2 permaneça eternamente abaixo dos `10 GB` gratuitos (operando como uma janela quente de **14 dias**, `< 2 GB`), um workflow diário no GitHub Actions:

1. Identifica dias UTC fechados com mais de 14 dias no R2 Privado;
2. Agrupa os micro-arquivos `.json.gz` de cada dia em pacotes `.tar` limpos (sem dupla compressão, pois cada micro-arquivo interno já está comprimido em gzip), anotando a posição exata em bytes de cada membro para gerar o mini-índice leve do dia (`indice_AAAA-MM-DD.json`, `IndiceTarArquivoFrio`, ~`5–8 KB`);
3. Envia os pacotes `.tar` para a pasta dedicada no Google Drive usando a **API oficial Google Drive v3** com OAuth 2.0 pessoal (escopo mínimo `drive.file`, em modo `In Production` para o token não expirar em 7 dias, sem qualquer risco de bloqueio anti-bot e com cota oficial de `750 GB`/dia) e grava o mini-índice `indice_AAAA-MM-DD.json` tanto no Drive quanto em uma cópia leve no R2 Privado (`v2/meta/indices_frio/`), liberando leituras parciais via HTTP `Range` de apenas dezenas de quilobytes pelo futuro painel sem baixar pacotes `.tar` inteiros nem exigir *backfill*;
4. **Regra *Fail-Fast* contra perda de dados:** o workflow compara o checksum `SHA-256` devolvido pela própria API do Google Drive (`sha256Checksum`) com o hash calculado localmente antes do upload. **Apenas** após confirmação 100% idêntica de todos os pacotes `.tar` e do mini-índice do dia (no Drive e no R2) os micro-arquivos brutos daquele dia são removidos do R2 Privado. Qualquer erro de rede, token revogado ou divergência de hash aborta a remoção, mantém os dados intactos no R2 e reporta imediatamente ao **Sentry** com contexto completo.

### Passo 5 — Migração *one-off* dos dados `v1` já coletados

Para não desperdiçar nenhum dia de histórico coletado desde a `PEA-0017` e a `PEA-0035`, a implementação inclui um script único e idempotente que lê todos os arquivos diários `v1/` existentes no R2 Privado, desdobra cada rodada e observação para o novo padrão `v2/` (preservando 100% das medições e séries, marcando a origem migrada), envia uma cópia de segurança intacta do `v1/` ao Google Drive com validação de checksum e somente então remove o legado (`v1/` no R2 e a tabela obsoleta `buffer_historico_clima_diario` no Supabase).

```mermaid
flowchart TD
  PUB["Picos públicos (32 -> 500 do aresta_db)"] --> GRADE["Deduplicação por grade nativa de cada modelo (9 km a 28 km)"]
  PRIV["Pontos privados de calibração (Supabase RLS: ~50 estações + casas)"] --> GRADE
  GRADE --> ORQ["atualizar-dados-dinamicos (a cada 10 min)"]

  ORQ -->|"7 modelos públicos (120 h, 1 linha por modelo/célula)"| PG["Supabase Postgres: estado_celulas_clima (~4 MB)"]
  PG -->|"Ajuste SRTM por pico -> Protobuf 120 h"| R2PUB["R2 Público: dinamico.arestaclimb.com"]

  ORQ -->|"Micro-arquivos .json.gz imutáveis (células públicas + CEMADEN 27 UFs)"| R2PRIV["R2 Privado: janela quente de 14 dias (< 2 GB)"]
  ORQ -->|"Micro-arquivos isolados de calibração (sem exposição pública)"| R2PRIV

  R2PRIV -->|"GitHub Actions diário: pacote .tar + mini-índice + valida SHA-256"| GDRIVE["Google Drive (28 TB): arquivo frio v2 + backup v1"]
  INMET["GitHub Actions 24h: ping HEAD no portal INMET (AAAA.zip)"] -->|"Baixa só quando atualizado (~1x/mês)"| GDRIVE

  GDRIVE -->|"Leitura direta no Google Colab / DuckDB (custo zero)"| ANALISE["Análise offline: limpeza, confiabilidade e calibração dos 8 modelos"]
  ORQ -.->|"Falhas HTTP, cota, hash ou token"| SENTRY["Sentry (observabilidade Fail-Fast)"]
  GDRIVE -.->|"Falha de upload/checksum (não apaga R2)"| SENTRY
```

## 7. Alternativas Descartadas e Riscos

| Alternativa avaliada | Por que foi descartada |
| :--- | :--- |
| **Manter buffer diário JSONB no Postgres (em 1 ou 2 linhas)** | Já estourou o `statement_timeout` do Postgres com apenas 32 picos (`ARESTA-BACKEND-J`). Em 500 picos, um dia inteiro superaria tanto os `256 MB` de RAM da função quanto os `500 MB` do banco gratuito. |
| **Usar uma grade única de `0,1°` para todos os modelos** | Modelos de `25–28 km` (como GFS e AIFS) fariam consultas redundantes nas mesmas células físicas, enquanto modelos de `9 km` (como ECMWF IFS e UKMO) perderiam um pouco de granulação; declarar o passo por modelo no registro é simples e maximiza precisão e economia ao mesmo tempo. |
| **Mover também o estado quente do app para o R2 Privado** | Um arquivo monolítico de estado quente no R2 exigiria baixar, descompactar e reescrever ~`40 MB` a cada 10 min sem trava transacional; já 1 arquivo por célula geraria mais de `110.000` escritas/mês e estouro de tempo na função. Manter ~`4 MB` em linhas granulares no Postgres usa cada banco no seu ponto forte. |
| **Usar Service Account do Google para gravar no Google Drive pessoal** | Contas pessoais `@gmail.com` (incluindo planos Google One / AI Ultra de 30 TB) atribuem `0 GB` de cota a Service Accounts fora de Shared Drives corporativos, falhando com `storageQuotaExceeded`. OAuth 2.0 pessoal com `drive.file` em modo `In Production` é o caminho oficial e durável. |
| **Manter todo o histórico permanentemente no Cloudflare R2** | Com 500 picos e rede nacional CEMADEN (~`2,5–3 GB`/mês), os `10 GB` gratuitos do R2 esgotariam em poucos meses, gerando custo mensal recorrente desnecessário. |

### Principais riscos e mitigações

- **Expiração ou revogação do Refresh Token OAuth do Google Drive:** publicar o aplicativo OAuth do projeto GCP em modo `In Production` (sem necessidade de verificação de marca para uso pessoal restrito) elimina a expiração de 7 dias; se o token for revogado manualmente ou ficar 6 meses inativo, o job falha explicitamente no Sentry e **nunca remove arquivos do R2**, garantindo janela de dias para renovar o secret sem perder dados.
- **Escritas no R2 Público ao ultrapassar ~150 picos:** como o bucket público ainda gera `.binarypb` e `.yaml` por pico, monitoraremos o volume conforme o catálogo crescer e planejamos tornar o `.yaml` por pico opcional/sob demanda antes de ultrapassar 30% da cota gratuita.
- **Vazamento acidental de coordenadas residenciais:** a fronteira entre `v2/previsoes/` (células de picos públicos) e `v2/calibracao/` (pontos privados) será garantida por testes automatizados de isolamento, assim como o bloqueio estrito contra entrada de pontos privados na tabela `estado_celulas_clima` e no `dinamico.arestaclimb.com`.
- **Oscilação de alguma UF no CEMADEN ao coletar as 27 UFs:** o coletor executa com concorrência limitada e retentativa curta por UF; se 1 ou 2 UFs falharem pontualmente, as demais são arquivadas normalmente e o status parcial + UFs falhas ficam registrados em `saude_fontes` e no Sentry (sem silenciosamente fingir sucesso total).
