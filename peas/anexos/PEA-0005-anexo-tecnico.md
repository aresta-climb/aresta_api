# PEA-0005 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PEA-0005](../PEA-0005-cameras-clima-picos.md) concentrando contratos exatos, nomes de campos, especificações de hardware/anonimização em borda, parâmetros da Gemini Decisions API, estrutura de armazenamento no Cloudflare R2 e Supabase, regras de observabilidade (Sentry vs. GitHub Issues) e premissas de performance para geração dos OpenSpecs em `aresta_api`, `aresta_db`, `aresta_backend` e `aresta_app`.

---

## 1. Contratos Canônicos em `aresta_api`

Regeneração obrigatória de todos os bindings (`proto/generated/`, `openapi/generated/`, `sql/generated/`) em Dart, TypeScript e Python — sendo proibido duplicar URLs, rotas ou DTOs manualmente nos consumidores.

### 1.1 `proto/croqui.proto`
- Adição da mensagem `CameraPico` vinculada diretamente à raiz de `Croqui` (substituindo a referência antiga à mensagem legada `Pico`, depreciada no PR `#7`), respeitando enums encapsulados iniciando em `INDEFINIDO = 0`:
  - `id` (`string`, identificador estável da câmera)
  - `nome` (`string`)
  - `orientacao` (`string` / direção cardinal apontada)
  - `localizacao` (coordenada pública aproximada de instalação)
  - `nome_anfitriao` (`string`, crédito clicável da portaria/pousada parceira)
  - `url_anfitriao` (`string`, link público do anfitrião)
- **Restrição estrita de segurança**: proibido incluir credenciais, usuários FTPS/SFTP, senhas, endereços RTSP ou IPs internos em `CameraPico`.
- **Corte limpo *YAGNI***: zero campos especulativos de streaming de vídeo ao vivo.

### 1.2 Novo `openapi/cameras.yaml` (OpenAPI 3.1)
- **Servidor público de mídia**: `https://cameras.arestaclimb.com` (Cloudflare R2 com tráfego de saída gratuito).
- **Rotas públicas** (consumidas por `aresta_app`, `aresta_backend/cloudflare/app-links` e ferramentas externas):
  - Consulta do snapshot atual da câmera (URL `.webp`, timestamp exato de captura, status operacional).
  - Lista de quadros da janela rolante das últimas `4 horas` (intervalo de `2–3 min`) para o slider interativo.
  - Série recente de estado visual (`seco`, `chovendo`, `superficie_molhada`, `neblina`) e métricas de saúde/cobertura da câmera.
- **Rota interna autenticada**:
  - Ingestão de quadros `.webp` já anonimizados enviados pelo micro-receptor SFTP (`cloudflare/alertas/infra`) ao Worker `cloudflare/cameras`.

### 1.3 Integração no Resumo Climático Compacto (`openapi/clima.yaml` / `proto/dinamico.proto`)
- Extensão do resumo compacto de clima por pico (`< 200 bytes`/pico, sincronizado para uso offline no deslocamento) com os campos:
  - `ultima_chuva_camera_em` (`string | null`, ISO-8601 UTC)
  - `cobertura_4d_percentual` (`number`, `0..100`)
  - `status_camera` (`enum`: ativa, offline, degradada)
  - `lacuna_durante_eco_radar` (`bool`, indica queda de sinal da câmera durante eco de radar na célula do pico)
- **Alinhamento com `PEA-0015` e `PEA-0017`**: enquanto `estado_clima_picos` (`openapi/clima.yaml` — `LinhaEstadoClimaPicos`) estiver vigente, os campos entram nesse payload; quando a distribuição em borda da `PEA-0017` (`proto/dinamico.proto` em `dinamico.arestaclimb.com/v1/indice.binarypb`) assumir o clima ao vivo, o mesmo resumo compacto é transportado no índice dinâmico sem duplicação de contratos.

### 1.4 Vitrine e Catálogo (`openapi/app_links.yaml`, `sql/catalogo.sql`, `sql/catalogo_d1.sql`)
- Inclusão dos metadados básicos de presença de câmera e crédito do anfitrião no índice compilado do catálogo (`catalogo.db` e Cloudflare D1) para renderização SSR em borda (`cloudflare/app-links`) sem necessidade de leitura extra do `.binarypb` completo quando desnecessário.

---

## 2. Acervo e Pilotos em `aresta_db`

- Compilação dos metadados públicos de `CameraPico` do YAML/Protobuf para os índices SQLite/D1.
- Cadastro inicial dos dois picos piloto:
  - `br_mg_igarape_pedra_grande` (Igarapé — MG)
  - `br_mg_lagoa_santa_gruta_da_lapinha` (Gruta da Lapinha — MG)

---

## 3. Hardware de Campo, Receptor SFTP e Anonimização LGPD (`aresta_backend`)

