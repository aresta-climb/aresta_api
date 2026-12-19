# PEA-0027 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0027](../PEA-0027-agente-ia-embutido-editor-acp.md) concentrando contratos exatos, arquitetura de módulos Python/Qt, mensagens do protocolo ACP, matriz de permissões, empacotamento multiplataforma e estratégia de testes com Fakes determinísticos destinados à geração dos OpenSpecs em `aresta_db`.

---

## 1. Fronteiras e Contratos Canônicos (`aresta_api`)

- **Contratos `aresta_api`**: nenhum arquivo em `proto/`, `sql/` ou `openapi/` é criado ou modificado.
- **Zero infraestrutura de backend**: nenhum diretório `supabase/` ou `cloudflare/` é criado em `aresta_db` nem há alteração em `aresta_backend`.
- **Protocolos utilizados localmente no Editor (`aresta_db`)**:
  - **ACP (*Agent Client Protocol*)**: JSON-RPC 2.0 sobre `stdio` usando o SDK Python oficial `agent-client-protocol` (`spawn_agent_process` e modelos tipados Pydantic), adicionado ao grupo `editor` do `pyproject.toml`.
  - **ACP Registry**: consumo somente-leitura via `httpx` de `https://cdn.agentclientprotocol.com/registry/v1/latest/registry.json` (com cache local e detecção local independente da rede).
  - **MCP (*Model Context Protocol*)**: reutilização integral do `ServidorMCP` existente (`editor/mcp/servidor.py`) e do catálogo unificado (`editor/mcp/registro_ferramentas.py`), preservando 100% do diálogo externo (`DialogoConexaoMcp`) e da `SessaoEditorHeadless`.

---

## 2. Arquitetura Modular Library-First (`editor/ia/`)

Todos os novos módulos de domínio residem em `editor/ia/`, 100% em português brasileiro, tipados sob `mypy --strict`, com espelhamento 1:1 `*_test.py` e Fakes determinísticos de primeira classe (`*_fake.py` + `*_fake_test.py`):

### 2.1 `editor/ia/catalogo_acp.py` (+ `registro_acp_fake.py` / `registro_acp_fake_test.py`)

Responsável por descobrir, validar e instalar agentes ACP sem duplicação de lógica na UI:

- **Consumo do ACP Registry**:
  - Lê `https://cdn.agentclientprotocol.com/registry/v1/latest/registry.json` com timeout explícito, salva cache local em `<dir_dados_editor>/agentes/registry_cache.json` e retorna erro explícito de offline/rede quando não houver rede nem cache válido (nunca inventando entradas).
  - Destaca `antigravity-acp` (*Google Antigravity*) como recomendado; expõe demais agentes do catálogo em lista secundária e permite cadastro de agente customizado (`comando`, `args`).
- **Detecção automática local multiplataforma**:
  - Busca executáveis conhecidos (`agy`, `claude`, `claude-agent-acp`, `codex`, `codex-acp`, `gemini`, `opencode`, `cursor`, `npx`, `uvx`) no `PATH` e em diretórios padrão por SO (necessário sobretudo em apps macOS lançados pelo Finder e instalações por usuário no Windows):
    - **Windows**: `%LOCALAPPDATA%\agy\bin\agy.exe`, `%USERPROFILE%\.local\bin`, `%APPDATA%\npm`, `%LOCALAPPDATA%\Programs`.
    - **macOS**: `~/.local/bin`, `/opt/homebrew/bin`, `/usr/local/bin`.
    - **Linux nativo**: `~/.local/bin`, `/usr/local/bin`.
    - **Linux Flatpak** (`Path("/.flatpak-info").exists()`): **não** tenta escapar do sandbox via `flatpak-spawn --host`; opera estritamente sobre binários instalados dentro de `$XDG_DATA_HOME/agentes/` (mantendo o manifesto `editor/flatpak/com.arestaclimb.Editor.yaml` sem `--talk-name=org.freedesktop.Flatpak`).
  - Reaproveita binário local já instalado quando presente antes de sugerir download.
