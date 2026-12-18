# PEA-0005: Câmeras Meteorológicas nos Picos, Detecção Visual de Chuva e Boletim Regional

- **PEA**: PEA-0005
- **Status**: Em Revisão
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-09
- **Repositórios Impactados**: aresta_api, aresta_db, aresta_backend, aresta_app

## 1. Resumo

Propomos instalar câmeras externas simples nos acessos dos picos de escalada — em parceria com portarias e pousadas locais que cedem energia e Wi-Fi, começando pelos pilotos em **Igarapé** e na **Gruta da Lapinha** — para acabar com a dúvida de se a rocha está seca antes de pegar estrada. A proposta combina três entregas integradas: fotos atualizadas a cada poucos minutos com uma linha do tempo interativa das últimas **4 horas** no aplicativo, leitura visual automática que registra há quanto tempo choveu de verdade naquela parede e um boletim matinal automático aos sábados e domingos nos grupos regionais de WhatsApp. Ficam de fora transmissão de vídeo ao vivo, salvamento das imagens para uso offline no celular e mensagens privadas individuais.

## 2. Problema e Motivação

Quem escala sabe como é a sexta-feira à noite antes de viajar para a montanha. Você confere o radar, olha a previsão do tempo e ainda assim termina mandando a mesma pergunta de sempre no grupo de WhatsApp: *"alguém sabe se choveu na parede hoje?"*

Isso acontece porque os sensores meteorológicos remotos enxergam o terreno de longe demais. Satélites trabalham com blocos de `10 km` a `31 km` e até os melhores radares cobrem quadrados de cerca de `1 km`. Em regiões de serra e vale, o microclima muda de uma encosta para outra: é comum cair um temporal na cidade vizinha enquanto a parede continua seca — ou passar uma pancada isolada bem em cima da rocha sem aparecer com clareza nos mapas.

Ao pensar em como resolver essa incerteza de vez, a resposta mais confiável é simplesmente **olhar para o pico**. Hoje existem câmeras externas acessíveis, resistentes à chuva e com ótima visão em pouca luz que podem ser instaladas na portaria ou pousada parceira, apontadas para o maciço e para um trecho de chão ou rocha que mostra facilmente quando choveu.

Essa mesma câmera acaba destravando três ganhos que se reforçam mutuamente:

1. **Decisão segura antes de sair de casa**: o escalador vê a cara real do céu, da parede e das últimas 4 horas com os próprios olhos.
2. **Dados reais para aprimorar o clima do Aresta**: guardando o histórico visual de chuva por 90 dias, passamos a ter uma referência real do que aconteceu no pico (*fonte da verdade*) para auditar e calibrar radar e satélite.
3. **Parceria viva com a comunidade local**: a portaria ou pousada parceira ganha divulgação clicável na página do pico e nos boletins de fim de semana no WhatsApp — que, por sua vez, trazem novos escaladores organicamente para o aplicativo todo sábado e domingo.

## 3. Experiência do Usuário e Operação Offline

### No aplicativo móvel

Nos picos equipados com câmera, a tela do pico passa a mostrar o retrato real da montanha com clareza e sem adivinhações:

- **Foto quase em tempo real e linha do tempo de 4 horas (online)**: exibe a foto mais recente da parede (atualizada a cada `2–3 minutos`), o crédito clicável de quem hospeda a câmera (*"Câmera em parceria com [Nome do Anfitrião]"*) e uma barra deslizante (*slider*) das últimas **4 horas** para o escalador arrastar o dedo e acompanhar nuvens chegando, neblina baixando ou o sol abrindo.
- **Tempo desde a última chuva com transparência**: logo abaixo da imagem, aparece há quanto tempo a câmera detectou chuva na parede junto do percentual de tempo em que ela esteve funcionando (*"Monitorado X% dos últimos 4 dias"*).
- **Regra honesta na mistura com radar (zero dados inventados)**: quando a câmera esteve quase o tempo todo no ar (`90%` ou mais nos últimos 4 dias, sem queda de sinal durante passagem de chuva no radar), o que a câmera viu **prevalece** sobre o radar regional — desmentindo alarmes falsos de chuva na cidade vizinha ou confirmando uma pancada localizada na rocha. Se faltar luz ou Wi-Fi na câmera, o aplicativo **nunca presume que não choveu**: combina a leitura com o radar de forma conservadora e mostra exatamente o intervalo sem cobertura (*"Câmera sem sinal das HH:MM às HH:MM"*). Se a câmera estiver fora do ar naquele momento, exibe há quanto tempo perdeu sinal e o horário real da última foto recebida.
- **No pé da via, sem sinal de celular (offline)**: as fotos e a barra deslizante de 4 horas funcionam **somente online**. Não baixamos nem guardamos imagens das câmeras na memória do celular, porque se o escalador já está sem sinal na base da parede ele consegue olhar diretamente para o céu. Apenas o resumo textual minúsculo (há quanto tempo choveu e cobertura da câmera, com menos de `200 bytes` por pico) acompanha a sincronização normal de clima para poder ser lido offline durante o trajeto.

