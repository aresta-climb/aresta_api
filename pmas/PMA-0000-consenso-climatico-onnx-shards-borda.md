# PMA-0000: Consenso Climático ONNX em Shards na Borda e Escala para Picos Parceiros

- **PMA**: PMA-0000
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-31
- **Repositórios Impactados**: aresta_api, aresta_db, aresta_pipelines, aresta_backend, aresta_app

## 1. Resumo

Esta proposta leva o nosso consenso meteorológico calibrado por inteligência artificial para produção até o servidor público de dados dinâmicos, pronto para atender tanto o aplicativo Aresta Climb quanto projetos parceiros da comunidade brasileira de escalada (como o DaPraEscalar) em uma escala de até dois mil picos. Em vez de entregar previsões cruas e isoladas de cada modelo meteorológico em arquivos individuais por pico, passamos a publicar pacotes regionais compactos atualizados a cada trinta minutos contendo cinco dias de chuva e atmosfera observadas no passado e sete dias de previsões calibradas de chuva, variáveis físicas de secagem e risco de raios — tudo a custo mensal zero de nuvem, com contingência automática entre provedores e conformidade territorial garantida na borda. Ficam fora desta entrega as novas telas de clima no aplicativo móvel (previstas na proposta seguinte) e a camada dedicada de alertas imediatos de curtíssimo prazo para as próximas seis horas.

## 2. Problema e Motivação

Quando estruturamos o servidor dinâmico na [PMA-0017](PMA-0017-fundacao-previsao-climatica-multimodelo.md), o caminho natural foi buscar previsões de alguns modelos meteorológicos conhecidos e gravar um arquivo separado para cada pico oficial do catálogo. Na época tínhamos cerca de trinta picos e ainda não havíamos medido com rigor como cada modelo se comporta de verdade nas montanhas e falésias brasileiras.

Nos últimos meses, coletamos e auditamos quatro meses completos de dados reais em todo o Brasil — cruzando mais de quatro mil pluviômetros oficiais filtrados por controle de qualidade, observações horárias de estações meteorológicas, satélites de chuva, sensores de raios em órbita e mais de uma dezena de modelos globais tradicionais e de inteligência artificial. Essa investigação revelou três descobertas que mudam completamente o desenho do sistema:

1. **Comparar modelos crus a olho nu engana o escalador:** modelos individuais — mesmo o mais famoso da previsão tradicional — sofrem com vieses de altitude, erros de volume e falsos alarmes frequentes no relevo brasileiro. Um consenso calibrado em redes neurais compactas combinando nossos doze pilares meteorológicos reduziu drasticamente o erro de temperatura, umidade, vento e radiação, além de superar com folga qualquer modelo isolado na detecção de chuva e tempestades elétricas.
2. **Um arquivo por pico não escala para o Brasil inteiro:** queremos expandir o ecossistema para cerca de dois mil picos — somando os futuros croquis do Aresta aos picos já mapeados por iniciativas parceiras como o DaPraEscalar, que hoje ainda depende de uma única previsão genérica sem histórico observado calibrado nem previsão de raios. Gravar dois mil arquivos individuais a cada meia hora estouraria rapidamente as cotas gratuitas de escrita na nuvem e sobrecarregaria o processamento de dez em dez minutos.
3. **O custo e a fragilidade do modelo atual cobram caro nessa escala:** consultar previsões globais via banco analítico pago deixaria de caber na cota gratuita com dois mil picos, e depender de um único provedor de automação na nuvem deixaria as previsões atrasadas sempre que houvesse instabilidade temporária nos seus servidores.

Como o aplicativo ainda não lançou em produção a tela antiga que lia previsões cruas por modelo, este é o momento ideal para fazer um corte limpo: entregar a base definitiva de consenso calibrado, enxuta, escalável e pronta para todo o ecossistema de escalada.

## 3. Experiência do Usuário e Operação Offline

