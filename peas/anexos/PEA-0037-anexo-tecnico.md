# PEA-0037 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0037](../PEA-0037-comunidade-aberta-odbl-dados-dinamicos.md) concentrando definições exatas de campos Protobuf, contratos OpenAPI, schema e triggers PostgreSQL, fluxo do módulo comunitário em `atualizar-dados-dinamicos`, adaptação do `SyncDinamicoService` no aplicativo e texto de licenciamento para geração dos OpenSpecs em `aresta_api`, `aresta_backend`, `aresta_app`, `aresta_db` e `arestaclimb.com`.
>
> **Dependência explícita:** assume a coluna `public.perfis.exclusao_agendada_em` e o fluxo de carência/purga introduzidos pela [PEA-0036](../PEA-0036-carencia-exclusao-conta-e-purga-total.md).

---

## 1. Contratos Canônicos em `aresta_api`

### 1.1 Evolução de `proto/dinamico.proto` (Dart, Python e TypeScript)

Respeitando o Princípio IX do `aresta_api` (enums encapsulados iniciando em `INDEFINIDO = 0`):

- **`TipoArtefatoDinamico.Enum`**:
  - `INDEFINIDO = 0`
  - `PREVISAO = 1`
  - `COMUNIDADE = 2` (novo; versões antigas do app ignoram automaticamente via filtro `tiposSuportados`).
- **Novos enums encapsulados**:
  - `TipoAscensaoComunidade.Enum`: `INDEFINIDO = 0`, `A_VISTA = 1`, `FLASH = 2`, `TRABALHADO = 3`, `TENTATIVA = 4`.
  - `CategoriaAlertaComunidade.Enum`: `INDEFINIDO = 0`, `FAUNA = 1`, `ROCHA_AGARRA_INSTAVEL = 2`, `PROTECAO_PRECARIA = 3`, `EXPOSICAO_E4_MAIS = 4`.
- **Nova mensagem `ComunidadePico`** (publicada em `v1/picos/{pico_id}/comunidade.binarypb` e espelho 1:1 `v1/picos/{pico_id}/comunidade.yaml`):
  - `pico_id` (`string`, NanoID 14c)
  - `gerado_em` (`string`, ISO-8601 UTC)
  - `escaladas` (`repeated ComunidadeEscalada`, ordenadas deterministicamente por `escalada_uid` para garantir estabilidade de hash SHA-256)
- **Mensagem `ComunidadeEscalada`**:
  - `escalada_uid` (`string`, NanoID 14c)
  - `votos_grau` (`repeated VotoGrauComunidade`, 1 entrada por `autor_id_publico` — voto mais recente — **sem nome nem avatar**)
  - `comentarios` (`repeated ComentarioComunidade`, ordenados cronologicamente do mais recente ao mais antigo)
  - `alertas_ativos` (`repeated AlertaAtivoComunidade`, somente episódios ativos, sem episódios encerrados)
- **Mensagem `VotoGrauComunidade`**:
  - `autor_id_publico` (`string`, NanoID 14c)
  - `delta_grau` (`int32`, `-2..+2`; usar presença explícita ou `optional int32` conforme `edition = "2023"` para distinguir `0` de ausente)
  - `grau_sugerido` (`optional int32`)
  - `tipo_ascensao` (`TipoAscensaoComunidade.Enum`)
  - `criado_em` (`string`, ISO-8601 UTC)
- **Mensagem `ComentarioComunidade`**:
  - `uid` (`string`, UUID da interação)
  - `autor_id_publico` (`string`, NanoID 14c)
  - `autor_nome_publico` (`string`, hidratado de `public.perfis.autor_nome_publico` atual)
  - `autor_avatar_url` (`string`, vazio quando nulo; hidratado de `public.perfis.avatar_url` atual)
  - `tipo_ascensao` (`TipoAscensaoComunidade.Enum`)
  - `texto` (`string`, `1..280` caracteres)
  - `criado_em` (`string`, ISO-8601 UTC)
