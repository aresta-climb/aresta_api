# PMA-0062: Busca, Filtros Dinâmicos na Pirâmide e Exportação Pessoal em CSV na Caderneta

- **PMA**: PMA-0062
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-28
- **Repositórios Impactados**: aresta_api, aresta_app

## 1. Resumo

Esta proposta deixa a **Caderneta** do aplicativo Aresta Climb pronta para quem já acumulou muitas escaladas: adiciona **busca rápida por texto**, **filtros combináveis por pico, estilo, modalidade e ano** — que atualizam na mesma hora tanto a lista de vias lá embaixo quanto os **números de resumo e o gráfico da Pirâmide de Graus** no topo — e um botão para **exportar toda a caderneta em planilha (CSV)** usando o compartilhamento do próprio celular, já incluindo os códigos únicos da via e do croqui para permitir reimportação futura sem perda. Tudo funciona **100% sem internet** usando apenas o que já está salvo no aparelho, sem custo de servidor e mantendo a área *"Meus Alertas"* sempre visível, sem sumir quando um filtro é aplicado.

## 2. Problema e Motivação

Nos primeiros meses usando a Caderneta do Aresta, ter os totais no topo, uma pirâmide geral de graus e uma lista corrida por data funciona muito bem. Só que, conforme as temporadas passam e a pessoa registra dezenas ou centenas de vias e boulders, três perguntas do dia a dia ficam travadas na tela atual:

- *"Como está a minha pirâmide de graus só neste ano de 2026, comparada com tudo o que já escalei?"*
- *"Quais vias eu já mandei — ou ainda tenho como projeto — na Serra do Cipó, e o que escrevi de anotação pessoal naquela via ano passado?"*
- *"Como guardo uma cópia em planilha de todas as minhas escaladas para ter um backup meu, abrir no computador ou reimportar no futuro se precisar?"*

Hoje, para achar uma anotação antiga ou lembrar o que já escalou num pico específico, o escalador precisa rolar a tela inteira no olho, porque não existe busca nem filtro — e o gráfico da pirâmide mostra sempre a vida inteira misturada. Além disso, quem anota cada tentativa e cada detalhe de movimentação ao longo de anos quer a tranquilidade de saber que aquele histórico pertence a si mesmo e nunca ficará preso dentro de um aplicativo só.

Como toda a caderneta da pessoa e a lista com os nomes dos picos e setores já vivem guardadas dentro do próprio celular, conseguimos resolver essas três dores de uma vez, com resposta instantânea, funcionamento **100% offline na base da pedra** e **zero peso novo nos nossos servidores**.

## 3. Experiência do Usuário e Operação Offline

### Busca simples e 4 filtros que podem ser combinados

Logo abaixo da Pirâmide de Graus, a Caderneta ganha uma faixa limpa de **busca e botões de filtro**:

- **Busca por palavra:** encontra na hora qualquer registro pelo **nome da via**, **nome do pico**, **setor** ou por qualquer trecho escrito nas **notas privadas** — sem se importar com letras maiúsculas ou falta de acento (digitar `"cipo"` já encontra `"Serra do Cipó"`).
- **Quatro filtros diretos:**
  1. **Pico:** mostra apenas os picos onde você realmente já registrou alguma escalada ou tentativa;
  2. **Estilo:** *À Vista*, *Flash*, *Trabalhado* ou *Tentativa*;
  3. **Modalidade:** *Guiado*, *Top Rope*, *Boulder* ou *Solo*;
  4. **Ano:** lista apenas os anos que existem de verdade no seu histórico (como `2026` e `2025`), sem encher a tela de anos em branco.

### O topo e a Pirâmide de Graus acompanham o filtro escolhido

Aqui está o detalhe que deixa a ferramenta viva para analisar treinos e temporadas:

