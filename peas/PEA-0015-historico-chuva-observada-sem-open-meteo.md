# PEA-0015: Histórico de 5 Dias de Chuva Observada por Pluviômetros e Remoção do Open-Meteo

- **PEA**: PEA-0015
- **Autor**: Eduardo Utsch (@eduardoutsch), Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-16
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app

## 1. Resumo

Adiciona ao cartão climático de cada pico um **histórico diário enxuto dos últimos 5 dias de chuva realmente medida** por estações pluviométricas oficiais do CEMADEN próximas à montanha, mostrando o acumulado do período, o nome e a distância da estação, tudo **100% disponível offline** após a última sincronização. Na mesma entrega, removemos por completo o serviço externo Open-Meteo (modelo de previsão numérica) do mapa climático atual: a condição de rocha úmida passa a vir somente de observações físicas reais (pluviômetros e radar), o movimento das manchas de chuva no mapa passa a ser calculado comparando quadros seguidos do próprio radar e a fumaça dos focos de incêndio passa a subir na vertical com leve oscilação visual.

## 2. Problema e Motivação

Quem escala fendas, tetos, grutas ou vias com escorrimento sabe que olhar apenas um aviso genérico de *"choveu recentemente"* não basta para decidir uma ida à montanha. Uma pancada rápida de `2 mm` ontem (que seca em poucas horas de sol) e `60 mm` acumulados nos últimos três dias precisam aparecer com números reais — e **5 dias** é a janela ideal na tela do celular: cobre toda a chuva recente da semana que de fato ainda influencia a umidade e a infiltração da rocha para o fim de semana, sem poluir o cartão com chuvas antigas de duas semanas atrás que já secaram.

Ao investigar a base anterior para entregar esses 5 dias com confiança, encontramos dois problemas que precisavam ser resolvidos juntos.

Primeiro, **a estimativa antiga misturava medição real com chute de modelo**. Quando faltava pluviômetro ou radar, o sistema completava a janela usando chuva estimada pelo modelo numérico do Open-Meteo e conversões aproximadas de cor de radar, sem distinguir o que tinha sido medido no chão do que era simulação de computador — violando nossa regra de nunca apresentar estimativa sintética como dado observado.

Segundo, **a grade de consultas ao Open-Meteo estava estourando quase três vezes o limite gratuito diário**. Para desenhar vento e chuva em regiões sem radar a cada meia hora, o servidor disparava cerca de `28 mil` consultas por dia contra um teto gratuito de `10 mil` (que ainda proíbe uso comercial futuro), sofrendo bloqueios constantes. Remover essa dependência e apoiar o histórico de 5 dias exclusivamente em estações oficiais resolve a precisão para o escalador e elimina o gargalo de cota de uma só vez.

## 3. Experiência do Usuário e Operação Offline

- **Gráfico enxuto de 5 dias na página do Pico e na gaveta do `Explorar`**:
  - Exibe 5 barras diárias fáceis de ler (do quinto dia atrás à esquerda até ontem à direita), o **total acumulado nos 5 dias**, o maior volume diário e a identificação transparente da fonte (*"Pluviômetro CEMADEN • Nome da Estação • 8 km"*).
  - O dia de hoje (ainda em aberto) não entra como barra parcial no gráfico; o cartão continua destacando separadamente quanto choveu nas **últimas 24 horas** na mesma estação.
- **Transparência total quando não há leitura (zero valores inventados)**:
  - Se a estação ficou fora do ar em algum dos 5 dias, aquele espaço aparece hachurado como **"Sem medição"** — nunca como `0 mm`, para ninguém achar que fez sol num dia em que o sensor estava desligado. O resumo soma apenas os dias válidos (por exemplo: *"38 mm em 4 de 5 dias medidos"*).
  - Se o pico não tiver nenhum pluviômetro ativo do CEMADEN num raio de `~12 km`, o gráfico dá lugar ao aviso honesto: **"Sem pluviômetro próximo — histórico indisponível para este pico"**.
  - Nos primeiros dias logo após a ativação da coleta, o cartão informa *"Histórico em formação desde DD/MM"* e exibe apenas os dias já registrados.
