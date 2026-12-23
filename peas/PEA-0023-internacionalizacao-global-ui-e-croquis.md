# PEA-0023: Internacionalização Global do Aresta (9 Idiomas na UI e Tradução Offline-First de Croquis)

- **PEA**: PEA-0023
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-19
- **Repositórios Impactados**: aresta_api, aresta_app, aresta_db, arestaclimb.com

## 1. Resumo

Esta proposta prepara o Aresta Climb para escaladores do mundo inteiro em duas fases independentes, cobrindo **9 idiomas** — Português, Inglês, Espanhol, Francês, Alemão, Italiano, Holandês, Japonês e Árabe. Na **Fase 1**, trocamos o tradutor caseiro do aplicativo por uma base moderna que respeita automaticamente o idioma do celular, lê da direita para a esquerda no Árabe, acerta todos os plurais e datas, remove o botão de bandeiras da tela inicial e traduz os documentos legais. Na **Fase 2**, estendemos esse suporte para o **conteúdo dos próprios croquis** (regras locais, como chegar, descrições de setores, dicas de segurança e marcos de trilha), funcionando 100% sem internet na base da rocha, com traduções geradas por inteligência artificial no nosso fluxo editorial e revisão humana lado a lado no Editor Aresta. Ficam de fora, por enquanto, a migração do Fixalog, a conversão de escalas de graduação, a tradução de nomes próprios das vias e a tradução de comentários da comunidade.

## 2. Problema e Motivação

Hoje o aplicativo do Aresta já aparece em cinco idiomas europeus (Português, Inglês, Espanhol, Alemão e Holandês), mas quando olhamos por dentro da infraestrutura atual — e comparamos com o que aprendemos construindo o suporte a 7 idiomas no Fixalog — descobrimos três travas reais que impedem o aplicativo de crescer globalmente.

A primeira trava é que **nosso tradutor atual no aplicativo é caseiro e só funciona para alfabeto latino lido da esquerda para a direita**. Ele não está conectado ao motor oficial de idiomas do celular nem do framework de interface. Por causa disso, calendários e telas de busca ficam presos em inglês, o aplicativo nunca consegue espelhar a interface para a leitura da direita para a esquerda (essencial para o Árabe) e os plurais são tratados apenas como "singular ou plural" — o que quebra gramaticalmente no Árabe, onde existem seis formas diferentes conforme a quantidade.

Durante a auditoria também encontramos detalhes visuais invisíveis em português, mas críticos em outros alfabetos. O aplicativo usa espaçamento extra entre letras em mais de cem títulos de seção — algo elegante em letras maiúsculas latinas, mas que **desconecta fisicamente as letras cursivas do Árabe** e deixa o texto ilegível. Além disso, dezenas de margens e alinhamentos foram fixados "à esquerda" ou "à direita", e até setinhas foram escritas dentro dos próprios textos, apontando para o lado errado quando a tela é espelhada.

A segunda trava é a **experiência do primeiro acesso e o desperdício de espaço na tela**. Hoje o aplicativo ignora o idioma configurado no telefone e abre sempre em português, com os Termos de Uso disponíveis apenas em português. Para compensar isso, colocamos um botão flutuante com bandeiras desenhadas à mão na tela inicial e na página do pico — o que rouba espaço nobre de leitura e cria um impasse ao chegar a idiomas falados em dezenas de países, como o Árabe (não existe uma única bandeira neutra para representar a língua árabe).

A terceira trava é a mais importante na prática de quem escala: **de pouco adianta traduzir os botões se as regras do pico e as trilhas continuam em outro idioma**. Um escalador japonês, francês, italiano ou árabe visitando um pico brasileiro — ou, no futuro, um brasileiro escalando em Fontainebleau, Arco ou Mizugaki — precisa ler as regras de preservação, as instruções de acesso, os avisos de perigo nas trilhas e as dicas de segurança das vias na sua própria língua, mesmo sem sinal de celular.

## 3. Experiência do Usuário e Operação Offline

Pensamos a experiência em duas etapas que entregam valor imediato separadamente, mantendo o princípio central do Aresta de funcionar perfeitamente offline na pedra.

