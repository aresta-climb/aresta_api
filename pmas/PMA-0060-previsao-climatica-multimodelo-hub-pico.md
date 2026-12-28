# PMA-0060: Previsão Climática Multimodelo de 5 Dias, Alertas do INMET e Comparador Compacto no Hub do Pico

- **PMA**: PMA-0060
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_api, aresta_app

## 1. Resumo

Esta proposta traz para a tela de cada pico no aplicativo Aresta Climb a previsão do tempo dos **próximos 5 dias** cruzando **7 modelos meteorológicos globais**, acompanhada dos **alertas oficiais de tempestade e vento forte do INMET** e de uma tela simples para comparar **chuva, temperatura e vento** hora a hora, ligando ou desligando cada modelo com um toque. Tudo funciona **100% sem internet** nos guias salvos no celular e fica em um cartão separado do histórico de chuva já ocorrida, para ninguém confundir o que realmente choveu com o que é previsão. Neste primeiro momento, a novidade entra junto da opção experimental de Clima nas Configurações, deixando a aba *Explorar* intocada e guardando dados mais técnicos (como índice UV e ponto de orvalho) para etapas futuras.

## 2. Problema e Motivação

Quem planeja escalar no fim de semana conhece bem a dúvida de toda quinta ou sexta-feira: você olha a previsão no celular e ela promete sol; abre outro aplicativo e aparece chuva forte às três da tarde; confere um terceiro site e o horário do vento muda todo. Em regiões de serra no Brasil, pancadas de verão variam muito de um modelo meteorológico para outro — confiar em uma fonte só costuma render viagem perdida ou desistência à toa.