- **Download e verificação de integridade (`binary`)**:
  - Mapeia `(sys.platform, platform.machine())` para a chave exata do Registry (`windows-x86_64`, `windows-aarch64`, `darwin-aarch64`, `darwin-x86_64`, `linux-x86_64`, `linux-aarch64`).
  - Baixa o artefato para arquivo temporário em `<dir_dados_editor>/agentes/_tmp/`, calcula **SHA-256** e compara com `sha256` declarado no manifesto antes de extrair ou mover.
  - Em divergência de hash, remove o arquivo temporário, lança exceção clara (*Fail-Fast*) e reporta ao Sentry.
  - Extração de `.zip` e `.tar.gz` com validação estrita anti-*path traversal* (`Path.resolve().is_relative_to(destino)`), atribuindo permissão executável (`0o755`) em POSIX.

### 2.2 `editor/ia/politica_permissoes_acp.py` (+ teste 1:1)

Política determinística *fail-closed* para todas as requisições `session/request_permission`:

| Origem / Ferramenta solicitada | Decisão automática | Justificativa |
| --- | --- | --- |
| `call_mcp_tool` cujo `ServerName` pertence ao servidor `editor-aresta` da sessão (exceto ações irreversíveis) | **Permitir** (`allow_once`) | Mutação controlada via `DespachanteQt` e reversível no `QUndoStack` (`Ctrl+Z`). |
| Ferramenta somente-leitura de busca web (ex.: `search_web`) | **Permitir** (`allow_once`) | Necessária para enriquecer metadados geográficos faltantes em PDFs (skill `separar_croqui_pdf_em_partes`). |
| `aresta_criar_pull_request` (ação externa irreversível no GitHub) | **Solicitar confirmação na UI do chat** | Impede publicação no GitHub sem revisão e aprovação explícita do colaborador. |
| `run_command`, `write_file`, `edit_file`, ferramentas de browser, outros servidores MCP não registrados pelo Editor ou qualquer ferramenta desconhecida | **Negar automaticamente** (`reject_once` / `deny`) | Impede acesso a terminal, arquivos fora dos anexos e integrações externas não autorizadas. |

Complementos obrigatórios de contenção:
- Em `initialize`, declarar sempre `clientCapabilities = {"fs": {"readTextFile": False, "writeTextFile": False}, "terminal": False}`.
- Jamais passar `--dangerously-skip-permissions` ou modos `auto`/`accept-edits`; manter modo `default`.
- **`cwd` isolado por sessão**: criado em diretório temporário exclusivo da sessão (`<temp>/aresta_acp_<id_sessao>/`). Ao anexar PDF, imagem ou GPX no chat, o Editor copia o arquivo para essa pasta isolada e informa apenas o caminho/anexo ali contido; o diretório temporário é removido ao encerrar a sessão/janela.

### 2.3 `editor/ia/cliente_acp.py` (+ `servidor_acp_fake.py` / `servidor_acp_fake_test.py`)

Cliente assíncrono em thread dedicada (`QThread` hospedando um `asyncio.AbstractEventLoop` próprio, sem nunca bloquear a thread principal do Qt acima de `8 ms`):

- **Ciclo de vida e aquecimento**:
  - Usa `spawn_agent_process(...)` do SDK `agent-client-protocol`.
  - Inicia em paralelo ao boot da aplicação quando houver agente ACP configurado nas preferências do usuário.
  - Encerramento cooperativo (`session/cancel` → `terminate` → `kill` após timeout curto) ao fechar a janela ou trocar de agente.
