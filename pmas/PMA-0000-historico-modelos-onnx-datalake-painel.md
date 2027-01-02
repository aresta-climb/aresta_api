# PMA-0000: Histórico Imutável dos Modelos ONNX no Data Lake, Ensembles 4×/dia e Painel Climático Unificado

- **PMA**: PMA-0000
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2027-01-01
- **Repositórios Impactados**: aresta_api, aresta_pipelines, aresta_backend, aresta_painel

## 1. Resumo

Esta proposta passa a gravar de forma contínua e imutável no nosso Data Lake histórico todas as saídas dos nossos cinco modelos meteorológicos de inteligência artificial (chuva por turno, chuva diária, variáveis físicas de secagem, risco de raios e chuva observada fundida) junto aos pluviômetros filtrados, na frequência máxima em que seus insumos se atualizam. Além disso, eleva os dois grandes ensembles físicos globais para quatro rodadas diárias, completa o arquivamento nacional da chuva por satélite em paridade com a base histórica usada no treino e unifica o Painel de Observabilidade para exibir a saúde de 100% das fontes do ecossistema e inspecionar arquivos colunares Parquet sob demanda.

## 2. Problema e Motivação

Ao longo dos últimos meses, construímos uma base meteorológica extensa para o Aresta Climb: coletamos previsões de mais de duas dezenas de fontes globais e regionais, observações de satélites e pluviômetros de todo o Brasil, e treinamos cinco redes neurais compactas para entregar previsões calibradas de chuva, secagem de rocha e risco de raios, além de uma estimativa observacional fundida de chuva real. Na proposta irmã PMA-0068, estruturamos como o retrato mais recente desse consenso chega ao aplicativo e a projetos parceiros.

Ao auditar o que efetivamente fica guardado no histórico ao longo do tempo, porém, encontramos quatro lacunas importantes que nos impedem de medir com honestidade como nossos modelos se comportam no mundo real ao longo das estações:

- **Nossos próprios modelos ainda não deixam rastro histórico contínuo:** as redes neurais estão versionadas e validadas em código, mas nenhuma rotina grava no Data Lake o que cada modelo previu ou mediu a cada nova rodada ao longo do dia. Sem esse histórico imutável, não conseguimos acompanhar a curva de acerto hora a hora nem detectar perda de qualidade quando o clima muda do verão úmido para o inverno seco.
- **Misturar o que sabíamos na hora com o que descobrimos semanas depois distorce a avaliação:** na chuva observada, sensores e satélites chegam em tempos muito diferentes — pluviômetros e raios em minutos, chuva horária do INPE e satélite PARDIG em poucas horas, satélite IMERG apenas meio dia depois, e o controle de qualidade simétrico de trinta e um dias dos pluviômetros só fecha dezesseis dias após o evento. Sem separar estágios imutáveis no histórico, ou perdemos o retrato fiel do que estava disponível na hora, ou contaminamos o conjunto científico de treino com dados incompletos.
- **Paridade incompleta nos insumos contínuos frente ao histórico usado no treino:** dois grandes ensembles físicos (ECMWF e GEFS) ainda são puxados apenas uma vez ao dia pelo espelho público, embora suas agências publiquem quatro rodadas diárias gratuitas; além disso, o satélite PARDIG hoje só guarda cerca de duzentos pontos em produção em vez do recorte do Brasil inteiro, impedindo validar todos os quatro mil pluviômetros públicos do país nos futuros retreinamentos anuais.
- **Painel de Observabilidade parcialmente cego:** o painel administrativo hoje mostra apenas as treze fontes originais do backend e só consegue abrir arquivos JSON comprimidos, deixando invisíveis na interface todas as fontes novas em formato Parquet coletadas pelos pipelines (inclusive o próprio WeatherNext 3 recém-migrado e os modelos do Aresta).

Resolver essas quatro frentes em conjunto garante que, desde já em modo sombra, cada previsão e medição gerada pelo ecossistema fique auditável, comparável e pronta para evoluir os modelos ao longo dos doze meses do ano.

## 3. Experiência do Usuário e Operação Offline

Para o **escalador usando o aplicativo móvel**, esta entrega é invisível no curto prazo — nenhuma tela muda agora — mas é o que sustenta a confiabilidade das previsões nos próximos ciclos: passamos a medir continuamente o erro real de cada modelo em cada serra do país e o quanto a estimativa provisória de chuva diverge da medição definitiva, sem jamais fabricar ou interpolar dados inexistentes. A operação offline do aplicativo no pé da via permanece integralmente preservada.

