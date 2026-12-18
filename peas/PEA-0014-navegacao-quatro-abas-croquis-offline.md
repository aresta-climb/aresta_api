# PEA-0014: Barra Inferior de 4 Abas e Acesso Multi-Ponto a Croquis Offline

- **PEA**: PEA-0014
- **Status**: Aprovada
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-15
- **Repositórios Impactados**: aresta_app

## 1. Resumo

Reduz a barra principal de navegação do aplicativo Aresta Climb de cinco para **quatro abas** (`Início`, `Explorar`, `Comunidade` e `Perfil`), deixando os botões mais confortáveis para o polegar e evitando textos cortados em outros idiomas. A tela de croquis salvos no aparelho deixa de ocupar um espaço fixo na barra inferior e passa a ficar a um toque de distância em três lugares naturais — sempre **100% disponível sem internet** e sem exigir conta: um atalho inteligente logo na tela `Início` (quando houver algum guia baixado), um cartão fixo dentro do `Perfil` e um botão direto na tela de `Login` para quem usa o app desconectado.

## 2. Problema e Motivação

Ouvindo quem usa o aplicativo no dia a dia, ficou claro que cinco botões espremidos na barra inferior deixavam a área de toque estreita demais para usar o celular com uma mão só, além de cortar ou apertar os nomes das abas nos cinco idiomas do app (principalmente em alemão e holandês, onde as palavras são mais longas).

Ao mesmo tempo, abrir rapidamente os croquis já baixados quando o escalador está no pé da via — sem sinal nenhum — é uma das funções mais importantes do Aresta. Precisávamos aliviar a barra inferior sem esconder os guias salvos nem obrigar quem prefere usar o aplicativo sem conta a fazer login só para ver seus croquis.

## 3. Experiência do Usuário e Operação Offline

Para quem está escalando, consultar e abrir guias baixados continua **100% funcional offline** e sem exigir cadastro:

- **Barra inferior mais limpa com 4 abas**: passam a aparecer apenas `Início`, `Explorar`, `Comunidade` e `Perfil` (mantendo o atalho de segurar o dedo sobre `Perfil` para abrir rapidamente as `Configurações`).
- **Acesso imediato na tela `Início` quando há guias salvos**: assim que o escalador baixa pelo menos um croqui no celular, a tela `Início` mostra uma seção dedicada aos seus guias offline, permitindo abrir o pico direto dali ou tocar em *"Ver todos"*. Se o celular ainda não tiver nenhum guia baixado, essa seção simplesmente não aparece — sem quadros vazios nem exemplos inventados.
- **Atalho fixo dentro do `Perfil` (para quem está logado)**: o menu principal do `Perfil` ganha o cartão *"Meus croquis offline"*, mostrando quantos guias estão salvos no aparelho logo ao lado de *"Minha caderneta"*.
- **Atalho direto na tela de `Login` (para quem usa sem conta)**: se o escalador não estiver logado e tocar na quarta aba (`Perfil`), a tela de `Login` exibe o botão *"Meus croquis offline"* ao lado do botão de configurações, abrindo a lista de guias salvos na hora sem pedir internet nem cadastro. Ao apertar Voltar, ele retorna direto para a aba em que estava antes.
- **Navegação clara dentro da página de croquis salvos**: como ela passa a ser uma página interna, ganha botão de voltar no topo (um toque volta para a tela anterior; segurar o botão leva direto ao `Início`). Quando a lista está vazia, um botão convida o escalador a abrir a aba `Explorar` para conhecer e baixar seu primeiro guia.

## 4. Fora de Escopo

