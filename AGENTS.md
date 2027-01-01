# Princípios de Engenharia Aresta (`aresta_api`)

Para garantir que o nosso código e schemas, sejam eles escritos por humanos ou por agentes autônomos de IA (como Google Antigravity e OPSX), se mantenham coesos, testáveis, sustentáveis e simples, adotamos onze princípios basilares e inegociáveis.

Estes princípios devem guiar toda e qualquer nova implementação, evolução de schema Protobuf, revisão ou refatoração no repositório.

## I. Tudo em Português
Todo o repositório deve **OBRIGATORIAMENTE** ser em português brasileiro. Isso inclui, mas não se limita a: documentação, especificações, mensagens, campos e opções de schemas `.proto`, comentários de código, docstrings, nomes de módulos, classes, funções, métodos e variáveis.
*Exceções:* Nomes de bibliotecas de terceiros, palavras-chave da linguagem/Protobuf e termos técnicos consolidados do ecossistema.

## II. Modularidade e Desacoplamento (Library-First)
Toda funcionalidade DEVE começar e ser estruturada como uma biblioteca ou módulo independente.
- As bibliotecas e validadores em `core/` devem ser autossuficientes, testáveis de forma isolada e claramente documentados.
- Evite criar arquivos ou pacotes que sirvam apenas para fins puramente organizacionais; cada módulo separado deve ter um propósito funcional claro e uma interface pública coesa.
- Não misture regras de negócios ou validações de schema em scripts monolíticos acoplados.

## III. Testes Orientados a Comportamento e Espelhamento 1:1
Os testes devem validar **o que** o código e os contratos fazem (comportamento e invariantes de schema), e nunca **como** foram implementados internamente.
- **Espelhamento 1:1 Obrigatório**: QUALQUER arquivo `.py` de produção DEVE possuir um arquivo `_test.py` correspondente no mesmo diretório (e alterações nos contratos `.proto` devem ser validadas por suítes de contrato/serialização). Se decidimos separar código em um arquivo próprio, ele possui por definição uma interface pública que deve ser testada.
- **Um Teste por Comportamento (Behavior-Driven Testing)**: Cada função de teste deve verificar um único comportamento, regra de validação ou contrato de serialização observável através da API pública (seguindo a estrutura *Dado/Quando/Então* ou *Preparar/Agir/Verificar*).
- **Proibição de Change-Detector Tests**: É estritamente proibido escrever testes acoplados à implementação interna (inspecionar atributos privados, verificar a sequência de chamadas de funções auxiliares internas ou verificar apenas `hasattr` estáticos sem exercitar a serialização/comportamento real). Uma refatoração interna que preserve o contrato público nunca deve quebrar os testes.

## IV. 100% de Cobertura Comportamental e TDD (Red-Green-Refactor)
O Desenvolvimento Orientado a Testes (Test-Driven Development) e a cobertura integral são **obrigatórios** e inegociáveis.
- **Ciclo Red-Green-Refactor**: Os testes DEVEM ser escritos e vistos falhar (*Red*) antes do início de qualquer implementação de código ou evolução de schema (*Green*), seguidos de refatoração (*Refactor*).
- **100% de Unit Test Coverage via Comportamento**: Qualquer alteração submetida deve manter 100% de cobertura de testes atingida exclusivamente exercitando comportamentos reais pela interface pública.
- **Resolução de Cobertura pelo Design**: Se uma linha ou ramificação (`if/else`, `try/except`) não puder ser alcançada por um teste de comportamento público, **o defeito está no código de produção** (código morto, validação defensiva redundante ou acoplamento direto de I/O). A solução obrigatória é simplificar o código de produção ou remover a ramificação inalcançável — sendo proibido usar mocks internos ou chamar métodos privados para forçar cobertura artificial.

## V. Fidelidade de Produção, Anti-Mocking e Testes de Integração em Primeiro Lugar
A suíte de testes deve ser representativa do comportamento real do sistema em produção.
- **Testes de Integração em Primeiro Lugar**: Priorize testar as fronteiras e os contratos de serialização/compilação entre os componentes antes de descer para detalhes isolados.
- **Proibição de Mocks para Código Interno**: É proibido usar `unittest.mock`, `MagicMock`, `patch` ou `monkeypatch` para isolar classes, mensagens Protobuf, descritores ou bibliotecas internas do próprio projeto. Use sempre mensagens Protobuf reais compiladas e sistema de arquivos temporário real (`tmp_path`).
- **Bibliotecas `test-only` de Fakes Determinísticos**: Para fronteiras externas (rede, execução de ferramentas externas ou armazenamento), devem ser utilizadas **bibliotecas `test-only` de Fakes determinísticos** em memória (configuráveis inclusive para simular falhas determinísticas), evitando reimplementar stubs ad-hoc em cada arquivo de teste.
- **Fakes Também São Bibliotecas Testadas**: Toda biblioteca de Fake (`*_fake.py`) é uma biblioteca de primeira classe e DEVE obrigatoriamente possuir seu próprio arquivo de teste espelhado (`*_fake_test.py`) garantindo que o Fake cumpre fielmente o contrato real.

