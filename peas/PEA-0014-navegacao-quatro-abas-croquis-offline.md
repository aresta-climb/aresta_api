# PEA-0014: Barra Inferior de 3 Abas, Carrossel Offline no Início e Comunidade Integrada ao Perfil

- **PEA**: PEA-0014
- **Autor**: Eduardo Utsch (@eduardoutsch), Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-15
- **Repositórios Impactados**: aresta_app

## 1. Resumo

Simplifica a navegação principal do aplicativo Aresta Climb para **três abas com papéis bem definidos** (`Início`, `Explorar` e `Perfil`), deixando a barra inferior confortável para usar com uma só mão e sem cortar textos em outros idiomas. Na aba `Início`, reunimos nossas recomendações do que faz mais sentido escalar junto de um **carrossel horizontal com os croquis que a pessoa já tem baixados offline**; em `Explorar`, o escalador procura livremente outros picos fora das recomendações; e em `Perfil` concentramos uma central dividida em duas partes — **conta e escaladas do usuário** (perfil, caderneta e lista completa de croquis offline) no topo, e **detalhes do aplicativo e comunidade** (configurações, canais da comunidade, sobre o time e termos de uso) logo abaixo — funcionando **100% sem internet e sem exigir login**. Ficam de fora a sincronização de downloads na nuvem e qualquer alteração de servidor.

## 2. Problema e Motivação

Ouvindo quem usa o aplicativo na rotina e revisando o papel real de cada aba, esbarramos em dois problemas claros de navegação.

O primeiro era o excesso de botões na barra inferior: cinco abas espremidas deixavam a área de toque estreita demais para o polegar e truncavam os rótulos em idiomas com palavras mais compridas, como alemão e holandês.

O segundo problema era de valor real para o usuário: manter uma aba inteira de primeiro nível dedicada apenas à `Comunidade` (que hoje reúne cartões estáticos para redes sociais, sobre o time e termos de uso — links que a pessoa visita uma vez e quase nunca mais abre) desperdiçava espaço nobre da barra principal.

Quando pensamos no que cada botão principal do aplicativo realmente faz para quem escala, a divisão natural tem três pilares:

- **`Início`**: nossas recomendações do que faz mais sentido a pessoa escalar agora e a retomada imediata dos croquis que ela já baixou para o fim de semana.
- **`Explorar`**: procurar e filtrar outros locais para escalar fora das nossas recomendações, pelo mapa ou pela busca completa.
- **`Perfil`**: a caderneta de escaladas, os croquis salvos offline, as configurações do aplicativo e os canais da comunidade do Aresta.

## 3. Experiência do Usuário e Operação Offline

Toda a consulta e abertura de croquis baixados permanece **100% funcional sem sinal de celular** e sem obrigar ninguém a criar conta:

- **Barra inferior limpa com 3 abas (`Início`, `Explorar` e `Perfil`)**:
  - Botões largos, confortáveis para o polegar em qualquer tamanho de tela e com folga visual para todos os idiomas suportados.
  - Segurar o dedo sobre a aba `Perfil` continua funcionando como atalho rápido direto para as `Configurações`.
- **Carrossel de croquis baixados logo na tela `Início`**:
  - Sempre que o aparelho tiver pelo menos um croqui salvo localmente, a tela `Início` exibe em destaque um carrossel horizontal com os guias baixados, permitindo abrir qualquer pico em um único toque ou tocar em *"Ver todos"* para gerenciar o armazenamento offline.
  - Quando o usuário ainda não baixou nenhum croqui, o carrossel simplesmente não aparece — sem quadros vazios nem exemplos artificiais.
- **Aba `Perfil` acessível mesmo sem login e organizada em 2 partes**:
  - Em vez de bloquear a aba inteira atrás de uma tela de login obrigatória quando o usuário está desconectado, tocar em `Perfil` abre diretamente a central dividida em dois blocos claros:
    1. **Parte 1 — Conta e Escaladas**: mostra o cabeçalho do escalador e suas métricas (ou, se estiver sem conta, um cartão discreto convidando a entrar para sincronizar na nuvem), seguido dos atalhos para **Minha caderneta** e **Meus croquis offline** (com o contador ao vivo de quantos guias estão salvos no aparelho).
    2. **Parte 2 — Aplicativo e Comunidade**: reúne o botão de **Configurações**, **Sobre o Time**, os canais oficiais da **Comunidade** (*WhatsApp*, *Discord*, *Instagram*, *LinkedIn* e *GitHub*) e os **Termos de Uso e Privacidade**.
- **Atalho preservado também na tela de `Login`**:
  - Caso o escalador abra a tela de `Login` (por exemplo, ao tentar avaliar uma via sem conta) e esteja sem sinal, os botões secundários de *"Meus croquis offline"* e *"Configurações"* continuam ali para acesso imediato.
- **Navegação previsível dentro de `Meus croquis offline`**:
  - Conta com botão de voltar no topo (um toque retorna para a tela anterior; segurar o botão leva direto ao `Início`) e, quando vazia, convida o escalador a abrir a aba `Explorar` para baixar seu primeiro guia.

## 4. Fora de Escopo