- **Sincronizar na nuvem quais croquis foram baixados**: a lista de downloads continua sendo local de cada aparelho, evitando consumo automático de pacote de dados ao trocar de celular.
- **Mudanças nos servidores ou contratos de dados**: toda a melhoria acontece na navegação e nas telas do aplicativo móvel.
- **Redesenhar as abas `Comunidade`, `Explorar` ou a `Caderneta`**: mantemos o visual e o funcionamento atual dessas telas para focar a entrega na simplificação da barra principal.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** nomes exatos de nós da árvore de navegação, arquivos Dart, chaves de tradução e regras reativas estão detalhados em [anexos/PEA-0014-anexo-tecnico.md](anexos/PEA-0014-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (mudança restrita à árvore de navegação declarativa e às telas locais do aplicativo móvel, sem criar nem alterar comunicação entre processos).

Apenas o repositório **`aresta_app`** é alterado: a estrutura principal das abas passa de cinco para quatro posições fixas em memória, enquanto a tela de croquis baixados migra para uma página empilhada sob demanda na árvore de navegação, reaproveitando exatamente a mesma lista reativa de downloads já carregada na abertura do app. Os demais repositórios (`aresta_backend`, `aresta_db`, `arestaclimb.com` e `fixalog`) não sofrem impacto.

## 6. Fluxo de Dados e Arquitetura

A mudança preserva toda a velocidade do aplicativo porque não adiciona nenhuma leitura nova de disco nem chamada de rede durante a navegação:

- **Troca instantânea e leve**: tanto a contagem exibida no cartão do `Perfil` quanto a seção condicional da tela `Início` leem diretamente a lista de croquis baixados que já está pronta na memória do aplicativo, respondendo em menos de 1 milissegundo (muito abaixo do teto de meio quadro da interface).
- **Retorno inteligente sem conta**: quando um escalador deslogado entra nos croquis offline a partir da tela de `Login` e depois aperta Voltar, a árvore de navegação salta a etapa intermediária de perfil vazio e o devolve direto para a aba original.
- **Falha explícita e visível no Sentry**: se um guia marcado como baixado estiver com o arquivo local corrompido ou ausente no aparelho, o aplicativo não esconde o problema nem mostra tela vazia silenciosa — registra imediatamente o erro completo no Sentry e avisa o escalador na interface para que possa baixar o pacote novamente.

```mermaid
flowchart TD
    Barra["Barra Inferior (4 Abas: Início, Explorar, Comunidade, Perfil)"] --> Inicio["Tela Início"]
    Barra --> ToquePerfil{"Tocou na aba Perfil"}

    ToquePerfil -- "Conectado" --> MenuPerfil["Menu do Perfil"]
    ToquePerfil -- "Sem conta" --> TelaLogin["Tela de Login (uso livre sem cadastro)"]

    Inicio -- "Seção rápida (1 ou mais guias salvos)" --> MeusCroquis["Página Meus Croquis Offline"]
    MenuPerfil -- "Cartão Meus croquis offline" --> MeusCroquis
    TelaLogin -- "Botão Meus croquis offline" --> MeusCroquis

    MeusCroquis --> Memoria["Leitura instantânea em memória (< 1 ms, 100% offline)"]
    Memoria -- "Arquivo íntegro" --> AbrirPico["Abre a página do Pico"]
    Memoria -- "Arquivo corrompido" --> AlertaSentry["Registra erro no Sentry e avisa o escalador"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Manter 5 abas diminuindo o tamanho da fonte e dos ícones**: deixaria os botões ainda mais difíceis de acertar com uma mão e continuaria truncando textos em alemão e holandês em celulares menores.
- **Colocar o atalho de croquis baixados apenas dentro do Perfil logado**: prejudicaria justamente quem usa o aplicativo sem conta na base da falésia sem sinal de internet.
- **Tirar a aba `Comunidade` da barra inferior em vez de `Meus Croquis`**: avaliamos essa opção, mas manter `Comunidade` visível valoriza a troca entre escaladores, enquanto destacar os croquis baixados direto no topo da tela `Início` (sempre que o usuário tiver guias salvos) torna o acesso offline até mais rápido do que antes.

### Riscos mapeados e como protegemos o projeto

- **Hábito de quem já procurava o ícone antigo na barra inferior**: escaladores acostumados com a versão de 5 abas podem estranhar no primeiro acesso. Mitigamos colocando os guias baixados em destaque logo na primeira tela (`Início`) assim que o app abre, além de garantir o atalho tanto no `Perfil` quanto na tela de `Login`.
