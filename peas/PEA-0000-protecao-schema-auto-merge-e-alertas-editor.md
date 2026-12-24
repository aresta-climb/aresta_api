# PEA-0000: Proteção de Versão de Schema, Auto-Merge Seguro de Croquis e Alertas de Release do Editor

- **PEA**: PEA-0000
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-24
- **Repositórios Impactados**: aresta_api, aresta_db, aresta_backend, .github

## 1. Resumo

Esta proposta blinda o fluxo de edição e envio de croquis no Editor Aresta contra perdas silenciosas de dados causadas por versões desatualizadas do aplicativo ou rascunhos iniciados há mais tempo. Em vez de travar o colaborador ou exigir que pessoas não técnicas resolvam conflitos de código, o editor passa a ler automaticamente a versão mais recente do banco compatível com ele, mesclar edições de forma silenciosa no envio e acionar nossa automação de triagem a cada 6 horas quando houver um conflito raro — enquanto o monitoramento operacional passa a distinguir recusas normais de validação de erros reais de infraestrutura e a disparar um alerta de emergência se o banco avançar de formato por mais de 24 horas sem nova versão do editor. Ficam de fora mudanças no serviço de abertura de propostas no servidor, telas manuais de conflito linha a linha e novos avisos visuais na tela sobre fila de aprovação em lojas.

## 2. Problema e Motivação

O banco de croquis comunitário do Aresta evolui constantemente: recentemente ganhamos navegação offline até os setores, unificação da estrutura do pico, páginas estruturadas e traduções em nove idiomas. Cada uma dessas evoluções exige uma migração automática dos arquivos dos croquis para o formato mais novo.

Quando o banco de dados na nuvem avança de formato antes que todos os colaboradores tenham atualizado o Editor Aresta (seja por atraso na publicação de uma nova versão ou pela fila normal de aprovação da Microsoft Store), uma combinação silenciosa de falhas pode acontecer. Foi exatamente o que observamos em uma contribuição real recente: um colaborador enviou novas vias, fotos e ajustes valiosos usando uma versão anterior do editor, e a proposta chegou rebaixando a versão do formato, apagando arquivos recentes de navegação e revertendo ajustes feitos anteriormente no banco.

Ao investigar o problema a fundo, descobrimos quatro brechas distintas que se somavam:

1. **Risco de corrupção silenciosa ao abrir formatos futuros**: se um editor antigo tentar abrir um croqui cujo formato já está à frente do que ele conhece, o programa descarta silenciosamente os campos novos que não reconhece. No primeiro salvamento, dados reais do croqui são perdidos no disco.
2. **Sobrescrita cega em rascunhos mais antigos**: mesmo quando dois colaboradores usam exatamente a mesma versão do editor, ao enviar uma nova proposta o editor hoje copia toda a pasta local do rascunho por cima da versão atual do banco. Se alguém traduziu o croqui ou atualizou outro setor enquanto o rascunho estava em andamento, essas melhorias acabam sendo apagadas sem querer.
3. **Ausência de alarme quando o editor fica para trás**: o banco podia passar semanas recebendo novas migrações sem nenhum alerta automático lembrando a equipe de publicar a nova versão correspondente do editor.
4. **Alarmes falsos de emergência em propostas recusadas**: toda vez que o validador automático recusava legitimamente uma proposta com erro de dados ou versão antiga, o roteador de alertas tratava o caso como incidente crítico de produção, gerando ruído operacional e desviando atenção de falhas reais.

Precisamos resolver essas quatro brechas de uma vez, mantendo o compromisso central do projeto: **nenhum escalador voluntário deve perder horas de trabalho**, nem precisar aprender comandos técnicos para contribuir com a comunidade.

## 3. Experiência do Usuário e Operação Offline

Para quem edita croquis no dia a dia, a principal virtude desta mudança é ser **praticamente invisível** — tudo passa a funcionar de maneira mais segura sem adicionar botões, pop-ups técnicos ou etapas extras:

- **Transparência total durante janelas de atualização**:
  - Se uma nova versão do Editor Aresta já estiver disponível na Microsoft Store, no macOS ou no Linux, o aviso acionável de atualização que já existe hoje continua aparecendo normalmente na abertura e antes de publicar.
  - Se o banco comunitário acabou de receber uma atualização de formato e a nova versão do editor ainda está em processo de aprovação na loja, o colaborador **não** é bloqueado nem vê avisos técnicos sobre "formato de banco". Nos bastidores, o editor usa automaticamente a foto mais recente do banco que ele entende com 100% de segurança, permitindo criar croquis novos e editar qualquer croqui existente sem risco de corrupção.

