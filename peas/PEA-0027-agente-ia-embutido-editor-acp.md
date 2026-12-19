# PEA-0027: Assistente de IA Embutido no Editor Aresta via ACP e MCP

- **PEA**: PEA-0027
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-19
- **Repositórios Impactados**: aresta_api, aresta_db

## 1. Resumo

Esta proposta adiciona um painel lateral de assistente de inteligência artificial diretamente dentro do Editor Aresta, permitindo conversar com um agente para cadastrar vias, anexar fotos, converter croquis em PDF para o formato do Aresta, avaliar vídeos de betas e sugerir títulos e descrições de propostas de mudança — tudo sem sair do editor e sem nenhum custo de servidor ou de API para o projeto. Em vez de cobrar ou exigir chaves de API complicadas, o editor se conecta aos assistentes que o próprio colaborador já possui ou instala em um clique (com destaque para o Google Antigravity, que oferece cota gratuita com conta Google), mantendo o aplicativo 100% opcional, seguro, reversível com Ctrl+Z e plenamente funcional sem internet ou sem IA configurada.

## 2. Problema e Motivação

Quem contribui com croquis no Aresta sabe que digitalizar um guia inteiro em PDF, cadastrar dezenas de vias com seus graus e proteções, revisar dezenas de links de vídeos de betas e escrever uma boa descrição ao enviar uma proposta de mudança dá bastante trabalho manual. Para acelerar isso, o Editor Aresta já conta hoje com um servidor local de integração para agentes externos — o que permite que ferramentas externas de IA conversem com o croqui aberto.

Na prática, porém, esse fluxo atual cria uma barreira alta para a maioria dos escaladores e mantenedores de pico. Para usar ajuda de IA hoje, a pessoa precisa instalar um aplicativo externo de programação, copiar blocos de configuração técnica em arquivos ocultos, manter duas janelas abertas lado a lado e alternar entre elas o tempo todo. Tarefas simples do dia a dia — como gerar um bom resumo das alterações na hora de publicar uma proposta ou rodar a avaliação de betas com um clique — acabam ficando travadas fora do alcance de quem não é desenvolvedor.

Ao mesmo tempo, o Aresta Climb é um projeto comunitário gratuito e não tem orçamento para bancar chamadas de inteligência artificial em servidores próprios para todos os colaboradores. Portanto, qualquer solução precisa usar os próprios recursos e contas de quem está editando o croqui.

Quando investigamos como colocar essa conversa dentro do editor, avaliamos primeiro criar um motor de IA próprio em que cada pessoa colaria sua chave de API paga ou gratuita de diferentes provedores. Rapidamente percebemos que esse caminho seria muito mais complexo e frágil: exigiria construir e manter do zero todo o ciclo de raciocínio do agente, controle de memória de conversa, envio de múltiplos arquivos e integração separada com cada empresa de IA — além de obrigar escaladores leigos a navegarem em painéis de desenvolvedor para gerar chaves técnicas.

A virada veio ao verificarmos um padrão aberto moderno criado justamente para esse cenário: o **Protocolo de Cliente de Agente** (*Agent Client Protocol*, ou **ACP**), o mesmo usado por editores como Zed e JetBrains. Nele, o Editor Aresta não precisa reinventar o "cérebro" do agente: ele conversa por um canal local padronizado com o assistente instalado pelo usuário (como o Google Antigravity, Claude, Codex, Gemini ou OpenCode) e entrega automaticamente acesso seguro às ferramentas do próprio editor.

## 3. Experiência do Usuário e Operação Offline

Para o colaborador, a experiência foi desenhada para ser acolhedora para quem quer usar IA e totalmente invisível para quem prefere editar tudo manualmente:

- **Painel de Agente na lateral direita (com botão rápido para abrir ou fechar)**:
  - Ao abrir um croqui pela primeira vez, o painel do Agente aparece na lateral direita. Se ainda não houver nenhum assistente conectado, a área central do painel mostra um convite claro para conectar um agente e abrir o guia passo a passo.
  - Um único botão **Agente IA** na barra de ferramentas abre ou fecha esse painel a qualquer momento. Se a pessoa fechar o painel porque prefere trabalhar sem IA, o editor memoriza essa escolha e não volta a abrir a aba nas próximas sessões.
  - Quem já usa ferramentas externas conectadas ao editor continua com esse acesso intacto no menu de configurações do próprio painel, sem duplicar botões na barra principal.