Nos últimos meses, preparamos o terreno em duas frentes para resolver isso dentro do próprio Aresta. Primeiro, na [PMA-0015](PMA-0015-historico-chuva-observada-sem-open-meteo.md), arrumamos o olhar para o passado: o cartão de umidade do pico passou a mostrar apenas a chuva que **realmente caiu** nos últimos 5 dias segundo estações oficiais e radar, sem misturar chute de computador. Depois, na [PMA-0017](PMA-0017-fundacao-previsao-climatica-multimodelo.md) e na [PMA-0040](PMA-0040-datalake-climatico-escalavel-calibracao.md), colocamos no ar o motor que busca **7 modelos meteorológicos mundiais** ajustados para a altitude de cada montanha, mais os avisos oficiais do Instituto Nacional de Meteorologia (INMET).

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

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0060-anexo-tecnico.md](anexos/PMA-0060-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

Como o servidor já coleta diariamente os 7 modelos e o aplicativo já sabe baixar e conferir a integridade desses pacotes binários em Protobuf, todo o trabalho acontece dentro do próprio aplicativo em Flutter, aproveitando o que já chega sem custo extra de rede.

O aplicativo consome dois arquivos leves vindos do nosso servidor de distribuição rápida: um resumo geral de todos os picos já carregado na abertura — de onde saem na hora o aviso máximo do INMET e os 5 dias de consenso no cartão da página do pico — e um pacote horário individual por pico, sincronizado automaticamente para guias baixados e buscado sob demanda nos picos abertos apenas online.

Cada pacote detalhado reúne 120 horas de leitura para até 7 modelos. A leitura e a decodificação binária seguem acontecendo fora da fila principal de interface (em Isolates do Flutter), e uma camada leve de projeção agrupa as horas no dia local da montanha, calcula a direção média do vento de forma vetorial (para que ventos próximos ao norte não caiam no sul por média simples) e trata valores ausentes rigorosamente como vazios — jamais como zero. Assim, ao ligar ou desligar qualquer modelo, o comparador redesenha na hora sem engasgos.

A página do comparador entra como filha direta da página do Pico na árvore de navegação do aplicativo, preservando a altura de rolagem ao voltar tanto no Android quanto no iPhone, com todos os textos gerados pelo `slang` nos 9 idiomas (inclusive leitura da direita para a esquerda em Árabe). Por fim, distinguimos com clareza uma falta normal de sinal na montanha (que apenas avisa que o pacote não está salvo offline) de um arquivo corrompido ou erro inesperado do servidor (que avisa o monitoramento e oferece nova tentativa sem exibir gráficos zerados).

```mermaid
flowchart TD
    Flag["Chave Explorar + Clima (Beta)\nativa nas Configurações"] --> Pico["Página do Pico\n(Cartão de 5 dias + alerta INMET)"]
    Indice["Resumo geral Protobuf\njá sincronizado no aparelho"] --> Pico
    Pico -->|"Toque no cartão"| Comp["Página do Comparador\n(filha na navegação em árvore)"]
    Comp --> Pacote["Pacote horário do pico\n(offline local ou sob demanda)"]
    Pacote -->|"Decodificado em Isolate"| Proj["Organizador por dia e modelos ativos\n(ausência nunca vira zero)"]
    Proj --> Tela["Blocos de Chuva, Temperatura e Vento\nnos 9 idiomas via slang"]
```

## 6. Decisões, Alternativas e Riscos

### Alternativas avaliadas e descartadas

- **Juntar os 5 dias passados e os 5 dias futuros em um gráfico único de 10 dias**: parecia economizar espaço, mas misturaria duas coisas de naturezas opostas — chuva que realmente caiu num pluviômetro oficial e simulação matemática do futuro. Manter dois cartões vizinhos e claramente nomeados preserva a confiança no dado.
- **Mostrar todas as 13 medidas meteorológicas já na primeira versão**: encher a tela com radiação solar, ponto de orvalho, UV e fração de nuvens deixaria a consulta lenta e confusa para quase todas as decisões de escalada. Começar por chuva, temperatura e vento resolve o essencial com clareza.
- **Abrir a previsão para todos os usuários enquanto o cartão de rocha úmida continua em teste**: deixaria a página do pico incoerente para quem está com o modo Beta desligado (mostrando se vai chover amanhã, mas escondendo se choveu ontem). Validamos os dois juntos para liberar o pacote completo de uma vez.
- **Colocar filtros de tempo bom na aba *Explorar* agora**: misturaria uma entrega focada na página do pico com as regras do Globo 3D, aumentando desnecessariamente o escopo da mudança.

### Riscos mapeados e proteções

- **Escalador na rocha olhar uma previsão salva há vários dias achando que é de hoje**: mostramos sempre a data e a hora em que o pacote foi gerado, destacamos um aviso visível quando passa de 24 horas sem atualização e escondemos automaticamente as horas que já ficaram para trás.
- **Modelo que não informa rajada ou chance de chuva puxar o gráfico para zero**: tratamos dado não informado como ausente do começo ao fim, garantindo com testes automatizados que nenhum modelo incompleto faça parecer que não há vento ou chuva.
- **Textos cortados em telas estreitas ou idiomas mais longos (como alemão e árabe)**: desenhamos os blocos sem larguras travadas e validamos a interface nos 9 idiomas, em telas compactas e com leitura espelhada em Árabe.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: Nenhum (não cria nem altera formatos de comunicação entre processos; o aplicativo passa apenas a exibir os pacotes de previsão e alertas que nossos servidores já publicam diariamente desde a [PMA-0017](PMA-0017-fundacao-previsao-climatica-multimodelo.md)).

- **`aresta_api`**: guarda esta proposta e seu anexo técnico, sem mudanças em contratos compilados.
- **`aresta_app`**: adiciona a lógica de projeção das séries horárias dos 7 modelos, o novo cartão de 5 dias com alertas do INMET na página do Pico (sob a chave experimental de Clima), a nova tela do comparador horário na árvore de navegação e as traduções nos 9 idiomas.
- **`aresta_backend`, `aresta_db`, `arestaclimb.com` e `fixalog`**: sem alterações nesta proposta.
