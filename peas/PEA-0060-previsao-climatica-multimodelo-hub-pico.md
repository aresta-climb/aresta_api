# PEA-0060: Previsão Climática Multimodelo de 5 Dias, Alertas do INMET e Comparador Compacto no Hub do Pico

- **PEA**: PEA-0060
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_api, aresta_app

## 1. Resumo

Esta proposta traz para a tela de cada pico no aplicativo Aresta Climb a previsão do tempo dos **próximos 5 dias** cruzando **7 modelos meteorológicos globais**, acompanhada dos **alertas oficiais de tempestade e vento forte do INMET** e de uma tela simples para comparar **chuva, temperatura e vento** hora a hora, ligando ou desligando cada modelo com um toque. Tudo funciona **100% sem internet** nos guias salvos no celular e fica em um cartão separado do histórico de chuva já ocorrida, para ninguém confundir o que realmente choveu com o que é previsão. Neste primeiro momento, a novidade entra junto da opção experimental de Clima nas Configurações, deixando a aba *Explorar* intocada e guardando dados mais técnicos (como índice UV e ponto de orvalho) para etapas futuras.

## 2. Problema e Motivação

Quem planeja escalar no fim de semana conhece bem a dúvida de toda quinta ou sexta-feira: você olha a previsão no celular e ela promete sol; abre outro aplicativo e aparece chuva forte às três da tarde; confere um terceiro site e o horário do vento muda todo. Em regiões de serra no Brasil, pancadas de verão variam muito de um modelo meteorológico para outro — confiar em uma fonte só costuma render viagem perdida ou desistência à toa.

Nos últimos meses, preparamos o terreno em duas frentes para resolver isso dentro do próprio Aresta. Primeiro, na [PEA-0015](PEA-0015-historico-chuva-observada-sem-open-meteo.md), arrumamos o olhar para o passado: o cartão de umidade do pico passou a mostrar apenas a chuva que **realmente caiu** nos últimos 5 dias segundo estações oficiais e radar, sem misturar chute de computador. Depois, na [PEA-0017](PEA-0017-fundacao-previsao-climatica-multimodelo.md) e na [PEA-0040](PEA-0040-datalake-climatico-escalavel-calibracao.md), colocamos no ar o motor que busca **7 modelos meteorológicos mundiais** ajustados para a altitude de cada montanha, mais os avisos oficiais do Instituto Nacional de Meteorologia (INMET).

Curiosamente, o aplicativo hoje já recebe e guarda esses pacotes de previsão no celular em segundo plano — mas **ainda não mostra nada disso na tela**. Na prática, o escalador continua precisando fechar o Aresta e abrir três sites diferentes para decidir para qual pico ir.

Ao desenhar como colocar essa previsão na mão de quem escala sem poluir o aplicativo, três escolhas deixaram tudo mais direto:

- **Começar dentro da opção experimental de Clima nas Configurações:** quem já ligou os recursos de clima em teste passa a ver o conjunto completo (o que já choveu e o que vem pela frente), nos dando retorno real de uso em campo antes de abrir para todo mundo por padrão.
- **Enxugar a tela hora a hora para apenas chuva, temperatura e vento:** nossos servidores guardam mais de dez medidas atmosféricas para estudo científico, mas jogar radiação solar, ponto de orvalho, neblina e UV de sete modelos ao mesmo tempo numa tela de celular só atrapalha. Chuva, temperatura e vento respondem direto se a parede vai molhar e se dá para escalar confortável.
- **Focar só na página do Pico, sem mexer na aba *Explorar*:** manter o mapa geral quieto evita misturar mudanças e entrega a resposta exatamente onde a pessoa já entrou para avaliar as condições da montanha.

## 3. Experiência do Usuário e Operação Offline

### O novo cartão de 5 dias na página do Pico

Para quem estiver com a chave experimental *Explorar + Clima* ligada nas Configurações, a página principal do pico passa a mostrar um **cartão próprio de Previsão dos Próximos 5 Dias**, logo abaixo do cartão atual de rocha úmida e chuva recente.

