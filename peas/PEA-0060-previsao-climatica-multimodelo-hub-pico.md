# PEA-0060: Previsão Climática Multimodelo de 5 Dias, Alertas do INMET e Comparador Compacto no Hub do Pico

- **PEA**: PEA-0060
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_api, aresta_app

## 1. Resumo

Esta proposta entrega no Hub do Pico do aplicativo Aresta Climb a experiência visual prometida pela nossa fundação climática: um **cartão de previsão para os próximos 5 dias** baseado no consenso de **7 modelos meteorológicos globais**, destaque imediato para **alertas oficiais de tempo severo do INMET** e uma **página dedicada de comparação hora a hora enxuta** focada apenas nas três variáveis que decidem um dia de escalada — **chuva, temperatura e vento** — com opção de ligar ou desligar cada modelo na hora. Tudo funciona **100% offline** nos picos salvos no aparelho, mantém separação visual rigorosa entre chuva já ocorrida no passado e previsão futura, e permanece protegido sob a chave experimental *Explorar + Clima (Beta)* nas Configurações, deixando filtros na aba *Explorar* e variáveis secundárias (como ponto de orvalho, UV e radiação solar) para evoluções seguintes.

## 2. Problema e Motivação

Antes de viajar para escalar no fim de semana, quase todo escalador brasileiro passa pelo mesmo ritual: abre um aplicativo de tempo que mostra sol o dia todo, confere outro site que aponta pancada forte às 15h e consulta um terceiro que muda completamente o horário do vento e da chuva. Em regiões serranas tropicais, modelos meteorológicos diferentes divergem com frequência — e olhar apenas uma fonte isolada dá uma falsa sensação de certeza.

Nas etapas anteriores do projeto, resolvemos duas metades fundamentais desse problema. Primeiro, com a [PEA-0015](PEA-0015-historico-chuva-observada-sem-open-meteo.md), limpamos o olhar para o passado: o cartão de condição hídrica do pico passou a mostrar exclusivamente a chuva **realmente medida** nos últimos 5 dias por pluviômetros oficiais e radar, sem misturar estimativas de computador. Em seguida, com a [PEA-0017](PEA-0017-fundacao-previsao-climatica-multimodelo.md) e a [PEA-0040](PEA-0040-datalake-climatico-escalavel-calibracao.md), colocamos no ar o motor que coleta **7 modelos globais independentes** (ajustados para a altitude real de cada montanha) mais os **avisos oficiais de perigo do INMET**, entregando arquivos binários ultraleves direto ao celular sem custo de tráfego.

Faltava, porém, o último passo — justamente o que chega às mãos de quem vai escalar. Hoje o aplicativo já baixa, valida e guarda esses pacotes de previsão no armazenamento offline do celular, mas **nenhuma tela os exibe**: o escalador continua precisando sair do Aresta e abrir vários sites externos para planejar a ida ao pico.

Ao desenhar como essa informação deve entrar no aplicativo agora, três escolhas práticas deixam a entrega muito mais limpa e útil no celular:

1. **Manter sob a chave *Explorar + Clima (Beta)* por enquanto:** quem já ativou os recursos climáticos nas Configurações passa a testar o conjunto completo (passado medido + futuro previsto) em campo, permitindo refinar a leitura visual antes de ligar por padrão para toda a base.
2. **Focar o comparador horário apenas em chuva, temperatura e vento:** embora o servidor colete mais de dez variáveis científicas para pesquisa futura, empilhar ponto de orvalho, índice UV, radiação solar e neblina de 7 modelos simultâneos em uma tela de celular gera poluição visual. Chuva, temperatura e vento respondem diretamente se a rocha vai molhar e qual será o conforto térmico na parede.
3. **Concentrar 100% no Hub do Pico sem mexer na aba *Explorar*:** manter a aba *Explorar* intocada evita escopo cruzado com o Globo 3D e entrega valor imediato exatamente onde o escalador avalia as condições da montanha escolhida.

## 3. Experiência do Usuário e Operação Offline

### Cartão de 5 dias e avisos do INMET no Hub do Pico (sob a chave Beta)