- **Mensagem `AlertaAtivoComunidade`**:
  - `uid` (`string`, NanoID 14c do alerta principal)
  - `categoria` (`CategoriaAlertaComunidade.Enum`)
  - `detalhe` (`string`, até `100` caracteres; vazio quando ausente)
  - `autor_id_publico` (`string`, NanoID 14c)
  - `autor_nome_publico` (`string`, hidratado de `public.perfis.autor_nome_publico` atual)
  - `criado_em` (`string`, ISO-8601 UTC)
  - `confirmadores_uids` (`repeated string`, lista deduplicada e ordenada de `autor_id_publico` que abriram ou deram `+1`; `confirmacoes_ativas = confirmadores_uids.length`)

> **Nota sobre `edition = "2023"` e `delta_grau = 0`:** como `0` ("grau justo / confirmado") é um voto válido e distinto de ausente, `delta_grau` e `grau_sugerido` em `VotoGrauComunidade` DEVEM usar presença explícita (`features.field_presence = EXPLICIT`) ou campos `tem_delta_grau` / `tem_grau_sugerido` conforme suportado por `src/gerador_proto_ts.py` — validar paridade *round-trip* TS ↔ Dart ↔ Python.

### 1.2 Evolução de Contratos OpenAPI

- **`openapi/interacoes_comunidade.yaml`** (corte limpo):
  - Renomear rota `/rest/v1/fila_interacoes` → `/rest/v1/interacoes_comunidade`.
  - Renomear schema `LinhaFilaInteracaoPostgrest` → `LinhaInteracaoComunidadePostgrest` (e operações correspondentes).
  - Adicionar campo obrigatório `pico_id` (`string`, padrão `^[0-9A-Za-z]{14}$`).
  - Remover o campo `status` (`PENDENTE` / `PROCESSADO`).
  - Documentar `GET /rest/v1/interacoes_comunidade` como consulta autenticada restrita às próprias interações do autor (`Meus Alertas` e reconciliação de conta).
- **`openapi/clima_dinamico.yaml`** (mantendo compatibilidade de nome ou evoluindo de forma documentada no OpenSpec de `aresta_api`):
  - Adicionar `GET /v1/picos/{pico_id}/comunidade.binarypb` (`operationId: obter_comunidade_pico`, `application/x-protobuf`, `200`/`304`/`404`).
  - Adicionar `GET /LICENCA.txt` (`operationId: obter_licenca_dinamico`, `text/plain; charset=utf-8`).
- **`openapi/clima.yaml`**:
  - Renomear a rota e operação da Edge Function `/functions/v1/sincronizar-clima-picos` → `/functions/v1/atualizar-dados-dinamicos` (incluindo métricas do publicador comunitário na resposta JSON de resumo operacional).

---

## 2. Banco de Dados PostgreSQL e Migrations (`aresta_backend`)

### 2.1 Corte Limpo de `public.fila_interacoes` → `public.interacoes_comunidade`

> **Contexto de rollout:** como a funcionalidade comunitária ainda não foi lançada em produção (permanecendo restrita a ambiente de testes), o corte limpo abaixo (renomeação da tabela, `pico_id NOT NULL`, remoção de `status` e revogação de `SELECT` de `anon`) é aplicado diretamente sem janela de convivência com apps legados.

1. **Backfill único pré-`NOT NULL`**:
   - Adicionar `pico_id VARCHAR(14)` inicialmente anulável.
   - Executar script/etapa de backfill mapeando `escalada_uid -> pico_id` a partir do catálogo oficial publicado (`indice.binarypb` / croquis) para eventuais linhas reais já existentes em produção (ou remover linhas órfãs exclusivamente de teste sem correspondência no catálogo).