- **Handshake e negociação MCP**:
  - Envia `initialize` (`protocolVersion: 1`) e inspeciona `agentCapabilities`:
    - `mcpCapabilities.http == True` (validado ao vivo em `agy.exe acp` v1.6.1): injeta `{"type": "http", "name": "editor-aresta", "url": f"http://127.0.0.1:{porta}/mcp", "headers": []}` em `session/new`.
    - `mcpCapabilities.http` ausente/falso: injeta entrada `stdio` invocando o próprio executável do Editor com `--mcp-bridge` (ou `sys.executable -m editor.mcp.bridge` em modo desenvolvimento).
  - Detecta `_meta.antigravity.systemPrompt.append` (quando presente) ou instrução inicial de sessão para vincular o agente exclusivamente ao `id_croqui` da janela ativa e orientar o uso de `aresta_listar_skills` / `aresta_ler_skill`.
  - Lê `authMethods` (`oauth-personal`, etc.): se `session/new` ou `initialize` indicar autenticação ausente/expirada, emite sinal explícito para a UI oferecer o botão de login (acionando fluxo oficial `authenticate` / `--login` do agente, abrindo o navegador para *"Continuar com Google"*).
- **Streaming, multimodalidade e controle**:
  - Traduz notificações `session/update` em sinais Qt coalescidos (`texto_recebido`, `pensamento_recebido`, `ferramenta_atualizada`, `uso_contexto_atualizado`, `confirmacao_requerida`, `turno_concluido`, `erro_ocorrido`).
  - Suporta anexos multimodais em `session/prompt` respeitando `promptCapabilities` (`image`, `embeddedContext`, `resource_link` para PDF/GPX na pasta isolada).
  - Expõe `selecionar_modelo(model_id)` quando `availableModels` for informado no `session/new`.
  - Expõe `cancelar_turno()` enviando notificação `session/cancel`.

### 2.4 `editor/ia/gerenciador_agente_ia.py` (+ teste 1:1)

Orquestração de sessões e integração com o estado do Editor:

- **Multi-janela e sessões independentes**:
  - Cada `JanelaPrincipal` possui sua própria sessão ACP vinculada ao `id_croqui` aberto (impedindo cruzamento de edições entre dois croquis abertos simultaneamente).
  - **`PublishDialog` (Commit/PR)**: abre uma sessão ACP descartável independente sobre o processo aquecido (sem interromper nem poluir o chat principal), envia resumo compacto do `git diff` (`ServicoSubmissao`) + descrições recentes do `GerenciadorHistorico`, solicita JSON/texto estruturado `{titulo, descricao}` e encerra a sessão ao concluir.
  - **Handoff da `TelaDeCarregamento` → `JanelaPrincipal`**: ao acionar *"Criar croqui com IA / a partir de PDF"* na Tela de Abertura, inicia sessão vinculada ao `ServidorMCP` da tela inicial (com `aresta_criar_novo_croqui` ativo). Quando o agente cria/abre o croqui e a `JanelaPrincipal` é instanciada, a referência da sessão ACP ativa e seu transcript em memória são transferidos para o `PainelAgenteIa` da nova janela sem reiniciar a conversa.
- **Convivência com `QUndoStack` (`editor/core/historico.py`) e Salvamento**:
  - Ao iniciar um turno de chat, registra `indice_inicio_turno = historico.obter_pilha().index()` e contabiliza quantos comandos foram empilhados pelo servidor MCP durante o turno.
  - Editor permanece livre para edição humana durante a execução (sem `beginMacro` longo aberto).
  - Ao clicar em **"Desfazer ações deste turno"** ou **"Desfazer alterações parciais"** (após `session/cancel`): se todos os comandos desde `indice_inicio_turno` forem exclusivos daquele turno (sem edição manual intercalada posterior), desfaz até `indice_inicio_turno`; caso tenha havido edição manual intercalada, avisa claramente o usuário antes de desfazer até aquele ponto.
  - Durante salvamento do croqui, reutiliza o mecanismo de retenção segura já presente em `editor/views/gerenciador_tarefas_background.py` para evitar corrida entre mutações MCP e escrita em disco.

---

## 3. Pontos de Integração na UI e no Empacotamento (`aresta_db`)

### 3.1 Interface Gráfica Qt Nativa (sem `QtWebEngine`)

