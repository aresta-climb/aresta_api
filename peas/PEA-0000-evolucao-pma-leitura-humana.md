# PEA-0000: Evolução para PMAs, Camada Técnica Narrativa e Anexo Técnico Obrigatório

- **PEA**: PEA-0000
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-28
- **Repositórios Impactados**: aresta_api, .github, aresta_app, aresta_db, aresta_backend, arestaclimb.com, fixalog, aresta_painel, umami, aresta_memoria

## 1. Resumo

Esta proposta aprimora o processo de decisões arquiteturais do ecossistema Aresta Climb em três frentes que se complementam: renomeia as propostas de **PEA** para **PMA (*Proposta de Melhoria do Aresta*)** em toda a infraestrutura ativa, redesenha a camada técnica do documento principal para que ela conte uma história leve e fácil de acompanhar no celular (mencionando tecnologias sem misturar nomes de arquivo ou rotas de código) e torna o **Anexo Técnico** obrigatório para toda nova proposta completa, consolidando nele toda a especificação de baixo nível usada por agentes de IA e pelo OpenSpec. As 15 propostas já aprovadas na branch principal ganham isenção estrutural para não exigir reescrita do passado, enquanto os rascunhos comunitários focados apenas em produto continuam livres da parte técnica e do anexo. Ficam de fora a alteração de arquivos históricos já arquivados, comentários antigos em código-fonte e checagens automáticas de estilo literário no validador.

## 2. Problema e Motivação

Desde que criamos o processo formal de propostas na [PEA-0001](PEA-0001-processo-evolucao-pea.md), já aprovamos 15 propostas cobrindo do aplicativo offline ao painel de observabilidade e ao data lake climático. Na prática, a separação em duas camadas provou o seu valor: a **Camada 1 (Produto)** ficou consistente, clara e muito agradável de ler e compartilhar com a comunidade.

O problema apareceu logo abaixo da linha de corte, na **Camada 2 (Engenharia)**. Mesmo depois de introduzirmos anexos técnicos separados para guardar detalhes voltados a LLMs e ao OpenSpec, a parte técnica do documento humano continuou pesada, "keywordy" e cansativa de acompanhar — especialmente no celular.

Auditando as propostas mais recentes, identificamos três causas diretas desse atrito:

1. **Ordem de leitura invertida:** a Camada 2 hoje abre despejando uma lista fria de contratos e um inventário por repositório *antes* de o leitor entender qual é a grande ideia técnica que conecta a solução.
2. **Vazamento de código para a narrativa:** por receio de omitir detalhes, os autores (humanos e agentes de IA) acabam comprimindo nomes de arquivos, funções, tabelas, colunas, rotas literais, códigos de erro e prefixos internos dentro dos parágrafos humanos, além de repetir regras gerais do projeto que já valem para tudo.
3. **Diagramas sobrecarregados:** os fluxogramas técnicos costumam juntar mais de uma dezena de caixas repletas de siglas e extensões de arquivo, dificultando o entendimento rápido de quem só quer visualizar a ideia em poucos segundos.

Somado a isso, havia um incômodo cotidiano de comunicação: a sigla **"PEA"** soa estranha e pouco natural ao falar em voz alta em conversas da equipe e da comunidade. Mudar para **PMA (*Proposta de Melhoria do Aresta*)** resolve a pronúncia de forma limpa e comunica com mais precisão que o processo cobre tanto novas funcionalidades quanto melhorias estruturais.

## 3. Experiência do Usuário e Operação Offline

Para quem lê, revisa ou escreve propostas no ecossistema, a mudança traz um ganho imediato de clareza:

- **Leitura técnica que conta uma história:** ao cruzar a linha de corte de uma nova PMA, o leitor não encontra mais uma parede de jargões e caminhos de arquivo. Primeiro, entende em poucos parágrafos e um diagrama enxuto *como a solução funciona por baixo dos panos* — citando tecnologias, bibliotecas e ideias de engenharia de forma leve. Em seguida, acompanha *os caminhos descartados e os riscos reais*. Só no fechamento vê o mapa curto de repositórios e contratos.
- **Anexo Técnico obrigatório como fonte exata para implementação:** toda nova PMA completa nasce acompanhada de um Anexo Técnico estruturado (com link explícito logo na entrada da camada técnica), onde desenvolvedores e agentes de IA encontram com precisão cirúrgica os contratos, arquivos, tabelas, rotas, fluxos de erro e cenários de teste necessários para gerar os OpenSpecs sem ambiguidade.
- **Contribuição comunitária continua simples:** escaladores e colaboradores não técnicos continuam podendo abrir uma PMA preenchendo apenas a Camada 1 com status de rascunho — sem precisar escrever a camada técnica nem o Anexo Técnico.
- **Propostas atualmente em revisão e histórico preservado:** as 15 propostas já integradas na branch principal são migradas para a nova sigla mantendo exatamente seus números e seu texto histórico, sem exigir reescrita. Já as 8 propostas que ainda estão em revisão aberta nos Pull Requests do repositório de contratos adotam o novo nome e o formato narrativo leve antes de serem integradas, garantindo que o ganho de legibilidade comece a valer imediatamente.
- **Operação 100% offline e transparência:** como o repositório central de contratos acompanha os projetos como submódulo Git local, todas as PMAs, anexos, modelos e skills de apoio continuam acessíveis sem internet no computador do desenvolvedor. A validação estrutural local roda integralmente offline e falha de forma ruidosa e clara sempre que faltar uma seção obrigatória, o anexo técnico ou um link válido — nunca ocultando problemas nem aceitando atalhos silenciosos.

## 4. Fora de Escopo

Para manter a virada limpa, segura e sem retrabalho desnecessário, ficam explicitamente fora desta entrega:

- **Reescrever o conteúdo técnico das 15 propostas já aprovadas:** elas receberão apenas a atualização de nome, cabeçalho e links internos para manter a coerência da pasta, preservando seu registro histórico original.
- **Alterar arquivos históricos congelados nos repositórios:** mudanças já arquivadas do OpenSpec, comentários antigos no código-fonte citando propostas passadas, boletins antigos da memória privada e Pull Requests ou Issues já fechados no GitHub permanecem intocados.
- **Validação automática de estilo literário ou "tom de voz" no CI:** o validador permanece estritamente estrutural (checando metadados, seções, existência e vínculo do Anexo Técnico). A disciplina editorial de escrita leve fica nas skills de redação e na revisão humana cruzada, evitando falsos positivos chatos no CI.
- **Engessar os cabeçalhos internos do Anexo Técnico:** forneceremos um arquivo modelo orientando as seções recomendadas para LLM e OpenSpec, mas o validador não bloqueará um anexo por adaptar títulos internos às necessidades de cada arquitetura.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PEA-0000-anexo-tecnico.md](anexos/PEA-0000-anexo-tecnico.md).

*(Nota de bootstrap: para passar pelo validador atual antes da virada, esta proposta entra com os títulos legados da Camada 2; durante a implementação no repositório central de contratos, ela própria será migrada para os novos títulos de PMA como o primeiro exemplo vivo do formato.)*

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (não há criação nem alteração de esquemas Protobuf, SQL ou OpenAPI; a mudança concentra-se na governança documental, no validador estrutural, nas skills transversais e nos workflows de CI).

A virada alcança dez repositórios do ecossistema, respeitando rigorosamente as fronteiras já estabelecidas:

- **`aresta_api`**: substitui a estrutura de PEAs por PMAs, migra as 15 propostas aprovadas e seus anexos, atualiza o modelo principal e cria o molde do Anexo Técnico, substitui o validador em Python pela versão estritamente estrutural do novo formato, ajusta a proteção de revisão humana obrigatória no GitHub e atualiza as skills transversais de exploração, proposição, implementação e triagem de bugs.
- **`.github` (organização)**: introduz o novo workflow reutilizável de governança PMA no GitHub Actions (mantendo a compatibilidade com o contrato de recusa legítima já adotado pelos alertas), atualiza templates, documentação de regras de proteção de branch e referências na automação de aprovação.
- **`aresta_app`, `aresta_db`, `aresta_backend`, `fixalog`, `aresta_painel` e `umami`**: passam a apontar seus validadores de Pull Request para a nova governança PMA, atualizam seus templates de PR, princípios de engenharia, configurações do OpenSpec e o submódulo de contratos compartilhados.
- **`arestaclimb.com`**: acompanha as mesmas atualizações de governança e renova o guia público de contribuição do site (junto com seu teste de pré-renderização).
- **`aresta_memoria`**: atualiza as regras do plugin local, as skills automatizadas da nuvem (que abrem Pull Requests de manutenção), os scripts/testes e as notas-âncora da memória privada para os novos comandos e caminhos de PMA.

## 6. Fluxo de Dados e Arquitetura

A arquitetura desta melhoria combina dois pilares simples: **uma fronteira clara entre leitura humana e especificação de máquina** no momento da escrita, e **uma virada em dois tempos no GitHub Actions** para renomear a infraestrutura inteira sem derrubar nenhum Pull Request no meio do caminho.

### Novo arco de leitura e fronteira entre PMA e Anexo Técnico

No novo modelo, a Camada 1 permanece intacta e a Camada 2 passa a seguir a ordem natural em que um engenheiro explica uma arquitetura na lousa:

1. **Como Funciona por Baixo dos Panos:** conta o desenho geral da solução em parágrafos curtos, citando tecnologias, bibliotecas e padrões conceituais (como GitHub Actions, Cloudflare Workers, Supabase, Protobuf ou `pygit2`), acompanhado de um diagrama Mermaid vertical enxuto com cerca de cinco a oito caixas conceituais.
2. **Decisões, Alternativas e Riscos:** concentra os caminhos descartados, o porquê das escolhas e os riscos concretos daquela proposta — que é exatamente o ponto mais rico para o debate humano na revisão.
3. **Repositórios e Contratos:** fecha com o mapa resumido de responsabilidades por repositório e a linha de declaração de contratos compartilhados — **único local da Camada 2** onde é permitido citar os nomes dos arquivos de contrato do repositório central; todo o restante da narrativa humana fica livre de caminhos de arquivo, nomes de funções, tabelas, rotas literais ou códigos de erro.

Para garantir que as LLMs respeitem essa fronteira de forma consistente, a skill de proposição passa a incluir uma tabela objetiva separando o que pertence ao documento humano do que vai exclusivamente para o Anexo Técnico, um par de exemplos reais de antes e depois calibrados e um passo explícito de revisão editorial antes do envio. Em contrapartida, a skill de implementação reforça o Anexo Técnico como a referência de baixo nível para gerar o OpenSpec e orientar a revisão adversarial.

### Validador estritamente estrutural em Python com isenção legada

O novo validador em Python continua rodando localmente e no GitHub Actions sem qualquer heurística subjetiva de escrita. Ele confere apenas regras objetivas:

- **Para toda nova PMA completa:** exige o novo trio de seções da Camada 2, a declaração de contratos na Seção 7, a existência do Anexo Técnico correspondente não vazio, o link exato conectando a Camada 2 a esse anexo e a ausência de links esquecidos com número provisório (corrigindo uma falha real que já havia escapado no passado).
- **Para propostas comunitárias em rascunho:** continua exigindo apenas a Camada 1, dispensando a Camada 2 e o Anexo Técnico.
- **Para o histórico já aprovado:** mantém uma lista fechada de isenção cobrindo exclusivamente as 15 propostas já integradas na branch principal, aceitando seus títulos antigos e dispensando anexo para a primeira proposta fundadora. As 8 propostas ainda em revisão aberta ficam fora dessa isenção, garantindo que entrem na branch principal já no padrão novo.

