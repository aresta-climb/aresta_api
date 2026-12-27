# PEA-0058 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0058](../PEA-0058-backups-automaticos-pqc-google-drive.md) detalhando a especificação dos 5 alvos de backup, os comandos e flags exatos (`pg_dump`, D1, `zstd`, `age`), o layout de pastas e manifestos no Google Drive, as credenciais isoladas, a política de supply-chain no CI, os testes E2E, o runbook de restauração por camada, o script de purga emergencial e o checklist de conformidade legal em `arestaclimb.com`.

---

## 1. Pré-Requisito Arquitetural e Bibliotecas Compartilhadas (`aresta_backend`)

- **Pré-requisito:** aprovação e integração da [PEA-0057](https://github.com/aresta-climb/aresta_api/pull/57) (criação do bucket R2 dedicado `aresta-perfil` em `perfil.arestaclimb.com`), garantindo que `aresta-serving` permaneça 100% reconstruível via GitHub e fora do escopo de backup.
- **Promoção para `scripts/compartilhado/` (reuso sem duplicação, zero compartilhamento de credenciais):**
  - Promover `scripts/datalake/cliente_google_drive.ts` (e `_fake.ts`, `_test.ts`, `_fake_test.ts`) e `scripts/datalake/cliente_r2_s3_datalake.ts` (renomeando/generalizando para `cliente_r2_s3.ts` mantendo `Accept-Encoding: identity` para preservar bytes brutos) para `scripts/compartilhado/`.
  - Estender `InterfaceClienteGoogleDrive` e `ClienteGoogleDriveOAuth` (e seu Fake fiel testado com 100% de cobertura) com os novos métodos necessários ao backup:
    - `listarArquivosEmPasta(pastaPaiId: string): Promise<MetadadosArquivoDrive[]>` (paginado com `pageToken`, `trashed = false`);
    - `baixarArquivo(fileId: string): Promise<Uint8Array>` (`GET /drive/v3/files/{id}?alt=media` com `AbortSignal.timeout`);
    - `moverArquivo(fileId: string, pastaOrigemId: string, pastaDestinoId: string): Promise<void>` (`PATCH /drive/v3/files/{id}?addParents=...&removeParents=...`);
    - `excluirArquivoDefinitivamente(fileId: string): Promise<void>` (`DELETE /drive/v3/files/{id}` — exclusão permanente sem enviar para a Lixeira do Google Drive).
  - Reaproveitar `configurar_oauth_google_drive.ts` parametrizado pelo nome da pasta raiz (`--pasta aresta-backups`) para gerar o `GOOGLE_DRIVE_BACKUP_REFRESH_TOKEN` e o `GOOGLE_DRIVE_BACKUP_PASTA_RAIZ_ID` a partir do **Client ID OAuth exclusivo de backups**.

---

## 2. Especificação dos 5 Alvos de Backup

### 2.1 Alvo 1 — Supabase PostgreSQL (`supabase_postgres`)

- **Conexão:** Session Pooler IPv4 do Supabase (`aws-1-sa-east-1.pooler.supabase.com:5432`, compatível com `ubuntu-latest` no GitHub Actions que não possui IPv6).
- **Comando de extração:**
  ```bash
  pg_dump \
    --format=custom \
    --compress=0 \
    --no-owner \
    --no-privileges \
    --schema=public \
    --schema=auth \
    --schema=storage \
    --schema=supabase_migrations \
    --file=supabase_pg.dump \
    "$SUPABASE_DB_POOLER_URL"
  ```
  - **Exclusões intencionais:** schemas internos gerenciados (`extensions`, `pgsodium`, `vault`, `realtime`, `pgbouncer`, `cron`, `net`) ficam fora do dump para não colidir com extensões gerenciadas do Supabase nem vazar segredos de infraestrutura do Vault.
  - **Cobertura automática:** inclui `auth.users`, `auth.identities`, `public.perfis`, `public.cadenas`, `public.interacoes_comunidade`, `public.pontos_calibracao_privados`, `public.estado_celulas_clima`, `public.historico_chuva_picos`, `public.feedback_diagnosticos`, `public.sugestoes_branches`, `public.papeis_painel`, `public.autores_croquis_painel`, `public.auditoria_painel_acesso` (`PEA-0044`), metadados `storage.buckets`/`storage.objects` e histórico de migrações.
- **Validação local obrigatória antes de criptografar:**
  - Arquivo não vazio (`tamanho > 0`);
  - `pg_restore --list supabase_pg.dump` retorna exit code `0` contendo entradas esperadas dos schemas `public` e `auth` (ex.: `TABLE DATA public perfis` e `TABLE DATA auth users`).
- **Empacotamento e destino:** `zstd -3` → `age` PQC (`-r` para cada chave pública em `BACKUP_AGE_PUBLIC_KEYS`) → `aresta-backups/snapshots/supabase_postgres/supabase_pg_AAAA-MM-DD.dump.zst.age` + verificação de `sha256Checksum` no Google Drive.
- **Rotação:** manter snapshots dos últimos **30 dias**, aplicando `DELETE` definitivo apenas para arquivos com `data_utc < hojeUtc - 30 dias` **e** respeitando o **piso mínimo de 7 snapshots íntegros** (`totalSnapshotsValidos > 7`).

### 2.2 Alvo 2 — Cloudflare D1 (`cloudflare_d1` — `aresta-catalogo`)

- **Extração:** via API oficial de exportação do Cloudflare D1 (`POST /accounts/{account_id}/d1/database/{database_id}/export` com polling até `status = "complete"` e download da URL assinada temporária, usando token dedicado `CLOUDFLARE_BACKUP_D1_API_TOKEN` com escopo restrito).
- **Validação local obrigatória antes de criptografar:**
  - Arquivo SQL não vazio;
  - Carga de verificação em banco `:memory:` via `sqlite3` local confirmando sintaxe íntegra e presença das tabelas canônicas (`chaves_usuario_fixalog`, `laudos_fixalog`, `versoes_laudo_fixalog`, `deltas_catalogo`).
- **Empacotamento e destino:** `zstd -3` → `age` PQC → `aresta-backups/snapshots/cloudflare_d1/d1_aresta_catalogo_AAAA-MM-DD.sql.zst.age` + verificação de `sha256Checksum`.
- **Rotação:** idêntica ao Alvo 1 (**30 dias**, `DELETE` definitivo, piso mínimo de **7 snapshots íntegros**).

### 2.3 Alvos 3, 4 e 5 — Armazenamentos de Objetos (Sync Incremental + Quarentena 30d)

| Alvo | Origem | Credencial de leitura | Política na remoção da origem | Limiar de alerta Sentry |
| :--- | :--- | :--- | :--- | :--- |
| **`r2_aresta_perfil`** | Bucket R2 `aresta-perfil` | Token R2 dedicado **somente-leitura** (`aresta-perfil` + `fixalog-laudos`) | Move `.age` removido ou substituído para `_quarentena/AAAA-MM-DD/`; `DELETE` definitivo após 30 dias (LGPD / `PEA-0036`) | Alerta `warning` se `removidos > 10` **ou** `removidos / ativosAnteriores > 0.10` no dia |
| **`r2_fixalog_laudos`** | Bucket R2 `fixalog-laudos` | Mesmo token R2 **somente-leitura** | Espelho permanente; qualquer remoção move para `_quarentena/AAAA-MM-DD/`; `DELETE` definitivo após 30 dias | **Alerta imediato (`warning`) para `removidos >= 1`** |
| **`supabase_storage_feedback`** | Supabase Storage bucket `feedback_anexos` | Chave moderna `sb_secret_*` resolvida via Management API (`SUPABASE_ACCESS_TOKEN` + `SUPABASE_PROJECT_ID`, sem JWT legado) | Espelho permanente; qualquer remoção move para `_quarentena/AAAA-MM-DD/`; `DELETE` definitivo após 30 dias | **Alerta imediato (`warning`) para `removidos >= 1`** |

- **Trava *Fail-Fast* contra listagem vazia:** se `objetosAtuais.length === 0` enquanto o manifesto anterior possuía `ativos > 0`, o alvo aborta imediatamente sem mover nenhum objeto para quarentena e reporta erro crítico ao Sentry.
- **Formato do objeto no Drive:** cada objeto novo ou alterado (`etag`/`updated_at`/`size` divergente do manifesto) é baixado (`Accept-Encoding: identity`), tem seu `sha256_origem` calculado, é criptografado com `age` PQC e enviado para `aresta-backups/objetos/{alvo}/ativos/{sha256_chave}.age` (nome plano evitando explosão de subpastas no Google Drive), com verificação obrigatória de `sha256Checksum` do `.age` devolvido pela API do Drive.

---

## 3. Layout no Google Drive e Schema do Manifesto Técnico (Sem PII)

```text
aresta-backups/
├── snapshots/
│   ├── supabase_postgres/
│   │   └── supabase_pg_AAAA-MM-DD.dump.zst.age
│   └── cloudflare_d1/
│       └── d1_aresta_catalogo_AAAA-MM-DD.sql.zst.age
└── objetos/
    ├── r2_aresta_perfil/
    │   ├── manifesto.json
    │   ├── ativos/
    │   └── _quarentena/AAAA-MM-DD/
    ├── r2_fixalog_laudos/
    │   ├── manifesto.json
    │   ├── ativos/
    │   └── _quarentena/AAAA-MM-DD/
    └── supabase_storage_feedback/
        ├── manifesto.json
        ├── ativos/
        └── _quarentena/AAAA-MM-DD/
```

### Schema de `manifesto.json` (`versao_schema: 1`, zero PII)

```json
{
  "versao_schema": 1,
  "alvo": "r2_fixalog_laudos",
  "atualizado_em": "2026-12-28T05:04:12Z",
  "ativos": {
    "laudos/abc123/v1.epub": {
      "drive_file_id": "1AbCdEf...",
      "nome_arquivo_drive": "9f86d081...age",
      "etag_origem": "\"abc...\"",
      "tamanho_origem_bytes": 1842900,
      "sha256_origem": "e3b0c442...",
      "sha256_age": "4f2a9c11...",
      "enviado_em": "2026-12-28T05:03:55Z"
    }
  },
  "quarentena": [
    {
      "chave_origem": "laudos/xyz789/v1.epub",
      "drive_file_id": "1XyZ...",
      "nome_arquivo_drive": "3b1c...age",
      "sha256_origem": "...",
      "sha256_age": "...",
      "quarentena_em": "2026-12-28",
      "motivo": "removido_na_origem"
    }
  ]
}
```

- **Atualização segura do manifesto:** `manifesto.json` só é enviado/atualizado no Drive **após** o upload e a confirmação de `sha256Checksum` de todos os novos arquivos `.age` daquele alvo (e o `manifesto.json` também valida `sha256Checksum` na gravação).

---

## 4. Criptografia `age` PQC, Workflow GitHub Actions e Supply-Chain

### 4.1 Chaves `age` Pós-Quânticas (`X-Wing`: `ML-KEM-768` + `X25519`)

- Versão mínima exigida: **`age >= 1.3.0`** (ou `1.4.0+`, onde PQC híbrido é padrão).
- Geração local (nunca no CI): `age-keygen -pq -o chave-backup-aresta-pq.txt`.
- Secret `BACKUP_AGE_PUBLIC_KEYS` no GitHub Actions: aceita 1 ou mais chaves públicas `age1pq1...` (uma por linha, ignorando linhas vazias/comentários `#`), validadas por regex estrita `^age1pq1[a-z0-9]+$` (Fail-Fast se houver chave clássica não-PQC ou secret vazio!).

### 4.2 Workflow `.github/workflows/backup-diario-google-drive.yml`

- **Gatilhos:** `schedule: [{ cron: "0 5 * * *" }]` e `workflow_dispatch` (com input `dry_run` booleano, padrão `false`).
- **Permissões mínimas:** `permissions: { contents: read }`.
- **Concorrência:** `group: backup-diario-google-drive`, `cancel-in-progress: false`.
- **Supply-Chain obrigatório:**
  - Todas as GitHub Actions pinadas por **commit SHA completo de 40 caracteres** (ex.: `actions/checkout`, `denoland/setup-deno`).
  - Download do tarball oficial do `age` verificado por **`SHA-256` pinado** antes de extrair e executar; `postgresql-client-17`, `zstd` e `sqlite3` instalados dos repositórios oficiais assinados do Ubuntu.
- **Secrets dedicados (100% isolados da `PEA-0040`):**
  - `GOOGLE_DRIVE_BACKUP_CLIENT_ID`, `GOOGLE_DRIVE_BACKUP_CLIENT_SECRET`, `GOOGLE_DRIVE_BACKUP_REFRESH_TOKEN`, `GOOGLE_DRIVE_BACKUP_PASTA_RAIZ_ID`
  - `BACKUP_AGE_PUBLIC_KEYS`
  - `SUPABASE_DB_POOLER_URL` (Session Pooler IPv4 com credenciais do banco)
  - `SUPABASE_ACCESS_TOKEN`, `SUPABASE_PROJECT_ID` (para resolver `sb_secret_*` dinamicamente para o Storage `feedback_anexos`)
  - `CLOUDFLARE_ACCOUNT_ID`, `CLOUDFLARE_CATALOGO_D1_DATABASE_ID`, `CLOUDFLARE_BACKUP_D1_API_TOKEN`
  - `R2_BACKUP_ACCOUNT_ID`, `R2_BACKUP_ACCESS_KEY_ID`, `R2_BACKUP_SECRET_ACCESS_KEY` (token R2 somente-leitura restrito a `aresta-perfil` e `fixalog-laudos`)
  - `SENTRY_DSN`
- **Sentry Crons (*dead-man's switch*):**
  - Slug: `aresta-backend-backup-diario-drive`
  - Expressão cron: `0 5 * * *` (check-in `in_progress` no início, `ok` somente se 5/5 alvos concluírem sem erros, `error` em qualquer falha parcial ou total; janela de tolerância de atraso recomendada de `120 min` no painel do Sentry).
- **Isolamento por alvo:** os 5 alvos executam em sequência protegida por tratamento de erro por alvo; se 1 alvo falhar, os demais continuam, a rotação/expurgo do alvo falho é bloqueada, o erro vai ao Sentry via `relator_sentry.ts`, o check-in fecha como `error` e o processo encerra com código `1` (disparando P0 no `aresta-alertas-worker`).

---

## 5. Testes Automatizados e Validação E2E no CI (`aresta_backend`)

- **Testes unitários e Fakes 1:1 (100% cobertura, zero allowlists):**
  - `cliente_google_drive` + `cliente_google_drive_fake` (incluindo `listar`, `baixar`, `mover`, `excluirDefinitivamente`);
  - `cliente_d1_export` + `cliente_d1_export_fake`;
  - `cliente_storage_supabase` + `cliente_storage_supabase_fake`;
  - `criptografador_age` + validação estrita `age1pq1...`;
  - `orquestrador_backups_drive` (cenários: backup inicial, sync incremental sem re-upload, substituição de avatar → quarentena, remoção em `fixalog-laudos`/`feedback_anexos` → alerta imediato, remoção em `aresta-perfil` abaixo vs. acima do limiar, trava Fail-Fast de bucket vazio, falha em 1 de 5 alvos mantendo os outros 4 e congelando rotação do falho, piso mínimo de 7 snapshots na rotação de 30 dias, `dry_run`, erro `invalid_grant` no OAuth e divergência de `sha256Checksum`).
- **Teste E2E de restauração no CI (`pr-code-validator.yml`):**
  - Gera par de chaves `age` PQC efêmero no runner;
  - Sobe Supabase/Postgres em contêiner com as migrations aplicadas, insere dados sintéticos em `auth.users`, `public.perfis`, `public.cadenas`, `public.interacoes_comunidade` e `public.pontos_calibracao_privados`;
  - Executa o pipeline real (`pg_dump` custom → `pg_restore --list` → `zstd` → `age -r` → `age -d` → `zstd -d` → restauração em um segundo banco Postgres limpo com as migrations aplicadas e `session_replication_role = replica`), validando 100% da integridade das linhas restauradas;
  - Executa o mesmo ciclo completo de ida e volta para um banco SQLite simulando o schema D1 (`fixalog_d1.sql` + `catalogo_d1.sql`).

---

## 6. Runbook de Restauração e Purga Emergencial (`scripts/backups/`)

### 6.1 Runbook de restauração por camada (`scripts/backups/README.md`)

1. **Supabase PostgreSQL:**
   - Em projeto limpo (ou após incidente): aplicar `supabase db push` para subir extensões gerenciadas (`pg_net` em `extensions`, `pgsodium`, etc.), roles e estrutura.
   - Descriptografar localmente: `age -d -i chave.txt supabase_pg_AAAA-MM-DD.dump.zst.age | zstd -d > supabase_pg.dump`.
   - Restaurar dados (total ou seletivo por tabela `-t public.<tabela>`) via `pg_restore --data-only --disable-triggers --no-owner --no-privileges` (ou sessão com `session_replication_role = replica` em janela controlada), reativar triggers e validar contagens de `auth.users`, `public.perfis`, `public.cadenas`, `public.interacoes_comunidade` e `public.pontos_calibracao_privados`.
2. **Cloudflare D1 (`aresta-catalogo`):**
   - Descriptografar localmente: `age -d -i chave.txt d1_aresta_catalogo_AAAA-MM-DD.sql.zst.age | zstd -d > d1.sql`.
   - Aplicar com `wrangler d1 execute aresta-catalogo --remote --file=d1.sql` e conferir contagens de `chaves_usuario_fixalog`, `laudos_fixalog`, `versoes_laudo_fixalog` e `deltas_catalogo`.
3. **Objetos (`aresta-perfil`, `fixalog-laudos`, `feedback_anexos`):**
   - Utilitário local `scripts/backups/restaurar_objetos_backup.ts`: autentica no Drive com as credenciais locais de backup, lê `manifesto.json`, permite filtrar por `--chave <prefixo_ou_chave_exata>` ou `--todos` (inclusive itens em `_quarentena`), baixa o `.age`, descriptografa localmente via `age -d -i <chave_privada>`, valida `sha256_origem` e reenvia para o R2/Storage de destino.

### 6.2 Utilitário local de purga emergencial (`scripts/backups/purgar_emergencia_drive.ts`)

Para remoção imediata antes de 30 dias (CSAM no Fixalog ou ordem judicial):
1. Recebe `--alvo <alvo> --chave <chave_exata> --confirmar-purga-permanente` (suporta `--dry-run`).
2. Localiza a entrada em `ativos` e/ou `quarentena` no `manifesto.json` do Drive.
3. Executa `excluirArquivoDefinitivamente(drive_file_id)` (`DELETE /drive/v3/files/{id}`, sem passar pela Lixeira).
4. Remove a entrada de `manifesto.json`, grava o manifesto atualizado confirmando `sha256Checksum` e imprime resumo de auditoria sem conteúdo sensível nem PII.
5. Para registros em bancos (`Supabase`/`D1`) que exijam expurgo também nos snapshots dos últimos 30 dias: o runbook documenta apagar o registro na produção, acionar `workflow_dispatch` para gerar e validar o novo snapshot limpo do dia e, somente após confirmação de `SHA-256`, executar `DELETE` definitivo nos snapshots anteriores do intervalo afetado.

---

## 7. Checklist Legal em `arestaclimb.com` (9 Idiomas + Paridade de Vigência)

Seguindo estritamente o `AGENTS.md` de `arestaclimb.com` (validado por `src/documentosLegais.test.js` — linguagem clara para usuário final, **zero jargão de SQL/buckets/tabelas/infraestrutura**):

- **Documentos de privacidade a atualizar:**
  - `public/docs/politica-de-privacidade.md` + 8 traduções (`en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar`);
  - `public/docs/politica-de-privacidade-fixalog.md` + 8 traduções (`en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar`);
  - `public/docs/politica-de-privacidade-editor.md` (PT-BR).
- **Conteúdo a acrescentar com transparência:**
  - Inclusão de **Google Drive (Google LLC)** na lista de serviços de terceiros (armazenamento de cópias de segurança criptografadas);
  - Na seção de *Retenção e Exclusão de Conta*: esclarecimento de que cópias de segurança criptografadas retêm dados por **até 30 dias** para proteção contra falhas técnicas e que, após a exclusão definitiva da conta (concluída após os 7 dias de carência), eventuais cópias anteriores são eliminadas automaticamente ao término desse ciclo de até 30 dias;
  - No Fixalog: explicação de que laudos técnicos publicados mantêm cópia de segurança criptografada contínua, sendo eliminados definitivamente em até 30 dias caso sejam removidos do serviço (ou imediatamente em remoções obrigatórias por lei/moderação).
- **Paridade de vigência obrigatória:** atualizar para a **mesma data de vigência** os Termos de Uso e as Políticas de Privacidade correspondentes nos 9 idiomas na fonte canônica, deixando o workflow `notify_update_in_terms.yml` propagar `kLegalVersion` / `kVersaoLegal` automaticamente após o merge na `main` (jamais editar manualmente nos apps consumidores).
