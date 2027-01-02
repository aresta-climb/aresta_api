# PMA-0073: Histórico Imutável dos Modelos ONNX em Escala Nacional, 100% Open Data e Painel Climático Unificado

- **PMA**: PMA-0073
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2027-01-02
- **Repositórios Impactados**: aresta_api, aresta_pipelines, aresta_backend, aresta_painel

## 1. Resumo

Esta proposta expande o nosso Data Lake histórico para gravar de forma contínua e imutável todas as saídas dos cinco modelos meteorológicos de inteligência artificial do Aresta junto aos insumos brutos em escala nacional — cobrindo não só os picos públicos e pontos privados de calibração, mas todas as mais de quatro mil e quinhentas estações pluviométricas e meteorológicas públicas do Brasil, mantendo custo mensal zero ao ajustar a janela quente do Cloudflare R2 para cinco dias com arquivamento permanente no Google Drive. No mesmo movimento, elevamos os grandes ensembles físicos globais para quatro rodadas diárias, migramos os dois últimos ensembles restantes para distribuições abertas oficiais (zerando 100% das chamadas à API HTTP da Open-Meteo e aposentando o proxy reverso da máquina virtual e a fonte redundante MET Norway) e unificamos o Painel de Observabilidade para exibir todas as fontes e inspecionar arquivos Parquet grandes por leitura seletiva de faixa de bytes.

## 2. Problema e Motivação

Ao longo dos últimos meses, construímos uma base meteorológica extensa para o Aresta Climb: coletamos previsões de mais de duas dezenas de fontes globais e regionais, observações de satélites e pluviômetros de todo o Brasil, e treinamos cinco redes neurais compactas para entregar previsões calibradas de chuva, secagem de rocha e risco de raios, além de uma estimativa observacional fundida de chuva real. Na proposta irmã [PMA-0068](PMA-0068-consenso-climatico-onnx-shards-borda.md), estruturamos como o retrato mais recente desse consenso chega ao aplicativo e a projetos parceiros.

Ao auditar o que efetivamente fica guardado no histórico ao longo do tempo e como a coleta escala para o país inteiro, porém, encontramos cinco lacunas importantes:

- **Nossos próprios modelos ainda não deixam rastro histórico contínuo:** as redes neurais estão versionadas e validadas em código, mas nenhuma rotina grava no Data Lake o que cada modelo previu ou mediu a cada nova rodada ao longo do dia. Sem esse histórico imutável, não conseguimos acompanhar a curva de acerto hora a hora nem detectar perda de qualidade quando o clima muda do verão úmido para o inverno seco.
- **Misturar o que sabíamos na hora com o que descobrimos semanas depois distorce a avaliação:** na chuva observada, sensores e satélites chegam em tempos muito diferentes — pluviômetros e raios em minutos, chuva horária do INPE e satélite PARDIG em poucas horas, satélite IMERG apenas meio dia depois, e o controle de qualidade simétrico de trinta e um dias dos pluviômetros só fecha dezesseis dias após o evento. Sem separar estágios imutáveis no histórico, ou perdemos o retrato fiel do que estava disponível na hora, ou contaminamos o conjunto científico de treino com dados incompletos.
- **Amostra histórica pequena demais frente à rede nacional de pluviômetros:** gravar previsões em produção apenas para cerca de duzentos pontos de calibração deixa mais de quatro mil estações públicas do CEMADEN e do INMET sem previsões pareadas no futuro, reduzindo em mais de vinte vezes o volume de dados reais disponíveis para retreinar os modelos nos próximos anos.
- **Dependência residual de APIs com cota e fontes redundantes:** dois grandes ensembles físicos (ECMWF e GEFS) ainda são puxados apenas uma vez ao dia pelo espelho público, enquanto outros dois ensembles (ICON-EPS e GEM-GEPS) ainda consomem a API da Open-Meteo passando por um proxy dedicado na máquina virtual gratuita de um gigabyte de RAM — impedindo escalar para milhares de pontos e ocupando memória preciosa na VM. Além disso, o satélite PARDIG em produção ainda salva apenas pontos isolados em vez do Brasil inteiro, e o serviço MET Norway fora da Escandinávia apenas redistribui o mesmo modelo ECMWF de nove quilômetros que já coletamos diretamente.
- **Painel de Observabilidade parcialmente cego:** o painel administrativo hoje mostra apenas as fontes originais do backend e só consegue abrir arquivos JSON comprimidos inteiros na memória, deixando invisíveis todas as fontes novas em formato Parquet coletadas pelos pipelines e tornando inviável inspecionar arquivos nacionais de dezenas de megabytes em um Worker de borda.