## VI. Simplicidade, Anti-Abstração e Documentação Contínua
O código e os schemas DEVEM ser simples, declarativos, bem documentados e fáceis de compreender.
- Evite abstrações prematuras e códigos "espertos" (complexidade desnecessária). Siga a regra de ouro: *"Melhor um pouco de duplicação do que a abstração errada."*
- Pratique o DRY (Don't Repeat Yourself) de forma prudente: extraia apenas o que for óbvio e simples para reutilização clara.
- Mantenha docstrings e comentários nos arquivos `.proto` explicando *o porquê* (intenção e invariantes) e atualize o `README.md` e documentos de design sempre que evoluir os contratos.

## VII. Inegociabilidade Perante Código Legado (Regra do Escoteiro)
A existência de código ou testes legados no repositório que ainda não sigam integralmente estes padrões **NÃO é desculpa nem precedente** para violá-los.
- Agentes autônomos e desenvolvedores estão proibidos de imitar antipadrões presentes em arquivos vizinhos (como uso de `MagicMock`/`patch`, *change-detector tests* baseados apenas em `hasattr` ou identificadores em inglês).
- Sempre que tocar em um arquivo ou módulo existente que viole este `AGENTS.md`, você DEVE refatorar o trecho e os testes afetados para que passem a seguir integralmente estes princípios.

## VIII. Fail-Fast, Proibição de Fallbacks Silenciosos e Observabilidade Obrigatória no Sentry
O código DEVE operar por padrão sob a filosofia **Fail-Fast** (falhar cedo, de forma ruidosa e explícita), realizar **cortes limpos** ao evoluir contratos, schemas e arquiteturas e reportar anomalias ao **Sentry**.
- **Proibição de Fallbacks Legados por Padrão**: Quando um contrato, schema, formato de arquivo ou fluxo arquitetural for substituído, o caminho antigo DEVE ser integralmente removido na mesma alteração (migrando os dados existentes de uma só vez quando necessário). Por padrão, é proibido manter parâmetros opcionais legados, leitura dupla (*dual-read*) de formatos obsoletos ou ramificações de retrocompatibilidade.
- **Proibição de Degradação Silenciosa e Engolimento de Erros**: É proibido usar blocos `try/except` genéricos que engulam exceções (`pass`, retorno de valores vazios/padrão mágicos) ou `except ImportError` para mascarar dependências ausentes ou acoplamento indevido entre módulos. Se uma pré-condição, dependência ou invariante falhar, o sistema DEVE lançar uma exceção clara imediatamente para que a falha seja capturada nos testes, no CI ou no Sentry.
- **Observabilidade Obrigatória no Sentry**: Toda funcionalidade nova ou refatorada no ecossistema (validadores, pipelines, serviços serverless ou clientes consumidores dos contratos) DEVE reportar explicitamente ao Sentry comportamentos inesperados, quebras de contrato/invariante e falhas operacionais definitivas, sendo proibido esconder erros apenas em logs de console ou campos de banco não monitorados. Mesmo quando uma contingência explícita (*escape hatch*) for autorizada, sua ativação por falha externa DEVE ser reportada ao Sentry (com deduplicação por transição de queda e batimento espaçado em tarefas periódicas).
- **Exceção Explícita (*Escape Hatch*)**: Fallbacks (sejam de compatibilidade ou dentro da lógica de negócios) e degradações graciosas **SÓ** podem ser implementados quando **explicitamente solicitados pelo usuário** para um caso específico. Agentes autônomos jamais devem introduzir fallbacks por iniciativa própria; na dúvida se um cenário exige fallback ou erro explícito, o padrão é falhar explicitamente ou perguntar ao usuário.
- **Honestidade de Relato (Fail-Fast na Comunicação)**: Seja estritamente honesto em respostas, descrições de PR, diagnósticos e revisões: destaque com proeminência qualquer falha conhecida, lacuna de teste, verificação não executada ou pendente, efeito colateral fora do escopo ou dado ausente/parcial — nunca os omita nem minimize para aparentar sucesso. Trate *"testes passaram"* como fato restrito ao que foi exercitado, jamais como prova absoluta de ausência de defeitos.

## IX. Design e Evolução de Schemas Protobuf
Os arquivos `.proto` definem o contrato canônico de dados entre todos os sistemas do ecossistema Aresta (`aresta_db`, `aresta_app`, `aresta_backend`) e devem seguir estritamente as seguintes regras:
- **Encapsulamento de Enums**: Todo novo enum deve ser chamado `Enum` e ser encapsulado por uma mensagem dedicada com o nome semântico do enum (contendo apenas o `Enum`). Isso garante o escopo adequado sem necessidade de prefixos redundantes nos valores.
- **Valor Padrão de Enums**: Todo enum deve obrigatoriamente iniciar com `INDEFINIDO = 0;`.
- **Encapsulamento de Oneofs**: Todo novo `oneof` deve ser encapsulado em uma mensagem dedicada contendo a anotação `(aresta.mensagem_formato_na_ui) = ONEOF_CONTEUDO;` na mensagem envoltória.
- **Unicidade de Conteúdo Markdown**: Cada mensagem do `croqui.proto` pode possuir no máximo um campo marcado com a opção `[(aresta.conteudo_markdown) = true]`.
- **Geração Sincronizada de Stubs**: Qualquer alteração nos arquivos `.proto` deve ser acompanhada pela execução de `python build.py` para atualizar os artefatos gerados de forma determinística.

## X. Governança de Propostas de Melhoria do Aresta (PMAs)
Nenhuma nova funcionalidade ou evolução de contratos compartilhados (`proto/`, `sql/`, `openapi/`) pode ser iniciada sem uma **Proposta de Melhoria do Aresta (`PMA-NNNN`)** previamente aprovada e integrada na branch `main` em `pmas/` (sem campo `Status` de exceção como `Rascunho` ou `Rejeitada`):
- Utilize `/explorar-pma` (seguido de `/grill-me`) para amadurecer a proposta considerando todos os repositórios do ecossistema, e `/propor-pma` para abrir o Pull Request numerado em `pmas/` (junto com o Anexo Técnico obrigatório em `pmas/anexos/`).
- **Revisão Humana Obrigatória em `pmas/`**: PRs que alteram `aresta_api/pmas/` possuem bloqueio intencional de auto-aprovação via `/approve` / `/aprovar` (`caminhos_bloqueados: "pmas/"` + `CODEOWNERS`) e exigem revisão cruzada humana — agentes jamais devem tentar acionar `/approve` em PRs de PMA.
- Alterações na branch `main` ocorrem exclusivamente via Pull Request (sem `git push` direto na `main`). Correções de bugs internos nos geradores/validadores dispensam PMA, devendo declarar isso no template do Pull Request.

## XI. Fronteiras de Repositório e Contratos Canônicos Obrigatórios em `aresta_api`
Toda comunicação entre processos ou repositórios do ecossistema Aresta e todo schema compartilhado DEVEM obrigatoriamente ser implementados, validados e documentados neste repositório (`aresta_api`):
- **Zero Comunicação Entre Processos Sem Contrato**: nenhuma rota HTTP, Edge Function, Cloudflare Worker, WebSocket, payload binário na CDN ou superfície de tabelas/RPCs/Storage/Auth (PostgREST / Supabase Auth) consumida por clientes pode existir sem especificação formal em `proto/`, `sql/` ou `openapi/`.
- **Consumo Direto dos Artefatos Gerados (Zero Duplicação Manual)**: os repositórios consumidores (`aresta_app`, `aresta_backend`, `aresta_db`, `fixalog`) DEVEM importar diretamente as constantes de servidor/rota, tipos e serializadores compilados em `{proto,sql,openapi}/generated/`, sendo proibido recriar DTOs JSON, decodificadores Protobuf ou URLs de endpoints manualmente.
- **Confinamento de `.proto`, `.sql` e Infraestrutura de Servidor**: 100% dos arquivos `.proto` vivem em `aresta_api/proto/`; `aresta_api/sql/` concentra os esquemas SQLite/Cloudflare D1 compartilhados entre processos; e diretórios `supabase/` e `cloudflare/`, migrations PostgreSQL/RLS/RPCs e regras `powersync` vivem **exclusivamente** no repositório `aresta_backend`.

---
> **Nota para Agentes Autônomos**: Vocês estão estritamente obrigados a considerar este documento como diretriz de mais alta prioridade ao planejar arquitetura, evoluir schemas `.proto`, sugerir refatorações ou implementar novas rotinas. Seja rigorosamente honesto em todas as suas respostas e relatórios: jamais oculte ou suavize limitações, etapas incompletas, chamadas pendentes ou contraevidências para entregar uma narrativa de sucesso.