- **Envio de propostas sem apagar o trabalho de outros colaboradores (e sem tela de conflito)**:
  - Quando a pessoa clica em enviar ou atualizar sua proposta de mudança, o editor compara o que ela editou com as novidades recentes do banco e tenta juntar tudo automaticamente em segundo plano.
  - Na grande maioria das vezes — por exemplo, quando o colaborador adicionou vias em um setor enquanto outra pessoa atualizou as traduções ou outro setor —, a combinação funciona de primeira e a proposta já chega pronta e atualizada.
  - Nos casos raros em que duas edições alteraram exatamente o mesmo trecho (ou quando o rascunho atravessou uma mudança estrutural de formato), o colaborador **não** vê nenhuma tela assustadora de conflito: a proposta é enviada normalmente preservando integralmente seu trabalho sobre o ponto em que ele começou. A partir daí, nossa automação de triagem (que roda a cada 6 horas) ou um mantenedor finaliza a conciliação no GitHub, e o editor puxa o resultado de volta automaticamente na próxima sincronização.

- **Trava de segurança para arquivos locais incompatíveis**:
  - Se um desenvolvedor ou mantenedor abrir manualmente uma pasta local no computador que já esteja em um formato mais novo do que o editor em execução, o aplicativo interrompe a abertura com uma mensagem clara pedindo atualização — impedindo qualquer perda silenciosa de dados.

- **Operação 100% offline**:
  - Sem conexão com a internet, o editor continua abrindo e permitindo editar normalmente todos os rascunhos locais salvos e a última cópia compatível já sincronizada no computador, sem jamais simular ou inventar dados.
  - Apenas em uma instalação completamente nova sem internet — ou se não houver nenhuma cópia local compatível disponível enquanto a rede estiver inacessível — o editor informa explicitamente que precisa de conexão ou atualização para baixar os croquis oficiais.

## 4. Fora de Escopo