- **Selo de umidade fiel ao que foi observado**:
  - O aviso `"Possivelmente úmido"` e a estimativa de secagem passam a olhar exclusivamente para a chuva medida nos pluviômetros e para a presença real de chuva no radar sobre o pico. Onde não houver nem pluviômetro próximo nem cobertura de radar, o selo informa **"Sem medição"** em vez de cravar `"Seco"` às cegas.
- **No pé da via, 100% offline**:
  - O histórico dos últimos 5 dias fica salvo no aparelho após cada sincronização. Sem sinal na serra, o escalador consulta normalmente o último gráfico baixado com a data e o horário claros da atualização (*"Atualizado em 14/12 às 21:30"*).
- **Mapa `Explorar` sem dados de modelo**:
  - As manchas de chuva passam a se mover na direção e velocidade medidas entre dois retratos seguidos do próprio radar;
  - A fumaça dos focos de incêndio sobe na vertical com uma oscilação suave puramente visual (sem fingir direção de vento real);
  - As explicações de fontes de dados no aplicativo passam a citar apenas **RainViewer**, **CEMADEN** e **NASA FIRMS / INPE**.

## 4. Fora de Escopo

- **Exibir janelas longas de 14 ou 30 dias no cartão do pico**: mantemos a interface enxuta em **5 dias** (enquanto o servidor retém até 90 dias para auditoria e calibração científica futura em conjunto com a `PEA-0017`).
- **Previsão do tempo para os próximos dias**: previsão futura multimodelo é tratada separadamente na `PEA-0017`, sem misturar previsão com chuva já ocorrida.
- **Linha do tempo de manchas antigas no mapa `Explorar`**: nesta entrega o mapa continua focado no retrato atual das chuvas e queimadas.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** esquemas de tabelas, rotas, regras de correlação de quadros do radar, limites da cota gratuita e plano de remoção de campos antigos estão detalhados em [anexos/PEA-0015-anexo-tecnico.md](anexos/PEA-0015-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução de `openapi/clima.yaml` (com regeneração automática dos clientes em Dart, TypeScript e Python) para publicar a consulta do histórico diário observado por pico, a gravação diária pelo servidor, o acumulado observado de 24 horas e o vetor de movimento medido pelo radar — mantendo os campos antigos marcados como obsoletos durante a janela de transição até a consolidação do transporte dinâmico em borda da `PEA-0017` (detalhes no [Anexo Técnico](anexos/PEA-0015-anexo-tecnico.md)).

Três repositórios atuam de forma coordenada:

- **`aresta_api` (contrato compartilhado)**: define o formato único dos registros diários de chuva observada (incluindo os estados explícitos de falta de medição ou ausência de estação) e do movimento medido pelo radar.
- **`aresta_backend` (coleta, fechamento diário e banco de dados)**: cria a tabela enxuta de histórico diário, remove todas as chamadas ao Open-Meteo da rotina agendada de clima, grava o fechamento diário dos pluviômetros logo após a meia-noite e calcula o deslocamento das nuvens comparando o quadro atual do radar com o de 20 minutos atrás.
- **`aresta_app` (cache offline e visualização)**: busca e guarda localmente os últimos 5 dias de histórico a cada 6 horas, processa os dados fora da fila da interface para manter a rolagem fluida, desenha o gráfico de 5 barras na tela do Pico e na gaveta do `Explorar` e atualiza os textos das fontes climáticas.

## 6. Fluxo de Dados e Arquitetura

O desenho aproveita a rotina de coleta que já roda a cada 30 minutos no servidor, sem criar agendamentos extras:

- **Como fechamos o acumulado de cada dia com fidelidade**: as estações do CEMADEN informam continuamente o total chovido nas últimas 24 horas corridas. Na primeira rodada do nosso coletor logo após a meia-noite (horário de Brasília), pegamos a leitura fresca da estação ativa mais próxima de cada pico (até `~12 km`) e selamos o total do dia anterior. Se a estação estiver atrasada ou muda nessa janela, o dia é gravado explicitamente como `"sem medição"`.
- **Como medimos a direção da chuva sem modelo de vento**: a cada rodada, baixamos o retrato atual do radar e também o retrato de 20 minutos antes. Comparando onde cada mancha de chuva estava e para onde andou nessa grade leve, encontramos sua direção e velocidade reais. Se a nuvem acabou de nascer ou a comparação ficar duvidosa, marcamos o movimento como indisponível em vez de chutar.
- **Falhas visíveis, tela leve e convergência com a `PEA-0017`**: qualquer falha ao fechar o dia no CEMADEN ou buscar o quadro anterior do radar gera alerta imediato no Sentry sem inventar valores substitutos. No celular, o pacote completo de 5 dias para todos os picos pesa cerca de `2 KB` comprimido e é lido em segundo plano, mantendo a interface bem abaixo do limite de meio quadro — e servindo de ponte limpa até a refatoração unificada de entrega em borda pós-`PEA-0017`.

```mermaid
flowchart TD
    Agendamento["Coleta automática a cada 30 min (aresta_backend)"] --> Pluv["CEMADEN: leitura real dos pluviômetros"]
    Agendamento --> Radar["RainViewer: radar agora e 20 min atrás"]

    Pluv --> MeiaNoite["1ª rodada após 00h: sela o total chovido no dia anterior"]
    MeiaNoite --> BancoHist["Histórico diário no banco (retenção de 90 dias)"]
    Pluv --> Ultimas24h["Acumulado real das últimas 24 h por pico"]

    Radar --> Movimento["Compara os dois quadros e mede direção da chuva"]
    Movimento --> EstadoVivo["Retrato climático ao vivo"]
    Ultimas24h --> EstadoVivo

    BancoHist --> CacheApp["App Aresta: cache offline dos últimos 5 dias (atualiza a cada 6 h)"]
    EstadoVivo --> SnapApp["App Aresta: cache offline do mapa (atualiza a cada 10 min)"]

    CacheApp --> Tela["Gráfico de 5 barras e selo honesto de umidade"]
    SnapApp --> Tela
    Agendamento --> Sentry["Sentry: alerta automático se alguma fonte falhar"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Exibir 14 dias de histórico no cartão do pico**: duas semanas de barras comprimem demais o gráfico em telas menores e destacam chuvas antigas que já não influenciam a condição atual da parede; limitar a visualização a **5 dias** entrega exatamente o contexto recente que importa antes de escalar.
- **Manter a janela antiga de 5 dias que misturava pluviômetro com Open-Meteo**: continuaria exibindo previsão de modelo como se fosse chuva medida e não resolveria o estouro diário da cota gratuita do Open-Meteo.
- **Reduzir os pontos consultados no Open-Meteo para caber no limite gratuito**: manteria a restrição de licença não comercial e a dependência de dados simulados para funções que conseguimos resolver melhor com radar real e pluviômetros.
- **Somar leituras parciais de 10 minutos a cada meia hora**: como nosso coletor roda de 30 em 30 minutos, perderíamos dois terços das leituras de 10 minutos e subestimaríamos a chuva real; usar o acumulado fechado de 24 horas à meia-noite captura toda a água que caiu no dia.
- **Transformar cor de radar em milímetros no gráfico de 5 dias**: refletividade de radar estima intensidade instantânea, mas não mede volume acumulado no chão com a precisão de um pluviômetro; por isso o radar entra apenas para indicar chuva ativa sobre o pico.

### Riscos mapeados e como protegemos o projeto

- **Picos no interior sem pluviômetro oficial por perto**: ficam sem o gráfico de 5 dias e, quando não há chuva no radar, exibem `"Sem medição"`. Preferimos essa honestidade explícita a dar falsa segurança de rocha seca, e monitoramos a taxa de cobertura por pico no servidor.
- **Proteção aos celulares com versões anteriores e evolução pós-`PEA-0017`**:
  - Na **Etapa 1**, mantemos os campos antigos funcionando em paralelo, alimentados **exclusivamente por medições reais** (pluviômetros e movimento do radar, nunca valores de modelo), protegendo aplicativos ainda não atualizados.
  - Na **Etapa 2** (após a consolidação da infraestrutura climática dinâmica da `PEA-0017` e atualização da versão mínima), consolidamos o transporte histórico em borda e removemos definitivamente os campos legados do contrato e do banco.
- **Dobro de imagens de radar baixadas a cada 30 minutos**: buscar o quadro de 20 minutos atrás dobra a leitura de blocos do RainViewer para cerca de 48 imagens pequenas por rodada, volume ainda muito leve e acompanhado por alertas de saúde no Sentry caso o serviço externo oscile.