- **Sincronizar na nuvem quais croquis foram baixados**: a lista de arquivos offline continua sendo local de cada aparelho, evitando consumo inesperado de franquia móvel ao entrar na conta em outro celular.
- **Mudanças nos servidores ou contratos de dados**: toda a reorganização acontece nas telas e na árvore de navegação do aplicativo móvel.
- **Criar um feed social dinâmico global**: as interações dinâmicas da comunidade (alertas de segurança, betas e consensos de grau) continuam vivendo diretamente dentro da página de cada pico e de cada via, onde são úteis na hora de escalar.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** nomes exatos de nós da árvore de navegação, módulos MVVM, chaves de tradução e invariantes de performance estão detalhados em [anexos/PEA-0014-anexo-tecnico.md](anexos/PEA-0014-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (evolução restrita à árvore de navegação declarativa e à composição de telas locais do aplicativo móvel, sem criar nem alterar comunicação entre processos).

Apenas o repositório **`aresta_app`** é impactado: a barra principal passa a manter três abas na árvore de navegação (`Início`, `Explorar` e `Perfil`), a tela `Início` destaca o carrossel reativo de croquis baixados e a central de `Perfil` absorve os cartões informativos e comunitários em uma segunda seção dedicada ao aplicativo, operando sem exigir autenticação prévia.

## 6. Fluxo de Dados e Arquitetura

A mudança preserva integralmente o modelo de páginas leves ligadas à árvore única de navegação do aplicativo:

- **Troca instantânea entre as 3 abas principais**: `Início`, `Explorar` e `Perfil` permanecem pré-montadas na estrutura base com animações pausadas nas abas ocultas, garantindo transição imediata sem recarregar o globo ou perder a posição de rolagem.
- **Central de `Perfil` desacoplada do bloqueio de login**: abrir a terceira aba renderiza sempre a central em duas seções; somente ações que exigem identidade na nuvem (ou o toque explícito no cartão *"Entrar na conta"*) empilham a tela de `Login` sobre a árvore, mantendo configurações, canais da comunidade, caderneta local e croquis offline sempre acessíveis sem internet.
- **Leitura em memória e falhas explícitas no Sentry**: tanto o carrossel de croquis baixados no `Início` quanto o contador dentro de `Perfil` leem apenas a lista já carregada em memória pelo trabalhador de segundo plano (menos de `1 milissegundo`, folgadamente dentro do orçamento de meio quadro de `4 ms`). Se algum arquivo local listado como baixado falhar ao abrir ou estiver corrompido, o aplicativo registra imediatamente o erro completo no Sentry via `AppLogger` e orienta o usuário a ressincronizar o guia, sem falhas silenciosas.

```mermaid
flowchart TD
    Barra["Barra Inferior (3 Abas: Início, Explorar, Perfil)"] --> Inicio["Aba Início: recomendações + carrossel de croquis offline"]
    Barra --> Explorar["Aba Explorar: busca e mapa fora das recomendações"]
    Barra --> Perfil["Aba Perfil (acessível com ou sem login)"]

    Perfil --> Parte1["Parte 1 — Conta e Escaladas:\nLogin/Perfil, Caderneta e Meus croquis offline"]
    Perfil --> Parte2["Parte 2 — Aplicativo e Comunidade:\nConfigurações, Sobre o Time, Redes/Grupos e Termos"]

    Inicio -- "Toque no card ou Ver todos" --> MeusCroquis["Página Meus Croquis Offline (leitura em memória < 1 ms)"]
    Parte1 -- "Cartão Meus croquis offline" --> MeusCroquis

    MeusCroquis -- "Arquivo íntegro" --> AbrirPico["Abre a página do Pico 100% offline"]
    MeusCroquis -- "Arquivo corrompido" --> AlertaSentry["Reporta ao Sentry e orienta ressincronização"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Manter 4 abas com `Comunidade` separada na barra inferior (`Início`, `Explorar`, `Comunidade`, `Perfil`)**: na prática, uma aba dedicada apenas a links externos estáticos entrega pouquíssimo valor recorrente para ocupar um terço ou um quarto da navegação principal do aplicativo.
- **Integrar os botões institucionais e de redes sociais da `Comunidade` dentro da tela `Início`**: poluiria a primeira tela do aplicativo — que deve focar em ajudar a pessoa a decidir onde escalar e abrir rápido seus croquis baixados — com cartões de LinkedIn, GitHub e Termos de Uso. Agrupá-los na segunda metade da aba `Perfil` junto das `Configurações` segue um padrão mental familiar e mantém o `Início` limpo.
- **Manter 4 abas devolvendo `Meus Croquis` como aba fixa ao lado de `Início`, `Explorar` e `Perfil`**: embora viável, combinar o carrossel horizontal direto no `Início` com o cartão fixo no `Perfil` (e o filtro `"Salvos offline"` já existente no `Explorar`) resolve o acesso rápido em 1 toque na rocha e deixa a barra principal ainda mais enxuta com 3 pilares claros, acompanhando métricas reais do evento `navegar_aba` para guiar evoluções futuras.
- **Exigir login ao tocar na aba `Perfil`**: impediria quem usa o aplicativo sem conta ou sem internet de acessar `Configurações`, `Meus croquis offline` e os links da `Comunidade` pela terceira aba.

### Riscos mapeados e como protegemos o projeto

- **Descoberta dos croquis salvos e das configurações por usuários antigos**: mitigamos colocando o carrossel de croquis baixados logo na tela `Início` assim que há qualquer download salvo, tornando a aba `Perfil` aberta para todos (logados ou não) com `Configurações` e `Comunidade` visíveis sem bloqueio, preservando o toque longo na aba `Perfil` para abrir `Configurações` e acompanhando as métricas de interação na telemetria.
