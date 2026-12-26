# PEA-0036 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0036](../PEA-0036-carencia-exclusao-conta-e-purga-total.md) concentrando contratos exatos, nomes de colunas SQL, políticas RLS, RPCs, rotas HTTP, segredos, comportamento por cliente e especificações das 3 camadas de *smoke tests* para geração dos OpenSpecs em `aresta_api`, `aresta_backend`, `aresta_app`, `fixalog`, `aresta_db` e `arestaclimb.com`.

---

## 1. Contratos Canônicos em `aresta_api`

### 1.1 Evolução de `openapi/perfil.yaml` (corte limpo)

- **Remoção em corte limpo**:
  - Remover `POST /rest/v1/rpc/excluir_minha_conta` (`operationId: excluir_minha_conta`) e todos os stubs gerados correspondentes em Dart, Python e TypeScript.
- **Novas rotas RPC**:
  - `POST /rest/v1/rpc/agendar_exclusao_minha_conta` (`operationId: agendar_exclusao_minha_conta`):
    - Requer JWT `authenticated`.
    - Resposta `200`: `RespostaAgendamentoExclusaoConta` com campo obrigatório `exclusao_agendada_em` (`string`, ISO-8601 UTC = `now() + interval '7 days'`).
  - `POST /rest/v1/rpc/cancelar_exclusao_minha_conta` (`operationId: cancelar_exclusao_minha_conta`):
    - Requer JWT `authenticated`.
    - Resposta `204`: carência limpa (`exclusao_agendada_em = NULL`), conta reativada.
- **Evolução do schema `LinhaPerfilPublico`**:
  - Adicionar campo opcional/anulável `exclusao_agendada_em`: `type: [string, "null"]` (ISO-8601 UTC; `null` quando conta ativa; somente-leitura para `authenticated` no PostgREST).
  - Adicionar campo opcional/anulável `idioma_preferido`: `type: [string, "null"]` (código BCP-47 curto ex.: `pt`, `en`, `es`, `de`, `nl`, `fr`, `ja`, `ar`, `it`).

### 1.2 Evolução de `openapi/midia_perfil.yaml`

- **Bloqueio de escrita durante carência** nas rotas de usuário existentes (`PUT /api/v1/perfil/midia/avatar.webp` e `DELETE /api/v1/perfil/midia`):
  - Documentar resposta `403` (`ErroMidiaPerfil` com código semântico `CONTA_EXCLUSAO_AGENDADA`) quando `public.perfis.exclusao_agendada_em IS NOT NULL`.
- **Novas rotas administrativas (consumidas exclusivamente por `aresta_backend`)**:
  - `DELETE /api/v1/admin/perfil/{autor_id_publico}/midia` (`operationId: remover_midia_perfil_admin`):
    - Autenticação via cabeçalho `Authorization: Bearer <ARESTA_ADMIN_MIDIA_TOKEN>` (comparação em tempo constante).
    - Valida `autor_id_publico` contra `^[0-9A-Za-z]{14}$` (Fail-Fast `400` se inválido; jamais permite traversal ou prefixo fora de `perfil/{autor_id_publico}/`).
    - Lista e apaga todos os objetos sob o prefixo `perfil/{autor_id_publico}/` no bucket `aresta-serving` (`SERVING_BUCKET`), retornando `200` com `RespostaRemocaoMidiaPerfil` (idempotente quando já não há objetos).
  - `GET /api/v1/admin/perfil/saude` (`operationId: verificar_saude_admin_midia_perfil`):
    - Autenticação via mesmo token administrativo (`401`/`403` quando inválido).
    - Operação estritamente somente-leitura para o smoke test pós-deploy confirmar disponibilidade do Worker e validade do segredo compartilhado sem gravar nem apagar objetos.

### 1.3 Geração de Bindings

Regenerar e validar paridade completa nos 3 alvos (`dart`, `python`, `ts`) via gerador canônico de `aresta_api` + atualizar submódulo `aresta_api` nos repositórios consumidores.

---

## 2. Banco de Dados PostgreSQL e Migrations (`aresta_backend`)

### 2.1 Evolução de `public.perfis`

```sql
ALTER TABLE public.perfis
    ADD COLUMN IF NOT EXISTS exclusao_agendada_em TIMESTAMPTZ,
    ADD COLUMN IF NOT EXISTS idioma_preferido VARCHAR(10);
```

- **Constraint de `idioma_preferido`**:
  - `chk_perfis_idioma_preferido_valido`: `CHECK (idioma_preferido IS NULL OR idioma_preferido ~ '^[a-z]{2}(-[A-Za-z0-9]{2,8})?$')`.