- **Conexão simples em poucos cliques (sem precisar mexer em terminal)**:
  - O editor detecta automaticamente assistentes compatíveis já instalados no computador (como Antigravity, Claude, Codex, Gemini e OpenCode).
  - Para quem ainda não tem nenhum instalado, a tela de conexão destaca o **Google Antigravity** como opção recomendada — por oferecer cota gratuita com conta Google e instalador nativo para Windows, macOS e Linux. O próprio editor baixa o programa oficial (conferindo a assinatura de integridade do arquivo) e abre o navegador para a pessoa entrar com sua conta Google.
  - Em uma lista secundária, quem já paga outra assinatura pode escolher qualquer outro agente compatível do catálogo oficial do ACP ou informar um comando personalizado.

- **Do PDF ao croqui desde a Tela de Abertura**:
  - Logo na Tela de Abertura (antes mesmo de criar um croqui manualmente), o colaborador encontra o atalho **"Criar croqui com IA / a partir de PDF"**.
  - A pessoa pode escolher um arquivo PDF de croqui; o assistente analisa o documento, cria o novo croqui no editor e, assim que a janela principal abre, a mesma conversa continua no painel direito sem perder o contexto — permitindo converter setores, cadastrar vias e anexar fotos da parede no mesmo lugar.

- **Ações integradas no fluxo de trabalho**:
  - **Conversa completa no painel direito**: aceita texto, arrastar e soltar PDFs, fotos e trilhas de navegação (GPX), mostra cada etapa que o agente está executando ao vivo, permite escolher o modelo disponível na conta do usuário, iniciar uma nova conversa e acompanhar o espaço usado na memória do turno.
  - **Avaliar betas com um clique**: na aba de curadoria de betas, o botão **"Avaliar Betas com IA"** dispara a análise diretamente no painel direito, permitindo acompanhar a pontuação dos candidatos em tempo real antes da revisão humana.
  - **Gerar título e descrição da proposta**: na janela de *Propor Mudança*, o botão sob demanda **"Gerar com IA"** analisa as alterações feitas no croqui em segundo plano e preenche sugestões de título e descrição — sem interromper nem poluir a conversa principal do chat, e sem gastar cota do usuário caso ele prefira escrever manualmente.

- **Segurança, editor livre e Ctrl+Z sempre à mão**:
  - Por segurança, o assistente só pode interagir com o croqui aberto no editor, ler os arquivos explicitamente anexados pela pessoa na conversa e fazer buscas simples de consulta na internet (por exemplo, para confirmar a cidade de um pico que não aparece na capa do PDF). Ele fica estritamente impedido de executar comandos no computador, alterar pastas pessoais ou acionar ferramentas externas.
  - Ações reversíveis no croqui acontecem de forma fluida enquanto o colaborador continua livre para navegar e editar manualmente. Cada modificação entra no histórico normal de desfazer (`Ctrl+Z`), e cada resposta do assistente traz um botão rápido **"Desfazer ações deste turno"**.
  - Antes de qualquer ação externa e irreversível dentro do próprio editor — como enviar uma proposta de mudança para o GitHub —, o chat sempre exibe um pedido explícito de confirmação para o usuário aprovar ou recusar.
  - Clicar em **Parar** no meio de uma conversão longa interrompe novas ações imediatamente, mantém o trabalho parcial já realizado (útil para corrigir o rumo e continuar) e oferece um botão para desfazer as alterações parciais caso o usuário queira voltar atrás.

- **Operação 100% offline e transparência de estado**:
  - Sem internet ou sem nenhum agente configurado, o Editor Aresta funciona integralmente como hoje: abrir e editar croquis, desenhar mapas, validar, compilar, revisar betas manualmente e preparar alterações locais continuam 100% operacionais.
  - Quando a pessoa tenta usar o painel sem conexão com a internet, sem agente instalado ou com login expirado, o editor exibe um aviso claro do estado real com a ação correspondente (*"Conectar agente"*, *"Sem conexão com a internet"*, *"Sessão expirada — entrar novamente"* ou *"Reiniciar agente"*), sem nunca simular respostas nem ocultar erros.

