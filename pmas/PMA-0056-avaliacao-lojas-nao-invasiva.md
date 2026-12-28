# PMA-0056: Avaliação Não Invasiva do Aplicativo nas Lojas

- **PMA**: PMA-0056
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_app

## 1. Resumo

Introduz no aplicativo **Aresta Climb** um fluxo ético, silencioso e não invasivo para incentivar avaliações na Google Play e na App Store, combinando dois caminhos complementares: atalhos discretos sob demanda na seção **Aplicativo e Comunidade** da aba **Perfil** e no modal de **Beta Aberto**, e o diálogo nativo de avaliação das próprias lojas — disparado apenas em momentos calmos de valor comprovado (após registrar novas cadenas concluídas ou retornar de croquis usados em dias diferentes), sempre online e protegido por pausas automáticas contra incômodo. A proposta também adiciona telemetria com a trilha resumida das ações recentes antes de cada pedido, permitindo acompanhar com precisão o impacto real sem coletar dados pessoais. Ficam de fora pré-perguntas para filtrar opiniões, notificações insistentes e qualquer mudança no servidor, na base de croquis ou no FixaLog.

## 2. Problema e Motivação

O Aresta Climb é um guia digital independente, gratuito e construído em conjunto com a comunidade de escalada, já publicado em produção na Google Play e na App Store. Nas lojas de aplicativos, avaliações reais e consistentes são um dos principais fatores que ajudam outros escaladores a descobrirem o aplicativo e confiarem nos croquis antes de baixar.

Hoje, porém, o aplicativo não oferece nenhum caminho simples para quem gosta do Aresta deixar sua avaliação. Para avaliar, o escalador precisa sair do aplicativo, abrir a loja por conta própria, procurar pelo Aresta e navegar até a seção de estrelas — um esforço que quase ninguém faz espontaneamente, mesmo quando o guia acabou de salvar o dia na rocha.

Ao investigar como outros aplicativos resolvem esse problema, esbarramos logo em uma armadilha comum: muitas equipes criam uma janela perguntando *"Você está gostando do app?"*, mandando quem responde *"Sim"* para a loja e quem responde *"Não"* para um formulário de reclamação. Além de interromper o usuário com mais uma janela no meio do caminho, essa prática — conhecida como filtragem prévia de avaliações (*review gating*) — é **expressamente proibida** tanto pelo Google Play quanto pela Apple App Store e pode levar à rejeição de atualizações ou penalidades na loja.

A saída mais respeitosa para o escalador acabou sendo também a mais alinhada às regras das lojas: usar o próprio diálogo nativo do Android e do iOS (em que a pessoa toca nas estrelas em dois segundos, sem sequer sair do aplicativo) e acertar no **momento**, em vez de filtrar opiniões. Se pedirmos apenas para quem já demonstrou uso real e recorrente, num instante de calma, com conexão ativa e longe de qualquer falha técnica recente, o convite deixa de ser um incômodo e vira um lembrete natural para apoiar um projeto comunitário.

## 3. Experiência do Usuário e Operação Offline

A experiência foi desenhada em duas camadas leves e complementares, mantendo o tom calmo e transparente do Aresta em todos os 9 idiomas suportados pelo aplicativo:

- **Camada 1 — Atalho passivo e sempre disponível (zero interrupção):**
  - A seção **Aplicativo e Comunidade** da aba **Perfil** (onde os canais comunitários foram consolidados pela `PMA-0014`) ganha um cartão discreto (*"Avaliar o Aresta"*) convidando quem quiser a avaliar o aplicativo na loja para ajudar outros escaladores a encontrarem o guia.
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

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0056-anexo-tecnico.md](anexos/PMA-0056-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

A arquitetura separa o acúmulo leve de sinais de uso, a avaliação de elegibilidade, a chamada nativa ao sistema operacional e a telemetria, mantendo tudo fora das telas e 100% contido no aparelho.

Sempre que o escalador abre o aplicativo, consulta um croqui ou conclui uma nova cadena, um componente dedicado anota apenas a data calendário local e contadores simples nas preferências locais do dispositivo. Guardar a data real (em vez de um marcador em memória) é importante porque, no Android, o aplicativo pode permanecer vivo em segundo plano por vários dias quando minimizado.

Quando chega um momento calmo — ao fechar o cadastro de uma nova cadena concluída ou ao retornar de um croqui sem passar pelo Guardião de Saída —, um coordenador central verifica as regras de elegibilidade e todas as travas de proteção em sequência rápida: conexão ativa, chave remota no Firebase Remote Config, ausência de atrito nos últimos 14 dias, silêncio de 1 ano após toque manual, intervalo mínimo de 120 dias, versão diferente da última tentativa e ausência de modos especiais ou ambiente de testes automatizados.

Se todas as verificações passarem, o aplicativo aciona um canal nativo próprio que conversa diretamente com a biblioteca oficial de avaliação do Google Play no Android e com o StoreKit da Apple no iOS (usando a API moderna do iOS 16+ e mantendo suporte ao iOS 15). Em aparelhos Android sem a Google Play instalada, o retorno explícito de indisponibilidade é tratado em silêncio sem mostrar erro na tela; já no atalho manual da Camada 1, o aplicativo abre a página da loja no navegador e grava o endereço padrão da App Store para funcionar mesmo offline no primeiro acesso.

Para entendermos o resultado real sem abrir incidentes artificiais no monitoramento de erros, o aplicativo resume em texto curto a trilha das últimas ações recentes na memória e envia esse contexto junto ao evento no Google Analytics — registrando também quando um escalador já elegível deixou de receber o convite por estar sem internet ou em pausa de atrito. O Sentry recebe apenas trilhas locais de contexto e eventuais falhas inesperadas do canal nativo ou da abertura de links.

```mermaid
flowchart TD
    Uso["Uso do Aresta\n(dias de uso, croquis e cadenas locais)"] --> Manual["Atalho passivo\n(Seção Aplicativo e Comunidade do Perfil e Modal Beta)"]
    Uso --> Calmo["Momento calmo\n(nova cadena ou retorno de croqui)"]
    Manual --> LojaLink["Abre página da loja\ne silencia convites por 1 ano"]
    Calmo --> Guardas{"Elegível e todas as\nproteções liberadas?"}
    Guardas -- "Bloqueado" --> MetricaSup["Registra motivo na métrica\ne segue silencioso"]
    Guardas -- "Liberado" --> Canal["Canal nativo próprio\n(Play Review / StoreKit) + trilha GA4"]
    Canal --> Dialogo["Diálogo oficial da loja no app\n(ou silêncio se aparelho não tiver loja)"]
```

## 6. Decisões, Alternativas e Riscos

### Alternativas avaliadas e descartadas

- **Janela prévia perguntando se o usuário está satisfeito (*review gating*)**: descartada por violar explicitamente as políticas da Apple e do Google, além de adicionar uma interrupção extra que contraria o objetivo de leveza da proposta.
- **Adotar o plugin de terceiros `in_app_review`**: descartado porque o aplicativo já utiliza canais nativos próprios tanto no Android (com ofuscação R8 em modo completo) quanto no iOS (compilado exclusivamente com Swift Package Manager, sem CocoaPods). Um canal próprio enxuto evita dependências com APIs defasadas do iOS, reduz risco de quebra no empacotamento e permite testes determinísticos fiéis.
- **Sincronizar o histórico de pedidos no Supabase**: descartado por exigir migração de banco, regras de segurança e tráfego de rede para controlar uma cota que as próprias lojas já aplicam por aparelho.
- **Enviar um evento informativo no Sentry a cada convite de avaliação**: descartado para não consumir cota de monitoramento nem gerar ruído em alertas de produção. Enviar a trilha compacta no Google Analytics e manter apenas rastros locais no Sentry coloca cada informação no lugar certo.

### Riscos mapeados e proteções

- **Comportamento "caixa-preta" das lojas**: por privacidade e proteção contra abuso, nem Google Play nem App Store informam ao aplicativo se o diálogo realmente apareceu na tela ou se a pessoa enviou nota. Combinamos nossa cadência conservadora (120 dias e trava de versão) com o acompanhamento das solicitações nas métricas frente à curva real de avaliações nos consoles das lojas.
- **Abordar um escalador logo após uma frustração**: protegido pela pausa automática de 14 dias após envio de feedback ou erro definitivo ao baixar/abrir croqui, pela supressão após o Guardião de Saída e pela chave de desligamento imediato no Firebase Remote Config caso alguma versão apresente regressão.
- **Interferência em testes automatizados ou aparelhos sem Google Play**: protegido bloqueando automaticamente o disparo em ambientes de teste (Firebase Test Lab e Smoke CI), reconhecendo a ausência da loja em silêncio e oferecendo abertura pelo navegador no atalho manual.
- **Desalinhamento visual em idiomas extensos ou leitura árabe**: protegido mantendo textos curtos nos 9 idiomas com `slang`, utilizando layout direcional e cobrindo os dois pontos visuais em testes de tela compacta e idioma árabe.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: Nenhum (não há criação nem alteração de rotas HTTP, esquemas binários ou bancos compartilhados entre processos; toda a funcionalidade usa APIs nativas do sistema, preferências locais do aparelho e os serviços já configurados de configuração remota e métricas).

- **`aresta_app`**: adiciona o módulo isolado de elegibilidade e persistência local por data, o canal nativo Android (Play Review) e iOS (StoreKit) com endereço padrão da App Store, os atalhos discretos na seção Aplicativo e Comunidade da aba Perfil e no modal de Beta Aberto traduzidos nos 9 idiomas e a telemetria com trilha resumida de ações recentes.