- **Índice parcial para o cron diário**:
  - `CREATE INDEX IF NOT EXISTS idx_perfis_exclusao_agendada ON public.perfis(exclusao_agendada_em) WHERE exclusao_agendada_em IS NOT NULL;`
- **Proteção contra adulteração direta de `exclusao_agendada_em` via PostgREST**:
  - Trigger `BEFORE INSERT OR UPDATE ON public.perfis` (`proteger_coluna_exclusao_agendada_em`):
    - Se `current_user NOT IN ('service_role', 'postgres')` (e não estiver dentro de contexto autorizado das RPCs `SECURITY DEFINER`, ex.: `current_setting('aresta.permitir_alterar_exclusao', true) = 'true'`):
      - Em `INSERT`: exige `NEW.exclusao_agendada_em IS NULL`.
      - Em `UPDATE`: exige `NEW.exclusao_agendada_em IS NOT DISTINCT FROM OLD.exclusao_agendada_em`; caso contrário `RAISE EXCEPTION ... USING ERRCODE = '42501'`.

### 2.2 Políticas RLS durante a Carência (`exclusao_agendada_em IS NOT NULL`)

- **`public.perfis`**:
  - `SELECT`: permitido para o próprio titular (`auth.uid() = user_id`), inclusive durante a carência (necessário para o portão bloqueante ler `exclusao_agendada_em`).
  - `INSERT` / `UPDATE` / `DELETE`: permitido apenas quando `auth.uid() = user_id AND exclusao_agendada_em IS NULL`.
- **`public.cadenas`**:
  - `SELECT`, `INSERT`, `UPDATE`, `DELETE`: exige `auth.uid() = user_id` e `EXISTS (SELECT 1 FROM public.perfis p WHERE p.user_id = auth.uid() AND p.exclusao_agendada_em IS NULL)`.
- **`public.fila_interacoes`** (evoluída na PEA subsequente para `public.interacoes_comunidade`):
  - **Leitura (`SELECT` para `anon, authenticated`) — ocultação imediata e reversível**:
    - Oculta todas as linhas cujo autor esteja em carência, preservando apenas o evento técnico de encerramento de alerta de terceiro (`tipo = 'CONFIRMACAO_ALERTA' AND alerta_ativo = false`) para não ressuscitar alertas resolvidos:
    - Condição conceitual:
      - `tipo = 'CONFIRMACAO_ALERTA' AND alerta_ativo = false`
      - **OU** `NOT EXISTS (SELECT 1 FROM public.perfis p WHERE p.autor_id_publico = fila_interacoes.autor_id_publico AND p.exclusao_agendada_em IS NOT NULL)`.
    - Nota de performance: `public.perfis(autor_id_publico)` já possui índice `UNIQUE` (`B-Tree`), tornando a checagem `O(log N)` sem full scan.
  - **Escrita (`INSERT`, `UPDATE`, `DELETE` para `authenticated`)**:
    - Exige vínculo com `public.perfis` **e** `p.exclusao_agendada_em IS NULL`.

### 2.3 Funções RPC

1. **Remoção em corte limpo**: `DROP FUNCTION IF EXISTS public.excluir_minha_conta();`
2. **`public.agendar_exclusao_minha_conta() RETURNS TIMESTAMPTZ`** (`SECURITY DEFINER`, `SET search_path = public, auth`):
   - Exige `auth.uid() IS NOT NULL` (`42501` se nulo).
   - Define `SET LOCAL aresta.permitir_alterar_exclusao = 'true'`.
   - Atualiza `public.perfis SET exclusao_agendada_em = COALESCE(exclusao_agendada_em, now() + interval '7 days') WHERE user_id = auth.uid() RETURNING exclusao_agendada_em` (idempotente se já agendada, preservando o prazo original).
   - Se nenhuma linha for atualizada (usuário sem perfil cadastrado em `public.perfis`): lança exceção clara (`P0002` — Fail-Fast).
   - `REVOKE ALL` de `PUBLIC, anon`; `GRANT EXECUTE` para `authenticated, service_role`.
3. **`public.cancelar_exclusao_minha_conta() RETURNS VOID`** (`SECURITY DEFINER`, `SET search_path = public, auth`):
   - Exige `auth.uid() IS NOT NULL`.
   - Define `SET LOCAL aresta.permitir_alterar_exclusao = 'true'`.
   - Executa `UPDATE public.perfis SET exclusao_agendada_em = NULL WHERE user_id = auth.uid()` (atua no estado atual — funciona normalmente enquanto o cron diário não tiver purgado a conta).
   - `REVOKE ALL` de `PUBLIC, anon`; `GRANT EXECUTE` para `authenticated, service_role`.