Para **mantenedores e colaboradores que operam o Painel Aresta**, a experiência passa a ser unificada em uma única tela de acompanhamento:

- Na aba de saúde climática, todas as fontes aparecem organizadas por grupo (observações em tempo real, satélites e radares, previsões determinísticas, ensembles globais e modelos próprios do Aresta), indicando com transparência a última rodada coletada, o estado real e a versão ativa de cada rede neural.
- No explorador histórico, qualquer dia — tanto na janela quente recente quanto nos pacotes arquivados no Google Drive — passa a listar e abrir sob demanda tanto arquivos JSON quanto arquivos Parquet das fontes estendidas e dos modelos do Aresta, filtrando por ponto ou região de interesse.
- Quando um estágio futuro ainda não amadureceu (por exemplo, o consolidado do dia seguinte ou o conjunto definitivo de dezesseis dias) ou uma fonte externa estiver ausente, o painel exibe explicitamente o estado de pendência ou ausência, sem preencher lacunas com zeros.

## 4. Fora de Escopo

- **Publicação pública do consenso climático no servidor dinâmico e adaptação do aplicativo móvel:** já cobertas de forma independente na proposta irmã PMA-0068 (esta proposta foca exclusivamente no histórico privado do Data Lake, na paridade dos insumos e na observabilidade no Painel, sendo compatível com as versões atuais e futuras dos modelos).
- **Novas telas ou mudanças visuais de clima no aplicativo móvel:** pertencem à proposta de interface do usuário que virá após a estabilização da camada de dados.
- **Alertas imediatos e *nowcasting* de curtíssimo prazo (0 a 2 horas, passo de 5 a 10 minutos):** exigem novos modelos focados em radar Doppler e satélite infravermelho ao vivo e execução contínua fora do agendador de trinta minutos; ficam para uma fase dedicada (com possibilidade de uso da máquina virtual de serviços).
- **Coleta horária em tempo real das estações automáticas do INMET:** depende da emissão pendente da credencial oficial da API do órgão; quando liberada, integrará naturalmente o estágio consolidado do dia seguinte sem alterar o desenho desta proposta.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0000-anexo-tecnico.md](anexos/PMA-0000-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

A arquitetura mantém uma separação rígida entre estado operacional leve e arquivo histórico de longo prazo: o banco relacional no Supabase Postgres continua livre de séries históricas, enquanto o Cloudflare R2 privado atua como camada quente de quatorze dias e o Google Drive guarda o arquivo frio permanente em pacotes `tar` indexados por posição de byte.

```mermaid
flowchart TD
    INS["1. Insumos na Frequência Máxima\nEnsembles 4×/dia (GCS/AWS/Dynamical),\nPARDIG Brasil inteiro, satélites e pluviômetros"]
    INF["2. Inferência Contínua ONNX (CPU)\nModelos de chuva, secagem e raios a cada\nrodada nova de pilar + fusão observacional"]
    EST["3. Três Estágios Imutáveis de Chuva Real\nProvisório (na hora) -> Consolidado (D+1)\n-> Definitivo com QC 31 dias (D+16)"]
    R2["4. Camada Quente no Cloudflare R2 (14 dias)\nParquets por rodada/estágio + arquivos leves\nde estado de saúde dos pipelines"]
    DRV["5. Arquivo Frio no Google Drive\nEmpacotamento diário em D-2 e anexo incremental\ndo estágio definitivo D+16 no mesmo pacote"]
    PNL["6. Painel Aresta (Cloudflare Worker)\nSaúde unificada de 100% das fontes +\nleitura seletiva de Parquet sob demanda"]

    INS --> INF
    INS --> EST
    INF --> R2
    EST --> R2
    R2 --> DRV
    EST -. "anexo incremental após D-2" .-> DRV
    R2 --> PNL
    DRV -. "leitura por faixa de bytes" .-> PNL
```

### Insumos completos na frequência máxima

No coletor em Python rodando no GitHub Actions a cada trinta minutos, os dois ensembles físicos que hoje vêm apenas uma vez por dia do espelho Dynamical.org passam a ser lidos diretamente das nuvens abertas oficiais — o ensemble completo do ECMWF no Google Cloud Storage e o ensemble GEFS na AWS Open Data — quatro vezes ao dia e com todas as variáveis de chuva, temperatura, umidade, vento, rajadas, nuvens, radiação e energia convectiva. As duas cópias diárias redundantes no espelho são aposentadas, preservando no Dynamical.org apenas o ensemble de inteligência artificial do ECMWF (que já sai quatro vezes ao dia) e os satélites IMERG e CHIRPS. Em paralelo, o mesmo pipeline passa a arquivar a chuva do satélite PARDIG no recorte esparso do Brasil inteiro com catálogo de quadros válidos, garantindo paridade total com a base histórica do treino.

### Inferência contínua e os três estágios imutáveis

Os quatro modelos de previsão de médio prazo (chuva de seis horas, chuva diária, secagem e risco de raios) consomem exclusivamente os doze pilares atmosféricos, cujo membro mais rápido atualiza a cada hora. Assim, ao final de cada ciclo de trinta minutos, o pipeline verifica se algum dos doze pilares publicou uma rodada mais recente; havendo novidade, executa as redes neurais em CPU via `onnxruntime` em frações de segundo e grava uma nova fotografia imutável em Parquet comprimido com `zstd`, separando picos públicos de pontos privados de calibração. Cada fotografia registra a versão exata da rede, sua assinatura criptográfica e quais pilares estavam vivos naquele instante — permitindo comparar gerações de modelos lado a lado e acompanhar a degradação controlada quando alguma fonte atrasa.

Para as medições observadas de chuva (pluviômetros limpos e fusão areal/híbrida com satélites), o histórico preserva três estágios distintos sem nunca sobrescrever os anteriores:

1. **Estágio provisório (no fechamento do bloco):** estritamente causal, usando apenas o histórico passado de trinta dias para filtrar pluviômetros e os sensores já disponíveis na hora (sem esperar satélites tardios). Retrata exatamente o que o sistema enxergava no momento real.
2. **Estágio consolidado do dia seguinte:** gerado cerca de dezoito a vinte e quatro horas depois, quando chegam o satélite IMERG e eventuais quadros atrasados de chuva horária (e, futuramente, os dados horários do INMET), ainda antes de o dia ser selado para o arquivo frio.
3. **Estágio definitivo de conjunto científico:** reprocessado dezesseis dias após o evento, quando a janela móvel simétrica de trinta e um dias do controle de qualidade dos pluviômetros e o satélite CHIRPS estão completos. Como o pacote diário já foi arquivado no Google Drive dois dias após o evento, esse estágio definitivo é anexado de forma incremental ao mesmo pacote `tar` diário e ao seu índice, reaproveitando o mecanismo seguro já em operação para o satélite CHIRPS.

Além dos blocos de seis horas, o pipeline publica no armazenamento de objetos um selo diário leve indicando quais pluviômetros passaram no controle de qualidade causal, permitindo que o fluxo de dez minutos filtre leituras recentes sem duplicar a lógica de qualidade em outra linguagem.

### Painel de Observabilidade unificado com Parquet sob demanda

A API privada do Painel, executada em Cloudflare Worker, deixa de consultar apenas a tabela transacional do orquestrador de dez minutos e passa a ler também os arquivos leves de estado gravados no Cloudflare R2 pelos coletores estendidos e pelos modelos do Aresta. Com isso, a saúde de 100% das fontes aparece unificada por categoria sem adicionar consultas nem espaço ao Supabase Postgres.

No explorador histórico, a listagem reconhece todas as pastas de previsões, observações e modelos próprios tanto no formato JSON quanto em Parquet. Quando um mantenedor abre um arquivo Parquet específico — esteja ele na janela quente do R2 ou dentro de um pacote frio no Google Drive acessado por faixa de bytes — o Worker decodifica apenas as colunas e registros solicitados usando bibliotecas JavaScript leves (`hyparquet` e `fzstd`), aplicando filtro por ponto e limite de linhas para responder rápido sem pressionar a memória do ambiente.

## 6. Decisões, Alternativas e Riscos

### Decisões avaliadas e caminhos descartados

- **Guardar o histórico dos modelos no Supabase Postgres:** descartado porque o banco gratuito de 500 MB destina-se apenas a estado transacional leve; replicar a estratégia do Data Lake em Parquet no R2 com arquivamento no Google Drive mantém custo zero e escala linearmente com novos picos e versões de modelos.
- **Executar a inferência provisória a cada dez minutos na Edge Function do Supabase reescrevendo os modelos em TypeScript:** descartado para a suíte atual porque os quatro modelos de médio prazo não consomem nenhuma fonte de dez minutos e a fusão observacional vigente opera em blocos de seis horas dependendo de satélites e raios coletados apenas nos pipelines em Python. Manter um único runtime em Python com `onnxruntime` elimina divergência numérica entre treino e produção; quando surgir o futuro modelo de curtíssimo prazo (*nowcasting*), a máquina virtual de serviços já estará disponível para rodar a mesma inferência em Python sem o teto de CPU da Edge Function.
- **Sobrescrever a medição observada conforme chegam dados mais completos:** descartado porque apagaria a evidência do quanto o retrato provisório e o consolidado do dia seguinte erram frente à verdade científica de dezesseis dias, impedindo auditar o impacto real na experiência do escalador.
- **Salvar o estágio definitivo apenas em pacotes mensais separados em vez de anexar aos pacotes diários:** descartado como destino único porque dificultaria comparar, no mesmo dia do explorador do Painel, os três estágios lado a lado; anexar ao pacote diário no Google Drive mantém o catálogo histórico uniforme por data.
- **Aposentar integralmente o espelho Dynamical.org:** descartado porque, embora dois ensembles físicos sejam melhores diretamente nas nuvens oficiais (quatro rodadas diárias em vez de uma), o espelho continua sendo o acesso gratuito mais simples e confiável para o ensemble de IA do ECMWF (quatro rodadas diárias) e para os satélites IMERG e CHIRPS.

### Riscos concretos e como protegemos o sistema

- **Pressão de memória ou CPU ao abrir arquivos Parquet grandes de grade nacional no Cloudflare Worker:** mitigado pela leitura seletiva de colunas e grupos de linhas sob demanda, filtro obrigatório por ponto ou recorte geográfico nas grades nacionais e teto rígido de registros retornados por requisição (com indicação explícita de truncamento em vez de falha silenciosa).
- **Aumento no tempo do ciclo de trinta minutos ao coletar quatro rodadas diárias de dois ensembles pesados e rodar inferência:** mitigado porque os ciclos sinóticos chegam espaçados de seis em seis horas (no máximo uma rodada nova por ciclo de coleta), a leitura usa faixas de bytes coalescidas apenas nos parâmetros úteis e a inferência dos cinco modelos leva menos de um segundo em lote para toda a malha atual. Caso o tempo se aproxime do limite do agendador, os coletores pesados podem ser fatiados em um workflow paralelo independente sem alterar contratos.
- **Evolução futura de modelos (por exemplo, a versão horária de secagem da PMA-0068) quebrar a leitura de arquivos antigos:** mitigado pelo carimbo explícito de versão do modelo e assinatura do artefato em cada rodada arquivada, permitindo que múltiplas versões convivam no mesmo histórico sem migração destrutiva.
- **Vazamento de pontos residenciais privados para pastas públicas do histórico:** mitigado mantendo estritamente a separação física entre o ramo público e o ramo de calibração nas saídas dos cinco modelos (exatamente como já ocorre nos insumos externos), validada em testes automatizados.
- **Falha transitória ou corrida no anexo incremental do estágio definitivo no Google Drive:** mitigado pela validação criptográfica prévia de integridade do índice e do pacote frio antes e depois de cada anexo, abortando sem corromper o arquivo existente caso haja divergência.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: `openapi/clima_dinamico.yaml` e `openapi/painel.yaml` (com geração automática dos clientes tipados em Dart, TypeScript e Python).

A entrega coordena quatro repositórios respeitando estritamente as fronteiras do ecossistema:

- **`aresta_api`**: estende os contratos de dados do Data Lake histórico (incluindo os novos prefixos de modelos próprios, estágios observacionais e recorte nacional do PARDIG) e da API privada do Painel (saúde unificada por categoria e consulta paginada/filtrada de arquivos Parquet), compilando os bindings tipados.
- **`aresta_pipelines`**: eleva os coletores diretos dos ensembles do ECMWF e do GEFS para quatro rodadas diárias completas (aposentando as cópias diárias redundantes no Dynamical.org), adiciona o arquivamento nacional do PARDIG, implementa a inferência contínua em modo sombra dos cinco modelos ONNX mais os pluviômetros filtrados nos três estágios imutáveis (com anexo incremental no Google Drive para o estágio definitivo) e publica os arquivos leves de estado e saúde no Cloudflare R2.
- **`aresta_backend`**: atualiza a API privada do Painel para consolidar a saúde de todas as fontes a partir dos arquivos de estado no R2, reconhecer integralmente as pastas do Data Lake v2 e decodificar arquivos Parquet comprimidos sob demanda tanto na camada quente quanto no arquivo frio do Google Drive, mantendo o arquivador diário compatível com todas as novas chaves.
- **`aresta_painel`**: evolui a interface web privada para agrupar todas as fontes do ecossistema na tela de saúde climática e exibir, no explorador histórico, os epochs em formato Parquet, os metadados de versão dos modelos Aresta e a comparação entre os estágios provisório, consolidado e definitivo.