2. **Restrições e limpeza estrutural**:
   - `ALTER TABLE public.fila_interacoes RENAME TO interacoes_comunidade;`
   - `ALTER TABLE public.interacoes_comunidade ALTER COLUMN pico_id SET NOT NULL;`
   - `ALTER TABLE public.interacoes_comunidade ADD CONSTRAINT chk_interacoes_pico_id_nanoid CHECK (pico_id ~ '^[0-9A-Za-z]{14}$');`
   - Remover índices antigos dependentes de `status` (`idx_fila_pendentes`, `idx_fila_escalada_pendentes`, `idx_fila_autor_pendentes`, `idx_fila_confirmacao_positiva_unica_por_autor`) e remover `DROP COLUMN status`.
   - Criar novos índices limpos:
     - `idx_interacoes_pico ON public.interacoes_comunidade(pico_id, escalada_uid, criado_em)`
     - `idx_interacoes_escalada ON public.interacoes_comunidade(escalada_uid)`
     - `idx_interacoes_autor ON public.interacoes_comunidade(autor_id_publico, criado_em DESC)`
     - `CREATE UNIQUE INDEX idx_interacoes_confirmacao_positiva_unica_por_autor ON public.interacoes_comunidade(alerta_alvo_uid, autor_id_publico) WHERE tipo = 'CONFIRMACAO_ALERTA' AND alerta_ativo = true;`
   - Atualizar triggers existentes (`validar_contribuicao_unica_alerta`, `proteger_campos_imutaveis_interacoes` incluindo `pico_id` como imutável) e a RPC `public.purgar_conta_agendada` (`PEA-0036`) para referenciar `public.interacoes_comunidade` sem `status`.

### 2.2 Novas Políticas RLS (Fechamento de Leitura Pública no Banco)

- `REVOKE ALL ON public.interacoes_comunidade FROM anon;` (zero acesso de leitura/escrita para `anon` no PostgREST).
- `SELECT` para `authenticated`: permitido **exclusivamente** para linhas do próprio titular ativo (`EXISTS (SELECT 1 FROM public.perfis p WHERE p.user_id = auth.uid() AND p.autor_id_publico = interacoes_comunidade.autor_id_publico AND p.exclusao_agendada_em IS NULL)`), mais visibilidade de eventos de resolução (`alerta_ativo = false`) sobre alertas criados pelo próprio usuário caso necessário para `Meus Alertas` mostrar alertas encerrados por terceiros!
  - *Detalhe importante para `Meus Alertas`*: para que a Caderneta do usuário A saiba se um alerta criado por A foi marcado como resolvido por B (`alerta_ativo = false`), o `SELECT` autenticado de `interacoes_comunidade` pode permitir ler: **(a)** linhas cujo `autor_id_publico` é o do próprio titular, **OU (b)** linhas `tipo = 'CONFIRMACAO_ALERTA'` cujo `alerta_alvo_uid` pertence a um alerta criado pelo próprio titular (retornando apenas estado de confirmação/resolução sobre os alertas dele).
- `INSERT`, `UPDATE`, `DELETE` para `authenticated`: mesmas regras atuais de propriedade de `autor_id_publico`, acrescidas de `p.exclusao_agendada_em IS NULL` (alinhado à `PEA-0036`).

### 2.3 Fila Privada de Picos Alterados (`public.picos_comunidade_pendentes`)

