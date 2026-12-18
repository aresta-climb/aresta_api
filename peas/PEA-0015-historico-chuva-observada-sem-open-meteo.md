# PEA-0015: Histórico de 14 Dias de Chuva Observada por Pluviômetros e Remoção do Open-Meteo

- **PEA**: PEA-0015
- **Status**: Aprovada
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-16
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app

## 1. Resumo

Adiciona ao cartão climático de cada pico um **histórico diário dos últimos 14 dias de chuva realmente medida** por estações pluviométricas oficiais do CEMADEN próximas à montanha, mostrando o acumulado total do período, o nome e a distância da estação, tudo **100% disponível offline** após a última sincronização. Na mesma entrega, removemos por completo o serviço externo Open-Meteo (modelo de previsão numérica) do mapa climático atual: a condição de rocha úmida passa a vir somente de observações físicas reais (pluviômetros e radar), o movimento das manchas de chuva no mapa passa a ser calculado comparando quadros seguidos do próprio radar e a fumaça dos focos de incêndio passa a subir na vertical com leve oscilação visual.

## 2. Problema e Motivação

Quem escala fendas, tetos, grutas ou vias com escorrimento sabe que saber apenas *"choveu recentemente"* não basta para decidir uma viagem de fim de semana. Hoje o cartão do pico resume tudo em um selo único de `"Possivelmente úmido"`: uma pancada rápida de `2 mm` ontem (que seca em poucas horas de sol) e `60 mm` acumulados em três dias de temporal recebem o mesmo aviso. O pedido por um histórico real dos últimos 14 dias veio diretamente da comunidade.

Ao investigar como entregar esses 14 dias, esbarramos em dois problemas na base antiga que precisavam ser resolvidos juntos.

Primeiro, **a janela antiga de 5 dias misturava medição real com chute de modelo**. Quando não havia pluviômetro ou radar, o sistema preenchia a lacuna usando chuva estimada pelo modelo numérico do Open-Meteo e conversões aproximadas de cor de radar, sem distinguir o que era chuva medida no chão do que era simulação de computador. Esticar essa mistura para 14 dias mostraria previsão antiga como se fosse registro histórico real, quebrando nossa regra de nunca exibir dados simulados como medição.

Segundo, **a grade de consultas ao Open-Meteo estava estourando quase três vezes o limite gratuito diário**. Para desenhar vento e chuva em regiões sem radar a cada meia hora, o servidor disparava cerca de `28 mil` consultas por dia contra um teto gratuito de `10 mil` (que ainda proíbe uso comercial futuro), sofrendo bloqueios constantes de excesso de tráfego. Trocar essa dependência por medições reais resolve a dor do escalador e elimina o gargalo de cota de uma só vez.

## 3. Experiência do Usuário e Operação Offline

- **Gráfico claro de 14 dias na página do Pico e na gaveta do `Explorar`**:
  - Exibe 14 barras diárias (do dia mais antigo à esquerda até ontem à direita), o **total acumulado nas duas semanas**, o maior volume em um único dia e a identificação transparente da fonte (*"Pluviômetro CEMADEN • Nome da Estação • 8 km"*).
  - O dia de hoje (ainda em aberto) não entra como barra incompleta no gráfico; o cartão continua destacando separadamente quanto choveu nas **últimas 24 horas** na mesma estação.
- **Transparência total quando não há leitura (zero valores inventados)**:
  - Se a estação ficou fora do ar em algum dia, aquele espaço aparece hachurado como **"Sem medição"** — nunca como `0 mm`, para ninguém achar que fez sol num dia em que o sensor estava desligado. O resumo soma apenas os dias válidos (por exemplo: *"38 mm em 12 de 14 dias medidos"*).
  - Se o pico não tiver nenhum pluviômetro ativo do CEMADEN num raio de `~12 km`, o gráfico dá lugar ao aviso honesto: **"Sem pluviômetro próximo — histórico indisponível para este pico"**.
  - Como o histórico passa a ser guardado a partir da estreia desta atualização, durante as duas primeiras semanas o cartão avisa *"Histórico em formação desde DD/MM"* e mostra apenas os dias já coletados.