### Na vitrine web (`arestaclimb.com/croquis`)

- Qualquer pessoa que abrir a página de um pico no navegador vê gratuitamente a **foto atual da câmera**, há quanto tempo choveu e o crédito clicável do anfitrião parceiro.
- A imagem de prévia ao compartilhar o link em redes sociais continua sendo a **capa oficial do croqui** (para manter a identidade visual dos guias); a foto ao vivo aparece no corpo da página.
- A barra interativa das últimas **4 horas**, o histórico detalhado de secagem e os croquis offline ficam reservados ao aplicativo gratuito, com um convite direto na página (*"Abra no app gratuito Aresta Climb para arrastar as últimas 4h e baixar o croqui"*).

### Nos grupos regionais de WhatsApp

- Todo **sábado e domingo pela manhã**, um número oficial dedicado do Aresta envia automaticamente no grupo regional de cada pico apenas o boletim daquela montanha.
- O horário se ajusta sozinho às estações do ano: o disparo acontece cerca de **`15 a 20 minutos` após o nascer do sol local** de cada pico (com uma pequena variação aleatória de minutos entre grupos para não parecer disparo robótico em massa). Assim o grupo recebe sempre a primeira foto clara do dia, acompanhada de há quanto tempo choveu, agradecimento discreto ao anfitrião parceiro e um link curto para abrir o pico no Aresta.
- Se a câmera estiver fora do ar naquela manhã (há mais de `45 minutos` sem imagem nova), o robô **não posta nada no grupo** — evitando poluir a conversa com foto velha ou erro — e registra automaticamente um chamado de manutenção para a equipe.

### Privacidade e cuidado contínuo

- **Privacidade automática antes de publicar**: antes de qualquer foto ficar visível ao público, nosso servidor borra automaticamente rostos de pessoas e placas de veículos (no estilo do *Google Street View*). Se alguém passar muito perto cobrindo a lente, o quadro inteiro é descartado antes mesmo de ser publicado.
- **Manutenção sem alarmes falsos**: quedas de energia ou teias de aranha na rocha fazem parte da vida rural e não devem acordar desenvolvedores como se o aplicativo tivesse quebrado. Se uma câmera ficar fora do ar, com a lente suja ou desalinhada por mais de `8 horas` (ou falhar no boletim do fim de semana), o sistema abre automaticamente um único chamado de manutenção no GitHub — e fecha esse chamado sozinho assim que a câmera volta ao normal.

## 4. Fora de Escopo