Resolver essas cinco frentes em conjunto elimina a última dependência de APIs meteorológicas com limite de cota, economiza memória na infraestrutura gratuita e garante um acervo científico completo e auditável para todo o Brasil ao longo dos doze meses do ano.

## 3. Experiência do Usuário e Operação Offline

Para o **escalador usando o aplicativo móvel**, esta entrega é invisível no curto prazo — nenhuma tela muda agora — mas é o alicerce da confiabilidade das previsões nas próximas estações: passamos a medir continuamente o erro real de cada modelo em milhares de estações reais de norte a sul do país e o quanto a estimativa provisória de chuva diverge da medição definitiva, sem jamais fabricar ou interpolar dados inexistentes. A operação offline do aplicativo no pé da via permanece integralmente preservada.

Para **mantenedores e colaboradores que operam o Painel Aresta**, a experiência passa a ser unificada e ágil mesmo com arquivos nacionais grandes:

- Na aba de saúde climática, todas as fontes ativas aparecem organizadas por grupo (observações em tempo real, satélites e radares, previsões determinísticas, ensembles globais e modelos próprios do Aresta), indicando com transparência a última rodada coletada, o estado real e a versão ativa de cada rede neural — sem ruído de fontes aposentadas.
- No explorador histórico, qualquer dia — tanto na janela quente de cinco dias quanto nos pacotes arquivados no Google Drive — passa a listar e abrir sob demanda tanto arquivos JSON quanto arquivos Parquet das fontes estendidas, das estações públicas e dos modelos do Aresta, filtrando por ponto ou célula sem baixar o arquivo inteiro.
- Quando um estágio futuro ainda não amadureceu (por exemplo, o consolidado do dia seguinte ou o conjunto definitivo de dezesseis dias) ou uma fonte externa estiver ausente, o painel exibe explicitamente o estado de pendência ou ausência, sem preencher lacunas com zeros.

## 4. Fora de Escopo

