# PEA-0061: Diretório Web Centralizado de Manutenções de Vias Integrando Fixalog e Catálogo Aresta

- **PEA**: PEA-0061
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_api, aresta_db, aresta_backend, fixalog, arestaclimb.com

## 1. Resumo

Esta proposta cria uma **página pública e pesquisável na internet (`fixalog.app/manutencoes`)**, com atalho direto no site do Aresta Climb, reunindo em um só lugar todas as manutenções de vias e proteções feitas pela comunidade — tanto os **laudos técnicos assinados digitalmente no Fixalog** quanto as **datas históricas de manutenção já anotadas nos croquis do Aresta**, cada um com seu selo claro de origem. Para ligar um laudo novo a uma via oficial sem complicar a vida de quem está trabalhando pendurado na parede nem pesar o aplicativo de campo, o mantenedor passa a poder **ler o QR Code ou colar o link da via no Aresta** totalmente sem internet dentro do Fixalog, mantendo os dois aplicativos de celular simples e sem novas abas nesta primeira etapa.

## 2. Problema e Motivação

Trocar chapeletas enferrujadas, revisar paradas duplas e reequipar setores inteiros é um trabalho silencioso de conquistadores, mantenedores, clubes e associações que mantém a comunidade inteira segura. Apesar da importância, descobrir o que já foi revisado em cada pico hoje é quase um trabalho de detetive.

De um lado, o **Fixalog** já resolve muito bem o registro técnico na rocha: o mantenedor documenta tudo sem internet, tira fotos, anota os lotes de material, assina digitalmente o relatório e ganha um link público daquele serviço. O problema é que **só encontra o laudo quem já tem o link exato dele**. Dentro do celular aparecem apenas os relatórios feitos pela própria pessoa, e no site não existe nenhuma página listando as manutenções publicadas.

Do outro lado, os **croquis abertos do Aresta** já trazem a data da última manutenção conhecida de várias vias clássicas — muitas revisadas anos atrás ou levantadas em cadernos e planilhas de clubes. Mas essas datas ficam escondidas dentro da ficha individual de cada via e não conversam com os laudos novos do Fixalog.

Foi exatamente essa dor que originou a sugestão aberta no repositório do Fixalog (`fixalog#11`): **ter um lugar único na web para puxar todas as manutenções já feitas junto com os dados do Aresta**, permitindo que qualquer escalador, clube ou gestor de parque enxergue o histórico real de cuidado das vias.

Ao pensar no jeito mais simples de tirar isso do papel, três decisões encaixaram as peças sem criar peso desnecessário:

- **Começar por uma página web aberta em `fixalog.app`, ligada ao site do Aresta:** uma página rápida no navegador funciona na hora tanto no celular quanto no computador da diretoria de um clube, sem precisarmos criar telas novas de feed social dentro dos dois aplicativos móveis.
- **Amarrar a via lendo o QR Code ou colando o link curto do Aresta, sem copiar o banco de croquis para dentro do Fixalog:** todo link de compartilhamento ou placa QR do Aresta já traz no próprio endereço o código único daquela via ou setor. O Fixalog consegue ler esse código na base da pedra sem internet nenhuma e sem precisar baixar megabytes de catálogo.
- **Mostrar laudos assinados e datas antigas dos croquis na mesma linha do tempo, mas com etiquetas diferentes:** assim não perdemos a memória das manutenções antigas registradas nos guias, nem fazemos uma simples data histórica parecer um laudo técnico assinado.

## 3. Experiência do Usuário e Operação Offline

### Para quem está fazendo a manutenção na rocha (100% offline no Fixalog)

Na hora de registrar uma manutenção no aplicativo Fixalog, o formulário ganha um passo simples e opcional chamado **Vincular via ou setor do Aresta**:

