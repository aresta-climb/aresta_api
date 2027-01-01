# PMA-0063: Espaço Ocupado, Ordenação e Exclusão em Lote na Tela Meus Croquis

- **PMA**: PMA-0063
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-28
- **Repositórios Impactados**: aresta_api, aresta_app

## 1. Resumo

Esta proposta deixa a tela **Croquis** (*Meus Croquis*) do aplicativo Aresta Climb muito mais prática para cuidar da memória do celular: passa a mostrar **o espaço ocupado por todos os guias salvos** no topo e **o tamanho em megabytes em cada cartão** (reaproveitando de forma instantânea o tamanho já pré-calculado pelo servidor no índice do catálogo, somado apenas às pequenas traduções locais quando existirem), adiciona **ordenação em um toque** (*Abertos recentemente*, *Maior tamanho* e *Ordem alfabética*) e permite **marcar vários guias antigos para apagar de uma vez só**, mostrando antes quanto espaço será liberado. Tudo roda **100% sem internet**, mantendo o botão atual de atualizar croquis como já funciona hoje e sem expor botões técnicos de cache interno.

## 2. Problema e Motivação

Poder salvar guias inteiros no celular — com dezenas de fotos nítidas das paredes, linhas das vias e textos completos — é o que garante que o Aresta nunca deixe ninguém na mão na base da falésia sem sinal.

Enquanto o aplicativo tinha poucos picos publicados, uma lista simples em ordem alfabética com uma lixeirinha em cada cartão bastava. Mas, conforme nosso catálogo cresce rumo a centenas de picos pelo Brasil ([PMA-0040](PMA-0040-datalake-climatico-escalavel-calibracao.md)) e o escalador vai acumulando guias de viagens passadas, três incômodos práticos aparecem na tela atual:

1. **Ninguém vê na lista quanto espaço cada guia ocupa:** embora a página individual de um pico online mostre o tamanho antes de baixar, a lista de *Meus Croquis* não mostra quantos megabytes cada guia salvo pesa nem quanto todos eles somam juntos. Quando o celular avisa que a memória está cheia na véspera de uma viagem, você apaga no escuro.
2. **É difícil separar o que você usa sempre do que ficou esquecido:** não dá para colocar os guias mais pesados no topo, nem jogar para o fim da lista aqueles picos que você abriu uma única vez seis meses atrás.
3. **Apagar vários guias antigos dá trabalho demais:** hoje é preciso tocar na lixeira e confirmar um aviso separado para cada pico, um por um. Limpar oito croquis depois de voltar de férias exige dezesseis toques seguidos.

Resolver esses três pontos direto na tela *Meus Croquis* — aproveitando o cálculo de tamanho que nosso pipeline já deixa pronto no catálogo, sem varrer milhares de fotos no celular — devolve o controle do espaço do aparelho de forma instantânea.

## 3. Experiência do Usuário e Operação Offline

### Tamanho visível na hora no topo e em cada cartão

Ao abrir a tela **Croquis** (seja pelo Perfil, pela tela de Login ou pelo atalho de salvos na tela *Início* da [PMA-0014](PMA-0014-navegacao-quatro-abas-croquis-offline.md)):

- **Soma imediata no cabeçalho:** logo abaixo do título aparece quantos guias estão salvos e quanto eles ocupam juntos no celular (por exemplo, *"12 croquis salvos • 318,4 MB no aparelho"*).
- **Selo de tamanho em cada pico:** cada cartão exibe imediatamente seu tamanho formatado (como `42,6 MB` ou `850 KB`), usando o peso oficial já calculado do pacote do croqui (guia + fotos) acrescido das traduções offline baixadas para aquele pico, quando existirem.
- **Sem números inventados:** se algum croqui local em ambiente de edição experimental não trouxer metadado de tamanho pré-calculado no índice, o cartão simplesmente omite o selo em vez de mostrar `0,0 MB` falso.

### Três jeitos simples de ordenar a lista

Logo acima dos cartões, três botões permitem mudar a ordem na hora:

1. **Abertos recentemente:** deixa no topo os picos que você realmente tem consultado e empurra para o final aqueles esquecidos há mais tempo;
2. **Maior tamanho:** coloca primeiro os guias mais pesados, perfeito para liberar bastante espaço de uma vez;
3. **Ordem alfabética (A–Z):** para achar rápido um pico específico pelo nome.

### Marcar vários e apagar de uma vez

Quando quiser fazer uma faxina depois de uma viagem:

- Basta tocar em **"Selecionar"** no topo (ou segurar o dedo por um instante sobre um cartão) para entrar no modo de seleção, que traz um botão claro de cancelar tanto no Android quanto no iPhone;
- Você marca quantos croquis quiser (com opção rápida de marcar ou desmarcar todos), enquanto uma barra fixa lá embaixo vai somando na hora o efeito da limpeza: por exemplo, **"Excluir 4 croquis (liberar 164,2 MB)"**;
- Confirmando uma única vez, o aplicativo apaga todos os escolhidos juntos, atualiza a lista suavemente de uma só vez e mostra o espaço liberado.
- Para quem só quer apagar um único guia rapidinho, a lixeira individual em cada cartão continua lá funcionando exatamente como hoje.
- Se algum pico estiver sendo baixado ou atualizado naquele exato segundo, ele fica protegido contra seleção até terminar, evitando apagar arquivos no meio de uma gravação.

### Funciona 100% sem internet

Consultar o tamanho dos guias, trocar a ordem da lista e apagar croquis em lote não depende de sinal nenhum — dá para liberar memória no meio da estrada ou no acampamento. O ícone de sincronização no canto superior continua exatamente como já funciona hoje.

## 4. Fora de Escopo