- Quando você escolhe um filtro — por exemplo, **"Ano: 2026"** ou **"Pico: Serra do Cipó"** — **não é só a lista de baixo que muda: os cartões do topo (*Total*, *Cadenas*, *Maior Grau*, *% À Vista/Flash*) e a Pirâmide de Graus recalculam na mesma hora** para mostrar apenas aquele recorte.
- Para ninguém esquecer um filtro ligado e levar um susto achando que sumiram escaladas da conta, aparece um aviso bem visível dizendo *"Mostrando 18 de 142 registros"* ao lado de um botão **"Limpar filtros"**, que devolve tudo aos números completos de toda a vida com um toque.
- Se você combinar filtros que não têm nenhuma via em comum, o gráfico aparece zerado de forma limpa com um convite simples para limpar os filtros, mantendo a barra sempre no lugar.
- A seção **"Meus Alertas"** (avisos de segurança na rocha criados ou confirmados por você) não sofre efeito dos filtros esportivos, garantindo que lembretes de segurança nunca fiquem escondidos.

### Exportar para planilha (Excel, Google Planilhas e backup reimportável)

No topo da Caderneta entra um botão discreto de **Exportar planilha (CSV)**:

- Ele monta no próprio celular uma planilha limpa que abre direto no **Excel, Google Planilhas ou LibreOffice** com todos os acentos certos, trazendo uma linha por registro: data, pico, setor, nome da via, grau oficial, modalidade, estilo, número de tentativas, sugestão de grau, notas privadas e **tanto o código único da via quanto o código único do croqui** (garantindo vínculo exato caso seja necessário reimportar esses registros no futuro, mesmo que alguma via mude de nome).
- Em seguida, abre o menu de compartilhamento do próprio celular (Android e iPhone) para você salvar na pasta de Arquivos, mandar para seu e-mail, Google Drive ou WhatsApp.
- Se você estiver com algum filtro ligado na hora de exportar (por exemplo, só `2026`), o aplicativo pergunta rapidinho se prefere exportar **toda a caderneta** ou **só o filtro atual**.

### Na rocha: 100% offline e zero dados inventados

- **Funciona até em modo avião:** pesquisar uma nota antiga no meio da parede, filtrar projetos daquele pico ou gerar o arquivo da planilha para salvar na memória do celular não depende de internet em nenhum momento.
- **Campos vazios continuam honestamente vazios:** se uma escalada antiga não tiver nota escrita, sugestão de grau ou setor identificado no catálogo local, a tela e a planilha deixam aquele espaço em branco — sem inventar notas, graus nem datas padrão.

## 4. Fora de Escopo