Separar em dois cartões é proposital. O cartão de cima continua respondendo *"o que já choveu de verdade nos últimos dias"*; o de baixo responde *"o que os modelos preveem daqui para frente"*. Assim fica impossível confundir chuva medida no chão com previsão.

Batendo o olho nesse novo cartão, o escalador vê três coisas:

- **Aviso oficial do INMET quando houver perigo ativo na região da montanha:** se o pico estiver dentro de uma área com alerta oficial vigente (*Perigo Potencial*, *Perigo* ou *Grande Perigo*), uma faixa destacada avisa na hora o nível e o motivo (como tempestade ou ventania). Se o tempo estiver tranquilo, nenhuma faixa vazia ocupa espaço.
- **Resumo dos próximos 5 dias:** cinco colunas simples (de hoje até quatro dias à frente) mostrando **quantos dos 7 modelos preveem chuva** naquele dia (por exemplo, *"5 de 7 modelos indicam chuva"*), a faixa de volume esperado entre o modelo mais otimista e o mais pessimista, e a mínima e máxima de temperatura lá na altitude do pico.
- **Horário da última atualização:** para a pessoa sempre saber quão fresca é aquela leitura.

### A tela hora a hora comparando os 7 modelos

Ao tocar nesse cartão de 5 dias, abre uma página dedicada — com botão visível de voltar no topo (importante no iPhone, que não tem botão físico de voltar) e funcionamento normal do gesto Voltar no Android:

- **Explicação completa do alerta oficial:** quando houver aviso ativo do INMET para o pico, um quadro no topo permite abrir o horário de início e fim, o texto oficial e os cuidados recomendados.
- **Escolha do dia e botões para ligar ou desligar modelos:** o escalador alterna entre os 5 dias e pode tocar no nome de cada um dos **7 modelos** (como o europeu, o norte-americano, o alemão, o britânico, o canadense e o norueguês) para esconder ou destacar quem quiser. Como os sete já estão salvos no aparelho, a tela responde na mesma hora.
- **Três blocos visuais fáceis de ler:**
  1. **Chuva hora a hora:** mostra em que turno do dia os modelos concordam que vai chover ou abrir sol, indicando o volume em milímetros e a chance de chuva (nos modelos que informam essa porcentagem);
  2. **Temperatura:** a curva ao longo do dia já corrigida para a altitude daquela serra, ajudando a escolher entre fugir do sol ou buscar aderência;
  3. **Vento e rajadas:** velocidade em quilômetros por hora, rajadas mais fortes e direção do vento para quem vai entrar em parede alta ou cume exposto.

Toda a tela já nasce traduzida nos **9 idiomas do aplicativo**, incluindo leitura espelhada da direita para a esquerda em árabe.

### Na base da via: 100% sem internet e sem inventar números

- **Funciona offline nos picos baixados:** sempre que o celular tem internet, o aplicativo já atualiza sozinho a previsão detalhada dos guias salvos para uso offline. Quando você chega na serra sem sinal nenhum, tanto o resumo de 5 dias quanto o comparador hora a hora abrem na hora.
- **Consulta rápida em picos não baixados:** se você estiver em casa com internet olhando um pico que não salvou no celular, o resumo de 5 dias aparece na hora e os detalhes horários (um arquivo minúsculo, mais leve que um ícone) são baixados no toque e guardados para consulta.
- **Aviso claro quando a previsão salva ficou velha:** previsão do tempo perde validade rápido. Se você ficar mais de 24 horas acampado sem sinal, o topo da tela avisa com destaque há quanto tempo aquela previsão foi baixada e esconde as horas que já ficaram para trás, sem nunca inventar dias novos.
- **Zero números inventados:** se algum dos 7 modelos sair do ar naquele dia ou não fornecer um dado específico (alguns modelos não calculam chance percentual de chuva ou rajada, por exemplo), aquela linha mostra claramente um traço de indisponível — **nunca** `0 mm` ou `0 km/h` falsos. E, se você estiver sem sinal e tentar abrir os detalhes horários de um pico que nunca consultou antes, a tela avisa de forma simples que aquele pacote não está salvo no aparelho.

