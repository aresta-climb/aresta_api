# PEA-0058: Backups Diários Automáticos Criptografados (Pós-Quânticos) para o Google Drive

- **PEA**: PEA-0058
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_backend, arestaclimb.com

## 1. Resumo

Esta proposta cria um sistema diário e automatizado de cópias de segurança para proteger todos os dados insubstituíveis do ecossistema Aresta Climb — contas de usuários, perfis, cadernetas privadas, contribuições comunitárias, laudos técnicos assinados do Fixalog, fotos de perfil e anexos de feedback — enviando tudo criptografado com proteção pós-quântica para uma pasta dedicada no nosso Google Drive, a custo mensal zero. A criptografia usa chaves assimétricas modernas para que o robô de backup consiga apenas trancar os arquivos novos sem jamais conseguir ler nenhum dado antigo, enquanto uma política clara de retenção e quarentena de 30 dias respeita a privacidade de quem exclui a conta e dispara alertas imediatos no celular caso qualquer laudo ou anexo suma de forma inesperada. O trabalho inclui testes automáticos reais de restauração, guia de recuperação de desastre, procedimento de remoção emergencial imediata e atualização transparente das Políticas de Privacidade nos 9 idiomas oficiais.

## 2. Problema e Motivação

À medida que o ecossistema Aresta Climb deixou de ser apenas um guia estático de croquis e passou a hospedar contas unificadas, cadernetas pessoais sincronizadas, contribuições comunitárias vivas ([PEA-0037](PEA-0037-comunidade-aberta-odbl-dados-dinamicos.md)) e laudos técnicos assinados de manutenção de vias no Fixalog, um risco silencioso cresceu nos bastidores: **hoje não possuímos cópias de segurança externas dos nossos bancos de dados nem dos arquivos enviados por usuários**.

Uma auditoria completa nos serviços em nuvem que usamos no plano gratuito revelou três pontos frágeis concretos:

- **Banco principal (Supabase, plano gratuito):** não oferece backups automáticos diários nem recuperação para um ponto anterior no tempo. Um erro em uma migração de banco, uma exclusão acidental ou uma falha na conta apagaria irreversivelmente contas de login, cadernetas esportivas, votos, comentários, alertas de segurança, cadastro de pontos privados de calibração climática e permissões administrativas.
- **Banco de borda do Fixalog (Cloudflare D1):** oferece histórico interno muito curto dentro da própria conta Cloudflare — sem proteção contra exclusão acidental do banco ou perda de acesso à conta.
- **Armazenamento de arquivos enviados por usuários (Cloudflare R2 e Supabase Storage):** laudos periciais assinados do Fixalog (com fotos e vídeos de chapeletas), fotos de perfil e capturas de tela de feedbacks não possuem versionamento nem cópia de segurança automática contra remoção acidental.

