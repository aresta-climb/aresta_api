# PEA-0029: Padronização do Botão de Feedback e Controles de Voltar em Modais no iOS

- **PEA**: PEA-0029
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-19
- **Repositórios Impactados**: aresta_app

## 1. Resumo

Restaura o botão de envio de feedback nas telas e painéis que o perderam — especialmente na página de detalhes da **Via**, na tela de **Login** e nos filtros do **Explorar** — e padroniza um cabeçalho com botão explícito de voltar/fechar e recolhimento natural do teclado ao tocar fora dos campos em **todos os painéis deslizantes** do aplicativo (começando pelo formulário de **registrar ascensão**). Assim, quem usa iPhone — onde não existe botão físico nem barra fixa de "Voltar" do sistema — nunca fica preso com o teclado aberto sobre um formulário, e qualquer erro de grau, grampo ou interface pode ser reportado em um toque, mesmo sem sinal na rocha. Para que essas lacunas nunca voltem a aparecer em telas futuras, adicionamos também uma trava automática nos testes do projeto. Ficam de fora alterações no servidor de recebimento de feedbacks e mudanças na barra principal de abas.

## 2. Problema e Motivação

Usando o aplicativo no dia a dia, esbarramos em duas quebras de experiência pequenas na aparência, mas muito frustrantes na prática — especialmente no iPhone.

A primeira acontece na hora de **registrar uma ascensão** (e se repete em outros painéis deslizantes, como a inspeção de alertas de segurança na via, a busca de clubes de escalada no perfil e os filtros do mapa `Explorar`). No Android, o próprio sistema operacional oferece sempre um botão ou gesto universal de "Voltar" no rodapé da tela: um toque fecha o teclado e o seguinte fecha o painel. **No iOS, esse botão do sistema não existe.** Quando o escalador abre o formulário de ascensão para anotar um comentário ou nota privada, o teclado do iPhone ocupa metade da tela, a lista interna passa a capturar o movimento vertical do dedo (atrapalhando o gesto de arrastar o painel para baixo) e **não há nenhum botão visível de voltar ou fechar**. A pessoa fica sem saída óbvia caso desista de salvar.

A segunda quebra apareceu quando revisamos os topos das telas do aplicativo. Quase todo o guia já exibe o ícone triangular de alerta no canto superior direito para o escalador reportar um problema no croqui ou sugerir uma melhoria no app. Porém, nas telas que receberam barras personalizadas — justamente a **página da Via** (onde o escalador mais percebe um grau errado, uma proteção faltando ou uma descrição confusa), a **tela de Login** (onde alguém travado no código de acesso mais precisa pedir ajuda) e o **painel de filtros do Explorar** — o botão de feedback acabou ficando de fora.

Investigar esses dois pontos mostrou a mesma causa de fundo: cada tela ou painel novo vinha montando seu próprio cabeçalho do zero, sem um componente único de topo para painéis deslizantes e sem nenhum teste automático cobrando a presença do botão de feedback e de fechamento. Resolver só um modal isolado deixaria a porta aberta para o problema se repetir na próxima funcionalidade.

## 3. Experiência do Usuário e Operação Offline

Pensamos a correção para que qualquer tela ou painel do aplicativo tenha saída clara com uma só mão no iPhone e no Android, funcionando **100% offline** na base da parede:

- **Saída clara e imediata ao registrar uma ascensão (e em todos os painéis deslizantes)**:
  - Todo painel que sobe da parte inferior da tela — formulário de **registrar/editar ascensão**, **reportar ou inspecionar alerta na via**, **editar comentário**, **selecionar clube de escalada** e **filtros e ordenação do Explorar** — passa a exibir um cabeçalho fixo acima da área de rolagem com um **botão visível de voltar/fechar** sempre acessível, mesmo quando o teclado está aberto.
  - **Teclado que recolhe naturalmente no iPhone**: tocar em qualquer área livre fora das caixas de texto recolhe o teclado na hora sem apagar o que a pessoa já digitou, devolvendo a visão completa do formulário antes de decidir salvar ou fechar.
