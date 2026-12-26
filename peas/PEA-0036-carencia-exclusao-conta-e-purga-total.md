# PEA-0036: Exclusão de Conta com Carência de 7 Dias, Ocultação Imediata e Purga Total de Contribuições

- **PEA**: PEA-0036
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-22
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app, fixalog, aresta_db, arestaclimb.com

## 1. Resumo

Esta proposta substitui a exclusão instantânea de conta por um período de arrependimento fixo de **7 dias**, protegendo quem muda de ideia e garantindo limpeza completa de privacidade quando a exclusão se confirma. Ao solicitar a exclusão no aplicativo Aresta Climb, todas as sessões ativas do escalador são encerradas, suas contribuições públicas (votos de grau, comentários e alertas de segurança) ficam ocultas da comunidade em até 30 minutos e qualquer tentativa de entrar novamente em um dos aplicativos do ecossistema abre uma tela bloqueante permitindo cancelar o pedido ou sair da conta sem perder dados locais. Se a pessoa não cancelar dentro de 7 dias, uma rotina diária apaga definitivamente a conta, a caderneta na nuvem, a foto de perfil e todas as contribuições, enviando um e-mail final de confirmação no idioma preferido do escalador (nos 9 idiomas suportados pelo Aresta). A entrega inclui testes automatizados ponta a ponta no servidor e no aplicativo; a migração da leitura pública da comunidade para o servidor de arquivos aberto virá na proposta seguinte.

## 2. Problema e Motivação

Excluir a própria conta é uma das ações mais sensíveis de qualquer aplicativo — tanto para a privacidade do escalador quanto para a confiança no produto. Recentemente endurecemos a tela de confirmação no aplicativo móvel com aviso explícito, caixa de ciência e digitação do nome do perfil, mas uma investigação mais profunda revelou quatro lacunas importantes no fluxo atual.

A primeira é a **ausência de margem para arrependimento**. Hoje a conta é apagada no mesmo segundo em que a pessoa confirma o botão final. Se ela se enganou de conta, agiu por impulso ou mudou de ideia no dia seguinte, sua caderneta sincronizada e todo o histórico já foram destruídos para sempre.

A segunda lacuna afeta tanto a privacidade quanto a integridade dos dados da comunidade. Atualmente, ao excluir a conta, o servidor apaga o perfil e a caderneta privada, mas **deixa intactas** todas as interações públicas que a pessoa enviou — votos de grau, comentários de beta e alertas de segurança. Além de manter o nome público e referências à foto removida expostos contra a expectativa de quem pediu para sair, isso cria uma distorção séria: se a mesma pessoa criar uma conta nova depois, receberá um novo identificador e poderá votar novamente no grau das mesmas vias, duplicando votos e distorcendo o consenso comunitário.

A terceira lacuna envolve o ecossistema com múltiplos aplicativos (**Aresta Climb**, **Fixalog** e **Editor Aresta**). Encerrar a conta em um aparelho não desconecta imediatamente outros celulares ou computadores já logados, nem oferece um aviso claro caso o usuário tente voltar enquanto a exclusão está pendente.

Por fim, o usuário não recebe nenhuma confirmação por e-mail quando sua conta é realmente apagada — e o servidor sequer sabe qual idioma cada escalador escolheu no aplicativo para se comunicar na língua certa. Resolver esses quatro pontos juntos cria um ciclo de vida de conta seguro, transparente e totalmente verificável por testes automáticos.

## 3. Experiência do Usuário e Operação Offline

### Ao solicitar a exclusão (no aplicativo Aresta Climb)

O caminho para iniciar a exclusão permanece protegido dentro de *Perfil → Dados e Privacidade → Excluir minha conta*, com a confirmação reforçada por caixa de ciência e digitação do nome do perfil. Os textos dessa tela passam a explicar de forma direta que:

- a conta é desconectada na hora e todas as contribuições públicas (votos de grau, comentários, alertas criados e confirmações `+1`) ficam **ocultas para a comunidade em até 30 minutos** (margem de segurança sobre o ciclo de publicação de 10 minutos do cache de borda);
- a exclusão definitiva ocorre após **7 dias**, na data exibida na tela, e pode ser cancelada simplesmente entrando novamente antes desse prazo;
- após o prazo de 7 dias, todos os dados da conta e contribuições no aplicativo são apagados de forma irreversível e um e-mail de confirmação é enviado.