### 3.1 Requisitos de Hardware e Homologação em Bancada
- Câmera IP externa com lente luminosa (`F1.0` / alta sensibilidade noturna), LED noturno desligado, cartão **MicroSD *High Endurance*** e **ANR (*Automatic Network Replenishment*)** ativo para reenvio automático após microquedas de Wi-Fi.
- Upload agendado nativo via **FTPS/SFTP a cada `2–3 min`** diretamente do firmware da câmera (zero Mini-Gateway Linux/Raspberry no local).
- **Enquadramento obrigatório**: maciço/parede + porção visível de superfície testemunha (solo ou rocha que permanece visivelmente escura/molhada após cessar a chuva, mitigando quedas de energia durante tempestades).
- **Homologação prévia**: devido a variações de suporte a FTP agendado entre sub-linhas Wi-Fi (ex.: `DS-2CV` vs. `DS-2CD`/`VIPW`), comprar e validar `1 unidade` em bancada dentro do prazo de devolução antes de adquirir lotes.

### 3.2 Micro-Receptor na VM GCP `e2-micro` (`cloudflare/alertas/infra`)
- Container leve rodando na VM GCP `e2-micro` existente (`1 GB` RAM — descartando explicitamente `EgoBlur Gen 2` em PyTorch que exige `~800 MB` em disco e `~3–4 GB` de RAM com risco certo de *OOM-Kill*).
- Pipeline síncrono por imagem recebida (`< 40 ms` de CPU):
  1. Detecção local em **ONNX Runtime** com dois modelos ultraleves (`~8 MB` combinados):
     - Rostos humanos: `face_detection_yunet.onnx` (`340 KB`, licença `Apache-2.0`).
     - Placas veiculares: `yolo-v9-t-384-license-plate-end2end.onnx` (`7,8 MB`, licença `MIT`).
  2. **Filtro de obstrução em primeiro plano**: descarte imediato do quadro (antes de qualquer gravação pública) se a área da *bounding box* indicar pessoa colada obstruindo a lente.
  3. **Anonimização LGPD**: aplicação de *blur* gaussiano elíptico suave estilo *Street View* sobre rostos e placas detectados (substituindo *Privacy Mask* preta fixa da câmera).
  4. Redimensionamento padronizado, conversão para `.webp` e envio autenticado ao Worker `cloudflare/cameras`.

---

## 4. Worker de Câmeras, Cloudflare R2, Gemini Decisions API e Supabase (`aresta_backend`)

### 4.1 Cloudflare R2 (`cameras.arestaclimb.com`, Egress Zero)
Armazenamento em duas camadas independentes (evitando transcodificação `.mp4` inter-frame, que perde acesso aleatório `O(1)` por URL e ganha pouca compressão em intervalos de `10 min` com nuvens/sombras variáveis):

| Camada R2 | Cadência | Retenção | Finalidade | Consumo Estimado |
|---|---|---|---|---|
| **Buffer rolante** | `2–3 min` | `4 horas` | Slider interativo online no `aresta_app` e foto atual na vitrine | Desprezível (sobrescrita/expiração contínua) |
| **Arquivo histórico** | `10 min` | `90 dias` | Série auditável, detecção visual e dataset *ground truth* para calibrar radar/satélite | `~1,4 GB`/pico (cabe com folga no Free Tier de `10 GB`) |

### 4.2 Classificação Visual via Gemini Decisions API (`cloudflare/cameras`)
- **Cron a cada `10 min`**: avalia 1 quadro único em passada única de *prefill* (`~150–250 ms`, `0` output tokens) usando **Gemini Decisions API** (`gemini-decision-1` via SDK `@google/genai`), eliminando erros de formatação JSON e custos de geração textual de LLMs genéricas (`Flash-Lite` / `Workers AI Llama Vision`).
- **Dimensões avaliadas (probabilidades calibradas `0..1`)**:
  1. Chuva ativa visível no quadro.
  2. Estado da superfície testemunha (`seco` vs. `superficie_molhada`).
  3. Neblina densa / visibilidade comprometida.
  4. Saúde ótica/mecânica (lente suja, teia de aranha, desalinhamento).
  5. Verificação secundária de PII escapado ou obstrução.
- **Filtro noturno**: probabilidades calibradas permitem classificar leituras noturnas inconclusivas explicitamente sem fabricar chuva ou tempo seco.
- **Estratégia de cota e failover**:
  - Chave primária no **Free Tier** do Google AI Studio (`10.000 requisições/dia`).
  - Failover explícito em `HTTP 429` para chave **Paid Tier 1** pré-paga (`US$ 0,10 / 1M tokens`), com registro de evento/métrica no Sentry ao acionar failover ou em caso de esgotamento de ambas as chaves.

