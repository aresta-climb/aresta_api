# PEA-0056: Avaliação Não Invasiva do Aplicativo nas Lojas

- **PEA**: PEA-0056
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_app

## 1. Resumo

Introduz no aplicativo **Aresta Climb** um fluxo ético, silencioso e não invasivo para incentivar avaliações na Google Play e na App Store, combinando dois caminhos complementares: atalhos discretos sob demanda na aba **Comunidade** e no modal de **Beta Aberto**, e o diálogo nativo de avaliação das próprias lojas — disparado apenas em momentos calmos de valor comprovado (após registrar novas cadenas concluídas ou retornar de croquis usados em dias diferentes), sempre online e protegido por pausas automáticas contra incômodo. A proposta também adiciona telemetria com a trilha resumida das ações recentes antes de cada pedido, permitindo acompanhar com precisão o impacto real sem coletar dados pessoais. Ficam de fora pré-perguntas para filtrar opiniões, notificações insistentes e qualquer mudança no servidor, na base de croquis ou no FixaLog.

## 2. Problema e Motivação

O Aresta Climb é um guia digital independente, gratuito e construído em conjunto com a comunidade de escalada, já publicado em produção na Google Play e na App Store. Nas lojas de aplicativos, avaliações reais e consistentes são um dos principais fatores que ajudam outros escaladores a descobrirem o aplicativo e confiarem nos croquis antes de baixar.

Hoje, porém, o aplicativo não oferece nenhum caminho simples para quem gosta do Aresta deixar sua avaliação. Para avaliar, o escalador precisa sair do aplicativo, abrir a loja por conta própria, procurar pelo Aresta e navegar até a seção de estrelas — um esforço que quase ninguém faz espontaneamente, mesmo quando o guia acabou de salvar o dia na rocha.

Ao investigar como outros aplicativos resolvem esse problema, esbarramos logo em uma armadilha comum: muitas equipes criam uma janela perguntando *"Você está gostando do app?"*, mandando quem responde *"Sim"* para a loja e quem responde *"Não"* para um formulário de reclamação. Além de interromper o usuário com mais uma janela no meio do caminho, essa prática — conhecida como filtragem prévia de avaliações (*review gating*) — é **expressamente proibida** tanto pelo Google Play quanto pela Apple App Store e pode levar à rejeição de atualizações ou penalidades na loja.

A saída mais respeitosa para o escalador acabou sendo também a mais alinhada às regras das lojas: usar o próprio diálogo nativo do Android e do iOS (em que a pessoa toca nas estrelas em dois segundos, sem sequer sair do aplicativo) e acertar no **momento**, em vez de filtrar opiniões. Se pedirmos apenas para quem já demonstrou uso real e recorrente, num instante de calma, com conexão ativa e longe de qualquer falha técnica recente, o convite deixa de ser um incômodo e vira um lembrete natural para apoiar um projeto comunitário.

## 3. Experiência do Usuário e Operação Offline

A experiência foi desenhada em duas camadas leves e complementares, mantendo o tom calmo e transparente do Aresta em todos os 9 idiomas suportados pelo aplicativo:

- **Camada 1 — Atalho passivo e sempre disponível (zero interrupção):**
  - A aba **Comunidade** ganha um cartão discreto (*"Avaliar o Aresta"*) convidando quem quiser a avaliar o aplicativo na loja para ajudar outros escaladores a encontrarem o guia.
  - O modal informativo de **Beta Aberto** também passa a oferecer um botão secundário com o mesmo propósito, ao lado dos links do Instagram, WhatsApp e envio de sugestões.
  - Os textos são sempre neutros e honestos — nunca pedem especificamente *"5 estrelas"* na interface — e levam o usuário diretamente para a página oficial do Aresta na loja do aparelho.
  - Sempre que o escalador tocar nesse atalho manual, o aplicativo entende que ele já teve a oportunidade de avaliar e **silencia pedidos automáticos por um ano inteiro** (365 dias).