Assim que o servidor registra o agendamento, **todas as sessões ativas são encerradas em todos os aparelhos e aplicativos**. No aparelho atual, o aplicativo remove os dados vinculados à conta (sessão, perfil, caderneta local e fila pendente de envio) e volta ao modo deslogado limpo — **preservando intactos os croquis já baixados para uso offline**. Nenhum e-mail é enviado nesse momento para evitar ruído desnecessário.

### Durante os 7 dias de carência (em todos os aplicativos)

Enquanto a carência estiver correndo, todas as contribuições da pessoa ficam ocultas para os demais escaladores em até 30 minutos (na hora no banco e com margem de segurança sobre o ciclo de 10 minutos da camada de cache de borda). Se ela mudar de ideia e entrar novamente em qualquer um dos três aplicativos (**Aresta Climb**, **Fixalog** ou **Editor Aresta**), o aplicativo não abre o uso normal: ele trava em uma **tela bloqueante na raiz**, exibindo a data prevista para a exclusão definitiva e apenas duas escolhas:

1. **Cancelar exclusão e reativar conta**: desfaz o agendamento no servidor, devolve acesso imediato ao aplicativo, ressincroniza a caderneta salva na nuvem e faz todas as contribuições ocultadas voltarem a aparecer para a comunidade (em até 30 minutos).
2. **Sair da conta**: limpa apenas as informações de conta e sessão naquele dispositivo e devolve acesso ao modo sem conta — **preservando intactos** os croquis baixados offline no Aresta Climb, os relatórios locais no Fixalog e os picos modificados localmente no Editor Aresta.

Se o escalador já estava logado em outro celular ou computador no momento do agendamento, a sessão revogada é encerrada assim que o aplicativo tenta renová-la (ou cai imediatamente na tela bloqueante se detectar o agendamento antes do token expirar), impedindo qualquer nova gravação.

### Operação offline (no pé da via, sem internet)

A tela de exclusão exige conexão com a internet para agendar ou cancelar o pedido, informando claramente o motivo quando o aparelho está sem sinal.

Se um usuário fizer login enquanto a conta está em carência, fechar o aplicativo e **reabri-lo sem internet**, a tela bloqueante continua travando o aplicativo — jamais fingindo que a conta está ativa ou permitindo edições offline que seriam descartadas. Mesmo sem sinal, o botão **Sair da conta** continua funcionando normalmente para que a pessoa possa voltar ao modo sem conta e consultar os croquis que já baixou no celular.

### Após 7 dias (exclusão definitiva e idioma)

Se o escalador não cancelar antes da rotina diária do servidor executar após o vencimento dos 7 dias, a conta é removida em definitivo: autenticação, perfil, foto de perfil, caderneta na nuvem e todas as contribuições públicas no aplicativo são apagados sem volta.

Em seguida, o sistema envia um **e-mail final de confirmação** no idioma preferido sincronizado pelo usuário no aplicativo — cobrindo todos os **9 idiomas oficiais do ecossistema** (Português, Inglês, Espanhol, Francês, Alemão, Italiano, Holandês, Japonês e Árabe, conforme a [PEA-0023](PEA-0023-internacionalizacao-global-ui-e-croquis.md)) e funcionando também para contas criadas com *Iniciar Sessão com a Apple* e e-mail oculto. Um detalhe importante de transparência mantido na interface e na Política de Privacidade: contribuições enviadas voluntariamente como Pull Requests (croquis sob **ODbL 1.0** e código-fonte sob **MPL 2.0**) ou issues públicas no GitHub pertencem ao histórico público do GitHub e não fazem parte da exclusão automática da conta do aplicativo.

## 4. Fora de Escopo

Para manter a entrega segura, coesa e verificável, ficam explicitamente de fora desta proposta:

- **Botão de "excluir imediatamente" sem carência**: omitido de forma intencional para garantir proteção real contra arrependimento ou erro acidental.
- **Iniciar exclusão de conta no Fixalog ou no Editor Aresta**: o pedido de exclusão continua centralizado no aplicativo móvel Aresta Climb por enquanto; os três aplicativos compartilham o portão bloqueante com cancelamento e saída de conta.
- **Migração da leitura pública da comunidade para `dinamico.arestaclimb.com`**: será tratada em uma proposta separada logo em seguida, para isolar mudanças de privacidade/conta das mudanças de distribuição em borda.
- **E-mail automático no momento do agendamento**: apenas a conclusão definitiva da exclusão dispara e-mail.
- **Exclusão automática de histórico público no GitHub**: issues de feedback e Pull Requests comunitários seguem a governança pública do GitHub.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida e acessível, nomes exatos de colunas SQL, políticas RLS, funções RPC, rotas OpenAPI, autenticação do endpoint administrativo no R2, templates de e-mail e cenários detalhados de smoke tests estão concentrados em [anexos/PEA-0036-anexo-tecnico.md](anexos/PEA-0036-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução de `openapi/perfil.yaml` em corte limpo (removendo a operação legada de exclusão imediata, adicionando as operações de agendar e cancelar exclusão de conta e incluindo a data de exclusão agendada e o idioma preferido no contrato do perfil) e evolução de `openapi/midia_perfil.yaml` (adicionando a rota administrativa autenticada por token dedicado para remoção da foto de perfil pelo servidor na purga diária e documentando a recusa de escrita durante a carência). Detalhes exatos de rotas e esquemas estão no [Anexo Técnico](anexos/PEA-0000-anexo-tecnico.md).

Seis repositórios participam desta evolução, respeitando rigorosamente a fronteira de contratos em `aresta_api` e toda infraestrutura de servidor em `aresta_backend`:

- **`aresta_api`**: atualiza e regenera os contratos compartilhados de perfil e mídia em Dart, Python e TypeScript para todos os clientes e serviços consumirem exatamente a mesma definição.
- **`aresta_backend`**: adiciona o estado de carência e o idioma preferido na tabela de perfis; cria as funções seguras de agendamento, cancelamento e purga; endurece as regras de acesso do banco (RLS) para ocultar contribuições e bloquear escritas durante os 7 dias; adiciona o endpoint administrativo protegido no Worker da Cloudflare que gerencia fotos no R2 (armazenamento de arquivos na nuvem sem cobrança de tráfego); implementa a rotina diária de purga definitiva com envio de e-mail via Resend; e introduz duas camadas de testes de fumaça (*smoke tests*) no CI e no pós-deploy.
- **`aresta_app`**: adapta o fluxo de exclusão em *Dados e Privacidade* para agendamento de 7 dias com revogação global de sessões; sincroniza o idioma preferido com o perfil; adiciona o portão bloqueante na raiz com persistência offline; e expande o *smoke test* pós-build para validar agendamento, re-login bloqueado, reabertura bloqueada e cancelamento restaurando o acesso.
- **`fixalog`**: passa a ler o estado de carência e sincronizar o idioma preferido com o perfil unificado, exibindo o portão bloqueante na raiz com opção de cancelar ou sair da conta sem apagar relatórios locais.
- **`aresta_db` (Editor Aresta Desktop)**: passa a ler o estado de carência e sincronizar o idioma preferido no cliente de autenticação em Python, exibindo o portão bloqueante na janela principal com opção de cancelar ou sair sem tocar nos croquis editados localmente.
- **`arestaclimb.com`**: atualiza a Política de Privacidade (e traduções) explicando o prazo de 7 dias, a ocultação imediata, a remoção total das interações do aplicativo versus Pull Requests públicos no GitHub e a inclusão do provedor de e-mail transacional (Resend) na lista de terceiros.

## 6. Fluxo de Dados e Arquitetura

A arquitetura conecta cinco garantias em sequência, desenhadas sob a filosofia *Fail-Fast* (falhar de forma clara e ruidosa, nunca silenciosa) e com observabilidade total no Sentry.

### Passo 1 — Agendamento, revogação global e ocultação instantânea reversível

Quando o escalador confirma a exclusão no aplicativo, o cliente aciona a função segura de agendamento no banco de dados (que grava a data limite de `7 dias` no perfil) e, em seguida, solicita a revogação global de todas as sessões no serviço de autenticação (`scope=global`).

Como tokens de acesso já emitidos em outros aparelhos ainda podem permanecer criptograficamente válidos até expirar (em torno de 1 hora), não confiamos apenas no encerramento da sessão: **todas as políticas de escrita do banco (RLS) e o Worker de mídia no Cloudflare R2 verificam diretamente se o perfil está livre de exclusão agendada**. Assim, qualquer tentativa de gravar caderneta, editar perfil, enviar foto ou postar interação em outro dispositivo é bloqueada no segundo zero. Além disso, o banco impede que o cliente altere manualmente a data de carência fora das funções oficiais.

Para ocultar as contribuições durante os 7 dias sem o risco de mover dados entre tabelas, a própria política de leitura pública das interações filtra autores cujo perfil esteja com exclusão agendada. Se a pessoa cancelar o pedido dentro do prazo, basta limpar a data no perfil e todas as contribuições — junto com os `+1` de outros escaladores nos seus alertas — voltam a ficar visíveis sem perda nem retrabalho. Para manter margem de segurança honesta para o escalador também quando a leitura pública migrar para o cache de borda a cada 10 minutos (proposta seguinte), os textos da tela de exclusão e da Política de Privacidade adotam a formulação *"em até 30 minutos"*.

### Passo 2 — Idioma preferido unificado e portão bloqueante multi-app

Os três aplicativos passam a sincronizar o código do idioma escolhido pelo usuário no perfil unificado na nuvem, criando um canal reutilizável para comunicações futuras.

Sempre que qualquer um dos três aplicativos autentica ou reconcilia a sessão, lê o estado de carência do perfil e o salva localmente junto aos dados da sessão. Havendo carência ativa, um portão na raiz da interface bloqueia todo o aplicativo, permitindo exclusivamente cancelar a exclusão (via chamada online ao servidor) ou sair da conta (limpando apenas credenciais e estado da conta, sem tocar em croquis offline, relatórios locais ou picos em edição).

### Passo 3 — Purga diária definitiva, mídia no R2 e e-mail no Resend

Uma vez por dia (na madrugada UTC), o agendador do banco dispara a função de purga definitiva, monitorada por check-ins no *Sentry Crons*. Ela atua sempre sobre o estado atual: se a pessoa cancelou minutos antes do horário agendado, sua conta não entra no lote.

Para cada conta com prazo vencido, a rotina executa quatro etapas em ordem estrita:

1. **Coleta em memória antes de apagar**: lê o identificador público, idioma preferido e endereço de e-mail da conta (sem jamais persistir o e-mail em outra tabela).
2. **Limpeza da foto de perfil no R2**: chama o endpoint administrativo do Worker da Cloudflare usando um token de API dedicado com privilégio mínimo (restrito apenas à pasta de avatares daquele identificador público). Se o Worker responder com erro ou indisponibilidade, a rotina **reporta ao Sentry, pula somente essa conta e segue para as demais**, garantindo que nunca fique foto órfã na nuvem — a conta será tentada novamente no ciclo seguinte.
3. **Purga transacional no banco**: dentro de uma transação com bloqueio de linha que revalida que a exclusão continua vencida, o banco apaga **100% dos votos de grau, comentários, alertas criados pelo usuário, confirmações `+1` feitas por ele e confirmações de terceiros sobre alertas dele**, e exclui a conta na tabela de autenticação (apagando perfil e caderneta em cascata).
   - *Cuidado especial com alertas de terceiros já resolvidos*: quando o usuário excluído marcou *"Não, problema resolvido"* em um alerta aberto por **outra pessoa**, apagar essa linha faria o alerta antigo ressuscitar meses depois. Por isso, exclusivamente esse evento técnico (que não mostra nome nem foto na interface) é desvinculado para um marcador neutro de sistema, removendo qualquer dado pessoal sem reabrir riscos antigos.
4. **Confirmação final por e-mail**: envia a mensagem no idioma preferido do escalador — com templates completos nos **9 idiomas oficiais da `PEA-0023`** (`pt`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar`, incluindo leitura da direita para a esquerda em Árabe) — pela API do Resend usando remetente dedicado (`conta@arestaclimb.com`, com resposta direcionada para `contato@arestaclimb.com`) e chave de API separada da usada no login. Como o domínio `arestaclimb.com` está verificado no portal da Apple para comunicação por e-mail, a entrega alcança inclusive endereços privados da Apple. Caso o envio falhe após retentativas rápidas, a anomalia é registrada no Sentry sem interromper o lote nem reter o e-mail do usuário.

### Passo 4 — Garantia contínua com testes de fumaça em 3 camadas

Como falhas no fluxo de exclusão podem causar bloqueio indevido ou vazamento de privacidade entre versões do aplicativo e do servidor, a arquitetura inclui três camadas automáticas de validação — **sem jamais gravar dados de teste na base real de produção**:

1. **Pré-submissão no backend (em cada Pull Request)**: sobe um banco Supabase efêmero em contêiner com todas as migrações e testa ponta a ponta agendamento, revogação global, bloqueio de escrita, ocultação e restauração de contribuições, desvinculação de alertas encerrados e purga completa contra simuladores HTTP locais de R2 e Resend.
2. **Pós-deploy no backend**: executa apenas verificações de leitura e *dry-run* confirmando que a função está no ar, segredos configurados, endpoint de saúde do Worker R2 acessível e esquema do banco íntegro.
3. **Pós-build no aplicativo móvel**: estende a jornada automática do `aresta_app` para executar o agendamento, simular o re-login validando o portão bloqueante, reiniciar a árvore do aplicativo confirmando que o bloqueio persiste e clicar em cancelar exclusão verificando o envio correto ao servidor e o retorno completo ao aplicativo.

```mermaid
flowchart TD
    User["Escalador pede exclusão no Aresta App"] --> Agendar["Agendar exclusão (+7 dias) + Logout global"]
    Agendar --> LimpaApp["Limpa sessão/conta local (preserva croquis offline)"]
    Agendar --> Oculta["RLS oculta contribuições e bloqueia escritas na hora"]

    Oculta --> ReLogin{"Voltou a logar antes da purga? (App / Fixalog / Editor)"}
    ReLogin -- "Sim" --> Portao["Portão bloqueante na raiz (persiste offline)"]
    Portao -- "Cancelar exclusão (online)" --> Restaura["Limpa data de carência -> contribuições e acesso voltam"]
    Portao -- "Sair da conta (online ou offline)" --> SemConta["Limpa só sessão local (preserva croquis/relatórios/picos)"]

    Oculta --> Cron["Rotina diária de purga (pg_cron + Sentry Crons)"]
    Cron --> R2["Worker R2 admin (token dedicado): apaga avatar"]
    R2 -- "Erro temporário" --> SentryR2["Alerta Sentry -> tenta no próximo ciclo"]
    R2 -- "OK" --> PurgaDB["Transação DB: apaga contribuições, desvincula encerramento alheio e remove conta"]
    PurgaDB --> Resend["Resend (chave dedicada): e-mail final no idioma preferido"]
    Resend -- "Falha após retentativa" --> SentryEmail["Alerta Sentry (sem reter e-mail)"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Oferecer opção de "excluir imediatamente" junto com os 7 dias**: descartado porque o objetivo principal da carência é justamente proteger quem age por impulso ou se arrepende no dia seguinte; ter um botão de exclusão instantânea anularia essa proteção.
- **Mover contribuições para uma tabela separada de "quarentena" durante os 7 dias**: exigiria mover dados em duas direções, lidar com chaves estrangeiras e poderia quebrar referências de alertas ativos caso o usuário cancelasse. Filtrar pela data de carência no próprio banco resolve ocultação e restauração em zero movimentação de linhas.
- **Apagar também eventos de encerramento ("problema resolvido") em alertas de outras pessoas**: analisando a lógica atual de consolidação de alertas, descobrimos que isso ressuscitaria alertas resolvidos há meses. Desvincular apenas esse evento técnico elimina 100% dos dados pessoais sem gerar alarmes falsos na rocha.
- **Manter a função antiga de exclusão imediata como fallback de compatibilidade**: contraria o princípio de corte limpo; como o aplicativo móvel já dispõe de controle de versão mínima via Remote Config, removemos a rota obsoleta de uma vez.
- **Executar testes pós-deploy criando e apagando usuários no banco real de produção**: traz risco de poluição operacional e disparos acidentais. Separar testes destrutivos completos no banco efêmero de Pull Request e manter o pós-deploy estritamente em modo somente-leitura oferece segurança muito maior.
- **Reaproveitar a mesma chave de API do Resend usada nos códigos de login**: embora funcionasse, acoplaria a rotação de credenciais entre a função de exclusão e o login de todos os usuários. Uma chave dedicada com escopo mínimo isola totalmente os dois fluxos sem custo adicional.

### Riscos mapeados e como protegemos o projeto

- **Janela residual de tokens JWT ativos em outros aparelhos**: após o logout global, um token já emitido pode continuar válido por até ~1 hora para validação puramente criptográfica. Mitigamos aplicando a verificação de carência diretamente nas regras de escrita do banco (RLS) e no Worker R2, bloqueando qualquer mutação instantaneamente.
- **Versões antigas do aplicativo chamando a rota removida em corte limpo**: se alguém em versão antiga tentar excluir a conta após o deploy do backend, receberá erro explícito em vez de exclusão inconsistente. Coordenamos o deploy do backend junto à atualização do aplicativo e, se necessário, elevamos a versão mínima no Remote Config.
- **Entrega de e-mail para contas Apple com endereço oculto**: a Apple bloqueia e-mails de remetentes não autorizados para endereços de retransmissão privada. O domínio `arestaclimb.com` já foi verificado previamente no portal da Apple para comunicação por e-mail, garantindo entrega confiável a partir de `conta@arestaclimb.com`.
- **Falha momentânea do R2 ou do Resend durante o lote diário**: o isolamento por conta impede que o erro de um usuário trave os demais; falhas no R2 adiam apenas aquela conta para o ciclo seguinte (zero mídia órfã), e falhas no Resend após a remoção da conta disparam alerta imediato no Sentry sem jamais reter o endereço de e-mail em disco.