## 4. Fora de Escopo

- **Liberar fora da opção experimental de Clima agora:** manteremos o recurso sob a chave *Explorar + Clima (Beta)* nas Configurações até validarmos a leitura do novo cartão e do comparador com escaladores em campo.
- **Medidas secundárias na tela (índice UV, ponto de orvalho, umidade do ar, radiação solar e neblina):** continuam guardadas nos bastidores para pesquisa futura, mas ficam fora desta versão para a tela caber limpa em qualquer celular.
- **Filtros de tempo bom ou selos na aba *Explorar* e na tela *Início*:** nenhuma outra aba muda nesta entrega.
- **Dar peso maior para um modelo específico:** enquanto nosso estudo histórico ainda está acumulando meses de comparação entre previsão e chuva real, todos os 7 modelos aparecem com o mesmo peso.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** nomes exatos das estruturas binárias consumidas, regras matemáticas de fuso e dados ausentes, organização interna de telas e plano completo de testes automatizados estão em [anexos/PEA-0060-anexo-tecnico.md](anexos/PEA-0060-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (não cria nem altera formatos de comunicação entre sistemas; o aplicativo passa apenas a exibir os pacotes de previsão e alertas que nossos servidores já publicam todos os dias desde a `PEA-0017`).

Apenas dois repositórios entram nesta entrega:

- **`aresta_api` (registro da proposta):** guarda este documento e seu anexo técnico.
- **`aresta_app` (aplicativo móvel):** ganha a lógica que organiza as séries horárias dos 7 modelos para a tela, o novo cartão de 5 dias na página do Pico (respeitando a chave experimental de Clima), a nova página do comparador horário integrada à navegação do aplicativo e os textos traduzidos nos 9 idiomas.
- **Demais repositórios (`aresta_backend`, `aresta_db`, `arestaclimb.com` e `fixalog`):** não precisam de nenhuma alteração.

## 6. Fluxo de Dados e Arquitetura

Como o servidor já coleta os 7 modelos e o aplicativo já sabe baixar e conferir a integridade desses arquivos, o trabalho de engenharia no celular resume-se a quatro cuidados para manter tudo rápido e confiável.

### Passo 1 — Aproveitar o que já chega de graça no celular

O aplicativo já trabalha com dois arquivos leves vindos do nosso servidor de distribuição rápida na nuvem:

1. **Um resumo geral de todos os picos**, que já fica carregado na memória assim que o aplicativo abre. É dele que tiramos instantaneamente o aviso máximo do INMET e o resumo de 5 dias ao abrir a página do pico, sem esperar internet.
2. **Um pacote horário individual por pico**, que já fica salvo na memória interna do celular para todos os guias baixados offline (e é buscado sob demanda nos picos visitados apenas online).

### Passo 2 — Tela lisa mesmo em celulares mais simples

O pacote detalhado traz 120 horas seguidas de dados para cada um dos 7 modelos. Para que a rolagem e os toques nos botões de modelos nunca deem engasgos na tela:

- A leitura e a verificação do arquivo comprimido continuam acontecendo em segundo plano, fora da fila principal que desenha a interface;
- Antes de entregar os dados para os gráficos, um organizador leve agrupa as horas pelo dia local da montanha, separa rigorosamente valores ausentes de valores iguais a zero e calcula a faixa entre os modelos ativos em menos de um milésimo de segundo;
- Os componentes visuais ficam responsáveis apenas por desenhar o que já veio pronto, mantendo folga tranquila dentro do limite de meio quadro por atualização de tela.

### Passo 3 — Navegação natural e suporte aos 9 idiomas

A nova página do comparador entra como filha direta da página do Pico na árvore de navegação do aplicativo. Na prática, isso significa que ao voltar do comparador o escalador encontra a página do pico exatamente na altura em que deixou, tanto usando o botão físico do Android quanto o botão de voltar no topo da tela no iPhone, com alinhamentos adaptados inclusive para idiomas lidos da direita para a esquerda.

### Passo 4 — Nenhum erro escondido por baixo do tapete

Se um pacote baixado vier corrompido, com código de pico trocado ou sofrer falha inesperada de servidor, o aplicativo nunca esconde o problema mostrando um gráfico todo zerado: ele avisa imediatamente nosso painel de monitoramento de erros (Sentry) com todos os detalhes técnicos e mostra na tela uma opção clara para tentar atualizar de novo. Já quando a pessoa está simplesmente sem sinal na rocha tentando abrir um pico que nunca baixou, o aplicativo trata isso como falta normal de conexão — informando o usuário sem disparar alarme falso para a equipe.

```mermaid
flowchart TD
    Chave["Opção Explorar + Clima (Beta) ativa nas Configurações"] --> PaginaPico["Página do Pico"]
    ResumoLocal["Resumo geral já salvo no celular"] --> Cartao5Dias["Cartão de 5 Dias + Destaque de Alerta INMET"]
    Cartao5Dias --> PaginaPico

    PaginaPico -->|"Toque no cartão"| Comparador["Página do Comparador Hora a Hora"]
    Comparador --> BuscaPacote["Lê pacote detalhado do pico (do celular offline ou da nuvem)"]

    BuscaPacote -->|"Leitura em segundo plano"| Organizador["Separa horas do dia e filtra modelos ligados (sem trocar falta de dado por zero)"]
    Organizador --> Graficos["Blocos enxutos: Chuva, Temperatura e Vento (nos 9 idiomas)"]

    BuscaPacote -.->|"Arquivo corrompido ou falha inesperada"| PainelErros["Aviso automático no Sentry + mensagem clara na tela"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Juntar os 5 dias passados e os 5 dias futuros em um gráfico único de 10 dias:** parecia economizar espaço, mas misturaria duas coisas de naturezas opostas — água que realmente caiu num pluviômetro oficial e simulação matemática do futuro. Manter dois cartões vizinhos e claramente nomeados preserva a confiança no dado.
- **Mostrar todas as 13 medidas meteorológicas já na primeira versão:** encher a tela com abas de radiação solar, ponto de orvalho, UV de céu limpo e fração de nuvens deixaria a consulta lenta e confusa para 95% das decisões de escalada. Começar com chuva, temperatura e vento resolve o essencial com clareza.
- **Abrir a previsão para todos os usuários enquanto o cartão de rocha úmida continua em teste:** deixaria a página do pico incoerente para quem está com o modo Beta desligado (mostrando se vai chover amanhã, mas escondendo se choveu ontem). Vale validar os dois juntos e depois liberar o pacote completo de uma vez.
- **Colocar filtros de "picos sem chuva no fim de semana" na aba *Explorar* agora:** misturaria uma entrega simples na página do pico com as regras do Globo 3D, aumentando muito o tamanho da mudança.

### Riscos mapeados e como protegemos o projeto

- **Escalador na rocha olhar uma previsão salva há três dias achando que é de hoje:** mostramos sempre a data e a hora em que a previsão foi gerada, destacamos um aviso visível quando ela passa de 24 horas sem atualização e escondemos automaticamente horas que já ficaram no passado.
- **Modelo que não informa rajada ou chance de chuva puxar o gráfico para zero:** tratamos dado não informado como espaço ausente do começo ao fim, garantindo com testes automáticos que nenhum modelo incompleto faça parecer que não há vento ou chuva.
- **Textos cortados em celulares pequenos ou idiomas mais longos (como alemão e árabe):** desenhamos os blocos sem larguras travadas e validamos a tela nos 9 idiomas e em telas estreitas antes de publicar.