## 4. Fora de Escopo

- **Configuração direta de chaves de API no editor (*BYOK*)**: não vamos implementar tela de chaves de API nem clientes diretos para OpenAI, Anthropic, Gemini REST ou Ollama dentro do editor. Quem desejar usar provedores próprios ou modelos locais pode conectá-los por meio de agentes compatíveis com ACP (como o OpenCode).
- **Servidor ou proxy de IA pago pelo Aresta**: todo processamento de inteligência artificial usa exclusivamente a conta, cota gratuita ou assinatura local do próprio colaborador.
- **Histórico persistente de conversas antigas**: na primeira entrega, o painel mantém a conversa ativa da sessão e o botão *"Nova conversa"*; listar e retomar conversas encerradas de dias anteriores fica reservado para uma segunda etapa.
- **Acesso irrestrito ao sistema hospedeiro no Linux Flatpak**: não vamos enfraquecer o isolamento de segurança do pacote Linux para executar programas externos do sistema; no Flatpak, os agentes compatíveis com binário nativo rodam isolados dentro da própria pasta segura do aplicativo.
- **Edição simultânea de múltiplos croquis em um único chat**: quando o usuário abrir dois croquis em janelas diferentes, cada janela mantém sua própria conversa isolada e vinculada apenas ao seu croqui.
- **Alterações no site `arestaclimb.com`**: eventuais atualizações de documentação na página de download do editor ficam para um momento posterior.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta leve e agradável de ler, nomes de módulos, mensagens exatas do protocolo ACP, matriz de permissões, caminhos de detecção por sistema operacional e estratégia de testes com Fakes determinísticos estão concentrados em [anexos/PEA-0027-anexo-tecnico.md](anexos/PEA-0027-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (não há contratos novos ou alterados em arquivos `.proto`, `.sql` ou OpenAPI; toda a comunicação ocorre localmente na máquina do usuário usando o padrão aberto ACP e o servidor local MCP já existente no editor).

O escopo se concentra em apenas dois repositórios, respeitando integralmente as fronteiras do ecossistema:

- **`aresta_api`**: recebe exclusivamente o registro versionado desta proposta e de seu anexo técnico, sem criar nem alterar esquemas de dados ou contratos de rede.
- **`aresta_db`**: concentra toda a implementação no Editor Desktop Aresta — cliente ACP em segundo plano, gerenciador do catálogo oficial de agentes, painel lateral de chat em Qt nativo, fluxo inicial de PDF na Tela de Abertura, atalhos na aba de betas e na janela de publicação, modo ponte `stdio` no executável empacotado e inclusão das habilidades (*skills*) de domínio do croqui nos instaladores de Windows, macOS e Linux. O servidor MCP externo e o modo sem janela (*headless*) continuam operando intactos.
- **`aresta_backend`, `aresta_app`, `fixalog` e `arestaclimb.com`**: nenhum impacto (zero infraestrutura de nuvem, zero alterações em Cloudflare/Supabase e zero impacto no aplicativo móvel).

## 6. Fluxo de Dados e Arquitetura

A arquitetura conecta quatro blocos simples, aproveitando ao máximo a fundação que o Editor Aresta já possui hoje.

### Passo 1 — Descoberta, instalação verificada e aquecimento em segundo plano

Ao iniciar o editor, um gerenciador leve consulta localmente os agentes já instalados no computador e, quando conectado à internet, lê o catálogo público oficial do **ACP Registry** (o índice mantido pela comunidade ACP com os links oficiais e códigos de verificação criptográfica **SHA-256** de cada agente). Se o colaborador escolher instalar um agente distribuído como binário nativo — caso do Google Antigravity, Cursor, OpenCode ou Claude no macOS/Linux —, o editor baixa o arquivo oficial, confere o SHA-256 antes de extrair e salva o executável em sua pasta própria de dados.

Quando o usuário já possui um agente configurado, o editor inicia o processo do assistente em segundo plano em paralelo com a abertura da janela principal ("aquecimento"). Toda comunicação com o processo externo e o laço assíncrono do protocolo ACP rodam em uma thread dedicada fora da interface gráfica, preservando o orçamento rigoroso de meio frame (`4 a 8 milissegundos`) para que janelas, mapas e formulários nunca engasguem.

### Passo 2 — Conexão automática ACP ↔ MCP e habilidades empacotadas

Assim que uma conversa começa, o cliente ACP do editor cria uma sessão no assistente passando automaticamente o endereço do servidor local **MCP** (*Model Context Protocol*, o catálogo com as 47 ferramentas oficiais do editor que já existe hoje). Quando o assistente suporta conexão HTTP local — comportamento já validado ao vivo com o Google Antigravity CLI —, a ligação é direta em `127.0.0.1`. Para agentes do catálogo que ainda aceitam apenas comunicação por entrada e saída padrão (*stdio*), o próprio executável do Editor Aresta fornece um modo ponte reutilizando o adaptador já existente, sem depender de Python instalado na máquina do usuário.

Para que a conversão de PDFs, extração de pontos em mapas e avaliação de betas funcionem com a mesma qualidade na máquina de qualquer colaborador, os arquivos de instruções de domínio do croqui (*skills*) passam a ser empacotados nos builds de Windows, macOS e Linux — alimentando as ferramentas de leitura de instruções já expostas pelo servidor MCP.

### Passo 3 — Isolamento de segurança, sessões paralelas e convivência com Ctrl+Z

O processo do assistente sempre roda em modo padrão de confirmação (nunca com aprovação irrestrita) e com seu diretório de trabalho isolado em uma pasta temporária exclusiva da sessão. Quando o usuário arrasta um PDF, foto ou arquivo GPX para o chat, o editor copia apenas esse anexo para a pasta isolada da sessão; assim, o agente consegue ler o anexo e enviá-lo às ferramentas do editor sem jamais enxergar outras pastas do computador.

Cada pedido de permissão disparado pelo agente passa por um filtro determinístico no cliente ACP do editor:
- **Aprovado automaticamente**: ferramentas reversíveis do próprio servidor MCP do editor e busca web somente-leitura.
- **Confirmado pelo usuário no chat**: ações externas e irreversíveis do editor, como o envio de uma proposta de mudança para o GitHub.
- **Bloqueado automaticamente**: execução de comandos de terminal, escrita direta de arquivos fora do editor, automação de navegador e qualquer servidor MCP de terceiros.

Como o protocolo ACP suporta múltiplas sessões independentes sobre o mesmo processo aquecido, cada janela de croqui mantém sua própria conversa amarrada ao seu identificador de croqui. Quando o usuário aciona **"Gerar com IA"** na janela de *Propor Mudança*, o editor abre uma sessão descartável separada com o resumo das alterações locais, sem interferir no chat principal. E quando a conversa nasce na Tela de Abertura (*"Criar croqui com IA / a partir de PDF"*), a sessão ativa é transferida de forma contínua para o painel direito assim que o novo croqui abre.

Todas as alterações no croqui continuam chegando pela fila segura da thread principal do Qt e entram individualmente na pilha de histórico (`Ctrl+Z`). O painel registra o ponto de início de cada turno para oferecer o botão **"Desfazer ações deste turno"** sem precisar travar a edição humana nem quebrar o salvamento, que segue protegido pela retenção segura já usada em tarefas de segundo plano.

### Passo 4 — Fail-Fast, isolamento no Linux Flatpak e observabilidade no Sentry

A interface do chat é construída com componentes nativos leves do Qt (sem adicionar navegador embutido, mantendo os instaladores pequenos). No Linux Flatpak, os binários oficiais baixados pelo catálogo ACP executam dentro da própria pasta gravável do aplicativo, mantendo o isolamento de segurança do pacote fechado sem pedir acesso irrestrito ao sistema hospedeiro.

Seguindo o princípio *Fail-Fast*, nenhuma falha do agente é engolida em silêncio: queda inesperada do processo, divergência de verificação SHA-256, timeout de ferramenta, erro de protocolo ou login expirado interrompem a operação de forma clara na interface com orientação de recuperação e são reportados ao Sentry do editor — sempre com sanitização rigorosa para que textos de conversa, prompts pessoais, caminhos privados e credenciais nunca sejam enviados na telemetria.

```mermaid
flowchart TD
    Boot["Abertura do Editor Aresta (100% funcional sem IA e offline)"] --> Estado{"Agente ACP configurado?"}
    Estado -- "Não" --> Convite["Painel direito exibe convite e guia de conexão em 1 clique"]
    Convite --> Gestor["Gestor ACP: detecta CLI local ou baixa binário verificado por SHA-256"]
    Gestor --> Warmup["Aquecimento em segundo plano (UI abaixo de 8 ms)"]
    Estado -- "Sim" --> Warmup

    Warmup --> Sessao["Cliente ACP (SDK oficial): cria sessão com cwd isolado e MCP local"]
    Sessao --> Fluxos["Chat lateral, Criar de PDF na abertura, Avaliar Betas e Gerar PR"]

    Fluxos --> Filtro{"Pedido de permissão do agente"}
    Filtro -- "Ferramenta reversível do Editor ou busca web" --> Exec["Executa via servidor MCP e fila segura do Qt (entra no Ctrl+Z)"]
    Filtro -- "Publicar PR no GitHub" --> Confirmar["Pede confirmação explícita no chat antes de executar"]
    Filtro -- "Terminal, arquivo externo ou outro MCP" --> Bloquear["Bloqueia automaticamente por segurança"]

    Exec --> Erro{"Falha de protocolo, crash ou rede?"}
    Erro -- "Sim" --> Sentry["Exibe estado explícito na UI e reporta erro sanitizado ao Sentry"]
```

## 7. Alternativas Descartadas e Riscos

### Alternativas avaliadas e descartadas

- **Construir motor de IA próprio com chaves de API diretas (*BYOK*)**: descartado porque exigiria desenvolver e sustentar laço agêntico próprio, compactação de contexto, subagentes paralelos para PDFs extensos e múltiplos protocolos HTTP de provedores diferentes — além de oferecer uma experiência pior para colaboradores não técnicos do que entrar com conta Google.
- **Manter um servidor ou proxy de IA custeado pelo Aresta**: descartado por inviabilidade financeira em um projeto comunitário aberto.
- **Integrar diretamente o Antigravity Desktop App ou embutir um runtime compilado no instalador do editor**: o aplicativo desktop não oferece interface pública documentada para terceiros; já embutir um runtime compilado inflaria o tamanho dos instaladores e criaria risco de compatibilidade em arquiteturas como macOS Intel e Linux Flatpak.
- **Substituir e remover o servidor MCP externo**: descartado porque o servidor MCP é justamente a peça que alimenta o novo cliente ACP sem duplicação de código, além de sustentar o modo sem janela (*headless*), automações de triagem de feedbacks e fluxos avançados em ferramentas externas.
- **Abrir acesso irrestrito ao hospedeiro no Linux Flatpak (`flatpak-spawn --host`)**: descartado na primeira versão porque o catálogo oficial do ACP já oferece binários Linux nativos para Antigravity, Claude, Cursor e OpenCode que funcionam dentro do próprio isolamento do Flatpak.

### Principais riscos e mitigações

| Risco | Mitigação planejada |
| --- | --- |
| **Agente tentar rodar comandos no sistema ou acessar arquivos pessoais** | Diretório de trabalho isolado contendo apenas anexos da sessão, capacidades de arquivo/terminal desabilitadas no protocolo, modo padrão obrigatório e bloqueio automático no filtro de permissões. |
| **Mudanças em versões futuras de agentes externos ou queda do processo** | Adoção do SDK oficial `agent-client-protocol`, isolamento em processo filho com detecção explícita de encerramento, botão de reinício rápido e relato sanitizado no Sentry. |
| **Latência para iniciar o agente em ações curtas como gerar descrição de PR** | Aquecimento paralelo do processo na inicialização do editor e uso de sessão descartável rápida reaproveitando o processo já ativo. |
| **Falha ou indisponibilidade do catálogo público do ACP Registry** | Operação totalmente opcional com detecção local independente da internet, cache local do último catálogo válido e aviso explícito quando estiver offline. |
| **Interferência entre edições do agente e edições manuais ou salvamento** | Cada comando do agente entra na pilha padrão de `Ctrl+Z`, retenção segura durante salvamento herdada do gerenciador de segundo plano e checagem explícita antes de desfazer um turno inteiro. |