Para quem estiver com a opção experimental *Explorar + Clima* ativa nas Configurações, o Hub do Pico passa a exibir — logo abaixo do cartão atual de condição hídrica e chuva observada — um **novo cartão independente de Previsão para os Próximos 5 Dias**.

Manter dois cartões separados é intencional: o primeiro responde *"o que já choveu de verdade nos últimos 5 dias"* (medição física), enquanto o segundo responde *"o que os modelos projetam para os próximos 5 dias"* (simulação numérica), sem jamais misturar passado medido com previsão.

Dentro desse novo cartão, o escalador enxerga de relance:

- **Faixa de alerta oficial do INMET (quando houver aviso ativo para a montanha):** se a coordenada do pico estiver dentro de um polígono oficial vigente (*Perigo Potencial*, *Perigo* ou *Grande Perigo*), um destaque colorido no topo do cartão mostra o nível e o tipo do evento (como tempestade ou ventos costeiros). Quando não há aviso ativo, nenhum banner vazio ocupa espaço.
- **Resumo diário de consenso dos 5 dias:** cinco colunas compactas (de hoje aos próximos quatro dias, no fuso horário do pico) indicando **quantos modelos apontam chuva significativa** no dia (por exemplo, `5/7` modelos com pelo menos `1 mm` previsto), o volume central e a faixa entre o modelo mais seco e o mais chuvoso, além da temperatura mínima e máxima previstas para a altitude do pico.
- **Carimbo transparente de atualização:** data e horário da última sincronização daquela previsão.

### Página dedicada do Comparador Compacto (7 Modelos, Hora a Hora)

Ao tocar no cartão de previsão no Hub do Pico, o aplicativo abre uma página própria na árvore de navegação — com cabeçalho claro, botão explícito de voltar no topo (essencial no iOS) e suporte total ao gesto/botão Voltar do sistema:

- **Detalhes completos do alerta INMET:** se houver um ou mais avisos oficiais ativos para o pico, um quadro expansível no topo apresenta o período de vigência, a descrição oficial e os riscos listados pelo instituto.
- **Seletor de dia e filtro rápido dos 7 modelos:** o escalador escolhe qualquer um dos 5 dias e pode tocar nas pílulas dos **7 modelos** (*ECMWF IFS 9 km*, *ECMWF AIFS*, *GFS*, *ICON*, *UKMO*, *GEM* e *MET Norway*) para isolar um modelo específico ou comparar apenas seus favoritos. Como os dados dos 7 modelos já estão no celular, ligar ou desligar um modelo atualiza a tela instantaneamente, mesmo em modo avião.
- **Comparação horária enxuta nas 3 variáveis essenciais:**
  1. **Chuva (`mm/h` e probabilidade `%`):** mostra em quais janelas do dia os modelos convergem para tempo seco ou pancadas de chuva, exibindo a faixa entre modelos e os valores individuais (omitindo a probabilidade nos modelos que não fornecem esse campo, sem fingir `0%`);
  2. **Temperatura (`°C`):** curva horária ajustada à altitude real do pico para escolher o melhor turno de sombra ou aderência;
  3. **Vento (`km/h`, rajadas e direção):** evolução horária da velocidade do vento, rajadas e rumo predominante para avaliar exposição em paredes altas ou cumes.

Todos os textos, unidades, abreviações de dias da semana e direções cardeais funcionam nativamente nos **9 idiomas suportados pelo aplicativo**, incluindo espelhamento completo para leitura da direita para a esquerda em árabe.

### No pé da via: 100% offline e zero dados inventados