- **Botão de feedback de volta onde mais faz falta**:
  - **Na página da Via**: o ícone triangular de feedback passa a aparecer na barra superior ao lado dos botões de alerta de segurança e compartilhamento. Como o aplicativo já sabe qual croqui está aberto naquela via, tocar ali já abre o seletor contextual perguntando se a sugestão é *"Sobre o Croqui"* ou *"Sobre o App"*.
  - **Na tela de Login e no painel de filtros do Explorar**: ambos ganham o mesmo ícone padronizado no canto superior direito (abrindo direto como sugestão *"Sobre o App"*, sem perguntas desnecessárias).
- **Funcionamento 100% sem internet (zero perda de relato)**:
  - Se o escalador encontrar um erro na descrição de uma via no meio da serra sem sinal nenhum, ele pode abrir o botão de feedback normalmente, riscar a captura da tela, escrever o aviso e enviar. O aplicativo guarda o relato na fila local do aparelho e faz o envio sozinho em segundo plano assim que a conexão voltar — sem fingir que já chegou ao servidor nem inventar dados.

## 4. Fora de Escopo

- **Alterar o funcionamento interno da ferramenta de desenho sobre a tela ou o servidor de feedbacks**: todo o fluxo de captura de imagem, fila offline e abertura automática de chamados públicos continua exatamente como já opera hoje.
- **Mudar as abas principais da barra inferior**: a organização das abas principais é tratada separadamente na `PEA-0014`.
- **Criar confirmações extras bloqueantes em painéis rápidos de filtro ou leitura**: tocar no botão de fechar encerra o painel de imediato com leveza, sem diálogos desnecessários em consultas rápidas.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** inventário exato de arquivos, contrato do cabeçalho padrão de modais, integração com a árvore de navegação e regras do teste arquitetural de CI estão detalhados em [anexos/PEA-0029-anexo-tecnico.md](anexos/PEA-0029-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (mudança 100% contida nos componentes visuais, cabeçalhos e testes arquiteturais do aplicativo móvel, reutilizando integralmente o contrato existente de envio de feedback em `openapi/feedback.yaml`).

Apenas o repositório **`aresta_app`** é alterado: criamos um cabeçalho compartilhado e declarativo para os painéis deslizantes, restauramos o acionador de feedback nas barras superiores da `Via`, do `Login` e dos filtros do `Explorar`, habilitamos o recolhimento de foco do teclado fora dos campos de texto e adicionamos testes automáticos na suíte de arquitetura para blindar futuras telas contra regressões.

## 6. Fluxo de Dados e Arquitetura

A solução unifica o comportamento visual sem acoplar regras de negócio às telas:

- **Um único cabeçalho leve para todos os painéis deslizantes**: em vez de cada modal desenhar sua própria alça e título, extraímos um componente visual puro que fixa no topo a alça de arraste, o título/subtítulo, ações opcionais (como *"Limpar"* ou o botão de feedback) e o botão explícito de voltar/fechar com área confortável de toque (`48x48 dp`). Como fica fora da lista interna de rolagem, ele nunca desaparece quando o usuário rola o formulário nem quando o teclado do iOS sobe.
- **Integração limpa com a árvore de navegação e o teclado**:
  - Envolver os formulários em uma região que retira o foco ao tocar fora dos campos recolhe o teclado nativo do iOS sem disparar reconstruções pesadas (custo próximo de zero, bem abaixo do orçamento de meio quadro de `4 ms`).
  - Fechar um painel pelo novo botão utiliza a mesma rota segura de fechamento já integrada à árvore declarativa do aplicativo, mantendo o histórico de navegação consistente tanto no iPhone quanto no botão físico do Android.
- **Fila offline e observabilidade no Sentry (*Fail-Fast*)**:
  - Acionar o botão de feedback na página da `Via` propaga automaticamente o identificador real do croqui aberto para o caso de uso existente de captura e enfileiramento local.
  - Qualquer falha inesperada ao capturar a imagem da tela, gravar na fila local ou despachar ao servidor (quando não for simples falta de internet) continua sendo reportada imediatamente ao **Sentry** via `AppLogger` com rastreamento completo da pilha, sem blocos vazios que engulam erros.
- **Guarda automática no CI**: um novo teste arquitetural varre todas as páginas em `lib/pages/` e todas as folhas modais do aplicativo, falhando o Pull Request caso surja uma tela de usuário sem botão de feedback (fora de uma lista explícita e mínima, como a tela inicial de abertura e a tela de migração de banco) ou um painel modal sem controle explícito de fechamento.

```mermaid
flowchart TD
    Tela["Usuário em qualquer tela (Via, Login, Explorar, Pico...)"] --> Escolha{"Ação do escalador"}

    Escolha -- "Abre modal (ex.: Registrar Ascensão)" --> Cabecalho["Cabeçalho fixo no topo:\nAlça + Título + Botão Voltar/Fechar visível no iOS"]
    Cabecalho --> Teclado["Toque fora do campo de texto:\nrecolhe teclado sem perder texto"]
    Cabecalho --> Fechar["Toque em Voltar/Fechar:\nfecha o modal com segurança na árvore"]

    Escolha -- "Toca no ícone de Feedback (⚠️)" --> Contexto{"Tela possui croqui aberto? (ex.: Via)"}
    Contexto -- "Sim" --> Seletor["Folha de desenho com escolha:\nSobre o Croqui ou Sobre o App"]
    Contexto -- "Não (ex.: Login, Filtros Explorar)" --> Direto["Folha de desenho direta:\nSobre o App"]

    Seletor --> Fila["Salva na fila offline local e envia quando houver rede"]
    Direto --> Fila
    Fila -- "Falha inesperada (não-offline)" --> Sentry["Alerta imediato no Sentry (AppLogger)"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Confiar apenas no gesto de arrastar o painel para baixo no iOS**: quando um formulário tem rolagem interna e o teclado do iOS está aberto (como ao escrever um beta ou nota privada da ascensão), o gesto vertical compete com a rolagem do texto e deixa usuários presos sem saber como sair. Um botão explícito no topo resolve 100% dos casos em qualquer plataforma.
- **Colocar apenas um botão "Cancelar" no final do formulário ao lado de "Salvar"**: quando o teclado sobe no iPhone, o rodapé pode ficar espremido ou exigir fechar o teclado primeiro para enxergar o conjunto; colocar o controle de voltar/fechar fixo no cabeçalho superior garante que a saída esteja sempre visível no primeiro olhar.
- **Adicionar o botão de feedback dentro de todos os pequenos diálogos e formulários de digitação**: poluiria cabeçalhos estreitos de modais rápidos (como confirmar exclusão ou escolher um clube) e geraria capturas de tela cobertas pelo próprio modal em vez da via ou do mapa que o usuário queria reportar. Mantemos o botão de feedback em todas as páginas de navegação e nos painéis de filtro, onde ele realmente ajuda.
- **Corrigir apenas a `ViaPage` e o modal de ascensão pontualmente sem teste arquitetural**: resolveria a queixa de hoje, mas permitiria que a próxima página criada voltasse a esquecer o botão de feedback ou a saída para iOS.

### Riscos mapeados e como protegemos o projeto

- **Falta de espaço na barra superior da `ViaPage` em celulares estreitos**: a barra da via passa a exibir até três ícones à direita (reportar alerta da via, compartilhar e feedback) ao lado do nome do pico. Mitigamos mantendo o título com truncamento seguro em uma linha, espaçamento compacto nos botões de ação e testes de tela em larguras pequenas (`320 px`) nos idiomas longos garantindo zero estouro visual.
- **Toque fora do campo fechando o teclado por acidente ao rolar**: usamos o comportamento nativo de foco dos campos de texto do Flutter que só recolhe o teclado em toque seco fora da área editável, sem atrapalhar o arraste de rolagem do formulário.