- **Varrer no celular todas as fotos individuais de cada croqui para recalcular tamanho em disco:** o servidor de compilação já soma o peso exato do croqui e de suas mídias no índice; refazer essa conta varrendo milhares de arquivos no telefone desperdiçaria bateria e leitura de disco sem ganho prático.
- **Mudar o formato do índice ou unificar o download de todos os idiomas junto do croqui agora:** nesta entrega somamos de forma leve apenas os poucos arquivos da subpasta local de traduções quando ela existir; embutir o peso das traduções diretamente na compilação do catálogo poderá vir em evolução própria do pipeline de traduções.
- **Mostrar ou limpar o cache temporário de fotos vistas online:** fotos abertas rapidamente sem salvar o guia continuam gerenciadas nos bastidores pelo aplicativo.
- **Mudar o botão atual de sincronização ou sincronizar na nuvem quais guias estão baixados:** cada aparelho continua cuidando da própria memória local.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** leitura do tamanho pré-computado no índice em memória com acréscimo leve de traduções locais, rotina de remoção em lote com notificação única, bloqueio de downloads ativos e plano de testes estão em [anexos/PMA-0063-anexo-tecnico.md](anexos/PMA-0063-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

O desenho técnico aproveita o trabalho que nosso compilador de croquis já faz antes da publicação para entregar resposta instantânea e custo quase zero no aparelho:

1. **Reaproveitar o tamanho já pré-computado no índice do catálogo:** quando o pipeline compila um croqui na nuvem, ele já soma o peso do binário e de todas as imagens do guia e grava esse valor no resumo de cada pico dentro do índice local que o celular carrega em memória. Em vez de mandar o telefone abrir pastas e contar milhares de fotos repetindo um trabalho que o servidor já fez, lemos esse valor direto da memória em tempo constante — e, em segundo plano, somamos apenas a pequena pasta de traduções locais daquele pico caso ela exista (no máximo uma mão-cheia de arquivos minúsculos).
2. **Ordenar na memória aproveitando o histórico de visitas já existente:** o aplicativo já mantém localmente a lista de prioridade dos últimos picos abertos pelo escalador. Usamos essa lista para *Abertos recentemente*, o tamanho total de cada guia para *Maior tamanho* e o nome localizado do pico para *Ordem alfabética*, trocando a ordem instantaneamente a cada toque.
3. **Apagar vários guias atualizando a tela uma única vez:** apagar dez croquis chamando a exclusão individual dez vezes seguidas faria o aplicativo redesenhar suas telas dez vezes em sequência. A nova rotina em lote verifica primeiro se nenhum item selecionado está com download em andamento, remove todas as pastas escolhidas (incluindo seus pacotes auxiliares locais) e dispara **uma única atualização consolidada** da lista de guias salvos no final.

```mermaid
flowchart TD
    Indice["Índice local já em memória (tamanho pré-computado pelo compilador)"] --> Soma["Soma instantânea + acréscimo leve de traduções locais (se existirem)"]
    Soma --> Resumo["Exibe total em MB no topo e selo de tamanho em cada cartão"]

    Ordem["Toque em: Recentes, Maior tamanho ou A-Z"] --> Reordena["Reordena na hora em memória"]
    Reordena --> Resumo

    Selecionar["Modo Selecionar: marca vários guias antigos"] --> Barra["Barra inferior soma ao vivo os MB a liberar"]
    Barra --> Lote["Remove as pastas escolhidas e atualiza a tela uma única vez"]
```

## 6. Decisões, Alternativas e Riscos

### Caminhos avaliados e descartados

- **Varrer recursivamente todos os arquivos de cada croqui baixado no celular:** um usuário com dezenas de guias offline facilmente acumula milhares de fotos na pasta de downloads; pedir ao sistema de arquivos do celular para listar e somar cada imagem a cada abertura seria desnecessariamente caro, sendo que o próprio índice do catálogo já traz esse total calculado na origem.
- **Ignorar completamente arquivos extras de tradução ou somar tudo apenas quando um futuro compilador unificar traduções:** verificar apenas a subpasta de traduções (quando presente) custa praticamente zero porque contém no máximo 8 arquivos pequenos por croqui, mantendo o número fiel hoje e permitindo simplificar ainda mais caso no futuro o pacote principal já traga todas as traduções somadas.
- **Misturar na mesma tela um botão de "limpar cache temporário de imagens online":** traria jargão técnico para uma tela simples e arriscaria cliques acidentais achando que se trata de guias salvos.

### Riscos concretos e como protegemos

- **Apertar o botão Voltar querendo só sair da seleção múltipla e acabar fechando a página inteira:** enquanto o modo de seleção estiver aberto, o primeiro toque em Voltar (tanto no gesto do Android quanto no botão do topo no iPhone) apenas cancela a seleção e limpa as caixas marcadas; só um segundo Voltar sai da tela.
- **Tentar apagar um guia exatamente enquanto ele está sendo atualizado em segundo plano:** cartões com download ativo ficam bloqueados contra seleção até concluírem, evitando pastas apagadas pela metade.
- **Falha inesperada de armazenamento ao remover um item do lote:** a rotina apaga os demais normalmente, registra o diagnóstico completo no **Sentry**, mantém na lista apenas o que efetivamente permaneceu no disco e informa o usuário com honestidade.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: Nenhum (consome o campo de tamanho em bytes já existente no resumo de cada croqui em `proto/indice.proto`, sem alterar esquemas ou rotas).
- **`aresta_api`**: registra esta PMA e seu anexo técnico.
- **`aresta_app`**: expõe o tamanho por croqui a partir do índice em memória (acrescido de eventuais traduções locais), adiciona a rotina de exclusão em lote coalescida no repositório de dados, evolui a tela *Meus Croquis* com ordenação e seleção múltipla e traduz as novas mensagens nos 9 idiomas via `slang`.