- **Selo de umidade fiel ao que foi observado**:
  - O aviso `"Possivelmente úmido"` e a estimativa de secagem passam a olhar exclusivamente para a chuva medida nos pluviômetros e para a presença real de chuva no radar sobre o pico. Onde não houver nem pluviômetro próximo nem cobertura de radar, o selo informa **"Sem medição"** em vez de cravar `"Seco"` às cegas.
- **No pé da via, 100% offline**:
  - O histórico de 14 dias fica salvo no aparelho após cada sincronização. Sem sinal de celular na serra, o escalador consulta normalmente o último gráfico baixado com a data e o horário claros da atualização (*"Atualizado em 14/12 às 21:30"*).
- **Mapa `Explorar` sem dados de modelo**:
  - As manchas de chuva passam a se mover na direção e velocidade medidas entre dois retratos seguidos do próprio radar; quando não for possível medir esse deslocamento com segurança, a mancha fica parada sem inventar direção. Áreas fora do alcance dos radares deixam de ser preenchidas com chuva simulada, a fumaça dos incêndios sobe na vertical e a página de fontes climáticas retira o Open-Meteo nos cinco idiomas.

## 4. Fora de Escopo

- **Voltar no tempo no mapa `Explorar` para ver onde as manchas passaram nos dias anteriores**: o seletor de dias passados no globo depende de um arquivo separado de polígonos históricos e fica para uma evolução futura.
- **Importar planilhas antigas para preencher os 14 dias retroativamente**: o histórico se completa sozinho em duas semanas de operação contínua, sem complexidade extra de importação única.
- **Previsão do tempo para os próximos dias**: esta proposta cuida exclusivamente do **passado observado**; a previsão futura multimodelo é tratada separadamente na `PEA-0017`.
- **Recalibrar a fórmula de tempo de secagem da rocha**: mantemos a curva atual, trocando apenas a entrada para dados 100% medidos antes de estudar ajustes finos por tipo de rocha.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** esquemas exatos de API e banco de dados, regras de fechamento horário, algoritmo de correlação do radar, cotas do plano gratuito e plano de migração de campos legados estão detalhados em [anexos/PEA-0015-anexo-tecnico.md](anexos/PEA-0015-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução de `openapi/clima.yaml` (com regeneração automática dos clientes em Dart, TypeScript e Python) para publicar a consulta do histórico diário de 14 dias por pico, a gravação diária pelo servidor, o acumulado observado de 24 horas e o vetor de movimento medido pelo radar — mantendo os campos antigos marcados como obsoletos durante uma janela curta de transição para não quebrar celulares ainda não atualizados (detalhes no [Anexo Técnico](anexos/PEA-0015-anexo-tecnico.md)).

Três repositórios atuam de forma coordenada:

- **`aresta_api` (contrato compartilhado)**: define o formato único dos registros diários de chuva observada (incluindo os estados explícitos de falta de medição ou ausência de estação) e do movimento medido pelo radar.
- **`aresta_backend` (coleta, fechamento diário e banco de dados)**: cria a tabela enxuta de histórico (guardando os últimos 90 dias), remove todas as chamadas ao Open-Meteo da rotina agendada de clima, grava o fechamento diário dos pluviômetros logo após a meia-noite e calcula o deslocamento das nuvens comparando o quadro atual do radar com o de 20 minutos atrás.
- **`aresta_app` (cache offline e visualização)**: busca e guarda localmente o histórico a cada 6 horas, processa os dados fora da fila da interface para manter a rolagem fluida, desenha o gráfico de 14 barras na tela do Pico e na gaveta do `Explorar` e atualiza os textos das fontes climáticas.

## 6. Fluxo de Dados e Arquitetura

O desenho aproveita a rotina de coleta que já roda a cada 30 minutos no servidor, sem criar agendamentos extras:

- **Como fechamos o acumulado de cada dia com fidelidade**: as estações do CEMADEN informam continuamente o total chovido nas últimas 24 horas corridas. Na primeira rodada do nosso coletor logo após a meia-noite (horário de Brasília), pegamos a leitura fresca da estação ativa mais próxima de cada pico (até `~12 km`) e selamos o total do dia anterior. Se a estação estiver atrasada ou muda nessa janela, o dia é gravado explicitamente como `"sem medição"`.
- **Como medimos a direção da chuva sem modelo de vento**: a cada rodada, baixamos o retrato atual do radar e também o retrato de 20 minutos antes. Comparando onde cada mancha de chuva estava e para onde andou nessa grade leve, encontramos sua direção e velocidade reais. Se a nuvem acabou de nascer ou a comparação ficar duvidosa, marcamos o movimento como indisponível em vez de chutar.
- **Falhas visíveis e tela sempre leve**: qualquer falha ao fechar o dia no CEMADEN ou buscar o quadro anterior do radar gera alerta imediato no Sentry sem inventar valores substitutos. No celular, o pacote completo de 14 dias para todos os picos pesa cerca de `5 KB` comprimido e é lido em segundo plano, mantendo a interface bem abaixo do limite de meio quadro.

```mermaid
flowchart TD
    Agendamento["Coleta automática a cada 30 min (aresta_backend)"] --> Pluv["CEMADEN: leitura real dos pluviômetros"]
    Agendamento --> Radar["RainViewer: radar agora e 20 min atrás"]

    Pluv --> MeiaNoite["1ª rodada após 00h: sela o total chovido no dia anterior"]
    MeiaNoite --> BancoHist["Histórico diário no banco (últimos 90 dias)"]
    Pluv --> Ultimas24h["Acumulado real das últimas 24 h por pico"]

    Radar --> Movimento["Compara os dois quadros e mede direção da chuva"]
    Movimento --> EstadoVivo["Retrato climático ao vivo"]
    Ultimas24h --> EstadoVivo

    BancoHist --> CacheApp["App Aresta: cache offline do histórico (atualiza a cada 6 h)"]
    EstadoVivo --> SnapApp["App Aresta: cache offline do mapa (atualiza a cada 10 min)"]

    CacheApp --> Tela["Gráfico de 14 barras e selo honesto de umidade"]
    SnapApp --> Tela
    Agendamento --> Sentry["Sentry: alerta automático se alguma fonte falhar"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Apenas esticar o histórico antigo para 14 dias**: continuaria misturando previsão de computador com chuva real e não resolveria o estouro diário da cota gratuita do Open-Meteo.
- **Reduzir os pontos consultados no Open-Meteo para caber no limite gratuito**: manteria a restrição de licença não comercial e a dependência de dados simulados para funções que conseguimos resolver melhor com radar real e pluviômetros.
- **Somar leituras parciais de 10 minutos a cada meia hora**: como nosso coletor roda de 30 em 30 minutos, perderíamos dois terços das leituras de 10 minutos e subestimaríamos a chuva real; usar o acumulado fechado de 24 horas à meia-noite captura toda a água que caiu no dia.
- **Transformar cor de radar em milímetros no gráfico de 14 dias**: refletividade de radar estima intensidade instantânea, mas não mede volume acumulado no chão com a precisão de um pluviômetro; por isso o radar entra apenas para indicar chuva ativa sobre o pico.
- **Colocar o histórico de 14 dias dentro do mesmo pacote baixado a cada 10 minutos pelo mapa**: inflaria desnecessariamente um arquivo que muda toda hora com dados diários que só mudam uma vez por noite. Separar em uma consulta própria com cache de 6 horas economiza tráfego da conta gratuita do banco.

### Riscos mapeados e como protegemos o projeto

- **Picos no interior sem pluviômetro oficial por perto**: ficam sem o gráfico de 14 dias e, quando não há chuva no radar, exibem `"Sem medição"`. Preferimos essa honestidade explícita a dar falsa segurança de rocha seca, e monitoramos a taxa de cobertura por pico no servidor.
- **Proteção aos celulares com versões anteriores já instaladas (transição em duas etapas)**:
  - Apagar os campos antigos do servidor no primeiro dia derrubaria o mapa de clima de quem ainda não atualizou o aplicativo na loja. Por isso, na **Etapa 1** mantemos os campos antigos funcionando em paralelo, mas alimentados **exclusivamente por medições reais** (pluviômetros e movimento do radar, nunca valores de modelo).
  - Na **Etapa 2** — assim que a versão mínima do aplicativo passar a incluir esta entrega, ou em no máximo **90 dias** — removemos definitivamente os campos antigos do contrato e do banco de dados.
- **Dobro de imagens de radar baixadas a cada 30 minutos**: buscar o quadro de 20 minutos atrás dobra a leitura de blocos do RainViewer para cerca de 48 imagens pequenas por rodada, volume ainda muito leve e acompanhado por alertas de saúde no Sentry caso o serviço externo oscile.