- **Picos salvos offline:** sempre que o aplicativo sincroniza com internet, o pacote detalhado de 120 horas dos picos baixados já é atualizado automaticamente em segundo plano quando muda no servidor. Na base da via sem sinal nenhum, tanto o cartão de 5 dias quanto o comparador horário dos 7 modelos abrem na hora a partir do armazenamento local.
- **Picos consultados apenas online:** ao abrir o Hub de um pico não baixado enquanto conectado, o resumo de 5 dias aparece imediatamente (pois já vem no índice global leve) e o pacote horário detalhado (~`8–12 KB`) é baixado sob demanda ao abrir o comparador, ficando salvo em cache local.
- **Aviso honesto de previsão antiga:** previsões envelhecem com o passar dos dias. Se o escalador estiver offline há mais de 24 horas sem atualizar o pacote, o cabeçalho destaca visualmente a idade da rodada (*"Previsão salva há 2 dias — conecte-se para atualizar"*) e oculta horas que já ficaram no passado, sem esticar nem extrapolar dias futuros inexistentes.
- **Regra absoluta de zero dados inventados:** se algum modelo estiver temporariamente sem coleta ou não fornecer um subcampo (como probabilidade de chuva ou rajada em determinada fonte), o aplicativo exibe traço/indisponibilidade explícita naquela linha — **jamais** convertendo ausência em `0,0 mm`, `0 °C` ou `0 km/h`. E, se a pessoa estiver sem internet e tentar abrir o comparador detalhado de um pico que nunca foi sincronizado no aparelho, a tela informa claramente que a previsão detalhada não está disponível offline, sem travar nem mostrar gráficos vazios enganosos.

## 4. Fora de Escopo

Para manter a interface leve, rápida de validar em campo e fiel ao escopo combinado, ficam deliberadamente fora desta proposta:

- **Exibição fora da chave *Explorar + Clima (Beta)*:** a graduação da camada climática para todos os usuários por padrão acontecerá em etapa própria após validarmos o uso real do novo cartão e do comparador.
- **Variáveis atmosféricas secundárias na interface (ponto de orvalho, umidade relativa, índice UV, radiação solar e fração de neblina):** continuam preservadas no arquivo binário e no Data Lake para pesquisa, mas não entram nesta tela compacta para preservar legibilidade imediata em qualquer tamanho de celular.
- **Selos de previsão, filtros por tempo seco ou qualquer alteração na aba *Explorar* e na tela *Início*:** a aba *Explorar* permanece 100% inalterada nesta proposta.
- **Pesos diferentes entre modelos, notas de precisão por pico ou exibição pública do *WeatherNext 3*:** os 7 modelos públicos operam com peso visual idêntico até que o estudo estatístico de calibração (`PEA-0040`) acumule histórico suficiente e a licença pública de exibição do modelo experimental seja aplicável.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** contratos consumidos de `dinamico.proto`, regras matemáticas de projeção colunar e tratamento de `NaN`, estrutura de ViewModels/nós da árvore de navegação e invariantes de performance e testes estão detalhados em [anexos/PEA-0060-anexo-tecnico.md](anexos/PEA-0060-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum contrato novo ou alterado em `proto/`, `sql/` ou `openapi/` — esta proposta apenas registra a PEA em `peas/` e consome integralmente os artefatos binários e rotas de borda já padronizados e compilados pela `PEA-0017` (`proto/dinamico.proto` e `openapi/clima_dinamico.yaml`).

Apenas dois repositórios participam desta entrega:

- **`aresta_api` (documentação de governança):** registra esta PEA e seu anexo técnico, mantendo intactos os contratos binários e HTTP que já servem os 7 modelos e os alertas do INMET em produção.
- **`aresta_app` (projeção, ViewModels, navegação em árvore e interface Dumb UI):**
  - Conecta a leitura já existente do índice dinâmico global e do pacote `previsao.binarypb` por pico a modelos de apresentação imutáveis e ViewModels dedicados;
  - Adiciona o cartão de resumo de 5 dias e alerta do INMET no Hub do Pico (respeitando a preferência reativa `ControladorExploracaoClimaBeta`);
  - Registra um novo nó dedicado na árvore de navegação do aplicativo para a página do Comparador Horário Compacto dos 7 modelos;
  - Inclui as chaves de tradução nos 9 idiomas oficiais gerenciados pelo `slang`, com testes comportamentais 1:1 e 100% de cobertura LCOV.
- **`aresta_backend`, `aresta_db`, `arestaclimb.com` e `fixalog`:** sem alterações.

## 6. Fluxo de Dados e Arquitetura

Como toda a coleta no servidor e a distribuição em borda (`dinamico.arestaclimb.com`) já operam em produção, a arquitetura no aplicativo concentra-se em transformar séries binárias brutas em uma interface instantânea, previsível e à prova de falhas silenciosas.

### Passo 1 — Reaproveitamento integral do cache offline em 4 camadas

O aplicativo já sincroniza dois níveis complementares de dados climáticos sem onerar o banco principal:

1. **Resumo imediato via índice global:** ao abrir o Hub de qualquer pico, o `PicoViewModel` consulta em memória o resumo dinâmico daquele pico já decodificado do índice global (`v1/indice.binarypb`), obtendo sem nenhuma espera de rede o nível máximo de alerta do INMET e os 5 dias de consenso (`modelos_com_chuva`, `total_modelos`, volumes mínimo/mediano/máximo e temperaturas mínima/máxima).
2. **Séries horárias em 4 camadas para o comparador:** ao abrir a página detalhada do comparador, o ViewModel solicita `SyncDinamicoService.obterPrevisaoPico(picoId)`, que já resolve automaticamente memória → validação de `checksum_sha256` contra o índice → arquivo local persistido em disco (pré-baixado nos croquis offline) → download sob demanda em borda com decodificação binária em segundo plano (`Isolate.run`).

### Passo 2 — Projeção limpa fora da pintura de quadros (orçamento de meio frame `< 4 ms`)

O arquivo detalhado do pico guarda até 7 séries de 120 horas em UTC, onde vetores vazios significam *"modelo não fornece esta variável"* e valores `NaN` IEEE-754 significam *"ausência pontual naquela hora"*.

Para garantir rolagem e troca de filtros a 120 quadros por segundo sem jamais exceder meio frame no Isolate principal:

- A desserialização e validação estrutural do Protobuf continuam rodando exclusivamente em `Isolate.run` (`DecodificadorPrevisaoDinamica`);
- Um projetor puro e determinístico alinha os carimbos horários UTC dos 7 modelos para o dia civil selecionado, descarta valores `NaN` sem nunca convertê-los em `0.0` e pré-calcula em uma única passagem linear (`O(M × H)`, com `7 × 24 = 168` pontos por dia — frações de milissegundo) as faixas horárias de chuva, temperatura e vento apenas para o conjunto de modelos ativos;
- Os widgets gráficos (`CustomPainter` / cartões horários) são **100% Dumb UI**: recebem estruturas imutáveis prontas para desenhar, sem fazer parsing de datas, ordenações ou cálculos estatísticos dentro de `build()` ou `paint()`.

### Passo 3 — Navegação em árvore, ergonomia multiplataforma e 9 idiomas (RTL)

Em vez de empilhar rotas imperativas soltas sobre o Hub do Pico, a tela detalhada entra como um nó filho formal do pico na árvore canônica de navegação (`PrevisaoClimaPicoNode` sob `PicoNode`), preservando o estado do Hub ao voltar, suportando o botão Voltar nativo do Android e exibindo botão explícito de retorno na barra superior para iOS (`PEA-0029`). Todos os espaçamentos e alinhamentos usam equivalentes direcionais (`*Directional`) e estilos de texto sem `letterSpacing > 0`, garantindo paridade nos 9 idiomas e em layout RTL (`PEA-0023`).

### Passo 4 — Filosofia *Fail-Fast* e observabilidade obrigatória no Sentry

- **Falhas reais nunca são engolidas:** se `obterPrevisaoPico` encontrar binário corrompido, `pico_id` divergente, timestamp inválido ou erro HTTP inesperado (não-offline), o erro é reportado imediatamente via `AppLogger` (`logError` / `logFalhaSyncOuDownload`) com `StackTrace` completo ao Sentry, e o ViewModel expõe estado explícito de erro recuperável com botão *"Tentar novamente"* — sendo proibido `catch (_) {}` ou exibição silenciosa de gráficos zerados.
- **Ausência legítima vs. defeito:** ausência de conexão ao consultar pela primeira vez um pico nunca salvo offline é um estado esperado de conectividade (exibido com mensagem clara de indisponibilidade offline, sem poluir o Sentry com falso crash).

```mermaid
flowchart TD
    Flag["Chave Explorar + Clima Beta ativa (ControladorExploracaoClimaBeta)"] --> Hub["Hub do Pico (PicoDetailsPage)"]
    Indice["Índice Dinâmico em RAM / Disco (v1/indice.binarypb)"] --> ResumoVM["Projeção do Cartão de 5 Dias + Alerta INMET"]
    ResumoVM --> Hub

    Hub -->|"Toque no cartão de previsão"| Nav["Árvore AppNav: PrevisaoClimaPicoNode"]
    Nav --> CompVM["PrevisaoClimaPicoViewModel"]

    CompVM -->|"4 camadas: RAM -> SHA-256 Disco -> Borda R2"| Sync["SyncDinamicoService.obterPrevisaoPico"]
    Sync -->|"Decodificação Fail-Fast fora da UI (Isolate.run)"| Proto["PrevisaoPicoDetalhada (7 modelos x 120 h)"]

    Proto --> Projetor["Projetor Horário Compacto (Chuva, Temperatura e Vento sem NaN->0)"]
    Filtros["Seleção de Dia (1..5) + Pílulas dos 7 Modelos"] --> Projetor
    Projetor --> Tela["Tela Comparadora Dumb UI (9 idiomas + RTL)"]

    Sync -.->|"Corrupção binária, hash divergente ou erro HTTP"| Sentry["AppLogger -> Sentry (com StackTrace)"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Juntar as barras dos últimos 5 dias observados com os próximos 5 dias previstos em um único gráfico contínuo de 10 dias:** embora pareça compacto, borra a fronteira fundamental estabelecida na `PEA-0015` entre dado físico medido no chão e simulação numérica de modelo. Manter dois cartões irmãos mas visualmente distintos evita que o escalador confunda previsão com chuva que realmente caiu.
- **Exibir todas as 13 variáveis meteorológicas coletadas já na primeira versão da tela comparadora:** incluir ponto de orvalho, radiação solar em `W/m²`, índice UV em céu limpo e fração de neblina multiplica abas e legendas para informações raramente consultadas na decisão rápida de escalada. Começar com **chuva, temperatura e vento** mantém a tela limpa e direta.
- **Liberar o cartão de previsão imediatamente fora da chave Beta enquanto a condição hídrica ainda está em Beta:** criaria uma experiência partida no Hub do Pico (mostrando previsão futura sem mostrar a condição atual de umidade da rocha para quem está com a chave desligada). Manter ambos sob a mesma chave Beta garante coerência até a graduação conjunta.
- **Incluir filtros climáticos e selos na aba *Explorar* nesta mesma entrega:** acoplaria uma entrega enxuta de visualização no Hub do Pico às regras de filtragem e marcadores do Globo 3D, atrasando o lançamento e dificultando revisões atômicas.

### Riscos mapeados e como protegemos o projeto

- **Escalador offline na montanha consultar uma previsão baixada há vários dias achando que é atual:** exibimos sempre a data e hora exatas da geração do pacote, destacamos um aviso âmbar de dados desatualizados quando o pacote tiver mais de 24 horas e ocultamos janelas horárias que já ficaram no passado segundo o relógio do aparelho (injetável nos testes).
- **Confusão entre variável ausente (`NaN` / vetor vazio) e valor zero (`0,0 mm` ou `0 km/h`):** o projetor trata vetores vazios e `NaN` IEEE-754 como `null` tipado do início ao fim, com testes unitários dedicados garantindo que nenhum modelo sem cobertura de rajada ou probabilidade puxe a faixa visual para zero.
- **Quebra de layout ou truncamento em telas estreitas (`320 px`) e idiomas longos ou RTL (alemão, árabe, japonês):** o comparador usa cartões/gráficos responsivos sem larguras fixas frágeis, validados por testes de widget multilocale e smoke de overflow antes da abertura do PR de implementação.