- **Vídeo ao vivo contínuo e mini-computadores nos picos**: não vamos transmitir vídeo em tempo real nem instalar placas Linux ou Raspberry Pi nas portarias (nem criar campos especulativos para vídeo nos contratos agora). Um vídeo ao vivo acrescenta pouco sobre uma foto tirada nos últimos 3 minutos, mas multiplica muito a complexidade, as falhas em quedas de luz e o custo de manutenção. Poder arrastar a linha do tempo das últimas 4 horas de fotos é muito mais útil para o escalador.
- **Guardar fotos ou timelapses das câmeras offline no celular**: evitamos desperdiçar espaço no aparelho e consumo de dados móveis com algo que só interessa antes de chegar à montanha.
- **Mensagens privadas individuais no WhatsApp**: o boletim atua estritamente nos grupos comunitários regionais participantes, nunca enviando mensagens diretas para pessoas.
- **Capturar ou raspar imagens de plataformas comerciais de terceiros**: não usaremos fotos de sites externos (como o *Clima ao Vivo*) para treinar modelos; vamos montar nossa própria base real nos picos piloto, conferida contra pluviômetros públicos oficiais.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida e acessível, nomes exatos de campos, contratos de API, tabelas, modelos de visão e IA, cotas e regras operacionais de baixo nível estão concentrados em [anexos/PEA-0005-anexo-tecnico.md](anexos/PEA-0005-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: adição dos metadados públicos da câmera no contrato do croqui (`proto/croqui.proto`), criação do contrato de leitura pública de fotos, linha do tempo de 4 horas, leituras visuais e rota interna de recebimento (`openapi/cameras.yaml`), extensão do resumo climático compacto por pico (em `openapi/clima.yaml` e alinhado ao índice dinâmico da `PEA-0017`) com o último registro visual de chuva e cobertura de 4 dias, além da inclusão da indicação básica de câmera e anfitrião no catálogo da vitrine web (`openapi/app_links.yaml`, `sql/catalogo.sql` e `sql/catalogo_d1.sql`). Detalhes campo a campo estão no [Anexo Técnico](anexos/PEA-0005-anexo-tecnico.md).

Quatro repositórios participam dessa entrega, cada um em uma fronteira bem definida:

- **`aresta_api` (contratos compartilhados)**: concentra os dados públicos permitidos de cada câmera (nome, orientação, posição e anfitrião — nunca senhas ou endereços internos de rede) e todas as rotas e estruturas trocadas entre servidores, site e aplicativo.
- **`aresta_db` (acervo dos picos)**: cadastra os dados públicos das câmeras piloto (**Igarapé** e **Gruta da Lapinha**) nos respectivos croquis e compila essas informações para o catálogo usado pela vitrine web.
- **`aresta_backend` (toda a infraestrutura de servidores e nuvem)**: concentra o pequeno receptor que recebe as fotos das câmeras e borra rostos/placas na nossa máquina virtual existente, o serviço na nuvem da Cloudflare que armazena as imagens e roda a análise automática de chuva, as tabelas de histórico no banco de dados (Supabase), o disparo matinal de boletins no WhatsApp e a atualização da vitrine web.
- **`aresta_app` (aplicativo móvel)**: consome exclusivamente os clientes gerados a partir do `aresta_api`, adiciona a regra de prioridade/fusão da câmera no cálculo de umidade do pico e exibe a foto online e a barra interativa das últimas 4 horas na página do pico.

## 6. Fluxo de Dados e Arquitetura

A arquitetura foi desenhada respondendo a cinco perguntas práticas, em que cada decisão simplifica a seguinte.

### Passo 1 — Como tirar a foto na montanha sem precisar de computador local e respeitando a privacidade?

Em vez de colocar um mini-computador na pousada parceira, usamos câmeras IP externas comuns que já sabem enviar fotos automaticamente em intervalos regulares (a cada `2–3 minutos`) por envio seguro de arquivos (FTPS/SFTP), com cartão de memória interno de longa duração para reenviar fotos perdidas se o Wi-Fi oscilar por alguns instantes e com o LED noturno desligado para não incomodar vizinhos nem atrair insetos.

Essas fotos chegam primeiro a um pequeno receptor rodando na máquina virtual gratuita que o Aresta já mantém no ar. Antes de a imagem tocar qualquer endereço público, dois modelos ultraleves de visão computacional rodam localmente na própria CPU em menos de 40 milissegundos: se alguém estiver colado na lente bloqueando a vista, o quadro é descartado; se houver rostos ou placas ao fundo, eles recebem desfoque suave. Só então a imagem é convertida para formato leve (`WebP`) e entregue ao serviço de câmeras na nuvem.

### Passo 2 — Como guardar meses de imagens e servir milhares de celulares sem pagar tráfego?

As fotos já limpas vão para um repositório de arquivos na nuvem sem cobrança por tráfego de saída (**Cloudflare R2**, publicado em `cameras.arestaclimb.com`), organizado em duas janelas independentes:

- **Janela rápida das últimas 4 horas**: guarda as fotos de `2–3 em 2–3 minutos` em um espaço circular que se renova sozinho, alimentando a barra deslizante interativa do aplicativo.
- **Arquivo de 90 dias**: preserva `1 foto a cada 10 minutos` como arquivos independentes. Mesmo guardando tudo separado para acesso instantâneo por endereço, 90 dias de um pico ocupam cerca de `1,4 GB` — cabendo vários picos dentro dos `10 GB` gratuitos do R2.

### Passo 3 — Como transformar fotos em um aviso confiável de chuva?

A cada `10 minutos`, um agendador envia a foto mais recente para a **Gemini Decisions API** — uma interface especializada em responder perguntas fechadas (como *"está chovendo?"*, *"o chão de referência está molhado?"*, *"há neblina densa?"*, *"a lente parece suja ou torta?"* e *"escapou algum rosto ou placa?"*) devolvendo diretamente probabilidades calibradas entre `0%` e `100%`, sem gastar tempo nem dinheiro gerando texto livre.

Essas probabilidades permitem filtrar automaticamente leituras noturnas incertas e gravar uma série confiável no banco de dados (Supabase), que calcula há quanto tempo choveu, o percentual de cobertura dos últimos 4 dias e se houve alguma lacuna no sinal justamente quando o radar indicava chuva. Para manter o custo próximo de zero, usamos primeiro a cota gratuita diária (`10 mil` análises/dia) e só acionamos automaticamente uma chave paga pré-carregada de reserva (cerca de 10 centavos de dólar por milhão de tokens) caso ocorra limite temporário de taxa.

### Passo 4 — Como chegam a vitrine web, o boletim do WhatsApp e a tela lisa no celular?

- **Vitrine web**: a página pública do pico busca a foto atual diretamente do R2 e o resumo climático já calculado, mantendo intactos o carregamento rápido da página e a imagem oficial do croqui na prévia de links.
- **Boletim de fim de semana**: aos sábados e domingos, o próprio serviço calcula matematicamente o horário exato do nascer do sol a partir da latitude e longitude do pico (fórmula astronômica padrão da NOAA, sem custo de API externa nem IA), aguarda de `15 a 20 minutos` com pequena variação aleatória entre grupos e envia a foto nativa pelo nosso servidor dedicado de WhatsApp (`waha-gcp`).
- **Fluidez no aplicativo**: como as fotos já chegam redimensionadas em `WebP`, o aplicativo pré-carrega os quadros vizinhos em segundo plano e faz a troca sem piscar enquanto o escalador arrasta a barra de 4 horas, mantendo o trabalho na fila da tela bem abaixo do limite de meio quadro (`< 4 ms`).

### Passo 5 — Como o sistema reage a falhas (Fail-Fast e observabilidade)?

Separamos estritamente problemas físicos na montanha de falhas reais do nosso software:

- **Problemas físicos de campo**: câmera sem luz ou Wi-Fi, lente com teia de aranha ou desalinhada por mais de `8 horas`, ou foto defasada na hora do boletim abrem uma única Issue de manutenção no GitHub (`manutencao-camera`) e a fecham sozinhas quando a câmera volta ao normal. Na tela do escalador, a indisponibilidade aparece às claras, sem jamais fingir que não choveu.
- **Erros de software, infraestrutura ou contrato (*Fail-Fast* no Sentry)**: qualquer falha inesperada no receptor de privacidade, erro de gravação no R2, quebra de contrato no aplicativo, ativação prolongada ou esgotamento da chave reserva de IA é reportada imediatamente ao **Sentry** com rastreamento completo, sem blocos silenciosos que escondam problemas.

```mermaid
flowchart TD
    Cam["Câmera IP externa no pico (foto a cada 2–3 min + cartão interno)"] -->|"Envio seguro agendado"| Receptor["Receptor na VM existente (borra rostos/placas e gera WebP)"]
    Receptor -->|"Descarta obstruções e envia imagem limpa"| Worker["Serviço de Câmeras na nuvem (aresta_backend)"]

    Worker -->|"Últimas 4h (2–3 min) + 90 dias (10 min)"| R2["Cloudflare R2 (tráfego gratuito)"]
    Worker -->|"A cada 10 min: chuva, chão molhado, neblina e saúde"| IA["Gemini Decisions API (plano gratuito + reserva paga)"]

    IA -->|"Probabilidades calibradas + cobertura 4 dias"| Banco["Banco de dados e resumo climático"]
    Worker -->|"Offline/suja > 8h ou falha no boletim"| GitHub["Issue automática de manutenção no GitHub"]
    Worker -->|"Erros de sistema, contrato ou cota"| Sentry["Alertas de engenharia no Sentry"]
    Worker -->|"Sáb/Dom ao nascer do sol (cálculo local)"| Waha["Envio nos grupos regionais de WhatsApp"]

    R2 -->|"Foto atual no corpo da página"| Vitrine["Vitrine web (arestaclimb.com/croquis)"]
    Vitrine -->|"Convite para o slider de 4h"| App["Aplicativo Aresta (foto + slider 4h online)"]
    R2 -->|"Fotos WebP sob demanda"| App
    Banco -->|"Resumo leve offline + regra soberana"| App
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Vídeo ao vivo contínuo com mini-computador local no pico**: além de exigir um Raspberry Pi ou mini-PC na portaria sujeito a corromper cartão de memória em cada queda de energia rural, servir vídeo público violaria os termos de uso de túneis gratuitos. Fotos em alta definição a cada `2–3 minutos` combinadas à linha do tempo de `4 horas` abrem rápido mesmo em 3G/4G na estrada e mostram muito melhor a evolução do tempo.
- **Modelos pesados de anonimização (como *EgoBlur*) ou tarjas pretas fixas na câmera**: o *EgoBlur* exige vários gigabytes de memória e travaria nossa pequena máquina virtual de `1 GB`, enquanto tarjas pretas fixas estragam a foto da montanha. A dupla de modelos leves de visão computacional (`ONNX`) entrega o mesmo desfoque discreto estilo *Street View* em frações de segundo e com poucos megabytes.
- **Compactar o histórico de 90 dias em arquivos de vídeo (`.mp4`)**: como as fotos do arquivo ficam separadas por `10 minutos`, nuvens e sombras mudam completamente de um quadro para o outro, reduzindo o ganho de compressão de vídeo e dificultando abrir uma foto específica direto pelo endereço. Guardar fotos `WebP` individuais já cabe com folga no plano gratuito do R2 e mantém o acesso imediato.
- **Pedir respostas em texto JSON para modelos generativos comuns de IA**: além de mais lentos e sujeitos a erros de formatação ou custo por palavras geradas, modelos generativos comuns não trazem probabilidades calibradas nativas. A *Gemini Decisions API* avalia todas as perguntas fechadas em uma única passada rápida, sem cobrar texto de saída, e entrega notas confiáveis para separar leituras noturnas duvidosas.
- **Raspar fotos de plataformas comerciais (como *Clima ao Vivo*) para treinar um classificador**: descartado tanto por respeito a direitos autorais e termos de uso quanto porque telhados e asfalto urbanos se comportam de forma muito diferente de calcário e gnaisse na serra. Construir nosso próprio acervo nos picos piloto — auditado com pluviômetros públicos do CEMADEN e INMET — gera dados muito mais fiéis.

### Riscos mapeados e como protegemos o projeto

- **Diferenças sutis de envio agendado entre modelos de câmera Wi-Fi**: algumas sub-linhas econômicas removem o agendamento periódico de envio por FTP/SFTP no firmware. Mitigamos comprando e validando **1 única unidade** em bancada dentro do prazo de devolução antes de adquirir câmeras para outros picos.
- **Bloqueio anti-spam no WhatsApp**: operar robôs de forma agressiva pode banir o número. Mitigamos usando um número exclusivo apenas para grupos comunitários que aceitaram participar (zero mensagens privadas), limitado a `1 boletim` por pico apenas aos sábados e domingos pela manhã, com variação aleatória de horário e foto inédita útil para o grupo.
- **Queda de luz bem na hora de uma tempestade escondendo a chuva**: se a câmera apagar durante um temporal e religar depois que parou de chover, ela não viu as gotas caindo. Mitigamos enquadrando de propósito uma superfície testemunha (solo ou rocha que segue escura e molhada depois que a chuva passa) e aplicando a regra conservadora com o radar sempre que houver janela sem monitoramento.
- **Picos de uso ou esgotamento da cota gratuita da IA**: se a cota gratuita diária sofrer limite temporário, o failover explícito para a chave paga pré-carregada mantém a operação contínua sem custo surpresa (pois há teto pré-pago) e registra o evento no Sentry para acompanharmos o volume conforme a rede de câmeras crescer.