```sql
CREATE TABLE IF NOT EXISTS public.picos_comunidade_pendentes (
    pico_id VARCHAR(14) PRIMARY KEY
        CONSTRAINT chk_picos_comunidade_pendentes_nanoid CHECK (pico_id ~ '^[0-9A-Za-z]{14}$'),
    marcado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

- RLS ativada sem políticas para `anon`/`authenticated`; `REVOKE ALL` de `PUBLIC, anon, authenticated`; `GRANT ALL` apenas para `service_role`.
- **Triggers que alimentam `picos_comunidade_pendentes`**:
  1. `AFTER INSERT OR UPDATE OR DELETE ON public.interacoes_comunidade`: insere `COALESCE(NEW.pico_id, OLD.pico_id)` com `ON CONFLICT (pico_id) DO UPDATE SET marcado_em = now()`.
  2. `AFTER UPDATE OF autor_nome_publico, avatar_url, exclusao_agendada_em ON public.perfis`: insere todos os `DISTINCT pico_id` de `public.interacoes_comunidade` pertencentes a `NEW.autor_id_publico`.
  3. Na função `public.purgar_conta_agendada(p_user_id)` (`PEA-0036`): antes de apagar/desvincular as interações, insere os `DISTINCT pico_id` tocados em `public.picos_comunidade_pendentes` (garantindo republicação/limpeza no R2 mesmo após a purga definitiva).
- Na primeira migração, popular `picos_comunidade_pendentes` com todos os `DISTINCT pico_id` já existentes em `public.interacoes_comunidade` para garantir a publicação inicial completa.

---

## 3. Orquestrador Unificado `atualizar-dados-dinamicos` (`aresta_backend`)

### 3.1 Renomeação Coordenada
- Renomear `supabase/functions/sincronizar-clima-picos/` → `supabase/functions/atualizar-dados-dinamicos/`.
- Atualizar `.github/workflows/deploy-functions.yml`, `.github/workflows/pr-code-validator.yml`, identificador de serviço Sentry (`supabase-atualizar-dados-dinamicos`) e monitor *Sentry Crons*.
- Migration de `pg_cron`: remover o agendamento antigo de `sincronizar-clima-picos` e criar o novo para `atualizar-dados-dinamicos` (`3-59/10 * * * *`); remover a função antiga no Supabase durante o deploy para impedir execução dupla.

### 3.2 Novo Módulo `publicador_comunidade_dinamico.ts`
- Executado no início do tick (após leitura de estado e **antes** das fontes climáticas pesadas como PARDIG), respeitando `GuardaOrcamentoExecucao` e limite de lote por tick (ex.: até `50` picos alterados por ciclo).
- Estender `PublicadorR2SigV4` (e `PublicadorR2Fake` + `publicador_r2_fake_test.ts`) com método `removerObjeto(chave: string)` (`DELETE` autenticado SigV4, aceitando `204`/`404` idempotente).
- **Algoritmo por `pico_id` pendente** (anotando `marcado_em_lido` antes da consulta para evitar corrida caso chegue nova escrita durante o tick):
  1. Consulta `public.interacoes_comunidade` do `pico_id` cruzando com `public.perfis` (`LEFT JOIN` permitindo `autor_id_publico = '00000000000000'` apenas para eventos técnicos de encerramento `alerta_ativo = false`, e filtrando `p.exclusao_agendada_em IS NULL` para todos os demais).
  2. Agrupa por `escalada_uid`, deduplica votos por autor (voto mais recente), ordena comentários, consolida episódios de alerta com a mesma semântica canônica de `_consolidarEpisodiosDeAlerta` descartando alertas encerrados, e hidrata `autor_nome_publico` / `autor_avatar_url` com os dados **atuais** de `public.perfis`.
  3. **Caso com interações visíveis (`escaladas.length > 0`)**:
     - Codifica `ComunidadePico` em `.binarypb` + espelho `.yaml` determinístico.
     - Calcula SHA-256 do `.binarypb`. Se diferente do hash persistido em `estado_orquestrador_clima`: publica `v1/picos/{pico_id}/comunidade.binarypb` e `v1/picos/{pico_id}/comunidade.yaml` no bucket `aresta-dinamico`.
     - Atualiza a entrada `TipoArtefatoDinamico.COMUNIDADE` no resumo daquele pico para compor `v1/indice.binarypb`.
  4. **Caso zerado (`escaladas.length === 0`)**:
     - Chama `removerObjeto("v1/picos/{pico_id}/comunidade.binarypb")` e `removerObjeto("v1/picos/{pico_id}/comunidade.yaml")` no R2.
     - Remove a entrada `COMUNIDADE` do resumo daquele pico em `estado_orquestrador_clima` e em `v1/indice.binarypb`.
  5. **Somente após publicar com sucesso `v1/indice.binarypb` e salvar `estado_orquestrador_clima`**: remove da fila `public.picos_comunidade_pendentes` apenas os registros cujo `marcado_em <= marcado_em_lido` (se chegou nova interação durante o tick, o pico permanece na fila para o próximo ciclo!).
- **Publicação de `LICENCA.txt`**: garante na inicialização/quando checksum mudar a publicação de `LICENCA.txt` (`Content-Type: text/plain; charset=utf-8`) na raiz do bucket `aresta-dinamico`.

---

## 4. Mudanças no Aplicativo (`aresta_app`)

- **`SyncDinamicoService`**:
  - Adicionar `TipoArtefatoDinamico_Enum.COMUNIDADE` em `tiposSuportados`.
  - Parametrizar o nome de arquivo por `TipoArtefatoDinamico_Enum` (removendo o fallback fixo para `previsao.binarypb`).
  - Ao sincronizar picos oficiais baixados: se um `picoId` possuir `<docs>/dinamico/picos/<picoId>/comunidade.binarypb` em disco mas o `ResumoDinamicoPico.arquivos` no índice atualizado **não** listar `COMUNIDADE`, remover atomicamente o arquivo local e limpar seu cache em RAM (respeitando a trava `_executarSerializadoPorPico`).
  - Novo método `obterComunidadePico(String picoId)` com cache em RAM indexado por SHA-256 + 4 camadas (RAM → offline → `temp_cache` → CDN `?v=<sha256>`), decodificando `ComunidadePico` em `Isolate.run` (Princípio IX — orçamento de meio frame). Se o índice já estiver carregado e o pico não listar `COMUNIDADE`, retornar `null`/vazio sem ler cache antigo.
- **`RepositorioInteracoesVia` e clientes de comunidade**:
  - Passar `picoId` obrigatório em `registrarAvaliacaoAscensao`, `reportarAlerta`, `confirmarAlerta`, `editarComentario`, `excluirComentario`, `editarAlerta`, `excluirAlerta` e `sincronizarEscalada` (e na `ViaPage` / `ItemFilaInteracao`).
  - Substituir toda leitura pública PostgREST por leitura de `SyncDinamicoService.obterComunidadePico(picoId)` + sobreposição determinística do *outbox* e mutações otimistas locais do próprio usuário (reconciliando/expirando otimismo quando `comunidade.geradoEm >= enviadoEm`).
  - Manter no cliente Supabase (`ClienteInteracoesComunidadeSupabase`) apenas escrita autenticada (`POST`/`PATCH`/`DELETE /rest/v1/interacoes_comunidade`) e leitura autenticada exclusiva do próprio autor (`GET /rest/v1/interacoes_comunidade`) para *"Meus Alertas"* na Caderneta.
  - **Alinhamento de UX com `PEA-0036`:** a tela `PaginaExcluirConta` e a Política de Privacidade adotam a formulação *"em até 30 minutos"* para a ocultação pública das contribuições, oferecendo margem confortável sobre o ciclo de republicação em borda de 10 minutos de `atualizar-dados-dinamicos`.

---

## 5. Licenciamento Explícito (`dinamico.arestaclimb.com/LICENCA.txt`, `aresta_db`, `arestaclimb.com`)

Estrutura obrigatória do arquivo público `https://dinamico.arestaclimb.com/LICENCA.txt` (espelhada em `aresta_db/LICENCAS_RESUMO.md`, `aresta_api` e portal `arestaclimb.com`):

1. **Dados Comunitários (`v1/picos/*/comunidade.binarypb` e `v1/picos/*/comunidade.yaml`)**:
   - Licenciados sob **Open Database License (ODbL) v1.0** (`https://opendatacommons.org/licenses/odbl/1-0/`).
   - Atribuição requerida: *"Contém dados comunitários do Aresta Climb (arestaclimb.com), disponibilizados sob licença ODbL 1.0."*
   - Nota de privacidade: os arquivos refletem o estado público vigente; contribuições de contas excluídas são removidas nas republicações periódicas.
2. **Dados Meteorológicos e Índice Global (`v1/picos/*/previsao.*` e `v1/indice.*`)**:
   - **Não** cobertos por ODbL 1.0; seguem integralmente as licenças e atribuições das fontes originais (ECMWF/Open-Meteo, MET Norway CC BY 4.0, CEMADEN, INMET, RainViewer, NASA FIRMS/INPE e Google DeepMind PARDIG).