- O mantenedor pode **apontar a câmera para um QR Code do Aresta** (seja na tela do celular de um parceiro de escalada que está com o croqui aberto ali do lado, seja em uma placa física do setor) ou **colar o link de compartilhamento** da via.
- Mesmo sem uma barra sequer de sinal na serra, o Fixalog confere na hora se o link é um endereço válido do Aresta, guarda o código da via e **inclui esse vínculo dentro da assinatura digital do laudo** — garantindo que ninguém consiga trocar depois a qual via aquele relatório pertence.
- Se for uma via recém-conquistada que ainda não entrou no Aresta (ou se a pessoa preferir não vincular no momento), basta deixar em branco: o laudo continua funcionando normalmente com o título e a localização informados pelo autor. E, se o autor quiser vincular um laudo antigo depois, basta abrir o registro no Fixalog, colar o link da via e enviar uma versão atualizada.

### Para escaladores, clubes e parques (Página pública em `fixalog.app/manutencoes`)

Qualquer pessoa pode abrir o diretório centralizado pelo endereço `fixalog.app/manutencoes` ou pelo link direto no menu do site `arestaclimb.com`:

- **Busca simples e filtros diretos:** dá para procurar pelo nome da via, setor, pico, cidade, estado ou pelo nome do mantenedor e do clube, além de filtrar entre ver tudo junto, apenas laudos completos do Fixalog ou apenas registros históricos dos croquis.
- **Dois tipos claros de cartão na mesma linha do tempo:**
  1. **Etiqueta "Laudo Assinado Fixalog":** mostra a data do serviço, o resumo da intervenção, quem assinou (mantenedor e clube) e — quando vinculado ao Aresta — o caminho completo (*Pico › Setor › Nome da Via e Grau*, com atalho para ver o croqui). Clicando no cartão, abre o laudo completo com fotos, materiais utilizados e verificação da assinatura digital.
  2. **Etiqueta "Registro Histórico do Croqui":** mostra as vias que têm data de manutenção anotada nos guias abertos do Aresta mas ainda não possuem laudo no Fixalog, exibindo *Pico › Setor › Via*, a data informada pelos autores do croqui e o link para abrir a via no portal do Aresta.
- **Sem repetição confusa:** quando uma via já ganhou um laudo assinado no Fixalog, a página destaca o laudo completo e apenas menciona a data histórica do croqui dentro do mesmo cartão, evitando duas linhas separadas para a mesma via.
- **Segurança de moderação e zero chute de dados:** laudos recém-enviados que ainda estão passando pela checagem automática de segurança das imagens (ou que tenham sido bloqueados) **nunca** aparecem na listagem pública. Da mesma forma, se um croqui antigo informar apenas o ano da manutenção (como `"2022"`), a página mostra `"2022"` com honestidade — sem inventar dia e mês fictícios e sem tentar adivinhar a via por proximidade de GPS.

## 4. Fora de Escopo