Embora esta proposta ainda não crie telas novas no aplicativo móvel, ela transforma a qualidade e a disponibilidade dos dados que tanto o Aresta quanto sites parceiros passam a oferecer aos escaladores:

- **Um único consenso confiável em vez de dezenas de curvas conflitantes:** para cada pico cadastrado (seja um croqui oficial do Aresta ou um pico parceiro), o servidor passa a entregar um retrato meteorológico unificado composto por cinco dias de passado observado (chuva real calibrada combinando satélites e pluviômetros saudáveis próximos, junto com a evolução recente de temperatura, umidade, vento e sol) e sete dias de futuro calibrado (probabilidades e volume de chuva em blocos de seis e vinte e quatro horas, curva física de secagem hora a hora nos próximos dois dias e a cada três horas até o sétimo dia, e risco calibrado de raios por turno).
- **Física limpa para cada cliente calcular a secagem da sua rocha:** como uma parede voltada para o norte pode secar quase cinco vezes mais rápido do que uma parede sombreada no inverno, o servidor entrega apenas variáveis físicas calibradas e a evaporação potencial de referência — nunca uma estimativa genérica inventada. Assim, tanto o futuro aplicativo Aresta quanto o DaPraEscalar aplicam o ângulo do sol, o tipo de rocha e a orientação de cada setor sobre a mesma base científica precisa.
- **Descoberta rápida e consumo direto sem cadastro ou burocracia:** o índice global do aplicativo continua leve (pouco mais de cem quilobytes comprimidos mesmo com dois mil picos) e cada grupo regional de cerca de cinquenta picos vizinhos é baixado em um único pacote compacto. Quem navega por vários picos da mesma região já aproveita o mesmo pacote em cache, e sites parceiros consomem o equivalente em texto estruturado diretamente da rede de distribuição com apenas duas requisições simples.
- **Operação offline e transparência absoluta quando falta dado:** no aplicativo, o pacote regional de cada pico baixado offline fica salvo no aparelho com verificação criptográfica de integridade. No pé da via sem sinal, o escalador continua vendo a última atualização recebida com o horário exato de geração preservado. Quando um pico recém-cadastrado ainda não acumulou cinco dias completos de histórico ou quando alguma fonte externa sai do ar por muitas horas, os campos sem medição ficam explicitamente marcados como ausentes — jamais preenchidos com zeros falsos ou valores estimados à mão.

## 4. Fora de Escopo

Para manter a entrega focada na fundação de dados e evitar misturar infraestrutura com interface, ficam explicitamente fora desta proposta:

- **Novas telas, gráficos ou selos visuais de clima, secagem e raios no aplicativo Aresta:** serão desenhados e entregues na proposta imediatamente seguinte, já consumindo o contrato consolidado aqui. No aplicativo, esta entrega limita-se a remover o leitor antigo de séries brutas e adaptar o gerenciador offline para o novo formato de pacotes regionais.
- **Camada de curtíssimo prazo para as próximas seis horas (*nowcasting*):** nosso experimento científico comprovou que assimilar observações ao vivo traz ganho forte exclusivamente nas próximas seis horas — sobretudo usando o satélite de raios em tempo real — e que mantê-la como uma camada independente evita degradar os dias seguintes. Ela entrará na fase seguinte sobre este mesmo contrato.
- **Cálculo de horas de secagem específico por face ou tipo de rocha no servidor:** continua sob responsabilidade de cada aplicativo ou site parceiro, que conhece os atributos individuais de cada setor ou via.
- **Exposição das séries individuais dos doze modelos meteorológicos:** removidas em corte limpo tanto para o aplicativo quanto para parceiros externos.
- **Alteração da camada comunitária aberta:** os votos de grau, comentários e alertas comunitários sob licença aberta permanecem exatamente como estão hoje, sem mudança de formato ou endereço.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0000-anexo-tecnico.md](anexos/PMA-0000-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

A arquitetura divide o mundo climático em duas cadências limpas — **tempo real a cada dez minutos** e **consenso calibrado a cada trinta minutos** — sem disputas de escrita, rodando integralmente nas cotas gratuitas da Cloudflare, do GitHub e do Google Cloud.

### Identidade única de picos e cadastro centralizado de parceiros

Todos os picos — tanto os croquis oficiais quanto os picos parceiros cadastrados em uma área separada do banco de croquis — passam a ser identificados no servidor dinâmico pelo identificador permanente e imutável do Aresta em formato NanoID. Quando um pico parceiro ganhar um croqui oficial no futuro, ele apenas muda de pasta mantendo exatamente o mesmo identificador, sem duplicar previsões nem quebrar a tabela interna de nenhum parceiro.

Antes de entrar no catálogo publicado, a automação do banco de croquis valida automaticamente cada coordenada, consulta o relevo SRTM para garantir altitude precisa e bloqueia qualquer pico localizado em países com restrição de uso de fontes externas.

### Motor de consenso calibrado em ONNX a cada trinta minutos

Toda a coleta pesada de previsão — os modelos globais e de inteligência artificial do armazenamento aberto do Open-Meteo, o WeatherNext 3 lido diretamente do armazenamento em nuvem Zarr do Google (abandonando de vez o BigQuery), a previsão norueguesa do MET Norway e os satélites de chuva e raios — passa a rodar em Python no repositório de pipelines a cada trinta minutos. O sistema também lê as medições recentes dos pluviômetros CEMADEN já arquivadas no nosso data lake, aplicando diariamente o filtro de controle de qualidade para descartar sensores travados ou ruidosos.

Antes da publicação, treinamos e incluímos uma versão horária atualizada do modelo de secagem usando os registros históricos horários do INMET, de modo que os cinco modelos compactos em `onnxruntime` entreguem em poucos segundos de CPU:

- os últimos cinco dias de chuva observada combinando satélite e pluviômetro saudável próximo (com degradação suave nas horas mais recentes em que alguns satélites ainda não chegaram), somados ao histórico de atmosfera recente;
- os próximos sete dias de chuva calibrada em blocos de seis e vinte e quatro horas, a curva de temperatura, umidade, déficit de pressão de vapor, vento, radiação solar, transmissividade e evaporação potencial física (hora a hora por dois dias e a cada três horas até o sétimo dia), além das probabilidades de raios por turno.

### Pacotes regionais equilibrados e entrega direta na CDN

Os picos são agrupados por proximidade geográfica em pacotes equilibrados de até cinquenta picos cada (um único pacote hoje; cerca de quarenta pacotes quando chegarmos a dois mil picos) e gravados diretamente no Cloudflare R2 em Protobuf para o aplicativo e em JSON espelhado para sites parceiros. Cada entrada na tabela de pacotes do índice já traz o endereço completo versionado com a própria assinatura criptográfica de integridade na consulta, permitindo que a CDN da Cloudflare entregue tudo na borda sem passar por nenhum Worker no caminho normal e sem risco de o cliente receber um pacote desatualizado.

Para atender integralmente às restrições territoriais do WeatherNext 3, o mesmo ciclo gera em paralelo um espelho sem essa fonte — aproveitando a capacidade nativa das nossas redes neurais de operar com entradas ausentes — e uma regra gratuita na borda da Cloudflare redireciona apenas visitantes vindos de países restritos para esse espelho.

### Separação de cadências e contingência automática entre nuvens

Enquanto o pipeline de trinta minutos assume toda a previsão pesada e grava um manifesto leve de estado no Cloudflare R2, o orquestrador de dez minutos no Supabase fica ultraleve e focado estritamente em tempo real: radar Doppler, focos de incêndio, avisos oficiais do INMET, leitura viva dos pluviômetros, dados comunitários e montagem do índice global único do aplicativo incorporando os resumos de consenso já prontos.

O disparo a cada trinta minutos continua partindo do Worker de alertas na Cloudflare, que agora ganha inteligência de contingência: antes de acionar o GitHub Actions, ele confere diretamente no R2 a idade do último consenso publicado. Se o ciclo anterior atrasou ou se o GitHub recusar o disparo, o Worker desvia imediatamente a execução para um Cloud Run Job no plano gratuito do Google Cloud rodando a mesma imagem Docker em Python e registra o incidente no Sentry para acompanharmos a frequência de falhas. Uma vez por semana, um ciclo real é desviado propositalmente para o plano B como teste vivo de saúde, e cada publicação na branch principal sincroniza automaticamente a imagem e as credenciais no Google Cloud.

```mermaid
flowchart TD
    DB["Banco de Croquis (oficiais e picos parceiros por NanoID)"] --> PIPE["Pipeline Python a cada 30 min (GitHub Actions + plano B Cloud Run)"]
    FONTES["12 Modelos Globais e IA + Satelites + Pluviometros filtrados"] --> PIPE
    PIPE --> ONNX["5 Modelos ONNX (5d passado + 7d chuva, secagem e raios)"]
    ONNX --> R2["Cloudflare R2 (pacotes regionais Protobuf/JSON + espelho territorial)"]
    RT["Orquestrador 10 min (radar, incendios, avisos INMET e comunidade)"] --> R2
    R2 --> CDN["CDN Cloudflare (entrega direta e filtro territorial na borda)"]
    CDN --> CONSUMO["Aplicativo Aresta e Sites Parceiros (ex.: DaPraEscalar)"]
```

## 6. Decisões, Alternativas e Riscos

### Caminhos avaliados e descartados

- **Manter as séries individuais de cada modelo meteorológico no servidor dinâmico:** descartado porque nossa avaliação de quatro meses demonstrou que a leitura ingênua de modelos individuais ou médias simples tem desempenho muito inferior ao consenso calibrado, além de multiplicar o tamanho dos pacotes. Como essa tela ainda não chegou às lojas, o corte limpo elimina código morto e reduz drasticamente a banda.
- **Dividir os pacotes por estado brasileiro em vez de grupos espaciais equilibrados:** descartado porque estados com grande concentração de escalada (como Minas Gerais e Rio de Janeiro) gerariam arquivos desproporcionalmente grandes, enquanto estados menores teriam pacotes quase vazios. Grupos espaciais de tamanho fixo mantêm todos os pacotes leves e aproveitam a localidade geográfica de quem navega por uma serra.
- **Criar uma API REST de leitura atrás de um Cloudflare Worker para parceiros:** descartado porque, no plano gratuito da Cloudflare, toda requisição que passa por um Worker consome a cota diária mesmo quando respondida em cache. Publicar arquivos JSON diretamente no R2 atrás da CDN oferece tráfego gratuito ilimitado e exige apenas duas requisições simples de qualquer site parceiro.
- **Seguir lendo o WeatherNext 3 pelo BigQuery:** descartado porque expandir para dois mil picos ultrapassaria a cota gratuita mensal do BigQuery e geraria custo recorrente. Ler diretamente do armazenamento em nuvem Zarr elimina esse custo e ainda reduz em alguns minutos a latência de publicação.
- **Criar um sexto modelo ONNX para o passado recente ou injetar observações nos modelos de sete dias agora:** descartado com base em experimento controlado. O modelo areal atual já mantém alta correlação nas primeiras seis horas usando apenas satélite de baixa latência (sem precisar de um modelo extra), e a assimilação de observações para previsão futura só gera ganho nas próximas seis horas — sendo muito mais limpa e precisa como uma camada de *nowcasting* separada na próxima fase.
- **Usar runners alternativos ainda atrelados ao GitHub como plano de contingência:** descartado porque eles continuam dependentes do plano de controle do GitHub Actions e caem juntos em uma indisponibilidade geral do serviço. Um Cloud Run Job no Google Cloud garante independência real entre nuvens distintas dentro da cota sempre gratuita.
- **Manter um campo separado de assinatura criptográfica além do link versionado:** descartado porque embutir a assinatura completa diretamente no parâmetro de versão do endereço entregue pelo índice elimina duplicação de metadados e impede que um cliente esqueça de furar o cache da borda ao baixar um pacote atualizado.

### Riscos mapeados e como protegemos o projeto

- **Falha parcial ou atraso de fontes meteorológicas externas:** em vez de travar o ciclo ou publicar previsões vazias, o pipeline reaproveita a última rodada válida de cada fonte por até vinte e quatro horas e passa marcação explícita de ausência acima desse limite para a máscara nativa das redes neurais. Se menos de quatro pilares ativos — ou nenhum dos quatro modelos líderes — estiverem disponíveis, a publicação é abortada de forma segura para preservar o último pacote íntegro na borda, com alerta imediato no Sentry.
- **Conformidade territorial com a licença do WeatherNext 3:** protegida em duas camadas independentes — rejeição de picos em países restritos ainda na validação do cadastro e redirecionamento automático na borda da Cloudflare para o espelho sem WeatherNext 3 sempre que a requisição partir de um país restrito.
- **Envelhecimento silencioso de credenciais ou imagem no plano B (Cloud Run):** mitigado pela sincronização automática de imagem e segredos em cada integração na branch principal e pelo teste real semanal em produção, que expõe imediatamente qualquer desalinhamento antes de uma queda real do GitHub.
- **Sobrescrita fora de ordem entre o ciclo principal e uma recuperação atrasada:** mitigada por uma checagem de data de geração antes da troca do manifesto final — nenhuma execução mais antiga pode sobrescrever um consenso mais recente já publicado.
- **Estouro de tempo de execução no orquestrador de dez minutos ao compor dois mil picos:** mitigado porque o orquestrador de dez minutos deixa de coletar e processar séries pesadas de previsão e passa apenas a incorporar um bloco compacto pré-serializado em Protobuf, além de contar com o monitoramento independente de frescor na máquina virtual de serviços.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: `proto/dinamico.proto`, `proto/picos_parceiros.proto` e `openapi/clima_dinamico.yaml` (com geração automática dos clientes tipados em Dart, TypeScript e Python).

A entrega coordena cinco repositórios respeitando estritamente a separação de responsabilidades do ecossistema:

- **`aresta_api`**: define o novo contrato unificado de consenso climático, pacotes regionais, manifesto de estado e catálogo de picos parceiros, remove em corte limpo o formato antigo de previsões individuais por modelo e atualiza o documento público de licenciamento e atribuição das fontes meteorológicas.
- **`aresta_db`**: cria a área isolada para cadastro de picos parceiros identificada por NanoID, valida altitude SRTM, unicidade de identificadores e restrições geográficas na automação de integração e publica o catálogo compilado de picos parceiros na borda de serving.
- **`aresta_pipelines`**: treina e versiona a nova versão horária do modelo de secagem, assume a coleta do WeatherNext 3 via Zarr, do PARDIG e do MET Norway, executa a inferência em lote dos cinco modelos ONNX (nas versões completa e sem WeatherNext 3) integrando os pluviômetros filtrados do data lake, publica os pacotes regionais e o índice JSON no Cloudflare R2 e mantém a imagem de contingência no Google Cloud Run.
- **`aresta_backend`**: remove os coletores de previsão migrados do orquestrador de dez minutos (deixando-o focado em tempo real e na composição do índice global único do aplicativo), adiciona a decisão automática de contingência e o teste semanal no Worker de alertas, configura a regra territorial na borda da Cloudflare e estende o monitor independente de saúde.
- **`aresta_app`**: remove o decodificador antigo de previsões individuais por modelo e adapta a camada de sincronização e cache offline para baixar e validar os novos pacotes regionais deduplicados de consenso, deixando qualquer mudança visual para a proposta seguinte.