### 4.3 Persistência e Calibração no Supabase (`supabase/migrations/`)
- Tabela `leituras_cameras_picos`: registra a série temporal de probabilidades calibradas (`0..1`), classificação resultante, saúde da câmera e janela de cobertura dos últimos `4 dias`, auditada contra pluviômetros oficiais (CEMADEN e INMET/Confins) nos picos piloto.
- Consolidação do resumo compacto no estado climático ao vivo (`estado_clima_picos` / índice dinâmico da `PEA-0017`).

### 4.4 Boletins Matinais de WhatsApp (`waha-gcp`, `waha:noweb`)
- **Escopo estrito**: número oficial dedicado operando exclusivamente em grupos regionais comunitários *opt-in* (`0` DMs individuais), `1 envio`/pico aos sábados e domingos.
- **Janela solar determinística**: calcula localmente o horário do nascer do sol de cada pico via equação astronômica determinística **NOAA** a partir de `latitude`/`longitude` (zero API externa e zero custo de IA) e dispara `~15–20 min` após o amanhecer com *jitter* aleatório entre grupos para prevenção anti-spam.
- **Conteúdo**: foto `.webp`/nativa inédita da manhã, tempo desde a última chuva detectada, menção discreta ao anfitrião parceiro e link curto rastreável para o pico no Aresta.
- **Supressão em falha**: se a câmera estiver há `> 45 min` sem captura nova na manhã do disparo, suprime a postagem no grupo e abre/atualiza a GitHub Issue de manutenção.

### 4.5 Vitrine Web SSR (`cloudflare/app-links`)
- Enriquece o corpo de `arestaclimb.com/croquis/<uid>/<slug>` com a foto atual da câmera (servida de `cameras.arestaclimb.com`), resumo de última chuva, crédito clicável do anfitrião e CTA de conversão do slider de `4 horas` e croquis offline para o app (Universal Links / App Links ou lojas).
- **Invariante de prévia social**: preserva inalterado o `og:image` oficial da capa do croqui (`thumbnail.webp`) e a política de cache SSR da página.

### 4.6 Separação Estrita de Observabilidade (GitHub Issues vs. Sentry)
- **Manutenção física de campo (`GitHub Issue`)**: câmera offline, lente suja (ex.: teia de aranha) ou desalinhada por `> 8 horas`, ou falha no disparo matinal de fim de semana → abre/deduplica automaticamente uma GitHub Issue com label `manutencao-camera`, fechando-a automaticamente ao restabelecer leituras saudáveis (nunca dispara incidente de software).
- **Erros de engenharia (*Fail-Fast* no Sentry)**: falhas no receptor SFTP/ONNX, erros de escrita no R2 ou Supabase, quebras de contrato, falha inesperada da `waha-gcp`, transição recorrente ou esgotamento de cota na Gemini Decisions API (Free + Paid Tier 1) e check-ins de *Sentry Crons* → reportados imediatamente ao **Sentry** com `StackTrace` e contexto completo (proibido `catch (_) {}` ou valores padrão silenciosos).

---

## 5. Cliente Móvel (`aresta_app`), Fusão Soberana e Performance

- **Consumo de contratos**: importa exclusivamente clientes e DTOs gerados em `frontend/lib/aresta_api` (validado em CI por `fronteiras_contratos_aresta_api_test.dart`).
- **Regra de fusão em `CalculadoraUmidadePico`**:
  - `cobertura_4d_percentual >= 90%` **E** `lacuna_durante_eco_radar == false` → observação visual da câmera é **soberana** (pode desmentir falso positivo de radar regional ou confirmar chuva local não vista pelo satélite).
  - Caso contrário (queda relevante de energia/Wi-Fi ou lacuna durante eco de radar) → fusão **conservadora** com radar/pluviômetro + exibição explícita da janela sem monitoramento (`"Câmera sem sinal das HH:MM às HH:MM"`).
  - Câmera offline no momento da consulta → exibe explicitamente há quanto tempo está sem sinal e o timestamp real da última captura.
- **Política offline estrita**: zero download antecipado e zero cache em disco de fotos/frames da timeline de `4 horas`; apenas o resumo textual (`< 200 bytes`/pico) acompanha o snapshot climático offline.
- **Orçamento de meio frame (`< 4 ms` a 120fps / `< 8 ms` a 60fps)**:
  - Arraste do slider de `4 horas` no Hub do Pico utiliza pré-carregamento assíncrono controlado e `gaplessPlayback` sobre `.webp` já redimensionados na ingestão, com decodificação fora do caminho síncrono de pintura e zero bloqueio do UI Isolate.
- **Observabilidade no app**: erros HTTP definitivos (não-offline) e quebras de contrato reportados via `AppLogger` (`logFalhaSyncOuDownload` / `logError`) com `StackTrace` completo ao Sentry.