Mantém dependência exclusivamente em `pyside6-essentials` (respeitando `BASEAPP_REMOVE_WEBENGINE: "1"` no Flatpak):

- **`editor/views/painel_agente_ia.py`**:
  - Painel lateral direito retrátil na `JanelaPrincipal` (aberto por padrão no primeiro uso; preferência `painel_agente_visivel` persistida nas configurações do usuário).
  - **Estado desconectado**: cartão central explicativo com botão principal para conectar/instalar o **Google Antigravity** (ou usar o local detectado), lista secundária expansível dos demais agentes do ACP Registry + comando customizado, e acesso no cabeçalho ao diálogo legado `DialogoConexaoMcp` (*"Conectar Agente Externo (MCP)..."*).
  - **Estado conectado**: área de mensagens com Markdown seguro (Qt nativo), cartões colapsáveis de chamadas de ferramenta em andamento, card inline de aprovação/recusa quando `aresta_criar_pull_request` for solicitado, botão **"Desfazer ações deste turno"** / **"Desfazer alterações parciais"**, área de entrada com drag-and-drop/botão de anexo (PDF, imagens, GPX), seletor de modelo (`availableModels`), indicador de uso de contexto (`usage_update`), botão **"Nova conversa"** e botão **"Parar"**.
  - **Estados explícitos de erro/offline**: banners claros para *sem internet*, *sessão/login expirado* (com botão *"Entrar novamente"*), *processo encerrado inesperadamente* (com botão *"Reiniciar agente"*) e *erro de download/SHA-256*.
- **`editor/legacy_views/area_principal.py`**:
  - Substitui o botão isolado `Conectar Agente de IA (MCP)...` na toolbar por um único botão alternável **`Agente IA`** (abrindo/fechando `PainelAgenteIa`); mantém `DialogoConexaoMcp` acessível pelo menu de configurações do painel e no menu avançado.
- **`editor/legacy_views/tela_de_carregamento.py`**:
  - Adiciona botão/fluxo **"Criar croqui com IA / a partir de PDF"** integrando seleção de PDF (opcional) + chat conectado ao `ServidorMCP` da tela de abertura + *handoff* da sessão para a `JanelaPrincipal`.
- **`coleta_de_betas/curadoria/painel_curadoria.py`**:
  - Adiciona botão **"Avaliar Betas com IA"** (habilitado quando há candidatos em `betas_nao_scorados`): abre o `PainelAgenteIa` (se fechado) e dispara o prompt orientado pela skill `avaliar_betas_croqui` para o usuário acompanhar ao vivo; se não houver agente conectado, abre o painel no estado de convite para conectar.
- **`editor/views/publish_dialog.py` e `editor/controllers/publish_controller.py`**:
  - Adiciona botão sob demanda **"Gerar com IA"** ao lado dos campos de título e descrição (visível/ativo quando há agente ACP disponível, ou levando ao guia de conexão); preenche `edit_titulo` e `edit_descricao` com resposta da sessão ACP descartável mantendo o diálogo responsivo.

### 3.2 Empacotamento Multiplataforma, `--mcp-bridge` e Skills

- **Flag `--mcp-bridge` (`editor/main.py` + `editor/mcp/bridge.py`)**:
  - Ao iniciar com `--mcp-bridge` (antes de instanciar `QApplication` ou janela), executa diretamente o laço `stdio ↔ HTTP` de `editor.mcp.bridge` apontando para a porta ativa do servidor MCP local — permitindo que agentes ACP `stdio`-only operem nos executáveis congelados (PyInstaller Windows/macOS e Flatpak) sem Python externo.