- **Alterações no serviço de criação de Pull Requests no servidor**: não vamos alterar contratos de envio nem introduzir um fluxo paralelo de propostas em modo rascunho (*Draft PR*) com promoção automática no servidor. A combinação da base exata do rascunho com a validação rígida de versão no GitHub já impede qualquer integração indevida com muito menos complexidade.
- **Tela manual de resolução de conflitos linha a linha no Editor**: escaladores não devem lidar com conflitos textuais de arquivos. Conflitos reais continuam sendo resolvidos automaticamente pela automação de triagem ou por mantenedores no GitHub.
- **Banner visual sobre fila de aprovação da Microsoft Store**: não adicionaremos banners informativos sobre incompatibilidade temporária de formato quando ainda não houver atualização disponível para o usuário instalar, evitando gerar ansiedade sem uma ação útil correspondente.
- **Criação retroativa de marcos de formato para versões passadas**: os marcos automáticos de compatibilidade passam a ser criados a partir das próximas evoluções de formato do banco; versões muito antigas já instaladas não sabem consultá-los, portanto marcar o passado traria ruído sem benefício prático.
- **Mudanças nos aplicativos móveis ou no site institucional**: esta proposta não afeta o aplicativo do escalador (`aresta_app`), o `fixalog` nem o site `arestaclimb.com`.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida para leitura humana, os detalhes exatos de módulos Python/TypeScript, operações Git em clone raso, convenções de códigos de saída, workflows do GitHub Actions e estratégia de testes com Fakes determinísticos estão concentrados em [anexos/PEA-0000-anexo-tecnico.md](anexos/PEA-0000-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos `aresta_api`**: Nenhum (não há arquivos `.proto`, `.sql` ou OpenAPI criados nem alterados; o fluxo de envio de propostas continua usando o contrato existente de colaboração, e a coordenação entre workflows de validação e o roteador de alertas adota uma convenção leve e estável de prefixo de etapa no GitHub Actions).

A implementação respeita integralmente o confinamento de infraestrutura (todo código de Cloudflare Worker permanece exclusivamente em `aresta_backend`):

- **`aresta_api`**: registra exclusivamente esta proposta e seu anexo técnico, sem alterações em esquemas ou clientes gerados.
- **`aresta_db`**: concentra as evoluções do Editor Desktop (versão máxima de migração estritamente embutida no binário, sincronização transparente com marcos `schema-v{N}` e plano B via API de commits, bloqueio explícito contra leitura de formato futuro, auto-merge 3-way em memória ancorado no `commit_base_sha` e proteção na sincronização remota de PR), a expansão da automação `triagem-de-feedbacks` para reconciliar PRs de croquis com conflito ou migração defasada, a criação automática de tags `schema-v{N}`, o código de saída dedicado no validador de PR, a padronização do prefixo `[VALIDACAO_PR]` nos workflows de PR e o monitor diário de atraso de release (> 24 horas).
- **`aresta_backend`**: atualiza o Cloudflare Worker de alertas (`aresta-alertas-worker`) para remover 100% da lista fixa de nomes de etapas de recusa legítima em favor do prefixo estável `[VALIDACAO_PR]`, e inclui o novo workflow monitor de release do editor como alerta de prioridade máxima (`P0`) no canal de incidentes de produção com encerramento automático ao voltar ao verde.
- **`.github` (`aresta-climb/.github`)**: aplica o mesmo prefixo `[VALIDACAO_PR]` na etapa de recusa legítima do workflow reutilizável de governança de PEAs, garantindo corte limpo sem exceções hardcoded no Worker.
- **`aresta_app`, `fixalog` e `arestaclimb.com`**: nenhum impacto.

## 6. Fluxo de Dados e Arquitetura

A arquitetura organiza a solução em quatro mecanismos complementares e independentes, mantendo todo trabalho de rede e Git fora da thread principal da interface gráfica do Qt (respeitando o orçamento de meio frame, abaixo de `8 ms`) e garantindo comportamento *Fail-Fast* com observabilidade obrigatória no Sentry.

### Passo 1 — Marcos de formato (`schema-v{N}`), versão embutida e sincronização transparente

O binário do Editor passa a conhecer estritamente a versão máxima de migração empacotada junto com o seu próprio esquema Protobuf, removendo o fallback antigo que lia scripts de migração diretamente do repositório sincronizado em disco. Em paralelo, um workflow leve na branch `main` detecta automaticamente sempre que uma mudança eleva a versão de migração do banco de `N` para `M` e cria a tag **`schema-v{N}`** apontando para o último commit anterior à migração (`HEAD^1`).

Na inicialização, o sincronizador Git faz o download raso (*shallow fetch* de 1 commit) da `main` como hoje e compara a maior migração disponível no repositório com a versão embutida no aplicativo:

- **Caso padrão (99% dos dias)**: a versão do banco é igual ou menor que a do editor; segue usando `origin/main` sem nenhum custo adicional.
- **Banco à frente do editor (janela de loja ou app antigo)**: de forma transparente, o sincronizador baixa com 1 commit a tag `schema-v{VERSAO_EDITOR}` e posiciona a base local nela.
- **Contingência explícita quando a tag faltar**: se a tag `schema-v{N}` não existir no remoto por alguma falha operacional, o editor reporta o erro ao Sentry, consulta a API pública de commits do GitHub filtrada apenas pela pasta de migrações (poucos kilobytes, evitando baixar histórico pesado de imagens e compilados) para localizar o commit pai imediatamente anterior à migração `N+1` e faz o download raso apenas desse commit. Se também estiver offline ou falhar, preserva a base local anterior caso seja compatível, ou bloqueia a abertura de novos croquis oficiais informando explicitamente a indisponibilidade (sempre com reporte ao Sentry).

Como cinto de segurança definitivo, o carregador de croquis valida a versão de migração antes de interpretar o YAML no Protobuf: se o arquivo no disco estiver em formato mais novo do que o editor, lança erro explícito (*Fail-Fast*) antes que qualquer campo desconhecido possa ser descartado.

### Passo 2 — Auto-merge 3-way em memória e envio ancorado no `commit_base_sha`

Todo rascunho de croqui já grava o identificador do commit de origem (`commit_base_sha`) em seus metadados YAML; corrigimos o leitor de workspace (que antes procurava um arquivo JSON obsoleto) para sempre recuperar essa referência real.

No momento de criar ou atualizar uma proposta de mudança em segundo plano, o serviço de submissão garante a presença local apenas do commit de origem (`fetch` raso de 1 commit, quando diferente da base atual) e executa um **merge de três vias em memória** (*3-way tree merge*) comparando a árvore original (`Base`), a pasta atual do colaborador (`Local`) e a versão mais recente compatível do banco (`Head`). Como essa operação trabalha diretamente sobre as três árvores de arquivos, ela funciona instantaneamente mesmo em clone raso sem baixar o histórico intermediário:

- **Auto-merge limpo**: o editor cria o commit já integrado sobre o `Head` mais recente (ou um commit de merge *fast-forward* na branch da PR existente), atualiza `commit_base_sha` para o novo `Head` e recarrega as novidades trazidas da `main` no rascunho local.
- **Conflito detectado**: o merge em memória é descartado sem sujar nada em disco, e o editor envia o commit limpo ancorado exatamente no `commit_base_sha` onde travou — preservando o histórico exato sem sobrescrever nada da `main` e sem exibir nenhuma tela técnica ao escalador.

No GitHub, o validador do banco passa a exigir igualdade estrita entre a versão de migração do croqui enviado e a versão atual esperada na `main`, garantindo que nenhuma proposta defasada possa ser integrada por engano.

### Passo 3 — Reconciliação automática de conflitos na triagem (6h) e sincronização de volta

Nossa automação agendada `triagem-de-feedbacks` (que já roda a cada 6 horas no `aresta_db` com credenciais restritas e editor *headless*) passa a detectar diretamente em sua listagem de pendências as propostas abertas de edição de croquis (`edicao-*`) que estejam com conflito de merge contra a `main` ou com migração defasada.

Para cada proposta elegível, o agente aplica as migrações pendentes e reconcilia a branch usando estritamente um **commit de merge com a `main`** (*fast-forward* na branch da proposta, jamais reescrevendo histórico com `rebase --force`), validando todas as regras de integridade, licenças e compilação antes de enviar. Se houver ambiguidade real entre duas edições humanas concorrentes, o robô não chuta: comenta a situação e marca a proposta como aguardando revisão humana.

Como o histórico da branch da proposta permanece linearmente descendente do commit enviado pelo colaborador, a sincronização remota que o Editor Aresta já possui realiza um *fast-forward* limpo quando o usuário reabre ou sincroniza o croqui — trazendo de volta o trabalho conciliado e atualizando `commit_base_sha`. Antes de espelhar o conteúdo remoto para o disco local, o editor verifica se o formato remoto é compatível com a sua versão embutida; se o robô já tiver migrado a proposta para um formato mais novo do que o aplicativo instalado, o editor aguarda a atualização do app em vez de sobrescrever a pasta local.

### Passo 4 — Contrato estável `[VALIDACAO_PR]` e monitor de release atrasada (24h)

Para eliminar de vez os alarmes falsos de incidente crítico em propostas comunitárias sem esconder falhas reais de infraestrutura, adotamos um contrato determinístico em duas camadas:

1. **Separação inequívoca entre recusa legítima e erro interno**: o validador de banco passa a retornar código de saída dedicado (`10`) para erros legítimos de conteúdo, licenças ou migração — separando-os do código `1` emitido pelo interpretador Python em exceções não tratadas (*Tracebacks*). Nos workflows de Pull Request (`aresta_db` e `aresta-climb/.github`), etapas de recusa esperada falham sob o prefixo estável **`[VALIDACAO_PR]`**, enquanto falhas internas ou de infraestrutura caem em **`[ERRO_INTERNO_CI]`** (ou em etapas padrão como checkout/dependências).
2. **Regra universal no Worker de alertas**: o `aresta-alertas-worker` em `aresta_backend` elimina 100% da lista fixa de nomes de etapas e ignora uma falha de workflow de PR somente quando **todas** as etapas falhas começam com `[VALIDACAO_PR]` (e não houve falha de inicialização ou timeout). Qualquer outra falha abre imediatamente um incidente `P0`.
3. **Monitor de atraso de release (24 horas)**: um novo workflow leve em `aresta_db` roda uma vez por dia — e também automaticamente sempre que `editor/core/version.py` muda na `main` (o que ocorre no corte de cada release) — comparando a maior migração da `main` com a da última tag `editor-v*`. Se houver divergência há mais de **24 horas** (medidas pela data do primeiro commit na `main` que introduziu a migração sem release), o workflow falha na `main` e o Worker de alertas dispara uma Issue de emergência `P0` no canal de incidentes de produção. Assim que a nova release do editor é cortada, o disparo automático em `version.py` fica verde em segundos e o Worker encerra a Issue `P0` automaticamente.

```mermaid
flowchart TD
    subgraph BOOT["1. Boot e Compatibilidade (aresta_db)"]
        S1["Sync Git: fetch raso de origin/main"] --> S2{"Formato na main > Editor?"}
        S2 -- "Não" --> S3["Usa origin/main normalmente"]
        S2 -- "Sim (transparente)" --> S4["Fetch raso da tag schema-vN"]
        S4 -- "Tag ausente" --> S5["Reporta ao Sentry + busca commit pai via API Commits"]
        S5 -- "Offline / erro" --> S6["Mantém base local compatível ou bloqueia novos croquis"]
    end

    subgraph EDIT["2. Abertura e Envio com Auto-Merge (aresta_db)"]
        E1["Abrir croqui: valida formato <= Editor (Fail-Fast)"] --> E2["Edição normal com commit_base_sha registrado"]
        E2 --> E3["Enviar / Atualizar: merge 3-way em memória (base, local, head)"]
        E3 -- "Sem conflito" --> E4["Commit sobre head atual + atualiza commit_base_sha"]
        E3 -- "Com conflito" --> E5["Descarta merge + commit sobre commit_base_sha"]
    end

    subgraph TRIAGE["3. Reconciliação Automática (6h)"]
        E5 --> T1["Triagem detecta PR edicao-* com conflito ou formato antigo"]
        T1 --> T2["Merge fast-forward com main + migração + validação"]
        T2 --> T3["Editor sincroniza PR de volta se formato <= Editor"]
    end

    subgraph OPS["4. CI, Tags e Alertas (aresta_db + aresta_backend + .github)"]
        M1["Push eleva migração na main -> cria tag schema-vN em HEAD^1"]
        V1["Validador PR: exit 10 -> [VALIDACAO_PR]; crash/infra -> [ERRO_INTERNO_CI]"]
        MON["Monitor 24h (1x/dia + push version.py): atraso > 24h -> falha na main"]
        V1 --> W["Worker de Alertas: 100% [VALIDACAO_PR] ignora; demais abrem P0"]
        MON --> W
    end
```

## 7. Alternativas Descartadas e Riscos

### Alternativas avaliadas e descartadas

- **Abrir Pull Requests em modo rascunho (*Draft PR*) no serviço `create-pr` e promovê-las via GraphQL**: descartada porque exigiria alterar o contrato OpenAPI de colaboração, manter lógica de promoção e rótulos no servidor e criar uma interface extra de explicação no editor. Ancorar a branch no `commit_base_sha` com validação estrita no GitHub entrega a mesma segurança com muito menos peças móveis.
- **Rejeitar envios de versões antigas no servidor com erro HTTP `426`**: descartada porque bloquearia a submissão de colaboradores voluntários que já investiram tempo editando, gerando risco real de perda de contribuições.
- **Usar a última tag de lançamento `editor-v*` em vez de tags `schema-v{N}`**: descartada porque a tag do aplicativo fica presa à data do lançamento do programa, ignorando semanas de melhorias legítimas nos croquis enviadas no mesmo formato antes da migração seguinte.
- **Exibir um banner técnico no editor durante a aprovação da Microsoft Store**: descartada porque o colaborador não pode agir enquanto a loja não libera a atualização; quando o pacote fica disponível, o aviso nativo de atualização já cumpre esse papel de forma acionável.
- **Resolver conflitos contra a `main` com diálogo binário no Editor ou com merge semântico Protobuf completo**: o diálogo binário induz o usuário a sobrescrever trabalho alheio ao escolher "Manter minha versão"; já um motor semântico completo para Protobuf e Markdown traria complexidade desproporcional frente ao *3-way tree merge* nativo aliado à triagem automática.
- **Usar `git rebase` com `push --force` no robô de triagem**: descartada porque reescreveria o histórico da branch da proposta, quebrando o *fast-forward* na sincronização de retorno do Editor Aresta.

### Principais riscos e mitigações

| Risco | Mitigação planejada |
| --- | --- |
| **Workflow de tag `schema-v{N}` falhar ou ser pulado em um merge atípico** | Plano B no Editor reporta erro explícito ao Sentry e descobre o commit pai via API de commits filtrada por `migracoes/`, além de o carregador manter bloqueio *Fail-Fast* contra formatos futuros. |
| **`fetch` de `commit_base_sha` antigo falhar em clone raso ou rascunho legado sem SHA** | Rascunhos sem `commit_base_sha` ou croquis novos usam o `head` compatível; falhas de rede no `fetch` do SHA reportam ao Sentry e interrompem o envio com erro claro em vez de sobrescrever silenciosamente a `main`. |
| **Robô de triagem resolver incorretamente um conflito ambíguo entre dois autores** | Regra estrita de conservação na skill de triagem: diante de conflito semântico ambíguo no mesmo campo/via, o robô não sobrescreve edições humanas e aplica `ia:aguardando-humano` com resumo claro. |
| **Sincronização de retorno no Editor baixar um formato migrado pelo robô para um app ainda antigo** | Trava explícita em `sincronizar_pr_remota` verifica `ultima_migracao` do commit remoto antes de espelhar para o disco local; se exceder a versão do editor, preserva o rascunho local até o app atualizar. |
| **Descompasso entre deploy de `aresta_backend` e renomeação dos steps nos workflows** | Sequenciamento controlado na implementação: primeiro atualizar os workflows adicionando `[VALIDACAO_PR]` (ou aceitar transição curta coordenada nos PRs) e validar imediatamente no Worker com testes determinísticos. |