Ao mesmo tempo, descobrimos que **não precisamos desperdiçar espaço nem complicar o processo copiando tudo**. Os croquis, mapas e o catálogo publicado são 100% reconstruíveis a partir do GitHub (especialmente após o isolamento das fotos de perfil proposto na [PEA-0057](https://github.com/aresta-climb/aresta_api/pull/57)), os pacotes climáticos públicos são recalculados a cada 10 minutos e o arquivo histórico climático já possui arquivamento próprio no Google Drive definido na [PEA-0040](PEA-0040-datalake-climatico-escalavel-calibracao.md).

Com cerca de **29 TB livres** na conta Google One da manutenção — e já validada na `PEA-0040` a integração oficial via API do Google Drive —, temos o destino ideal em um provedor independente (fora da Cloudflare e do Supabase) a custo adicional zero. Mas guardar cópias contendo dados pessoais e cadernetas privadas em nuvem externa exige dois cuidados inegociáveis desde o primeiro dia: **criptografia forte antes do envio** (resistente até a futuros computadores quânticos, sem deixar chave de leitura no servidor automático) e **retenção finita alinhada à nossa política de exclusão de conta ([PEA-0036](PEA-0036-carencia-exclusao-conta-e-purga-total.md))**.

## 3. Experiência do Usuário e Operação Offline

**Para quem escala usando o Aresta Climb, o Fixalog ou o Editor Aresta, o backup roda silenciosamente de madrugada sem alterar nenhuma tela nem o consumo de bateria ou internet do aparelho.**

**No pé da via, sem sinal de celular (operação 100% offline):** nada muda na experiência offline. Os croquis, previsões baixadas, caderneta local e rascunhos do Fixalog continuam funcionando normalmente sem internet.

O impacto visível para o usuário acontece exclusivamente no campo da **confiança e da transparência legal**:

- **Segurança contra perda de histórico:** mesmo diante de uma falha grave em um provedor de nuvem ou de um erro operacional, a equipe consegue restaurar cadernetas, contas, interações comunitárias e laudos técnicos assinados com perda máxima de até 24 horas.
- **Transparência na Política de Privacidade (9 idiomas):** as Políticas de Privacidade do Aresta Climb, do Fixalog e do Editor passam a informar em linguagem simples que mantemos cópias de segurança criptografadas no Google Drive, com **retenção máxima de até 30 dias** para dados de contas, perfis, cadernetas e contribuições comunitárias. Assim, quando um escalador confirma a exclusão da conta (após a carência de 7 dias da `PEA-0036`), suas informações também desaparecem automaticamente de todas as cópias de segurança ao final desse ciclo de 30 dias.
- **Proteção contínua de laudos técnicos no Fixalog:** laudos periciais publicados mantêm cópia de segurança criptografada permanente; caso algum laudo seja retirado do ar, entra em quarentena por até 30 dias antes da eliminação definitiva — com mecanismo imediato de exclusão sem espera sempre que houver remoção obrigatória por lei ou moderação grave.

Seguindo a regra absoluta de zero dados fabricados ou falhas ocultas, qualquer problema na geração, criptografia ou envio de uma cópia de segurança gera alerta imediato para a equipe de manutenção sem jamais apagar cópias antigas íntegras.

## 4. Fora de Escopo

Para manter a proposta focada no que realmente não pode ser reconstruído e evitar acoplamentos desnecessários, ficam explicitamente fora desta entrega:

- **Arquivos públicos de croquis, catálogo e instaladores do Editor (`aresta-serving`):** 100% reconstruíveis pelo pipeline do GitHub (`aresta_db`) após o isolamento das fotos de perfil na [PEA-0057](https://github.com/aresta-climb/aresta_api/pull/57).
- **Data Lake histórico climático (`aresta-clima-historico`) e logs operacionais de uptime (`logs_saude/` da [PEA-0044](PEA-0044-painel-observabilidade-e-dados.md)):** o histórico climático já possui arquivamento diário próprio no Google Drive (`PEA-0040`), e os logs operacionais de disponibilidade não são dados de usuários; mantê-los fora preserva o isolamento estrito de permissões entre os robôs de clima e de backup.
- **Camada dinâmica recalculada (`aresta-dinamico`), filas efêmeras de alertas (KV) e sessões temporárias de prévia (Durable Objects):** são reconstruídos automaticamente ou descartáveis por natureza.
- **Segredos de infraestrutura (Supabase Vault e `.env` da VM no Google Cloud):** credenciais de servidor nunca devem ser misturadas com backups automatizados de banco de dados; sua guarda permanece em cofre pessoal de senhas e folha física de emergência.
- **Analytics web (Umami) e estatísticas externas (Google Analytics / Sentry):** hospedados em fluxos independentes sem dados de conta vinculados.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida e confortável no celular, a lista exata de alvos, comandos `pg_dump` e exportação D1, formato do manifesto técnico no Google Drive, credenciais e permissões isoladas, verificações de cadeia de suprimentos no CI, runbook detalhado de restauração por camada, procedimento de purga emergencial e checklist legal nos 9 idiomas estão concentrados em [anexos/PEA-0058-anexo-tecnico.md](anexos/PEA-0058-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (sem comunicação nova ou alterada entre processos; assume como pré-requisito arquitetural o isolamento do bucket `aresta-perfil` definido na [PEA-0057](https://github.com/aresta-climb/aresta_api/pull/57)).

A implementação concentra-se estritamente em dois repositórios, respeitando a fronteira de infraestrutura exclusiva em `aresta_backend` e documentação legal centralizada em `arestaclimb.com`:

- **`aresta_backend` (motor de backup, clientes compartilhados, workflow diário, testes E2E e runbook):** promove os clientes de Google Drive e S3/R2 construídos na `PEA-0040` para biblioteca compartilhada (`scripts/compartilhado/`), estendendo o cliente do Google Drive com listagem, movimentação para quarentena, download de manifesto e exclusão definitiva sem Lixeira; implementa o orquestrador de backups diários para os 5 alvos com compressão `zstd`, criptografia pós-quântica `age` e validação de integridade `SHA-256`; adiciona o workflow agendado no GitHub Actions (`05:00 UTC`) com monitoramento via *Sentry Crons*; cria testes automatizados de ponta a ponta (incluindo restauração real em bancos efêmeros no CI) e entrega o runbook de restauração e os scripts locais de recuperação e purga emergencial.
- **`arestaclimb.com` (Políticas de Privacidade e paridade legal):** atualiza as Políticas de Privacidade do **Aresta Climb** (9 idiomas oficiais), do **Fixalog** (9 idiomas oficiais) e do **Editor Aresta** (PT-BR) em linguagem clara sem jargões técnicos, incluindo o Google Drive na lista de terceiros, explicando a janela de retenção de 30 dias em cópias criptografadas (e a política contínua/quarentena de laudos do Fixalog) e alinhando a data de vigência entre Termos de Uso e Política de Privacidade em todos os idiomas para propagação automática aos aplicativos.
- **`aresta_api`, `aresta_app`, `fixalog` e `aresta_db`:** sem alterações diretas de código nesta proposta (os aplicativos recebem automaticamente a nova versão legal propagada pelo fluxo já existente de `arestaclimb.com`).

## 6. Fluxo de Dados e Arquitetura

A arquitetura foi desenhada em cinco camadas de defesa: **isolamento total de credenciais**, **criptografia assimétrica pós-quântica antes do upload**, **sincronização incremental sem vazamento de dados pessoais**, **quarentena inteligente com alarmes** e **restauração testada automaticamente**.

### Passo 1 — Isolamento rigoroso de credenciais e escopo mínimo

Para impedir que um incidente no pipeline climático afete os backups — ou vice-versa —, nenhuma credencial é compartilhada entre eles:

- **Aplicativo OAuth 2.0 dedicado no Google Drive:** o robô de backups usa seu próprio par de credenciais OAuth no projeto GCP (`drive.file` em modo *In Production*, sem expiração de 7 dias). Sob o escopo mínimo `drive.file`, o aplicativo só enxerga a pasta raiz que ele mesmo criou (`aresta-backups/`), ficando cego tanto para arquivos pessoais do Drive quanto para a pasta do Data Lake climático da `PEA-0040`.
- **Permissões estritamente somente-leitura na origem:** o token R2 do backup possui apenas leitura (`Object Read`) restrita aos buckets `aresta-perfil` e `fixalog-laudos` (zero escrita no R2 e zero acesso a `aresta-serving` ou `aresta-clima-historico`); o acesso ao Supabase Storage (`feedback_anexos`) usa exclusivamente a chave moderna `sb_secret_*` resolvida dinamicamente; o banco PostgreSQL é lido via *Session Pooler* IPv4 compatível com os executores do GitHub Actions.

### Passo 2 — Criptografia assimétrica Pós-Quântica (`age` híbrido `X-Wing`)

Todo arquivo enviado ao Google Drive (bancos e objetos) é comprimido com `zstd` e criptografado **antes de deixar o executor** usando a ferramenta `age` com criptografia pós-quântica híbrida **X-Wing** (combinando **ML-KEM-768**, padrão NIST resistente a computadores quânticos, com **X25519** clássico).

A separação criptográfica é absoluta:

- O GitHub Actions guarda **apenas a chave pública** (com suporte nativo a uma ou mais chaves públicas, facilitando rotação ou adição futura de chave de emergência). Mesmo que o GitHub Actions e o Google Drive fossem comprometidos simultaneamente, nenhum invasor conseguiria ler o conteúdo dos backups.
- A **chave privada** (`~77` caracteres) **jamais** toca o GitHub, a Cloudflare, o Supabase ou o Google Drive — permanece exclusivamente com a manutenção (cofre pessoal de senhas e folha física de emergência).

### Passo 3 — Duas estratégias de cópia: snapshots diários de bancos e sync incremental de arquivos

Às **`05:00 UTC`** (45 minutos após a rotina diária de purga de contas da `PEA-0036` e 1 hora antes do arquivamento climático da `PEA-0040`), o workflow executa 5 alvos independentes:

1. **Supabase PostgreSQL** (`public`, `auth`, `storage` metadados e histórico de migrações — sem segredos do Vault): gera dump lógico em formato `custom` (que permite tanto restauração integral quanto recuperação cirúrgica de uma única tabela), valida a integridade estrutural localmente com `pg_restore --list`, comprime com `zstd`, tranca com `age` e sobe validando o resumo criptográfico `SHA-256` devolvido pela API do Google Drive. Mantém **rotação de 30 dias** usando exclusão definitiva (`DELETE`, sem enviar para a Lixeira do Drive) protegida por um **piso mínimo de 7 snapshots íntegros**.
2. **Cloudflare D1 (`aresta-catalogo`):** exporta o banco completo (todas as tabelas periciais do Fixalog + histórico de deltas do catálogo), valida integridade estrutural em SQLite local, comprime, criptografa com `age` e aplica a mesma **rotação de 30 dias** (com piso mínimo de 7 snapshots íntegros).
3. **Arquivos (`aresta-perfil`, `fixalog-laudos` e `feedback_anexos`):** como o robô não possui a chave privada para ler arquivos `.age` antigos, ele mantém em cada alvo um **manifesto técnico JSON sem dados pessoais** (contendo apenas chaves opacas como UUIDs/NanoIDs públicos, hashes, identificadores de arquivo no Drive e datas de quarentena). Apenas objetos novos ou modificados são baixados, criptografados em `.age` e enviados com confirmação de `SHA-256`.

### Passo 4 — Quarentena inteligente de 30 dias, travas *Fail-Fast* e observabilidade no Sentry

Para proteger contra bugs ou deleções acidentais na origem sem violar a exclusão definitiva de privacidade:

- **Quarentena de 30 dias:** sempre que um arquivo que existia no manifesto desaparece (ou é substituído) na origem, ele **não** é apagado imediatamente no Drive — é movido para `_quarentena/AAAA-MM-DD/` e só recebe exclusão definitiva (`DELETE`, sem Lixeira) após completar 30 dias.
- **Alarmes calibrados no Sentry:** qualquer remoção (`>= 1` arquivo) nos armazenamentos imutáveis (**`fixalog-laudos`** ou **`feedback_anexos`**) dispara **alerta imediato no Sentry** (chegando ao celular via `ntfy`/Discord). Já em **`aresta-perfil`** (onde usuários trocam ou apagam fotos rotineiramente), o alerta dispara apenas em anomalias em massa (`> 10` perfis ou `> 10%` do total no mesmo dia).
- **Trava contra listagem vazia e isolamento por alvo:** se qualquer bucket que tinha dados no dia anterior retornar `0` objetos na listagem, o alvo é abortado imediatamente (*Fail-Fast*) sem mover nada para quarentena. Além disso, se 1 dos 5 alvos falhar na madrugada, os outros 4 continuam sendo protegidos normalmente, a rotação/purga fica congelada no alvo falho, o erro detalhado vai para o **Sentry**, o check-in do **Sentry Crons** fecha como `error` e o workflow falha com alerta **P0** (o Sentry Crons atua ainda como *dead-man's switch*, avisando imediatamente se o token OAuth expirar ou se o GitHub pausar agendamentos após 60 dias sem commits).

### Passo 5 — Restauração verificada no CI e purga emergencial imediata

Backup não testado não é backup. Por isso, a suíte de integração contínua no `aresta_backend` executa em cada Pull Request o ciclo completo (**dump → `zstd` → `age` PQC com chave efêmera de teste → descriptografia → restauração em Supabase Docker real e SQLite local**), além de entregar o runbook passo a passo e dois utilitários locais (executados na máquina da manutenção com a chave privada, mantendo-a sempre fora do CI):

- **Recuperação seletiva ou integral:** restaura um banco inteiro, uma tabela específica, um único laudo/avatar ou um bucket completo validando `SHA-256`.
- **Purga emergencial sem espera de 30 dias:** para casos excepcionais de moderação grave (como CSAM no Fixalog) ou determinação judicial, remove definitivamente (`DELETE` sem Lixeira) o arquivo alvo tanto da pasta ativa quanto da quarentena, atualiza o manifesto e documenta o procedimento excepcional para limpar snapshots de banco anteriores após gerar uma cópia limpa imediata.

```mermaid
flowchart TD
  CRON["GitHub Actions 05:00 UTC (Actions pinadas SHA + age SHA-256)"] --> SC_IN["Sentry Crons: check-in in_progress"]

  CRON --> PG["Supabase Postgres (Session Pooler IPv4): pg_dump custom"]
  CRON --> D1["Cloudflare D1 (aresta-catalogo): exportação SQL"]
  CRON --> R2P["R2 aresta-perfil (read-only): sync incremental"]
  CRON --> R2F["R2 fixalog-laudos (read-only): sync incremental"]
  CRON --> ST["Supabase Storage feedback_anexos (sb_secret_*): sync incremental"]

  PG --> VAL["Validação local (pg_restore --list / sqlite3 / trava vazio)"]
  D1 --> VAL
  R2P --> VAL
  R2F --> VAL
  ST --> VAL

  VAL --> ENC["zstd + age PQC híbrido (somente chave pública age1pq1...)"]
  ENC --> UP["Google Drive API v3 (OAuth Backup dedicado drive.file) + SHA-256"]
  UP --> ROT["Rotação 30d (PG/D1 piso 7) + Quarentena 30d + DELETE sem Lixeira"]
  ROT --> SC_OK["Sentry Crons: check-in ok"]

  UP -.->|"Falha em 1 alvo: segue nos outros 4, congela rotação do falho"| SENTRY["Sentry P0 + check-in error"]
  ROT -.->|"Remoção >= 1 Fixalog/Feedback ou >10/>10% Perfil"| SENTRY
  CRON -.->|"Atraso, token revogado ou pausa 60d GitHub"| SENTRY
```

## 7. Alternativas Descartadas e Riscos

### Alternativas avaliadas e descartadas

- **Pagar por backups nativos em múltiplos provedores (Supabase Pro + S3/GCS):** geraria custo fixo mensal recorrente sem resolver todos os armazenamentos de forma unificada, enquanto já dispomos de 29 TB livres em uma conta independente (Google One) e integração oficial validada na `PEA-0040`.
- **Usar criptografia simétrica (`rclone crypt` ou `restic`):** exigiria guardar no GitHub Actions a própria senha capaz de descriptografar todos os backups. Com `age` assimétrico PQC, o executor possui apenas a chave pública — zero capacidade de leitura de dados históricos em caso de vazamento do CI.
- **Reutilizar o mesmo Client ID / Refresh Token OAuth da `PEA-0040`:** economizaria apenas alguns minutos de configuração inicial, mas quebraria o princípio do menor privilégio permitindo que o robô climático enxergasse e modificasse a pasta de backups (e vice-versa). Um Client ID separado isola completamente os dois fluxos sob `drive.file`.
- **Criptografar também o manifesto de sincronização com uma segunda chave simétrica:** obrigaria a equipe a gerenciar e preservar uma segunda chave secreta fora do padrão `age` apenas para ocultar UUIDs/NanoIDs que já são identificadores públicos nas URLs do Fixalog e dos perfis, sem nenhum ganho real sobre dados pessoais (que estão 100% criptografados dentro dos arquivos `.age`).
- **Enviar arquivos vencidos para a Lixeira do Google Drive em vez de usar `DELETE` definitivo:** a Lixeira do Google Drive retém arquivos por mais 30 dias extras, estendendo silenciosamente a retenção para 60 dias e contrariando o prazo transparente de até 30 dias informado na Política de Privacidade.
- **Rodar os backups dentro da VM GCP (`gcp/vm-servicos`):** a máquina gratuita possui apenas 1 GB de RAM (com ~736 MiB já reservados para `ntfy`, `waha`, `open-meteo-proxy`, `cloudflared` e `monitor-saude`) e disco limitado; executar dumps, compressão `zstd` e sync de laudos no GitHub Actions entrega 7 GB de RAM e armazenamento efêmero amplo sem risco de derrubar o servidor de alertas.

### Riscos mapeados e mitigações

- **Perda da chave privada `age` PQC:** tornaria todos os backups permanentemente ilegíveis. Mitigamos com guarda pessoal em camadas fora de dependência circular (cofre Bitwarden + duas cópias físicas da Folha de Emergência em endereços distintos + rotina semestral de conferência descriptografando um snapshot real), além de suportar múltiplas chaves públicas no secret para futura chave de reserva.
- **Revogação do Refresh Token OAuth (ex.: troca de senha da conta Google) ou pausa de 60 dias do GitHub Actions:** o monitor diário no **Sentry Crons** dispara alerta P0 no celular no mesmo dia em que o backup atrasar ou falhar com `invalid_grant`, e nenhum backup anterior é removido enquanto a renovação é feita.
- **Falha de restauração descoberta apenas no dia de um desastre:** mitigamos testando automaticamente o ciclo completo de dump, compressão, criptografia `age` PQC, descriptografia e restauração em Supabase Docker + SQLite local em todo Pull Request do `aresta_backend`, complementado pelo teste semestral manual com a chave privada real.
- **Remoção acidental em massa por bug na API de origem:** mitigamos com a trava *Fail-Fast* de listagem vazia (aborta quando um bucket antes populado retorna zero objetos), isolamento por alvo, quarentena de 30 dias e alertas imediatos no Sentry para qualquer remoção em `fixalog-laudos` e `feedback_anexos`.
- **Cadeia de suprimentos no workflow do GitHub Actions:** todas as Actions são pinadas por commit SHA imutável e o binário oficial do `age` baixado no executor tem sua assinatura `SHA-256` verificada antes da execução.