- **Fluxo de importação de planilhas de volta para o aplicativo nesta entrega:** a planilha exportada já sai preparada com os códigos únicos da via e do croqui justamente para facilitar reimportação futura sem ambiguidade, mas a tela de importação fica para uma etapa separada.
- **Sincronizar na nuvem qual filtro estava marcado:** os filtros servem para consulta rápida no momento e sempre voltam limpos quando você reabre a Caderneta.
- **Criar novos tipos de gráficos ou metas gamificadas:** aproveitamos exatamente os cartões e a Pirâmide de Graus que os escaladores já usam hoje, dando vida nova a eles.
- **Qualquer mudança nos servidores ou no formato salvo na nuvem:** tudo acontece com os dados que a caderneta já guarda hoje.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** estrutura interna dos filtros, consulta local de pico e setor, esquema completo das colunas do CSV (incluindo os códigos únicos da via e do croqui), proteções contra fórmulas indesejadas em planilhas e roteiro de testes estão em [anexos/PMA-0062-anexo-tecnico.md](anexos/PMA-0062-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

A engenharia foi desenhada para que filtrar e exportar sejam instantâneos e seguros, separando completamente o cálculo de estatísticas do desenho da interface:

1. **Completar nome e identificador do Pico e do Setor direto do catálogo local:** hoje a Caderneta já consulta o banco SQLite local salvo no aparelho para descobrir o nome, o grau e o identificador do croqui de cada via registrada pelo escalador. Aproveitamos essa mesma leitura em lote na abertura para puxar junto o **nome legível do pico** e o **nome do setor**, guardando tudo pronto na memória.
2. **Recálculo instantâneo a partir de uma única lista filtrada:** mesmo para alguém com milhares de escaladas anotadas, filtrar a lista na memória do celular leva frações de milissegundo. Removemos acentos apenas na cópia interna usada pela busca (para o teclado nunca engasgar) e alimentamos a mesma calculadora pura que já gera os cartões do topo e a Pirâmide de Graus com a **lista filtrada**, garantindo que números do topo, barras da pirâmide e histórico lá embaixo nunca discordem entre si.
3. **Planilha pronta para o Excel e preparada para reimportação futura:** gravamos o arquivo CSV com marcação de texto universal para que o Excel do Windows e do Mac reconheça todos os acentos do português de primeira, protegemos notas pessoais que começam com sinais como `-` ou `=` (evitando que uma anotação vire erro `#NOME?` ou fórmula indesejada na planilha) e incluímos nas colunas finais os identificadores canônicos da escalada e do croqui. Para cadernetas extensas, a montagem do arquivo roda em segundo plano antes de chamar o compartilhamento nativo do Android e do iOS, limpando arquivos temporários anteriores.

```mermaid
flowchart TD
    DadosLocais["Caderneta + Catálogo SQLite local (100% offline)"] --> Nomes["Completa Via, Grau, Setor, Pico e códigos únicos em memória"]
    Nomes --> Filtro["Busca sem acento + Filtros (Pico, Estilo, Modalidade e Ano)"]

    Filtro --> Recorte["Lista filtrada de escaladas"]
    Recorte --> Topo["Recalcula Cartões do Topo + Pirâmide de Graus na hora"]
    Recorte --> Historico["Atualiza Lista + Aviso 'Mostrando X de Y'"]

    Recorte --> Planilha["Gera CSV com acentos certos, proteção anti-fórmula e UIDs de via/croqui"]
    Planilha --> Compartilhar["Menu nativo de compartilhar (Android / iOS)"]
```

## 6. Decisões, Alternativas e Riscos

### Caminhos avaliados e descartados

- **Filtrar só a lista de baixo e deixar os números do topo e a Pirâmide sempre fixos:** tiraria metade do valor da melhoria, já que ver a própria pirâmide por temporada ou por pico é uma das formas mais claras de acompanhar evolução na escalada.
- **Exportar apenas nomes legíveis na planilha sem os identificadores únicos da via e do croqui:** nomes de vias podem se repetir entre setores ou receber correções ortográficas no catálogo ao longo do tempo; incluir os dois códigos únicos no CSV garante correspondência exata caso o arquivo precise ser reimportado depois.
- **Gerar a planilha no servidor ou incluir bibliotecas pesadas de Excel fechado:** gerar no servidor exigiria internet para baixar dados que já estão no bolso do escalador (e excluiria quem usa a caderneta sem login), enquanto o CSV padrão abre nativamente no Excel, Google Planilhas e Numbers sem aumentar o peso do aplicativo.

### Riscos concretos e como protegemos

- **Susto ao esquecer um filtro marcado:** o aviso *"Mostrando X de Y registros"* com o botão **"Limpar filtros"** fica sempre à vista logo acima dos resultados, e toda vez que a pessoa reabre a Caderneta os filtros começam limpos.
- **Notas pessoais com quebras de linha, aspas ou hífens bagunçarem colunas da planilha:** todas as células seguem o padrão universal de escape entre aspas e proteção contra sinais de fórmula, cobertas por testes automatizados com notas reais.
- **Falha de espaço livre ao gravar o arquivo temporário:** qualquer erro inesperado de armazenamento ou do menu de compartilhamento avisa nosso painel de monitoramento (**Sentry**) e exibe mensagem clara na tela, além de limparmos planilhas temporárias anteriores a cada nova exportação.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: Nenhum (não cria nem modifica rotas de rede, tabelas de servidor ou formatos compartilhados entre processos).
- **`aresta_api`**: registra esta PMA e seu anexo técnico.
- **`aresta_app`**: amplia a hidratação local de nomes de pico e setor na Caderneta, adiciona a filtragem reativa unificada com recálculo da Pirâmide de Graus, implementa o exportador CSV offline com os códigos únicos da via e do croqui e inclui as traduções nos 9 idiomas gerenciados pelo `slang`.