4. **`public.purgar_conta_agendada(p_user_id UUID) RETURNS BOOLEAN`** (`SECURITY DEFINER`, `SET search_path = public, auth, storage`, restrita exclusivamente a `service_role`):
   - Bloqueia a linha com `SELECT autor_id_publico, exclusao_agendada_em FROM public.perfis WHERE user_id = p_user_id FOR UPDATE`.
   - Se não existir ou `exclusao_agendada_em IS NULL OR exclusao_agendada_em > now()`: retorna `FALSE` (usuário cancelou antes do lock — sem efeito colateral!).
   - Coleta todos os `alerta_alvo_uid` criados por esse `autor_id_publico` (`tipo = 'ALERTA_SEGURANCA'`).
   - Remove todas as `CONFIRMACAO_ALERTA` (inclusive de terceiros) cujo `alerta_alvo_uid` pertença aos alertas criados por esse autor.
   - **Desvincula** exclusivamente os eventos técnicos `tipo = 'CONFIRMACAO_ALERTA' AND alerta_ativo = false` feitos pelo autor excluído em alertas de **terceiros**:
     - `UPDATE public.fila_interacoes SET autor_id_publico = '00000000000000', autor_nome_publico = 'Sistema', autor_avatar_url = NULL WHERE autor_id_publico = v_autor_id AND tipo = 'CONFIRMACAO_ALERTA' AND alerta_ativo = false;`
   - Remove **100% das demais linhas** de `public.fila_interacoes` com `autor_id_publico = v_autor_id` (`VOTO_GRAU`, `COMENTARIO`, `ALERTA_SEGURANCA`, `CONFIRMACAO_ALERTA` com `alerta_ativo = true`).
   - Limpa eventuais objetos residuais do bucket legado `storage.objects` (`bucket_id = 'avatars'`).
   - Executa `DELETE FROM auth.users WHERE id = p_user_id` (cascateando `public.perfis` e `public.cadenas`).
   - Retorna `TRUE`.
   - `REVOKE ALL` de `PUBLIC, anon, authenticated`; `GRANT EXECUTE` apenas para `service_role`.

---

## 3. Worker Cloudflare R2 (`aresta_backend/cloudflare/app-links`)

- Em `servico_midia_perfil_r2.ts`:
  - `VerificadorPerfilSupabaseHttp` passa a consultar `?select=autor_id_publico,exclusao_agendada_em&limit=1` e retorna estado explícito de conta bloqueada quando `exclusao_agendada_em != null`, fazendo `PUT /api/v1/perfil/midia/avatar.webp` e `DELETE /api/v1/perfil/midia` responderem `403`.
  - Novo manipulador para `DELETE /api/v1/admin/perfil/{autor_id_publico}/midia` e `GET /api/v1/admin/perfil/saude`:
    - Exige secret `ARESTA_ADMIN_MIDIA_TOKEN` configurado no Worker (Fail-Fast `500` + relato Sentry se ausente em produção).
    - Validação de token em tempo constante (`crypto.subtle` HMAC/XOR fixo).
    - Validação estrita de `autor_id_publico` via `validarAutorIdPublico()` de `aresta_api`.
    - Apaga todos os objetos sob `construirPrefixoR2MidiaPerfil(autorIdPublico)` (`perfil/{autor_id_publico}/`), paginando `list({ prefix, cursor })` caso haja múltiplos arquivos.

---

## 4. Edge Function `processar-exclusoes-agendadas` e Resend (`aresta_backend`)

- **Agendamento `pg_cron`**: 1 vez ao dia às `04:15 UTC` (`15 4 * * *`), fora da janela de ticks múltiplos de 10 minutos (`3-59/10`) e antes do fechamento do Data Lake climático (`08:00–12:00 UTC`).
- **Observabilidade**: check-in de início/sucesso/erro via `sentry_crons.ts` e captura de exceções via `relator_sentry.ts`.
- **Segredos exigidos (Fail-Fast na inicialização se ausentes)**:
  - `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`
  - `ARESTA_ADMIN_MIDIA_URL` (padrão via contrato `aresta_api`), `ARESTA_ADMIN_MIDIA_TOKEN`
  - `RESEND_API_KEY` (chave dedicada no Resend com permissão mínima *Sending access* apenas para `arestaclimb.com`, separada da chave SMTP do Supabase Auth)