- **Criar novas abas ou telas de listagem pública dentro dos aplicativos de celular (`aresta_app` e `fixalog`):** o aplicativo Aresta não muda nada nesta entrega, e o aplicativo Fixalog ganha apenas o leitor de QR Code / link na hora de preencher o relatório.
- **Baixar o catálogo inteiro de picos e vias para dentro do Fixalog:** descartado para manter o aplicativo de campo leve e sem sincronizações extras na rede móvel.
- **Tentar adivinhar a via de laudos antigos cruzando coordenadas de GPS:** numa parede vertical cabem dez vias em poucos metros horizontais, muito menos que a margem de erro do GPS do celular encostado na rocha; chutar pela coordenada ligaria laudos à via errada.
- **Listar cadastros avulsos de estoque de material na página pública:** lotes de chapeletas, parabolts e colas cadastrados pelo mantenedor continuam aparecendo apenas dentro dos laudos de manutenção que usaram aquele material.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** colunas exatas adicionadas ao catálogo SQL, rotas e parâmetros da API pública, formato das marcações assinadas dentro do arquivo do laudo e plano coordenado de entregas estão em [anexos/PEA-0061-anexo-tecnico.md](anexos/PEA-0061-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução pontual de `sql/catalogo.sql` (incluindo a data histórica de manutenção das vias no índice rápido do catálogo), `sql/fixalog_d1.sql` (índice para ordenação rápida dos laudos públicos) e `openapi/fixalog.yaml` (documentando a nova página pública, a consulta paginada de manutenções e o vínculo assinado dentro do laudo).

Cinco repositórios colaboram de forma enxuta, enquanto o aplicativo móvel `aresta_app` permanece intocado:

- **`aresta_api` (contratos compartilhados):** registra esta proposta e a definição única das tabelas e rotas usadas pelo servidor e pelo compilador de croquis.
- **`aresta_db` (compilador da base de croquis):** passa a copiar a data de manutenção já anotada nas vias dos croquis para dentro do índice de busca do catálogo a cada publicação.
- **`fixalog` (aplicativo de campo):** adiciona o campo opcional que lê o QR Code ou link oficial do Aresta sem internet e grava o código da via dentro do documento antes de assiná-lo digitalmente.
- **`aresta_backend` (servidor de borda do Fixalog):** passa a ler o código da via e a coordenada GPS assinados dentro do laudo no momento do envio, salvando-os no banco, e coloca no ar a página pública pesquisável `fixalog.app/manutencoes`.
- **`arestaclimb.com` (site institucional):** adiciona o link para o diretório de manutenções para facilitar a descoberta pela comunidade.

## 6. Fluxo de Dados e Arquitetura

O desenho fica surpreendentemente simples graças a uma decisão tomada lá atrás na fundação do projeto: **o catálogo de vias do Aresta e o índice de laudos do Fixalog já moram dentro do mesmo banco de dados rápido na nuvem**.

### Passo 1 — Capturar o vínculo na rocha sem internet e selar na assinatura

Todo link curto ou placa QR do Aresta já traz no próprio texto do endereço o código único de 14 letras e números daquela via ou setor. Quando o mantenedor lê o QR Code ou cola o link no Fixalog:

1. O aplicativo confere na mesma hora se o endereço segue o padrão oficial (recusando links estranhos com um aviso claro) e guarda aquele código no rascunho local;
2. Ao finalizar o serviço, o código da via e a coordenada GPS colhida no formulário entram no cabeçalho interno do documento **antes** da assinatura digital criptográfica;
3. Com isso, o vínculo entre o laudo e a via ganha a mesma proteção contra adulteração que o restante das fotos e textos periciais.

### Passo 2 — Alimentar o banco compartilhado pelos dois lados

Duas rotinas automáticas mantêm o banco na nuvem pronto para consulta rápida:

- **Quando um laudo sobe do Fixalog para a nuvem:** depois de conferir a assinatura digital do arquivo, o servidor lê o código da via e o GPS gravados lá dentro e preenche as colunas de vínculo que já existiam na tabela de laudos (e que até hoje ficavam em branco). Se um arquivo adulterado trouxer um código inválido fora do padrão, o servidor recusa o envio na hora.
- **Quando um croqui é publicado no `aresta_db`:** o robô que monta o catálogo de busca copia a data de manutenção anotada nas vias para a tabela do catálogo, mantendo as datas históricas sempre em dia.

### Passo 3 — Uma única busca rápida e barata na página web

Como os laudos e o catálogo de vias estão lado a lado no mesmo banco:

- Ao abrir `fixalog.app/manutencoes` ou pesquisar por um pico, cidade ou mantenedor, o servidor faz uma única consulta leve cruzando os **laudos de manutenção já aprovados na verificação de segurança** com os nomes oficiais de pico, setor, via e estado do catálogo — somando abaixo as vias que só têm data histórica no croqui;
- Nenhum arquivo pesado de laudo ou de croqui precisa ser aberto no armazenamento de arquivos para montar a lista, e o resultado ainda fica guardado por alguns instantes na memória de borda da Cloudflare para abrir instantaneamente em qualquer celular.

### Passo 4 — Falhas visíveis no Sentry e respeito a vínculos pendentes

Se acontecer qualquer erro no banco de dados, na leitura do cabeçalho assinado ou na montagem da página, o servidor nunca disfarça o defeito devolvendo uma tela vazia como se "nenhuma manutenção tivesse sido feita": ele registra o alerta completo na hora no **Sentry** e mostra mensagem clara de erro técnico. Já se um laudo vier vinculado ao código de uma via nova que ainda está em aprovação no repositório de croquis, o laudo aparece normalmente na lista com seu título original e uma nota discreta de vínculo aguardando publicação no catálogo.

```mermaid
flowchart TD
    Campo["Na rocha (sem internet): mantenedor lê QR Code ou cola link da via no Fixalog"] --> Laudo["Laudo recebe o código da via dentro da assinatura digital"]
    Laudo -->|"Envio quando voltar o sinal"| Servidor["Servidor Fixalog: confere assinatura e moderação das fotos"]
    Servidor --> BancoLaudos["Banco na nuvem: guarda laudo aprovado com código da via"]

    Guias["Base de croquis (aresta_db): datas históricas anotadas nas vias"] --> Indice["Atualização automática do catálogo de vias"]
    Indice --> BancoCatalogo["Mesmo banco na nuvem: nomes de picos, setores, vias e datas antigas"]

    BancoLaudos --> Pagina["Página pública pesquisável fixalog.app/manutencoes"]
    BancoCatalogo --> Pagina
    SiteAresta["Site arestaclimb.com"] -->|"Link direto"| Pagina

    Servidor -.->|"Erro de banco ou arquivo inválido"| Sentry["Alerta imediato no Sentry"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Copiar e atualizar o banco completo de croquis do Aresta dentro do aplicativo Fixalog:** obrigaria o aplicativo de manutenção a baixar atualizações constantes de catálogo só para preencher um campo opcional. Ler o QR Code ou colar o link resolve 100% offline sem adicionar uma grama de peso ao Fixalog.
- **Criar telas novas de feed de manutenções dentro dos dois aplicativos de celular agora:** triplicaria o trabalho (dois aplicativos móveis mais a web) antes mesmo de acumularmos bastante histórico vinculado. A página web responsiva já abre bem em qualquer celular e deixa a porta pronta caso faça sentido mostrar um resumo dentro da tela da via no futuro.
- **Abrir cada arquivo de laudo e cada arquivo de croqui na nuvem toda vez que alguém pesquisar:** deixaria a página lenta e cara de escalar. Guardar os dados essenciais de busca direto nas tabelas do banco entrega resposta em milissegundos.
- **Ligar laudos a vias automaticamente pela distância do GPS:** descartado porque paredes verticais têm várias vias coladas lado a lado dentro da margem de erro natural do GPS de celular, o que geraria informação errada em tema de segurança.

### Riscos mapeados e como protegemos o projeto

- **Datas antigas nos croquis escritas com precisões diferentes (só o ano `"2021"`, mês/ano `"07/2023"` ou data completa):** usamos uma data interna apenas para posicionar o cartão na ordem cronológica aproximada, mas mostramos na tela **exatamente o texto original escrito pelos autores do croqui**, sem fingir dia exato onde só se sabe o ano.
- **Risco de aparecer imagem imprópria antes da checagem automática:** a listagem pública exige obrigatoriamente que a versão atual do laudo já tenha passado pela verificação automática de mídia e esteja marcada como aprovada, com testes automatizados garantindo que nada em análise ou bloqueado apareça na busca.
- **Mantenedor ler a placa QR de um setor inteiro em vez de uma via específica:** como o catálogo do Aresta usa o mesmo formato de código para vias, setores e picos, o diretório reconhece perfeitamente quando a manutenção foi vinculada ao setor como um todo e exibe *Pico › Setor* sem erro.