- **Camada 2 — Convite nativo oportuno (2 segundos, sem sair do app):**
  - O diálogo oficial da loja só pode aparecer em dois momentos naturalmente calmos e positivos:
    1. **Logo após registrar uma nova cadena concluída** na caderneta (após fechar o formulário de registro — nunca ao editar um registro antigo nem ao salvar apenas uma tentativa ou projeto), quando o escalador já tiver pelo menos **2 cadenas concluídas** registradas; **ou**
    2. **Ao voltar tranquilamente de um croqui** para a tela inicial ou lista de picos — nunca no meio da consulta e nunca quando o aviso de croqui online não salvo (*Guardião de Saída*) acabou de aparecer —, quando o escalador já tiver aberto croquis em pelo menos **3 dias diferentes**.
  - Em ambos os casos, o aplicativo exige pelo menos **2 dias diferentes de uso** antes do primeiro convite, evitando abordar alguém no dia da instalação (mesmo que a pessoa resolva cadastrar várias cadenas antigas de uma vez).

- **Proteções silenciosas contra qualquer incômodo:**
  - **Pausa após atrito recente (14 dias):** se o usuário acabou de enviar um relato pela ferramenta de feedback ou enfrentou uma falha definitiva ao baixar ou abrir um croqui, o convite automático fica pausado por 14 dias.
  - **Cadência conservadora:** mesmo após um pedido bem-sucedido, o aplicativo aguarda no mínimo **120 dias** antes de tentar novamente e **nunca pede duas vezes na mesma versão** instalada — respeitando com folga as cotas internas da Apple (máximo de 3 exibições por ano) e do Google Play.
  - **Silêncio total em contextos especiais:** o convite nunca dispara durante o modo experimental, conectado ao Editor Desktop, quando houver aviso de atualização obrigatória ou recomendada na tela, com conta em carência de exclusão ou em execuções de testes automatizados.
  - **Controle remoto emergencial:** o recurso nasce ligado por padrão sob esses critérios conservadores, mas pode ser pausado ou recalibrado remotamente pelo painel de configuração sem precisar publicar uma nova versão caso alguma atualização apresente problemas inesperados.

- **Operação 100% offline (no pé da via) e aparelhos sem loja:**
  - Sem internet na rocha, o aplicativo **nunca** tenta abrir o convite de avaliação nem exibe mensagens de erro. Ele apenas anota localmente, no próprio aparelho, as datas de uso e a contagem de cadenas concluídas, sem inventar nem simular qualquer dado.
  - Quando o escalador voltar a ter sinal em um momento calmo, o convite pode aparecer naturalmente.
  - Em aparelhos Android sem Google Play instalada (como sistemas personalizados), o convite automático reconhece a indisponibilidade em silêncio sem atrapalhar o uso, enquanto o atalho manual abre a página da loja diretamente no navegador.

## 4. Fora de Escopo

