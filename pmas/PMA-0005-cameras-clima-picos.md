# PMA-0005: Câmeras Meteorológicas nos Picos, Detecção Visual de Chuva e Boletim Regional

- **PMA**: PMA-0005
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-29
- **Repositórios Impactados**: aresta_api, aresta_db, aresta_backend, aresta_app, aresta_painel, aresta_pipelines

## 1. Resumo

Esta proposta implanta uma rede de câmeras meteorológicas integradas ao ecossistema Aresta Climb — começando imediatamente em modo privado de calibração em endereços residenciais (com câmeras TP-Link Tapo C200) e avançando em seguida para picos públicos de escalada com Wi-Fi parceiro (pilotos em **Igarapé** e **Gruta da Lapinha**, com câmeras externas Hikvision). A solução entrega visualização quase em tempo real do céu e da parede com linha do tempo interativa das últimas quatro horas no aplicativo e na web, classificação visual automática de chuva e solo molhado a cada dez minutos com arquivamento histórico perpétuo para calibrar nossos modelos climáticos, e boletins matinais aos sábados e domingos nos grupos regionais de WhatsApp de cada pico.

## 2. Problema e Motivação

Decidir se uma parede de escalada está seca antes de pegar estrada ainda depende de fontes remotas com grade espacial grosseira (de um quilômetro no radar a dezenas de quilômetros em satélites e modelos globais) ou de perguntas manuais repetidas toda sexta e sábado nos grupos de WhatsApp. Em serras e vales brasileiros, microclimas locais fazem com que chova na cidade vizinha enquanto a parede permanece seca — ou que uma pancada isolada encharque a rocha sem aparecer com clareza nos radares.

Além disso, durante a construção do nosso arquivo histórico climático ([PMA-0040](PMA-0040-datalake-climatico-escalavel-calibracao.md)), descobrimos que quase metade dos pluviômetros oficiais do país está fora do ar e que pouquíssimos picos de escalada contam com uma estação ativa por perto. Já estamos coletando diariamente mais de quinze modelos meteorológicos e observações por satélite justamente para estudar quais fontes acertam mais no Brasil, incluindo pontos privados de calibração cadastrados especificamente para futuras câmeras.

Colocar câmeras físicas nesse ciclo fecha o elo que faltava: na fase inicial, câmeras residenciais já disponíveis nos permitem montar e testar toda a inteligência de leitura visual de chuva e cruzá-la com os quinze modelos antes mesmo de instalar equipamento em campo. Quando as câmeras externas chegarem aos picos, o escalador passa a enxergar a parede de verdade, anfitriões locais ganham visibilidade por cederem energia e internet, e os grupos regionais de WhatsApp passam a receber um boletim matinal útil todo fim de semana.

## 3. Experiência do Usuário e Operação Offline

A experiência se adapta ao papel de cada câmera — separando estritamente câmeras privadas de calibração de câmeras públicas em picos de escalada:

- **No aplicativo móvel (picos públicos):** nos picos equipados com câmera, a tela do pico exibe a foto mais recente da parede (atualizada a cada dois ou três minutos), o crédito clicável do anfitrião parceiro que cede tomada e Wi-Fi, há quanto tempo choveu de verdade acompanhado do percentual de cobertura monitorada nos últimos quatro dias e um **controle deslizante de linha do tempo das últimas quatro horas** para o escalador arrastar o dedo e ver se as nuvens estão chegando, abrindo ou secando a rocha.
- **Soberania sobre radar e transparência em quedas:** quando a câmera do pico mantiver cobertura alta nos últimos quatro dias (pelo menos 90% do tempo e sem apagão durante uma passagem de chuva no radar), a observação visual dela prevalece sobre o radar regional — eliminando falsos alertas de pico molhado quando a chuva passou ao lado. Se houver queda relevante de luz ou internet, o sistema jamais presume que ficou seco: combina a leitura de forma conservadora com o radar e mostra claramente o intervalo em que a câmera ficou sem sinal. Se estiver fora do ar no momento da consulta, exibe há quanto tempo perdeu sinal e o horário real da última foto.
- **No pé da via, sem internet (modo offline):** as fotos e a linha do tempo de quatro horas funcionam **exclusivamente online** e não consomem armazenamento do celular com cache de imagens antigas, pois quem já está sem sinal na base da parede pode simplesmente olhar para o céu. Apenas o resumo textual ultraleve de última chuva observada e percentual de cobertura acompanha o pacote climático já sincronizado para consulta offline no deslocamento.
- **Na vitrine web do Aresta:** a página pública do pico exibe gratuitamente a foto atual da câmera, há quanto tempo choveu e o crédito do anfitrião — mantendo sempre a capa oficial do croqui intacta na imagem de compartilhamento social para que links enviados à noite ou sob neblina continuem bonitos. O controle deslizante das últimas quatro horas e os croquis offline ficam reservados como convite natural para abrir ou instalar o aplicativo gratuito.
- **Nos grupos regionais de WhatsApp:** aos sábados e domingos pela manhã, um número oficial dedicado publica no grupo de cada região apenas o boletim do pico correspondente. O disparo ocorre de quinze a vinte minutos após o nascer do sol local daquele pico, garantindo a primeira foto com luz natural tanto no verão quanto no inverno, enviada nativamente como imagem junto do tempo desde a última chuva, menção discreta ao anfitrião e link curto para o Aresta. Se a câmera estiver sem sinal há mais de 45 minutos na manhã do envio, a postagem no grupo é silenciada para evitar ruído.
- **Calibração privada e privacidade (LGPD) desde o primeiro dia:** câmeras residenciais usadas para validação científica ficam 100% restritas ao ambiente privado de dados e ao Painel Aresta, nunca aparecendo no aplicativo público, na vitrine web nem no WhatsApp. Ainda assim, **toda foto — tanto das câmeras privadas quanto das públicas — passa por desfoque automático estilo *Street View* sobre rostos humanos e placas de veículos** antes de ser gravada, descartando quadros em que alguém obstrua a lente de perto.
- **Manutenção física sem alarme falso:** quedas curtas de energia no interior são normais e não geram sirene de emergência. Somente quando uma câmera ficar fora do ar, com a lente suja (como teia de aranha) ou desalinhada por mais de oito horas — ou falhar no boletim de fim de semana — o sistema abre automaticamente um registro de manutenção no GitHub e o fecha sozinho assim que o envio normalizar.

## 4. Fora de Escopo

Para manter o projeto enxuto, barato e confiável em campo, ficam deliberadamente fora desta entrega:

- **Streaming contínuo de vídeo ao vivo e mini-computadores dedicados nos picos públicos:** o vídeo ao vivo adiciona pouco valor em cima de uma foto tirada nos últimos três minutos, mas complica significativamente a manutenção rural, o consumo da internet do anfitrião e o custo para escalar dezenas de câmeras. Ter o histórico interativo das últimas quatro horas é muito mais útil ao escalador do que um vídeo parado da parede. Por simplicidade, também não incluímos campos especulativos de vídeo nos contratos agora.
- **Cache offline de fotos ou timelapses das câmeras no celular:** desnecessário para quem já chegou ao pico sem sinal, evitando peso extra em disco e complexidade de invalidação.
- **Envio de mensagens diretas individuais no WhatsApp:** a automação é restrita exclusivamente a grupos comunitários regionais que aceitem o boletim.
- **Raspagem de imagens de portais comerciais de câmeras de terceiros:** evitamos qualquer risco jurídico de termos de uso e o viés de cenários urbanos treinando nossa própria base real com as câmeras parceiras e residenciais.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0005-anexo-tecnico.md](anexos/PMA-0005-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

A arquitetura nasce desenhada para **custo mensal praticamente zero**, **total desacoplamento do fabricante da câmera** e **encaixe nativo no arquivo histórico climático e no painel de observabilidade** que já construímos na [PMA-0040](PMA-0040-datalake-climatico-escalavel-calibracao.md) e na [PMA-0044](PMA-0044-painel-observabilidade-e-dados.md).

### Fronteira única de entrada para qualquer câmera

Em vez de acoplar a nuvem a uma marca específica, toda câmera conversa com o mesmo serviço de borda no Cloudflare Workers enviando uma foto autenticada por credencial individual. Na fase inicial de calibração residencial, as câmeras TP-Link Tapo C200 expõem apenas transmissão RTSP na rede doméstica — então um pequeno coletor em Python usando `ffmpeg` captura um quadro no Wi-Fi local e o envia por HTTPS. Quando as câmeras externas Hikvision chegarem aos picos (equipadas com cartão microSD de alta durabilidade para armazenar fotos durante quedas de Wi-Fi e reenviar quando a conexão voltar), elas podem entrar tanto por um adaptador leve de FTP quanto pelo mesmo coletor RTSP, sem mudar uma única linha da nuvem.

### Desfoque estilo Street View sob demanda fora da máquina de alertas

A nossa máquina gratuita no Google Cloud já opera perto do limite de memória com o servidor de WhatsApp, as notificações, o proxy climático e o monitor de saúde. Por isso, o tratamento de imagem não roda nela. Cada foto recebida segue para um micro-serviço sob demanda no **Google Cloud Run** (em região gratuita *Tier 1*, que escala a zero quando ocioso). Ele executa dois detectores abertos ultraleves em ONNX Runtime — `YuNet` para rostos e um detector compacto de placas veiculares —, descarta fotos em que uma pessoa esteja colada bloqueando a lente, aplica desfoque gaussiano suave estilo *Street View* sobre rostos e placas e converte a imagem para WebP. Rodamos esse mesmo filtro tanto nas câmeras públicas quanto nas residenciais privadas, garantindo privacidade e validando a pipeline real desde o primeiro dia.

### Armazenamento em duas camadas e arquivo visual perpétuo

Depois de limpa e convertida em WebP, a foto segue dois caminhos bem definidos:

- **Janela curta de visualização (somente picos públicos):** as fotos de dois em dois ou três em três minutos ficam em um buffer rolante das últimas quatro horas no Cloudflare R2, com tráfego de leitura gratuito na borda para abrir instantaneamente no aplicativo e na vitrine web.
- **Série histórica perpétua de dez em dez minutos (picos públicos e calibração privada):** um quadro a cada dez minutos é gravado no nosso Data Lake climático no R2 Privado, mantendo as câmeras residenciais estritamente segregadas em área privada. Em vez de descartar fotos após alguns meses, essa série pega carona direta no arquivamento diário em pacotes no **Google Drive de 28 TB** já implantado na [PMA-0040](PMA-0040-datalake-climatico-escalavel-calibracao.md), com verificação de integridade e mini-índice leve — guardando todo o acervo fotográfico para sempre enquanto o R2 permanece folgado na cota gratuita.

### Detecção calibrada de chuva, painel, manutenção e boletim solar

A cada dez minutos, o quadro salvo passa em uma única avaliação pela **Gemini Decisions API** (`gemini-decision-1`), um modelo multimodal especializado em decisões fechadas que não gera texto nem cobra tokens de saída. Em cerca de duzentos milissegundos, ele devolve probabilidades calibradas de zero a um para chuva ativa, solo ou rocha molhada, visibilidade e neblina, saúde física da lente e uma segunda checagem de segurança caso algum rosto ou placa nítidos tenham escapado do filtro inicial. Usamos a cota gratuita como padrão e, em caso de estouro pontual de limite, o sistema transborda automaticamente para uma chave paga pré-carregada com custo de centavos por mês.

As leituras alimentam simultaneamente o resumo climático do aplicativo móvel, o explorador histórico do Painel Aresta (permitindo ver a foto real ao lado das curvas dos quinze modelos meteorológicos), as análises de precisão em DuckDB nos pipelines locais, a abertura e o fechamento automático de tarefas de manutenção no GitHub e os boletins de fim de semana enviados via WAHA. O horário exato do amanhecer de cada pico é obtido localmente por equação astronômica solar da NOAA a partir da latitude e longitude do pico, com custo zero e sem depender de IA nem de serviço externo.

```mermaid
flowchart TD
    Cam["Câmeras (Tapo C200 privadas e Hikvision nos picos)"] --> Blur["Google Cloud Run (Desfoque Street View ONNX + WebP)"]
    Blur --> Borda["Cloudflare Workers e R2 (Buffer 4h público + Data Lake privado)"]
    Borda --> Drive["Google Drive 28 TB (Arquivo visual perpétuo + mini-índice)"]
    Borda --> IA["Gemini Decisions API (Chuva, solo, neblina e saúde da lente)"]
    IA --> Dados["Supabase, Painel Aresta e Pipelines de Calibração"]
    Borda --> Canais["Aplicativo Aresta, Vitrine Web e Boletim WhatsApp (NOAA)"]
    Dados --> Canais
```

## 6. Decisões, Alternativas e Riscos

### Caminhos avaliados e descartados

- **Vídeo ao vivo (HLS ou WebRTC) com mini-servidor Linux em cada pico:** descartado pelo custo dobrado em campo, risco de corrupção de cartão de sistema em quedas frequentes de energia rural, restrições de termos de uso para vídeo público em túneis gratuitos e menor utilidade prática do que arrastar a evolução das últimas quatro horas em fotos nítidas.
- **Rodar o desfoque de privacidade na máquina gratuita de alertas ou usar modelos pesados em PyTorch (`EgoBlur Gen 2`):** a máquina atual já compromete quase toda a sua memória de 1 GB com os serviços de alertas e WhatsApp, enquanto o `EgoBlur Gen 2` exige vários gigabytes de RAM. A dupla ultraleve em ONNX no Google Cloud Run escala a zero, preserva a máquina de alertas e entrega a mesma qualidade visual sem custo recorrente.
- **Máscara preta fixa configurada na câmera:** descartada por deixar blocos pretos permanentes e visualmente feios sobre a paisagem do pico; o desfoque pontual só atua quando há realmente uma pessoa ou placa na cena.
- **Classificar chuva gerando JSON com modelos de texto (Flash-Lite ou Llama Vision):** descartado porque a Gemini Decisions API responde em uma fração do tempo, elimina erros de formatação de texto, zera o custo de tokens de saída e entrega probabilidades calibradas que nos permitem tratar leituras noturnas incertas de forma honesta.
- **Descartar fotos antigas após 90 dias ou comprimi-las em vídeo MP4:** intervalos de dez minutos mudam muito de nuvens e sombras, reduzindo o ganho de compressão de vídeo e quebrando o acesso direto a cada quadro. Como já dispomos de 28 TB no Google Drive com arquivamento automático e mini-índice, guardar as fotos WebP individuais para sempre é mais simples e infinitamente mais valioso para calibrar nossos modelos climáticos.
- **Trocar a pré-visualização social do croqui na web pela foto da câmera:** descartado porque compartilhar o link de um pico à noite ou em dia de neblina mostraria uma imagem escura e quebraria o cache longo da vitrine. A capa oficial do croqui permanece intocada na pré-visualização social, enquanto o boletim do WhatsApp envia a foto matinal diretamente na mensagem.

### Principais riscos e proteções

- **Diferença de protocolo entre câmeras em campo:** algumas versões Wi-Fi de câmeras IP podem omitir o envio agendado por FTP no firmware. Validaremos o primeiro par de Hikvisions em bancada antes de instalar nos picos, já mantendo o coletor RTSP validado nas Tapo C200 como alternativa imediata.
- **Excesso de tráfego fora da faixa gratuita do Google Cloud Run:** manteremos o serviço fixado em região *Tier 1* com faturamento apenas por requisição ativa e teto rígido de concorrência, garantindo consumo de poucos pontos percentuais da cota gratuita mensal.
- **Risco anti-spam no WhatsApp:** o boletim usa número dedicado apenas em grupos comunitários parceiros com opt-in explícito, limitado a uma postagem matinal aos sábados e domingos com intervalo aleatório entre grupos.
- **Vazamento acidental de fotos residenciais:** a classificação de escopo privado é definida exclusivamente no cadastro protegido do servidor, jamais aceita do cliente, e testada automaticamente para bloquear qualquer exposição em buckets ou rotas públicas — com a camada extra de desfoque *Street View* ativa também nas casas.
- **Queda de energia durante uma tempestade mascarando a chuva:** mitigada pelo enquadramento de uma superfície testemunha que permanece molhada quando a câmera religa e pela regra de fusão conservadora com o radar sempre que houver lacuna relevante de cobertura.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: `proto/croqui.proto`, `openapi/cameras.yaml`, `openapi/clima_dinamico.yaml`, `openapi/clima.yaml`, `openapi/painel.yaml`, `openapi/app_links.yaml`, `sql/catalogo.sql` e `sql/catalogo_d1.sql`.

Cada repositório assume uma responsabilidade limpa e isolada, com toda a especificação de rotas, tabelas, chaves de armazenamento, cotas e rollout detalhada no [Anexo Técnico](anexos/PMA-0005-anexo-tecnico.md):

- **`aresta_api`:** define os metadados públicos da câmera e do anfitrião nos croquis, os contratos de ingestão e leitura de câmeras, a extensão do Data Lake climático para arquivamento perpétuo das imagens e leituras, a integração no painel e a sinalização leve na vitrine web.
- **`aresta_backend`:** concentra o serviço de desfoque ONNX no Google Cloud Run, o Worker de ingestão, classificação via Gemini Decisions API, manutenção automática no GitHub e boletim solar via WAHA, as migrations privadas no Supabase, a inclusão das câmeras no arquivamento para o Google Drive, o coletor RTSP de referência e o enriquecimento da vitrine web.
- **`aresta_db`:** propaga os metadados públicos das câmeras ao catálogo compilado e registra as câmeras piloto de Igarapé e Gruta da Lapinha.
- **`aresta_app`:** exibe a câmera e a linha do tempo interativa de quatro horas exclusivamente online na tela do pico, mostra o crédito do anfitrião e aplica a regra de soberania e fusão conservadora com o radar na calculadora de umidade.
- **`aresta_painel`:** integra a visualização das fotos e das probabilidades visuais de chuva (tanto públicas quanto privadas de calibração) ao explorador histórico de modelos climáticos.
- **`aresta_pipelines`:** incorpora as leituras visuais das câmeras arquivadas no Data Lake como fonte da verdade local nos estudos de calibração dos modelos meteorológicos.