- **Publicação pública do consenso climático no servidor dinâmico e adaptação do aplicativo móvel:** já cobertas de forma independente na proposta irmã [PMA-0068](PMA-0068-consenso-climatico-onnx-shards-borda.md), que deve ser concluída antes do desligamento definitivo do proxy Open-Meteo na máquina virtual.
- **Novas telas ou mudanças visuais de clima no aplicativo móvel:** pertencem à proposta de interface do usuário que virá após a estabilização da camada de dados.
- **Alertas imediatos e *nowcasting* de curtíssimo prazo (0 a 2 horas, passo de 5 a 10 minutos):** exigem novos modelos focados em radar Doppler e satélite infravermelho ao vivo e execução contínua fora do agendador de trinta minutos; ficam para uma fase dedicada (aproveitando inclusive a memória liberada na máquina virtual de serviços).
- **Coleta horária em tempo real das estações automáticas do INMET:** depende da emissão pendente da credencial oficial da API do órgão; quando liberada, integrará naturalmente o estágio consolidado do dia seguinte sem alterar o desenho desta proposta.
- **Reescrita de pacotes históricos antigos já selados no Google Drive para apagar leituras antigas do MET Norway:** os pacotes diários no arquivo frio são imutáveis por desenho; encerramos a coleta ativa e a camada quente, mantendo os arquivos históricos antigos intactos sem risco de corrupção.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0073-anexo-tecnico.md](anexos/PMA-0073-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

A arquitetura mantém o banco relacional no Supabase Postgres totalmente livre de séries históricas, enquanto o Cloudflare R2 privado atua como **camada quente de cinco dias** (com menos de quatro gigabytes ocupados mesmo na escala nacional de quase cinco mil pontos) e o Google Drive guarda o arquivo frio permanente de vinte e oito terabytes em pacotes `tar` indexados por posição de byte.

```mermaid
flowchart TD
    INS["1. Insumos 100% Open Data\nEnsembles 4×/dia (ECMWF, GEFS, DWD, ECCC),\nPARDIG Brasil inteiro, satélites e pluviômetros"]
    INF["2. Inferência Contínua ONNX (CPU)\nMesma malha de ~4.815 pontos no GitHub Actions\ne no plano B do Google Cloud Run"]
    EST["3. Três Estágios Imutáveis de Chuva Real\nProvisório (na hora) -> Consolidado (D+1)\n-> Definitivo com QC 31 dias (D+16)"]
    R2["4. Camada Quente no Cloudflare R2 (5 dias)\nParquets ordenados por célula em 3 ramos:\npicos públicos, estações públicas e calibração"]
    DRV["5. Arquivo Frio no Google Drive (D-2)\nEmpacotamento diário + anexo incremental\ndo estágio definitivo D+16 no mesmo pacote"]
    PNL["6. Painel Aresta (Cloudflare Worker)\nSaúde unificada + leitura parcial Parquet\npor faixa de bytes no R2 e no Drive"]

    INS --> INF
    INS --> EST
    INF --> R2
    EST --> R2
    R2 --> DRV
    EST -. "anexo incremental após D-2" .-> DRV
    R2 --> PNL
    DRV -. "leitura seletiva de blocos" .-> PNL
```

### Insumos 100% Open Data, aposentadoria da Open-Meteo API e fim do MET Norway

No coletor em Python rodando a cada trinta minutos, toda a malha de ensembles passa a vir exclusivamente de nuvens e portais abertos oficiais, sem cota nem chave paga:

- O ensemble completo do ECMWF no Google Cloud Storage e o ensemble GEFS na AWS Open Data sobem para quatro rodadas diárias com todas as variáveis de chuva, temperatura, umidade, vento, rajadas, nuvens, radiação e energia convectiva — aposentando as duas cópias diárias redundantes no espelho Dynamical.org (onde ficam apenas o ensemble de inteligência artificial do ECMWF e os satélites IMERG e CHIRPS).
- Os dois últimos ensembles que ainda dependiam da API da Open-Meteo migram diretamente para os portais oficiais: o ICON-EPS (quarenta membros, quatro vezes ao dia) direto do serviço meteorológico alemão DWD e o GEM-GEPS (vinte e um membros, duas vezes ao dia) direto do portal aberto canadense ECCC Datamart, onde cada arquivo já agrupa todos os membros de uma variável.
- Em paralelo, o satélite PARDIG passa a ser arquivado no recorte esparso do Brasil inteiro com catálogo de quadros válidos, e encerramos em definitivo a coleta do serviço MET Norway (que no Brasil apenas repete o modelo ECMWF de nove quilômetros já coletado na origem).

Com a conclusão da PMA-0068 (que retira os antigos coletores de previsão da função de dez minutos no Supabase) somada a essa migração dos ensembles, o ecossistema zera 100% das requisições HTTP à Open-Meteo. Isso permite **descomissionar integralmente o proxy reverso Open-Meteo** na máquina virtual gratuita do Google Cloud, liberando memória e removendo um contêiner e uma sonda de monitoramento desnecessários.

### Escala nacional de ~4.815 pontos, retenção de 5 dias e plano B idêntico no Cloud Run

Como a coleta vem de arquivos abertos por região e não mais de chamadas pagas por coordenada, o custo extra de extrair todas as mais de quatro mil e quinhentas estações públicas (CEMADEN e INMET) junto aos picos e pontos privados é mínimo: depois de deduplicar pela grade nativa de cada modelo, toda a malha nacional colapsa em cerca de duas a três mil células únicas por modelo. Tanto o cadastro do CEMADEN quanto o cadastro de estações automáticas do INMET (que responde sem chave de acesso) são atualizados automaticamente a cada vinte e quatro horas no mesmo ciclo diário de cadastro, garantindo que qualquer estação recém-inaugurada no país passe a receber previsões no dia seguinte sem nenhuma edição manual.

Para manter a organização limpa e preservar rigorosamente a privacidade dos pontos residenciais com câmera, os arquivos Parquet ficam separados em três ramos independentes: picos públicos, estações públicas nacionais e pontos privados de calibração. O volume total diário fica em torno de setecentos e vinte megabytes comprimidos; ao reduzir a retenção quente do R2 de quatorze para **cinco dias**, a camada quente estabiliza em menos de quatro gigabytes (folga ampla dentro da cota gratuita de dez gigabytes) e o arquivo anual no Google Drive ocupa menos de um por cento dos vinte e oito terabytes disponíveis.

O plano de contingência no Google Cloud Run definido na PMA-0068 passa a rodar **exatamente a mesma imagem e a mesma malha completa** do GitHub Actions, sem um modo reduzido paralelo para manter — consumindo menos de meio por cento da cota sempre gratuita nos testes semanais e menos de seis por cento mesmo diante de uma queda de vinte e quatro horas inteiras do GitHub Actions.

### Inferência contínua e os três estágios imutáveis

Ao final de cada ciclo de trinta minutos, o pipeline verifica se algum dos doze pilares atmosféricos publicou uma rodada mais recente; havendo novidade, executa as redes neurais em CPU via `onnxruntime` para a malha completa e grava uma nova fotografia imutável em Parquet comprimido com `zstd`, registrando a versão da rede, sua assinatura criptográfica e quais pilares estavam vivos naquele instante.

Para as medições observadas de chuva (pluviômetros limpos e fusão areal/híbrida com satélites), o histórico preserva três estágios distintos sem nunca sobrescrever os anteriores:

1. **Estágio provisório (no fechamento do bloco):** estritamente causal, usando apenas o histórico passado de trinta dias para filtrar pluviômetros e os sensores já disponíveis na hora. Retrata exatamente o que o sistema enxergava no momento real.
2. **Estágio consolidado do dia seguinte:** gerado cerca de dezoito a vinte e quatro horas depois, quando chegam o satélite IMERG e eventuais quadros atrasados de chuva horária (e, futuramente, os dados horários do INMET), ainda antes de o dia ser selado para o arquivo frio.
3. **Estágio definitivo de conjunto científico:** reprocessado dezesseis dias após o evento, quando a janela móvel simétrica de trinta e um dias do controle de qualidade dos pluviômetros e o satélite CHIRPS estão completos. Como o pacote diário já foi arquivado no Google Drive dois dias após o evento, esse estágio definitivo é anexado de forma incremental ao mesmo pacote `tar` diário e ao seu índice.

Além dos blocos de seis horas, o pipeline publica no R2 um selo diário leve indicando quais pluviômetros públicos passaram no controle de qualidade causal, permitindo que o fluxo de dez minutos filtre leituras recentes sem duplicar a lógica em outra linguagem.

### Painel de Observabilidade unificado com leitura seletiva por faixa de bytes

A API privada do Painel, executada em Cloudflare Worker, consolida a saúde de 100% das fontes ativas combinando o estado do orquestrador de dez minutos com os arquivos leves de estado gravados no R2 pelos coletores estendidos e pelos modelos do Aresta — sem adicionar tabelas nem consultas ao Supabase Postgres.

Para que o mesmo Worker (que tem limite estrito de cento e vinte e oito megabytes de memória) consiga abrir arquivos Parquet nacionais de trinta a quarenta e cinco megabytes com folga, os pipelines gravam os arquivos **ordenados por célula ou ponto** em grupos de linhas compactos acompanhados de estatísticas de mínimo e máximo. Na hora da consulta, o Worker usa `hyparquet` e `fzstd` sobre um buffer assíncrono ligado a leituras parciais por faixa de bytes — tanto direto no R2 quanto dentro de pacotes frios de centenas de megabytes no Google Drive. Ele lê primeiro apenas o pequeno rodapé do arquivo, descarta quase todos os blocos pelas estatísticas e baixa somente o bloco e as colunas do ponto pedido, mantendo o pico de memória abaixo de dois megabytes.

## 6. Decisões, Alternativas e Riscos

### Decisões avaliadas e caminhos descartados

- **Manter a janela quente de quatorze dias no R2 e limitar a coleta a duzentos pontos:** descartado porque quatorze dias da malha nacional completa ultrapassariam o limite gratuito de dez gigabytes do R2, enquanto cinco dias mantêm custo zero (menos de quatro gigabytes), cobrem integralmente o backup diário do segundo dia e a janela observada de cinco dias da PMA-0068, e multiplicam por mais de vinte vezes a base científica real do país. O trade-off explícito é que consultas administrativas no Painel entre o sexto e o décimo quarto dia passam a ler do Google Drive por faixa de bytes em vez do R2, com leve aumento de latência apenas para mantenedores.
- **Baixar o arquivo Parquet inteiro na memória do Cloudflare Worker:** descartado porque os arquivos da malha nacional chegam a cerca de quarenta megabytes comprimidos e ultrapassariam o teto de memória do Worker ao descomprimir. A escrita ordenada com estatísticas e leitura por faixa de bytes mantém o consumo abaixo de dois megabytes mesmo no arquivo frio do Google Drive.
- **Criar uma versão reduzida do pipeline só para o plano B no Google Cloud Run:** descartado porque manter dois comportamentos diferentes aumenta risco de regressão silenciosa e os cálculos de cota confirmam que executar exatamente o mesmo pipeline completo de quase cinco mil pontos cabe confortavelmente no plano sempre gratuito do Cloud Run.
- **Misturar as quatro mil e quinhentas estações públicas com os picos públicos ou com os pontos privados de calibração:** descartado porque sujaria os pacotes enxutos dos picos públicos e violaria o isolamento estrito dos pontos residenciais com câmera. Um terceiro ramo dedicado para estações públicas mantém privacidade, simplicidade e desempenho.
- **Manter a coleta do MET Norway ou reescrever pacotes antigos no Google Drive para apagá-lo:** descartado em ambos os extremos. Coletar o MET Norway para o Brasil não agrega informação nova além do ECMWF de nove quilômetros que já lemos na fonte, mas reescrever pacotes frios antigos já selados traria risco operacional desnecessário para economizar poucos megabytes em vinte e oito terabytes.
- **Guardar histórico de modelos no Supabase Postgres ou duplicar inferência ONNX em TypeScript na Edge Function:** descartados porque o banco gratuito destina-se apenas a estado transacional leve e manter um único motor em Python com `onnxruntime` evita divergência numérica entre treino e produção.

### Riscos concretos e como protegemos o sistema

- **Desligar o proxy Open-Meteo antes de concluir a migração da PMA-0068 quebraria a coleta legada de dez minutos:** mitigado impondo ordem explícita de implantação — o descomissionamento do proxy na máquina virtual e a remoção da sua sonda só entram após o merge da implementação da PMA-0068 no backend.
- **Instabilidade ou mudança de layout nos dois novos portais abertos (DWD e ECCC):** mitigado isolando cada fonte com captura independente de erro no Sentry e reaproveitamento seguro dos demais pilares; como esses dois ensembles ainda não entram nos doze pilares atuais dos modelos ONNX, uma falha temporária em qualquer um deles nunca bloqueia a inferência nem a publicação dos picos.
- **Aumento no tempo do ciclo de trinta minutos ao processar ~4.815 pontos e mais dois coletores abertos:** mitigado porque os arquivos globais são baixados uma única vez por rodada (com extração vetorizada em memória para todas as células em poucos segundos), os ciclos sinóticos chegam espaçados de seis em seis horas e a inferência ONNX em lote para toda a malha leva poucos segundos de CPU. Caso o tempo se aproxime do teto do agendador, os coletores de ensembles novos podem ser fatiados em um workflow paralelo sem alterar contratos.
- **Estouro de memória no Worker ao consultar um arquivo Parquet sem filtro de ponto ou com muitas colunas:** mitigado exigindo filtro por ponto ou célula para arquivos da grade nacional, aplicando teto rígido de bytes lidos por faixa e limite de linhas por requisição com indicação explícita de truncamento.
- **Evolução futura de modelos quebrar a leitura de arquivos antigos ou vazar pontos privados:** mitigado pelo carimbo obrigatório de versão e assinatura criptográfica do modelo em cada arquivo e pela separação física testada em automação entre os ramos público, de estações públicas e de calibração privada.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: `openapi/clima_dinamico.yaml` e `openapi/painel.yaml` (com geração automática dos clientes tipados em Dart, TypeScript e Python).

A entrega coordena quatro repositórios respeitando estritamente as fronteiras do ecossistema:

- **`aresta_api`**: estende os contratos do Data Lake histórico (incluindo o novo ramo de estações públicas nacionais, os prefixos dos modelos próprios, estágios observacionais, recorte nacional do PARDIG e remoção do MET Norway como fonte ativa) e da API privada do Painel (saúde unificada por categoria e leitura paginada/filtrada de Parquet por faixa de bytes), compilando os bindings tipados.
- **`aresta_pipelines`**: eleva os ensembles do ECMWF e do GEFS para quatro rodadas diárias, adiciona os coletores abertos diretos de ICON-EPS (DWD) e GEM-GEPS (ECCC) aposentando integralmente a API da Open-Meteo e o MET Norway, adiciona o arquivamento nacional do PARDIG, expande a gravação ordenada em Parquet para todas as ~4.815 localizações (mantendo execução idêntica no Cloud Run de contingência), implementa a inferência contínua dos cinco modelos ONNX nos três estágios imutáveis e publica os arquivos leves de estado e saúde no Cloudflare R2.
- **`aresta_backend`**: reduz a retenção da camada quente do R2 de quatorze para cinco dias no arquivador do Google Drive (cobrindo também o ramo de estações públicas), descomissiona o proxy Open-Meteo na máquina virtual de serviços e o coletor legado do MET Norway após a PMA-0068, e atualiza a API privada do Painel para consolidar a saúde de todas as fontes e ler Parquets sob demanda por faixa de bytes no R2 e no Google Drive.
- **`aresta_painel`**: evolui a interface web privada para agrupar todas as fontes ativas por categoria na tela de saúde climática, remover entradas de fontes aposentadas e exibir no explorador histórico os epochs em Parquet (incluindo estações públicas), os metadados de versão dos modelos Aresta e a comparação entre os estágios provisório, consolidado e definitivo.