- **Modo dry-run / somente-leitura** (`?modo=saude` ou `dry_run: true`, autenticado com `service_role` / segredo de cron):
  - Valida presença de todos os segredos, testa `GET /api/v1/admin/perfil/saude` no Worker R2, testa consulta somente-leitura das colunas `exclusao_agendada_em` e `idioma_preferido` em `public.perfis` e retorna resumo estruturado sem modificar nenhuma linha nem enviar e-mail.
- **Fluxo real por conta vencida** (`SELECT user_id, autor_id_publico, autor_nome_publico, idioma_preferido FROM public.perfis WHERE exclusao_agendada_em <= now() ORDER BY exclusao_agendada_em ASC LIMIT 100`):
  1. Consulta `auth.admin.getUserById(user_id)` para obter `email` em memória.
  2. Chama `DELETE /api/v1/admin/perfil/{autor_id_publico}/midia` com `ARESTA_ADMIN_MIDIA_TOKEN`.
     - Em erro de rede/HTTP `!= 200`: reporta no Sentry, registra conta como `adiada_erro_r2` e **continua o lote sem chamar `purgar_conta_agendada`** (tenta novamente no próximo ciclo diário).
  3. Chama `RPC purgar_conta_agendada(p_user_id)`.
     - Se retornar `false`: usuário cancelou concorrentemente → registra `cancelada_antes_purga` e pula e-mail.
  4. Envia e-mail via `POST https://api.resend.com/emails`:
     - `from`: `Aresta Climb <conta@arestaclimb.com>`
     - `reply_to`: `contato@arestaclimb.com`
     - `to`: `[email]` (compatível com `@privaterelay.appleid.com` graças ao domínio `arestaclimb.com` verificado no Apple Developer Portal)
     - Templates localizados nos **9 idiomas oficiais da `PEA-0023`** (`pt`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar` — incluindo atributo `dir="rtl"` no HTML para Árabe `ar`), selecionados pelo prefixo de `idioma_preferido` (fallback: `pt` quando `idioma_preferido` for nulo; `en` apenas quando vier um código fora dos 9 idiomas suportados).
     - Até 2 retentativas rápidas com backoff (`500 ms`, `1500 ms`) em `429`/`5xx`; falha definitiva reportada ao Sentry sem persistir o e-mail em lugar nenhum e sem interromper as demais contas do lote.

---

## 5. Mudanças nos Aplicativos Clientes e Portal Web

### 5.1 `aresta_app` (Flutter)
- **`PerfilEscalador` e `ArmazenamentoLocalCaderneta`**: persistir `exclusaoAgendadaEm` (`DateTime?` UTC) e sincronizar `idioma_preferido` (derivado do idioma ativo do app) no login, reconciliação e troca de idioma.
- **`ClienteSupabaseAutenticacao` e `ServicoAutenticacao`**:
  - Substituir `excluirConta()` por `agendarExclusaoConta()` (chama `POST /rest/v1/rpc/agendar_exclusao_minha_conta`, depois `POST /auth/v1/logout?scope=global`, e limpa **apenas dados da conta**: tokens, perfil, caderneta local e fila offline de interações — **jamais tocando em `<docs>/downloads/` nem `<docs>/dinamico/`**).
  - Adicionar `cancelarExclusaoConta()` (chama `POST /rest/v1/rpc/cancelar_exclusao_minha_conta`, limpa `exclusaoAgendadaEm` local e dispara sincronização da caderneta).
  - `encerrarSessao()` limpa apenas sessão/estado de conta local, preservando croquis offline.
- **UI**:
  - Atualizar `PaginaExcluirConta` (e os 9 dicionários `i18n` do app) com a explicação clara do prazo de 7 dias, ocultação das contribuições **"em até 30 minutos"** (margem sobre o ciclo de propagação em borda R2 de 10 minutos da proposta seguinte), esclarecimento de contribuições públicas no GitHub (**ODbL 1.0** e **MPL 2.0**) e confirmação por e-mail após o prazo.
  - Criar `PaginaContaExclusaoAgendada` montada como portão bloqueante na raiz da árvore de navegação sempre que `perfil.estaAutenticado && perfil.exclusaoAgendadaEm != null` (persiste ao reiniciar mesmo offline; botão **Cancelar exclusão** exige rede com mensagem clara offline; botão **Sair da conta** funciona também offline).

### 5.2 `fixalog` (Flutter)
- Atualizar `AutenticacaoNuvemService` e `SessaoUsuarioNuvem` (persistência local segura) para ler/gravar `exclusao_agendada_em` e sincronizar `idioma_preferido` com `public.perfis`.
- Adicionar `TelaContaExclusaoAgendada` como portão bloqueante na raiz do app quando a sessão tiver `exclusao_agendada_em != null` (botão **Cancelar exclusão** chamando `cancelar_exclusao_minha_conta` + botão **Sair da conta** limpando somente credenciais de nuvem, **preservando intactos os relatórios locais**).
- Cobrir serviço e tela com testes unitários e de widget (TDD, 100% cobertura comportamental).

### 5.3 `aresta_db` — Editor Aresta Desktop (Python / PySide6)
- Atualizar `editor/core/cliente_auth_supabase.py` (e seu fake testado) para ler `exclusao_agendada_em`, sincronizar `idioma_preferido` e chamar `cancelar_exclusao_minha_conta`.
- Adicionar portão bloqueante na janela principal do Editor quando autenticado com `exclusao_agendada_em != null`, oferecendo **Cancelar exclusão** (online) e **Sair da conta** (offline ou online, removendo apenas tokens/sessão e **preservando intactos todos os picos/croquis editados localmente no workspace**).
- Cobrir com testes `pytest` / `pytest-qt` usando o fake determinístico de autenticação.

### 5.4 `arestaclimb.com` (Política de Privacidade)
- Atualizar `public/docs/politica-de-privacidade.md` (e respectivas traduções) com:
  - Carência de 7 dias com ocultação reversível das contribuições em até 30 minutos (margem sobre a camada de cache dinâmico);
  - Purga definitiva após 7 dias de conta, caderneta, foto R2 e todas as interações comunitárias no app (diferenciando explicitamente contribuições públicas enviadas ao GitHub sob **ODbL 1.0** e **MPL 2.0**);
  - Envio de e-mail final de confirmação;
  - Inclusão do **Resend** (`https://resend.com/legal/privacy-policy`) na lista *Serviços de Terceiros*.

---

## 6. Especificação das 3 Camadas de Smoke Tests

| Camada | Onde executa | Ambiente / Isolamento | Cenários obrigatórios verificados |
|---|---|---|---|
| **1. Presubmit Backend** | `aresta_backend` (`pr-code-validator.yml`) | Supabase/Postgres efêmero em Docker (todas as migrations aplicadas) + micro-servidores HTTP locais simulando Worker R2 e API do Resend | (a) `agendar_exclusao_minha_conta` define `+7 dias` e impede alteração manual de `exclusao_agendada_em` via PostgREST; (b) RLS bloqueia escrita em `perfis`/`cadenas`/`fila_interacoes` e oculta votos/comentários/alertas/`+1`s imediatamente mantendo `alerta_ativo = false` de terceiro efetivo; (c) `cancelar_exclusao_minha_conta` restaura acesso e visibilidade; (d) re-agendamento vencido + execução de `processar-exclusoes-agendadas` chama Worker R2 com API token, purga 100% das contribuições do usuário + confirmações sobre alertas dele, desvincula `alerta_ativo = false` em alerta de terceiro, apaga `auth.users` em cascata e dispara e-mail no idioma correto ao mock Resend; (e) falha simulada 500 no Worker R2 adia somente aquela conta sem apagar `auth.users`. |
| **2. Pós-deploy Backend** | `aresta_backend` (`deploy-functions.yml`) | Produção em modo **estritamente somente-leitura / dry-run** (zero escrita em banco, zero remoção R2, zero e-mail real) | Invoca `processar-exclusoes-agendadas` em modo saúde validando HTTP 200, segredos configurados (`RESEND_API_KEY`, `ARESTA_ADMIN_MIDIA_TOKEN`), resposta 200 de `GET /api/v1/admin/perfil/saude` no Worker R2 e presença das colunas/RPCs no esquema. |
| **3. Pós-build App** | `aresta_app` (`ExecutorJornadaSmoke` + `ServidorSmokeCi`) | Build real do aplicativo contra micro-servidor HTTP local determinístico (`ServidorSmokeCi`) | (a) Abrir *Dados e Privacidade* → `PaginaExcluirConta` → checkbox + digitar nome → confirmar chama `agendar_exclusao_minha_conta` + `logout?scope=global`, limpa conta local e preserva croquis offline; (b) fazer re-login com perfil em carência exibe imediatamente o portão bloqueante com data prevista; (c) fechar e reabrir (remontar a árvore raiz do app) mantém o portão bloqueante ativo; (d) clicar em **Cancelar exclusão** envia `cancelar_exclusao_minha_conta`, sai do portão bloqueante e restaura o acesso normal ao app e caderneta. |