- **Pré-perguntas ou filtragem de avaliações (*review gating*):** não haverá nenhuma janela perguntando se o usuário está gostando do aplicativo antes da avaliação, nem textos pedindo nota específica (como *"dê 5 estrelas"*), para cumprir integralmente as diretrizes da Apple e do Google.
- **Notificações *push*, faixas fixas ou badges de cobrança:** a avaliação nunca aparecerá como alerta na barra superior, bolinha vermelha ou notificação fora do aplicativo.
- **Sincronização do histórico de pedidos na nuvem:** o controle de elegibilidade e intervalos permanece exclusivamente local no aparelho, espelhando o próprio modelo de cotas por dispositivo das lojas e evitando tabelas ou tráfego de rede desnecessários.
- **Demais repositórios do ecossistema:** não há alterações em contratos compartilhados (`aresta_api`), infraestrutura de servidor (`aresta_backend`), base de croquis ou Editor Desktop (`aresta_db`), site institucional (`arestaclimb.com`) ou no aplicativo `fixalog`.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** chaves de persistência local, parâmetros do controle remoto, contrato do canal nativo Android/iOS, esquema de telemetria com trilha compacta de breadcrumbs e plano de testes estão detalhados em [anexos/PEA-0056-anexo-tecnico.md](anexos/PEA-0056-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (não há criação nem alteração de rotas HTTP, esquemas binários ou bancos compartilhados entre processos; toda a lógica utiliza APIs nativas do sistema operacional, armazenamento local do aparelho e os serviços já configurados de configuração remota e telemetria).

A implementação fica inteiramente contida no repositório **`aresta_app`**:

- **Núcleo de regras e persistência local**: criação de um orquestrador modular e testável isoladamente para acumular sinais de uso por data local, avaliar as guardas de elegibilidade e coordenar o disparo sem acoplar regras de negócio às telas.
- **Ponte nativa Android e iOS**: adição de um canal nativo próprio no aplicativo para acionar o diálogo oficial de avaliação do Google Play no Android e do StoreKit no iOS, além de estabelecer um endereço padrão oficial para a App Store (hoje vazio quando o aparelho abre offline antes da primeira atualização remota).
- **Interface e 9 idiomas**: inclusão do atalho passivo na aba Comunidade e no modal de Beta Aberto, com traduções completas nos 9 idiomas do aplicativo (incluindo adaptação para leitura da direita para a esquerda em árabe).
- **Observabilidade e telemetria**: integração com o serviço de métricas do aplicativo, com o gravador em memória de ações recentes (breadcrumbs) e com o relator de erros no Sentry.

## 6. Fluxo de Dados e Arquitetura

O desenho separa completamente a coleta de sinais de uso, a decisão de disparo, a chamada nativa do sistema operacional e a observabilidade, mantendo o custo na thread principal de interface muito abaixo do orçamento de meio quadro (`< 4 ms`):

1. **Acúmulo leve de sinais no aparelho:** ao abrir um croqui ou salvar uma nova cadena concluída, o aplicativo grava apenas a data calendário local (em formato de dia, sem depender de variáveis em memória) e contadores simples nas preferências locais. Usar a data calendário persistida é essencial no Android, onde o aplicativo permanece vivo em segundo plano entre dias diferentes quando minimizado.
2. **Avaliação centralizada no momento calmo:** quando o escalador fecha o modal após concluir uma nova cadena ou retorna de um croqui para uma tela raiz sem passar pelo aviso do Guardião de Saída, o orquestrador verifica em sequência rápida: elegibilidade de uso (`>= 2` dias de app e `>= 2` cadenas **ou** `>= 3` dias abrindo croquis), flag remota ativa, conectividade online, ausência de atrito recente nos últimos 14 dias, ausência de clique manual nos últimos 365 dias, respeito ao intervalo de 120 dias e à trava de versão distinta, e ausência de modos especiais ou ambiente de testes automatizados.
3. **Telemetria com trilha de contexto (breadcrumbs) antes do disparo:** quando todas as guardas passam, o orquestrador extrai do histórico circular em memória uma trilha compacta com as últimas ações do usuário antes do convite (formatada dentro do limite de tamanho dos parâmetros do Google Analytics), registra o marco como rastro local no logger do aplicativo (alimentando os breadcrumbs do Sentry e do Crashlytics sem abrir chamados de erro) e envia o evento analítico correspondente. Se um escalador **já elegível** deixar de ver o convite por causa de uma guarda (por exemplo, por estar offline na pedra ou em pausa de atrito), esse motivo também é registrado na telemetria para dar visibilidade real do funil sem poluir os dados com usuários ainda em seus primeiros acessos.
4. **Ponte nativa própria e tratamento *Fail-Fast* no Sentry:** o disparo chama diretamente um canal nativo do aplicativo — usando a biblioteca oficial do Google Play Review no Android e o StoreKit nativo no iOS (API moderna do iOS 16+ com suporte compatível ao iOS 15). Caso o aparelho Android não possua loja Google Play instalada, o retorno explícito de indisponibilidade é tratado sem interromper o usuário e contabilizado na telemetria como aviso. Qualquer exceção inesperada no canal nativo ou na abertura do link manual da loja é reportada imediatamente ao **Sentry** com rastreamento completo da pilha, sem engolir erros silenciosamente.

```mermaid
flowchart TD
    U["Uso do Aresta"] --> C1["Atalho passivo (Comunidade e Modal Beta)"]
    U --> G1["Nova cadena concluida"]
    U --> G2["Retorno calmo de croqui (sem Guardiao de Saida)"]

    C1 --> L["Link direto da loja (com fallback navegador)"]
    L --> P365["Silencia convites automaticos por 365 dias"]
    L --> T1["Telemetria: clique manual"]

    G1 --> E{"Elegivel? (2+ dias de app e 2+ cadenas ou 3+ dias de croqui)"}
    G2 --> E

    E -- "Ainda nao elegivel" --> N["Segue silencioso"]
    E -- "Elegivel" --> GUARD{"Guardas: online, controle remoto ativo, sem atrito 14d, intervalo 120d, versao nova, contexto limpo"}

    GUARD -- "Bloqueado por guarda" --> T2["Telemetria: elegivel suprimido (motivo)"]
    GUARD -- "Liberado" --> BC["Monta trilha compacta de breadcrumbs + log local"]
    BC --> T3["Telemetria: convite nativo solicitado"]
    BC --> NAT["Canal nativo da loja (Play Review / StoreKit)"]

    NAT -- "Loja disponivel" --> SO["Dialogo oficial da loja no proprio app"]
    NAT -- "Sem loja instalada" --> T4["Telemetria: loja indisponivel (sem erro na tela)"]
    NAT -- "Falha inesperada" --> SEN["Alerta imediato no Sentry"]
```

## 7. Alternativas Descartadas e Riscos

### Alternativas avaliadas e descartadas

- **Janela prévia perguntando se o usuário está satisfeito (*review gating*):** descartada por violar explicitamente as políticas da Apple e do Google, além de introduzir uma interrupção extra que contraria o objetivo de leveza da proposta.
- **Adicionar o plugin de terceiros `in_app_review`:** descartado porque o aplicativo já utiliza canais nativos próprios tanto no Android (com ofuscação R8 em modo completo) quanto no iOS (que compila exclusivamente com Swift Package Manager sem CocoaPods). Um canal próprio de poucas dezenas de linhas evita dependência externa sujeita a APIs defasadas do iOS, elimina risco de quebra no empacotamento e permite testes determinísticos com dublês fiéis.
- **Armazenar o estado de avaliação no banco em nuvem (Supabase):** descartado por exigir migração de banco, política de segurança e sincronização para controlar uma cota que as próprias lojas já aplicam por dispositivo.
- **Abrir um evento informativo no Sentry a cada pedido de avaliação:** descartado para não consumir cota de monitoramento nem gerar ruído em alertas de produção. Enviar a trilha resumida no Google Analytics mantendo os breadcrumbs locais no Sentry entrega visibilidade completa no lugar certo.

### Riscos mapeados e mitigações

- **Comportamento "caixa-preta" das lojas:** por privacidade e proteção contra abuso, nem Google Play nem App Store informam ao aplicativo se o diálogo foi efetivamente exibido na tela ou se o usuário enviou nota. Mitigamos combinando nosso controle conservador de 120 dias e trava por versão com a correlação entre o volume de solicitações na telemetria e a curva de avaliações nos consoles das lojas.
- **Interromper um escalador logo após uma experiência ruim:** mitigado pela pausa automática de 14 dias após envio de feedback ou erro definitivo de download/abertura de croqui, pela supressão quando o Guardião de Saída é exibido e pela chave remota de desligamento imediato caso uma versão apresente regressão.
- **Quebra de testes automatizados ou de aparelhos sem Google Play:** mitigado bloqueando automaticamente o disparo em ambiente de testes (Firebase Test Lab e Smoke CI), tratando ausência de loja de forma explícita sem falhas visíveis e oferecendo abertura via navegador no botão manual.
- **Desalinhamento visual em idiomas extensos ou leitura árabe (RTL):** mitigado mantendo textos curtos nos 9 idiomas, utilizando componentes direcionais e cobrindo as duas telas passivas nos testes de interface em larguras compactas (`320 dp`) e idioma árabe.