### Virada da infraestrutura em dois tempos (zero janela quebrada de CI)

Como oito repositórios invocam em tempo real o workflow central de governança hospedado no repositório da organização — e os GitHub Rulesets bloqueiam o merge caso o nome exato do check obrigatório mude sem sincronia —, a migração acontece em quatro ondas coordenadas: primeiro atualizamos o repositório central de contratos e seu Ruleset; em seguida, publicamos o novo workflow reutilizável de governança PMA **mantendo temporariamente o antigo no ar**; depois migramos os sete repositórios consumidores, a memória privada e os Rulesets de cada repositório via API do GitHub; e, por fim, removemos o workflow antigo em um Pull Request limpo de encerramento.

```mermaid
flowchart TD
    Autor["Autor ou Agente IA (/explorar-pma -> /propor-pma)"] --> Doc["PMA Humana (Camada 1 + Camada 2 leve)"]
    Autor --> Anexo["Anexo Técnico Obrigatório (detalhes de código e OpenSpec)"]
    Doc -. "Link obrigatório na Camada 2" .-> Anexo
    Doc --> Val["Validador Estrutural em Python (CI + Offline)"]
    Anexo --> Val
    Val -- "Aprovada por revisão humana" --> Impl["Implementação Multi-Repositório (/implementar-pma)"]
    Impl --> Gov["Workflow Reutilizável de Governança PMA + Rulesets"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos avaliados e descartados

- **Adicionar regras automáticas de estilo no validador (como contar crases ou proibir palavras-chave técnicas):** descartado porque heurísticas rígidas sobre texto livre geram falsos positivos frustrantes (por exemplo, ao citar o nome de uma biblioteca legítima) e tiram o foco do papel do CI. Separar validação estrutural no Python de disciplina editorial nas skills e na revisão humana é muito mais sustentável.
- **Manter o Anexo Técnico opcional no validador:** descartado porque deixava a LLM em dúvida sobre onde colocar detalhes de baixo nível, fazendo nomes de arquivos e rotas voltarem a vazar para o documento humano. Tornar o anexo obrigatório para toda nova PMA completa elimina essa ambiguidade na raiz.
- **Manter a pasta antiga congelada e criar uma nova apenas para propostas futuras:** descartado porque obrigaria toda a equipe, os validadores, os arquivos de proteção de código e a documentação pública a conviverem eternamente com duas siglas e duas pastas, contrariando nosso princípio de corte limpo.
- **Remover o workflow reutilizável antigo logo no primeiro Pull Request da organização:** descartado porque quebraria imediatamente a validação de qualquer Pull Request em andamento nos repositórios consumidores antes da atualização dos respectivos Rulesets.

### Riscos mapeados e como protegemos o projeto

- **Descompasso temporário entre nomes de checks nos GitHub Rulesets e os workflows renomeados:** mitigado pela estratégia em dois tempos — cada repositório só tem seu Ruleset atualizado após a entrada do novo workflow reutilizável, e o workflow legado só sai quando todos os repositórios já estiverem apontando para o novo.
- **Links externos ou históricos antigos apontando para a pasta antiga:** como a mudança substitui a pasta no repositório central, links em Pull Requests já fechados continuarão óbvios pelo número preservado de quatro dígitos, enquanto todos os links cruzados entre as 15 propostas aprovadas, seus anexos, o site público e a memória privada ativa serão atualizados na mesma entrega.
- **Fricção para os 8 Pull Requests de propostas atualmente abertos:** eles precisarão renomear seus arquivos e enxugar a Camada 2 antes do merge; esse esforço pontual é pequeno com apoio das novas skills e evita inaugurar o novo diretório já carregando oito documentos no formato antigo que queremos superar.
- **Desincronização do plugin local de memória privada após a mudança de comandos:** o plano de entrega inclui explicitamente atualizar o repositório da memória privada e sincronizar os arquivos do plugin para que os novos comandos de barra entrem em vigor sem referências quebradas.