### Fase 1 — Aplicativo pronto para os 9 idiomas

- **Idioma certo já no primeiro segundo**: ao abrir o aplicativo pela primeira vez, ele percorre toda a lista de idiomas preferidos do aparelho (BCP 47, resolvendo variantes regionais como `pt-PT → pt-BR`) e escolhe o primeiro entre os 9 suportados (`pt-BR`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar`). Se nenhum idioma do celular estiver na lista, o aplicativo escolhe Inglês como padrão global.
- **Tela inicial mais limpa e seletor sem bandeiras**: o botão flutuante de bandeiras sai da tela inicial e do topo da página do pico, devolvendo espaço para o conteúdo. Quem quiser trocar de idioma manualmente usa o seletor em **Configurações** — ou um atalho discreto no topo dos **Termos de Uso** logo no primeiro acesso — exibindo a sigla do idioma e o nome na própria escrita (como `JA · 日本語` e `AR · العربية`), sem bandeiras.
- **Leitura natural em Árabe e Japonês**: no Árabe, toda a navegação, textos e botões espelham naturalmente da direita para a esquerda, com tipografia árabe embutida no próprio aplicativo para ficar nítida em qualquer Android ou iPhone. Elementos técnicos que não devem inverter — como o mapa, o Globo 3D, a foto desenhada da parede e os graus de escalada (`7a`, `V5`, `6sup`) — continuam orientados da esquerda para a direita. No Japonês, o aplicativo aproveita as fontes nativas de altíssima qualidade já presentes no Android e no iOS, evitando engordar o tamanho do download em mais de 5 MB para todos os usuários.
- **Termos, datas e permissões coerentes**: os Termos de Uso, a Política de Privacidade, os calendários ao registrar uma cadena, as datas por extenso e até os pedidos nativos de câmera, galeria e localização no iPhone passam a aparecer no idioma escolhido, tudo 100% offline.

### Fase 2 — Croquis traduzidos offline na montanha

- **O que traduzimos e o que preservamos**: traduzimos os textos que orientam e protegem o escalador — resumo do local, regras de acesso e preservação, páginas de "Como Chegar" e comunidade, descrições de setores e vias, equipamentos recomendados, textos desenhados sobre mapas, estacionamentos e marcos de trilha (bifurcações, água, portarias e perigos). Já os **nomes próprios** de picos, setores, vias, boulders e conquistadores permanecem exatamente como foram batizados na origem, seguindo a convenção internacional da escalada.
- **Troca de idioma instantânea no pé da via (100% offline)**: quando o escalador baixa um croqui para uso offline, o aplicativo traz junto todos os pacotes leves de tradução disponíveis daquele pico. Somados, todos os idiomas de texto representam menos de 2% do tamanho típico das fotos do croqui — então mesmo sem nenhum sinal de internet na serra, trocar o idioma do celular ou mostrar o guia para um amigo de outro país traduz todos os croquis baixados na hora.
- **Navegação online leve**: quando alguém apenas folheia um croqui pela internet sem salvá-lo no aparelho, o aplicativo baixa sob demanda somente o pacote do idioma que está sendo usado naquele momento (poucos kilobytes).
- **Transparência total (zero texto inventado)**:
  - Quando um texto foi traduzido por inteligência artificial, um selo discreto informa **"Traduzido por IA · Ver original"**, permitindo alternar instantaneamente para o texto original já salvo no aparelho. Se a comunidade já tiver revisado 100% daquela seção, o selo desaparece.
  - Se um mantenedor editou o texto original há pouco tempo e a atualização automática ainda não rodou, o aplicativo mostra o aviso **"Tradução pode estar desatualizada · Ver original"** em vez de esconder uma página inteira por causa de uma pequena correção.
  - Se ainda não existir tradução para aquele idioma ou campo, o aplicativo exibe o texto no idioma original do croqui com um aviso discreto — nunca esconde uma regra de segurança nem fabrica conteúdo.
- **Revisão humana confortável no Editor Desktop**: o Editor Aresta ganha uma nova aba **"Traduções"** mostrando o texto original e a tradução lado a lado, com filtros rápidos (*Faltando*, *Desatualizada*, *IA* e *Humano*). Qualquer escalador bilíngue pode aprimorar um trecho e enviar a melhoria pelo botão "Propor Mudança" que já conhece.

## 4. Fora de Escopo

- **Migrar o Fixalog para o novo motor de tradução**: o Fixalog já opera bem em 7 idiomas com um catálogo muito menor; validaremos o novo padrão primeiro no aplicativo principal e avaliaremos a migração do Fixalog em uma proposta futura.
- **Conversão de escalas de graduação (BR, Francesa, Americana, Fontainebleau)**: envolve regras próprias de preferência esportiva independentes do idioma do aparelho e merece proposta dedicada.
- **Traduzir nomes próprios de vias, boulders, setores, picos e conquistadores**: na cultura da escalada mundial, nomes de linhas e setores são identidade local e não se traduzem.
- **Traduzir comentários, betas comunitários e alertas dinâmicos dos usuários**: esses conteúdos nascem em tempo real na nuvem e exigem outra estratégia de moderação e custo.
- **Traduzir toda a vitrine web em `arestaclimb.com`**: nesta entrega, o repositório web recebe apenas os documentos legais nos 9 idiomas; o formato leve das traduções na nuvem já deixará a vitrine pronta para adotar vários idiomas no futuro.
- **Criar um servidor próprio de tradução com IA no `aresta_backend`**: não hospedaremos chaves nem cobraremos cota de servidor de inteligência artificial no backend; toda geração automática de traduções acontecerá nos nossos fluxos de manutenção ligados ao Editor Aresta.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PEA-0023-anexo-tecnico.md](anexos/PEA-0023-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução de `proto/croqui.proto` (idioma original do croqui, identificadores permanentes nos elementos de navegação e patrocinadores, e o novo pacote binário leve de traduções) e limpeza de `proto/indice.proto` (remoção dos campos de resumo não utilizados por nenhum cliente), com regeneração automática dos bindings para Dart, Python e TypeScript. Não há criação ou alteração de rotas em `openapi/` nem de tabelas em `sql/`.

Veja o papel de cada repositório envolvido:

- **`aresta_api`**: guarda o contrato único do pacote leve de tradução de croquis, declara qual é o idioma original de cada croqui, completa a cobertura de identificadores permanentes para que toda entidade traduzível tenha endereço imutável e enxuga o índice global removendo campos de resumo que nenhum aplicativo exibe hoje.
- **`aresta_app`**: na Fase 1, migra as mais de 730 chaves da interface para o motor compilado `slang` apoiado na infraestrutura oficial de localização do Flutter (garantindo espelhamento RTL automático, calendários e plurais completos), remove o botão de bandeiras e todo espaçamento artificial entre letras, embute a fonte árabe leve e instala guardas automáticos no CI contra regressões. Na Fase 2, sincroniza os pacotes de tradução via a mesma lista de arquivos externos já usada para fotos, carrega as traduções em segundo plano e exibe os selos de transparência com alternância instantânea para o original.
- **`aresta_db`**: recebe uma migração para preencher o idioma original e os identificadores faltantes nos croquis existentes; passa a guardar traduções em arquivos paralelos por idioma dentro de cada croqui (separados dos textos que o mantenedor edita); ganha uma nova tarefa não-bloqueante de 100 pontos no Painel de Qualidade, a aba **"Traduções"** no Editor Desktop e ferramentas MCP para que os jobs recorrentes de melhoria contínua traduzam e mantenham os croquis atualizados com IA.
- **`arestaclimb.com`**: adiciona as versões nos 9 idiomas dos Termos de Uso e da Política de Privacidade do aplicativo, usando o mesmo padrão de pasta por idioma já adotado para o Fixalog.
- **Sem impacto nesta PEA**: `aresta_backend` (nenhuma Edge Function, Worker ou tabela de banco nova) e `fixalog`.

*(Os nomes exatos dos campos Protobuf, estrutura dos arquivos YAML, migração, regras de pontuação e testes arquiteturais estão detalhados no [Anexo Técnico](anexos/PEA-0023-anexo-tecnico.md).)*

## 6. Fluxo de Dados e Arquitetura

A arquitetura se divide em três blocos naturais, desenhados para facilitar o trabalho diário de quem desenvolve no app e de quem mantém croquis.

### Passo 1 — Interface do aplicativo simples de desenvolver e segura para 9 idiomas (Fase 1)

Substituímos os dicionários manuais do aplicativo pelo conjunto **`slang` + `flutter_localizations` + `intl`**. Na prática, em vez de editar arquivos gigantes e arriscar erros de digitação em parâmetros de texto, o desenvolvedor escreve traduções em arquivos YAML pequenos separados por área do aplicativo (Início, Explorar, Via, Caderneta, Configurações).

Na compilação, o `slang` transforma tudo em código Dart puro e síncrono: o texto fica disponível instantaneamente em memória (sem travar animações e respeitando com folga o orçamento de meio quadro de 4 a 8 milissegundos), com parâmetros nomeados verificados pelo compilador, suporte nativo a textos mistos com negrito/links em ordens gramaticais diferentes (como Japonês e Árabe) e uso direto tanto nas telas quanto nos ViewModels e serviços sem precisar carregar contexto de interface.

Para impedir que novas telas voltem a quebrar o Árabe ou o Alemão no futuro, removemos o espaçamento extra entre letras de todo o aplicativo e travamos três proteções automáticas nos testes de integração contínua: proibição de recolocar espaçamento entre letras, verificação de chaves faltantes ou sem uso nos 9 idiomas e testes visuais de renderização sem estouro de layout em Árabe (RTL), Alemão (palavras longas) e Japonês (CJK).

### Passo 2 — Traduções organizadas no `aresta_db` sem poluir o trabalho do mantenedor (Fase 2)

Um croqui no `aresta_db` continua sendo escrito **apenas no seu idioma original** (hoje português no Brasil, e no futuro francês, italiano, japonês ou qualquer outro conforme entrarem picos fora do país). As traduções nunca misturam línguas dentro dos arquivos principais do croqui: elas vivem em arquivos paralelos por idioma dentro da pasta do pico, apontando para cada texto pelo identificador único imutável daquela entidade.

Cada trecho traduzido guarda três informações simples: o texto traduzido, uma assinatura curta (hash) do texto original naquele momento e a origem (`ia` ou `humano`). Essa combinação resolve dois problemas de uma só vez:
- **Tradução incremental barata**: o job recorrente de melhoria contínua (conectado às ferramentas MCP do Editor Aresta) compara as assinaturas e traduz apenas os parágrafos novos ou alterados, sem retraduzir o croqui inteiro.
- **Segurança acima de tudo quando uma revisão humana fica velha**: se um escalador nativo revisou uma regra de acesso (`origem: humano`), o robô nunca mexe nela enquanto o original não mudar. Mas se o mantenedor local alterar aquela regra meses depois (por exemplo, registrando uma interdição), o robô detecta a mudança pela assinatura, atualiza a tradução usando a versão humana anterior como referência de estilo e devolve o selo para `ia` até uma nova revisão humana — evitando que alguém na rocha leia uma regra antiga e perigosa.

Na hora de compilar o croqui para publicação, o pipeline verifica automaticamente que nenhum link nem caminho de imagem Markdown foi corrompido pela IA, compara as assinaturas para marcar eventuais trechos pendentes como `desatualizada`, gera um pacote binário minúsculo por idioma e registra esses arquivos na mesma lista de arquivos externos já usada para as fotos do croqui.

### Passo 3 — Entrega offline-first e online sob demanda no aplicativo (Fase 2)

Reutilizar a lista de arquivos externos do croqui compilado traz uma grande vantagem arquitetural: todo o sistema de sincronização incremental por hash SHA-256 que o aplicativo já usa para fotos passa a valer para as traduções.

- **Quando o usuário salva um croqui offline**: o trabalhador em segundo plano baixa todos os pacotes leves de tradução junto com as fotos. Se amanhã só o texto em italiano mudar, a atualização baixa apenas aqueles poucos kilobytes do italiano sem tocar em nenhuma imagem. Corrigimos também a rotina de limpeza de arquivos sobrando para que pacotes de tradução removidos sejam apagados corretamente no modo de recuperação, protegendo apenas o arquivo principal do croqui.
- **Quando o usuário navega online**: o serviço de croqui online consulta a lista de arquivos externos e baixa no cache temporário apenas o único arquivo do idioma ativo naquele momento.
- **Performance, Fail-Fast e Sentry**: a leitura e montagem da camada de tradução acontecem sempre fora da fila da interface gráfica, entregando à tela uma consulta instantânea por identificador. Qualquer erro inesperado — arquivo malformado no build do `aresta_db`, link quebrado pela IA, falha definitiva de download ou pacote corrompido no celular — é reportado imediatamente ao Sentry (via SDK Python no pipeline e via `AppLogger` no aplicativo), sem nunca engolir falhas silenciosamente. Em campo, se um pacote de tradução estiver corrompido ou indisponível, o aplicativo reporta o incidente e abre o croqui normalmente no idioma original com aviso explícito, garantindo que o escalador nunca fique sem acesso ao guia na parede.

### Divisão em Fases Independentes

| Fase | Repositórios | Entrega Principal |
|---|---|---|
| **Fase 1** | `arestaclimb.com`, `aresta_app` | Motor `slang` (`base_locale: pt-BR`) + `flutter_localizations` nos 9 idiomas, resolução BCP 47 com toda a lista de locales do SO, RTL real, remoção de `letterSpacing` e bandeiras, tipografia híbrida, resumos do time no `slang`, legais nos 9 idiomas e permissões iOS. |
| **Fase 2** | `aresta_api`, `aresta_db`, `aresta_app` | Contratos BCP 47 de tradução e limpeza do índice, migração `idioma_original: pt-BR` e UIDs, sidecars + compilação em `arquivos_externos`, tarefa de 100 pts no Painel de Qualidade, aba "Traduções" + MCP no Editor e consumo offline/online com transparência no app. |
| **Fase 3** | `aresta_db` | Geração das traduções automáticas (8 idiomas-alvo) do croqui piloto completo (`br_mg_igarape_pedra_grande` / Igarameca) para validação humana do formato real. |
| **Fase 4** | `aresta_db` | Tradução automática do restante dos croquis da base após aprovação da Fase 3. |

```mermaid
flowchart TD
    subgraph F1["Fase 1: Interface e Legais (9 Idiomas)"]
        Mod["Arquivos YAML por area do app"] --> Slang["Compilacao slang -> Dart sincrono instantaneo"]
        Slang --> UI["Telas e ViewModels (com ou sem contexto)"]
        Loc["Motor oficial Flutter (RTL, datas, plurais)"] --> App["Aplicativo Aresta (SO -> fallback EN)"]
        UI --> App
        Leg["Documentos legais em 9 idiomas (arestaclimb.com)"] --> App
    end

    subgraph F2["Fase 2: Conteudo dos Croquis"]
        Autor["Mantenedor edita no idioma original\nou revisa na aba Traducoes do Editor"] --> Repo["aresta_db: croqui limpo + traducao paralela por idioma"]
        Job["Job recorrente de hillclimbing via MCP do Editor"] --> Repo
        Repo --> Build["Compilador valida links/imagens e gera pacotes leves por idioma"]
        Build --> CDN["Nuvem R2: croqui principal + pacotes de traducao listados como arquivos externos"]
        CDN -->|"Offline: baixa todos os idiomas"| Sync["Sincronizador em segundo plano (hash SHA-256)"]
        CDN -->|"Online: baixa so o idioma ativo"| Online["Cache temporario de navegacao online"]
        Sync --> Camada["Sobreposicao instantanea em segundo plano\n(fallback transparente para idioma original)"]
        Online --> Camada
        Camada --> App
        Camada -->|"Falha de rede ou integridade"| Sentry["Alerta no Sentry (sem travar abertura do croqui)"]
    end
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Continuar expandindo o tradutor caseiro atual no `aresta_app`**: manter 735 textos em 9 mapas escritos à mão sem validação de parâmetros em compilação e reinventar na mão as 6 regras plurais do Árabe multiplicaria bugs e conflitos entre desenvolvedores.
- **Usar o gerador padrão de arquivos `.arb` (`gen-l10n`, hoje no Fixalog) no `aresta_app`**: funciona bem em aplicativos menores, mas com mais de 730 chaves em 9 idiomas produz arquivos planos gigantes, exige metadados repetitivos, usa argumentos por posição (fáceis de trocar por engano), não suporta textos com links/negrito reordenáveis para Japonês e Árabe e pede camadas extras para os mais de 450 usos fora das telas. O `slang` ainda permite exportar e importar `.arb` no futuro se precisarmos.
- **Embutir a fonte japonesa inteira no aplicativo**: diferente do Fixalog (que monta arquivos PDF e EPUB offline e precisa carregar a fonte dentro do documento), o Aresta só desenha telas nativas — onde as fontes japonesas do próprio Android e iPhone já são excelentes. Economizamos mais de 5 MB de download para 100% dos usuários e embutimos apenas a fonte árabe leve (~280 KB) para eliminar variações entre modelos antigos de Android.
- **Colocar todos os 9 idiomas dentro do arquivo principal do croqui — ou gerar 9 cópias completas do croqui**: misturar os idiomas no arquivo principal obrigaria até quem navega online a baixar línguas que não usa e faria uma vírgula em italiano alterar o arquivo principal de todo mundo; já gerar 9 cópias inteiras multiplicaria por nove os mapas vetoriais e malhas de estrada. Pacotes separados de texto leve resolvem os dois lados.
- **Criar um índice paralelo de traduções só para o resumo curto da lista de picos**: verificando os seis repositórios, descobrimos que nenhum cliente exibe esse campo do índice; removê-lo reduz o arquivo inicial baixado por todo usuário e elimina uma peça inteira de manutenção.
- **Colocar a tradução de croquis como tarefa bloqueante da Etapa 1 (1.000 pontos) ou criar endpoint de IA no `aresta_backend`**: exigir tradução para publicar travaria voluntários editando offline, e colocar um serviço de IA no backend traria gestão de chaves, custos e proteção contra abuso. Deixar como tarefa de 100 pontos na Etapa 2 alimentada pelo MCP do Editor e pelos jobs recorrentes entrega incentivo constante sem burocracia nem custo de servidor.
- **Manter espaçamento entre letras apenas nos idiomas latinos via auxiliar especial**: exigiria lembrar de uma regra extra em cada tela nova por um ganho estético mínimo; remover globalmente simplifica o desenvolvimento, evita quebras no Árabe e ainda ajuda textos longos em Alemão a caberem melhor nos botões.

### Riscos mapeados e como protegemos o projeto

- **Versões antigas do aplicativo baixando os arquivos de tradução sem usar**: como os pacotes ficam na lista de arquivos externos, celulares que ainda não atualizaram o aplicativo baixarão esses arquivos pequenos (~60 a 120 KB por pico) sem usá-los e sem nenhum erro. Aceitamos esse custo mínimo pela simplicidade de reutilizar a engrenagem de sincronização existente e entregar troca de idioma 100% offline nas versões novas.
- **Testes automatizados existentes no aplicativo esperando Português por padrão**: o executor de testes do Flutter simula celulares em inglês (`en_US`), então ativar a detecção automática do sistema operacional faria testes antigos falharem em massa. Fixaremos Português como idioma padrão apenas no ambiente de testes (com testes próprios simulando outros idiomas do sistema), sem poluir o código de produção com atalhos de teste.
- **Quebras visuais em Alemão longo e Árabe espelhado**: palavras compridas em botões e layouts pensados só da esquerda para a direita podem gerar cortes na tela. Mitigamos com migração sistemática para componentes direcionais, remoção de setas dentro de textos, remoção do espaçamento entre letras e testes automáticos de tela nos três idiomas mais exigentes (`ar`, `de` e `ja`) a cada Pull Request.
- **Erros de tradução por IA ou alteração acidental de links e fotos**: mitigamos com validação automática que impede alteração de endereços e caminhos de imagem durante a compilação, glossário técnico de escalada no fluxo MCP, preservação da terminologia revisada por humanos quando uma atualização é necessária e o selo transparente com botão **"Ver original"** sempre à mão do escalador.