- **Empacotamento das skills de domínio (`editor/build.py`, `editor/flatpak/com.arestaclimb.Editor.yaml`, `editor/mcp/ferramentas_conhecimento.py`)**:
  - Inclui exclusivamente as skills de croqui (`.agents/skills/{separar_croqui_pdf_em_partes,converter_parte_croqui_para_markdown,preencher_croqui_yaml,mapa_extrair_pontos_de_interesse,mapa_corrigir_pontos_de_interesse,coletar_betas_croqui,avaliar_betas_croqui}/`) nos pacotes PyInstaller (Windows/macOS) e Flatpak (Linux).
  - Atualiza a resolução de `diretorio_skills` em `editor/mcp/ferramentas_conhecimento.py` para localizar a pasta empacotada tanto em desenvolvimento quanto sob `sys._MEIPASS` / `/app/share/...`.
- **Flatpak (`editor/flatpak/com.arestaclimb.Editor.yaml`)**:
  - Não adiciona `--talk-name=org.freedesktop.Flatpak`; adiciona `agent-client-protocol` às dependências Python geradas a partir do grupo `editor` do `pyproject.toml`.

---

## 4. Observabilidade no Sentry e Privacidade (`editor/core/telemetria.py`)

Toda falha operacional relevante é reportada explicitamente ao Sentry (proibido silenciar em `print`/`logger.warning` ou engolir exceções):
- **Eventos reportados**: erro no handshake ACP (`initialize` / `session/new`), crash inesperado do subprocesso (código de saída + nome do agente, sem stderr sensível), divergência de hash SHA-256 no download do Registry, falha de extração de arquivo, timeout de resposta ou cancelamento travado, e exceção no despacho de ferramenta MCP iniciada via ACP.
- **Sanitização obrigatória**: nenhum conteúdo de prompt do usuário, resposta do modelo, snippet de texto do PDF, token de sessão ou caminho completo contendo nome de usuário do SO pode ser anexado a eventos ou breadcrumbs do Sentry.

---

## 5. Estratégia de Testes (TDD, 100% de Cobertura e Fakes) e Ondas de Entrega

Seguindo integralmente o `AGENTS.md` de `aresta_db` (proibido `unittest.mock`/`MagicMock`/`patch` para código interno; 100% de cobertura comportamental com espelhamento 1:1):

- **Bibliotecas de Fakes determinísticos (`test-only`)**:
  - `editor/ia/registro_acp_fake.py` (+ `registro_acp_fake_test.py`): simula respostas do ACP Registry, downloads de binários válidos/corrompidos (erro de SHA-256), falhas de rede/offline e descoberta de executáveis locais.
  - `editor/ia/servidor_acp_fake.py` (+ `servidor_acp_fake_test.py`): implementa um servidor ACP JSON-RPC real em memória/`stdio` que simula `initialize` (HTTP vs. `stdio`-only), `authMethods`/erro de login expirado, `session/new` (`availableModels`), streaming de `session/update`, chamadas MCP reais contra um `ServidorMCP` local em memória, pedidos `session/request_permission` (permitidos, bloqueados e de confirmação) e `session/cancel`.

- **Sugestão de divisão em 3 ondas de OpenSpec em `aresta_db` (após aprovação desta PEA)**:
  1. **Onda 1 — Fundação ACP, Registry, Segurança e Empacotamento**: `catalogo_acp`, `politica_permissoes_acp`, `cliente_acp`, `--mcp-bridge`, empacotamento das skills de domínio, Fakes e testes de integração ponta a ponta com `ServidorMCP`.
  2. **Onda 2 — Painel Lateral de Chat e Aquecimento Paralelo**: `PainelAgenteIa`, integração na `JanelaPrincipal` (toolbar única, preferência persistida, aquecimento paralelo no boot), anexos isolados, seletor de modelo, confirmação de `aresta_criar_pull_request`, botão de desfazer turno e cancelamento cooperativo.
  3. **Onda 3 — Fluxos Integrados**: fluxo *"Criar croqui com IA / a partir de PDF"* na `TelaDeCarregamento` com *handoff* de sessão, botão *"Avaliar Betas com IA"* no `PainelCuradoria` e botão *"Gerar com IA"* sob demanda no `PublishDialog`.
