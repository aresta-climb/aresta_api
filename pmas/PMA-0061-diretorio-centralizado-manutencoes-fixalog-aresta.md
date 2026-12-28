# PMA-0061: Diretório Web Centralizado de Manutenções de Vias Integrando Fixalog e Catálogo Aresta

- **PMA**: PMA-0061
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

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0061-anexo-tecnico.md](anexos/PMA-0061-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

O desenho fica surpreendentemente enxuto graças a uma decisão de base do ecossistema: o catálogo de vias do Aresta e o índice de laudos do Fixalog já vivem lado a lado no mesmo banco **Cloudflare D1**.

Tudo começa na rocha, sem internet. Como todo link curto ou placa QR do Aresta carrega no próprio texto o identificador único de 14 caracteres daquela via ou setor, o aplicativo Fixalog valida o padrão do endereço localmente e salva o código no rascunho. Ao concluir a manutenção, o código da via e a coordenada GPS colhida no formulário entram no cabeçalho do documento EPUB **antes** da assinatura digital criptográfica (ECDSA / XML-DSig) — blindando o vínculo contra qualquer adulteração posterior.

Quando o mantenedor recupera sinal e envia o laudo, o Cloudflare Worker do Fixalog confere a assinatura criptográfica, extrai o vínculo e a coordenada já selados no documento (recusando na hora qualquer formato inválido) e grava tudo nas colunas de relacionamento que o banco já reservava para isso — funcionando inclusive ao publicar uma nova versão de um laudo antigo. Na outra ponta, sempre que a base de croquis compila um novo catálogo, ela passa a copiar também a data histórica de manutenção anotada nas vias para o mesmo banco.

Com as duas metades reunidas no Cloudflare D1, a página pública renderizada no servidor e a rota de busca cruzam em uma única consulta leve os laudos de manutenção já aprovados na moderação automática com os nomes oficiais de pico, setor, via e estado do catálogo, completando abaixo com as vias que só possuem data histórica no croqui. Nenhum arquivo pesado de laudo ou croqui precisa ser aberto na nuvem para responder à pesquisa, e a borda da Cloudflare guarda a resposta em cache curto — invalidado quando um laudo muda de estado na moderação. Se um laudo apontar para uma via recém-criada que ainda aguarda publicação no catálogo, ele aparece normalmente com seu título original e uma nota discreta de vínculo pendente.

```mermaid
flowchart TD
    Campo["Fixalog na rocha (offline)\nLê QR Code ou link do Aresta"] --> Selo["Código da via e GPS selados\ndentro da assinatura digital do EPUB"]
    Selo -->|"Envio online"| Worker["Cloudflare Worker do Fixalog\nConfere assinatura e moderação"]
    Guias["Base de croquis (aresta_db)\nDatas históricas nas vias"] --> Comp["Compilador atualiza catálogo\ncom datas de manutenção"]
    Worker --> D1["Cloudflare D1 compartilhado\nLaudos aprovados + Catálogo de vias"]
    Comp --> D1
    D1 --> Diretorio["Página pública fixalog.app/manutencoes\n(busca rápida + cache de borda)"]
    Site["Site arestaclimb.com"] -->|"Atalho direto"| Diretorio
```

## 6. Decisões, Alternativas e Riscos

### Alternativas avaliadas e descartadas

- **Copiar e sincronizar o catálogo completo de vias do Aresta dentro do aplicativo Fixalog**: obrigaria o aplicativo de campo a baixar atualizações contínuas só para preencher um campo opcional. Extrair o código do QR Code ou do link curto funciona 100% offline com zero peso extra.
- **Criar telas novas de feed de manutenções nos dois aplicativos móveis agora**: triplicaria o esforço (dois apps e a web) antes mesmo de acumularmos um volume expressivo de laudos vinculados. A página web responsiva abre bem em qualquer celular e mantém a arquitetura pronta caso faça sentido exibir um resumo dentro da tela da via no futuro.
- **Abrir cada arquivo de laudo e cada croqui no armazenamento toda vez que alguém pesquisar**: tornaria a página lenta e cara de escalar. Manter os metadados de pesquisa no Cloudflare D1 entrega resposta em milissegundos.
- **Associar laudos a vias automaticamente por proximidade de GPS**: descartado porque paredes verticais reúnem várias vias lado a lado dentro da margem de erro natural do GPS do celular, gerando risco real de vincular manutenção à via errada.

### Riscos mapeados e proteções

- **Datas antigas nos croquis escritas com precisões variadas (só ano, mês/ano ou data completa)**: derivamos uma data interna apenas para posicionar o cartão em ordem cronológica aproximada, mas exibimos exatamente o texto original escrito pelos autores, sem inventar dia ou mês.
- **Exposição indevida de mídia ainda em análise ou bloqueada**: a consulta pública exige obrigatoriamente que a versão atual do laudo seja de manutenção e esteja aprovada na verificação automática de segurança, com matriz de testes cobrindo laudos em análise, bloqueados e cadastros de material.
- **Leitura da placa QR de um setor inteiro em vez de uma via específica**: como o catálogo usa o mesmo formato de código para vias, setores e picos, o diretório reconhece o vínculo em qualquer nível e exibe *Pico › Setor* sem erro.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: evolução pontual de `sql/catalogo.sql` (incluindo a data histórica de manutenção das vias no índice rápido do catálogo), `sql/fixalog_d1.sql` (índice para ordenação rápida dos laudos públicos) e `openapi/fixalog.yaml` (documentando a página pública, a consulta paginada de manutenções e o vínculo assinado dentro do laudo).

- **`aresta_api`**: concentra a definição canônica das tabelas atualizadas e das rotas públicas do diretório, regenerando os bindings compartilhados.
- **`aresta_db`**: atualiza o compilador do catálogo para copiar a data histórica de manutenção já anotada nas vias dos croquis.
- **`fixalog`**: adiciona a leitura offline de QR Code ou link oficial do Aresta no formulário de manutenção e grava o código da via e as coordenadas dentro do pacote antes da assinatura digital.
- **`aresta_backend`**: extrai e salva o vínculo e o GPS no envio dos laudos verificados e entrega a página pesquisável e a API pública no Worker do Fixalog em Cloudflare D1.
- **`arestaclimb.com`**: adiciona o atalho direto para o diretório público de manutenções.
- **`aresta_app`**: sem alterações nesta proposta.
