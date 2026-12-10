# PEA-0005: Câmeras Meteorológicas nos Picos, Detecção Visual de Chuva e Boletim Regional

- **PEA**: PEA-0005
- **Status**: Em Revisão
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-09
- **Repositórios Impactados**: aresta_api, aresta_db, aresta_backend, aresta_app

## 1. Resumo

Implanta uma rede de câmeras externas nos acessos dos picos de escalada com Wi-Fi parceiro (iniciando com pilotos em **Igarapé** e **Gruta da Lapinha**) integrada ao ecossistema Aresta Climb para três entregas conjuntas: (1) visualização quase em tempo real do céu e da parede (`2–3 min`) com slider interativo das últimas `4 horas` no `aresta_app` e página web; (2) classificação automática de chuva e superfície molhada a cada `10 minutos` com retenção de `90 dias`, fornecendo estimativa auditável de há quanto tempo choveu no pico e fonte da verdade (*ground truth*) para calibrar fontes de radar e satélite; e (3) envio automatizado de boletins matinais aos sábados e domingos nos grupos regionais de WhatsApp de cada pico.

## 2. Problema e Motivação

Decidir se um pico está seco e escalável antes de pegar estrada ainda depende de fontes remotas com resolução espacial grosseira (`~10 km` a `~31 km` em satélites/reanálises e `~1,1 km` em radares meteorológicos) ou de perguntas manuais repetidas toda sexta e sábado nos grupos de WhatsApp. Em microclimas orográficos de serra e vale, é frequente chover na cidade vizinha enquanto a parede permanece seca — ou cair uma pancada localizada na rocha que o satélite não registra com precisão.

Instalar câmeras IP externas com boa sensibilidade noturna apontadas para o maciço e um trecho de solo de referência na portaria/pousada parceira resolve essa incerteza na raiz com observação visual direta, agrega valor diário incomparável ao escalador, recompensa anfitriões locais com visibilidade e cria um canal orgânico recorrente de aquisição de usuários todo fim de semana via WhatsApp.

## 3. Experiência do Usuário e Operação Offline

1. **No aplicativo móvel (`aresta_app`)**:
   - **Modo Online**: nos picos equipados com câmera, o Hub do Pico exibe a foto mais recente da parede (atualizada a cada `2–3 minutos`), o crédito clicável do anfitrião local que cede energia e Wi-Fi (`"Câmera em parceria com <Nome>"`), o tempo decorrido desde a última chuva detectada com o percentual de cobertura observada (`"Monitorado X% dos últimos 4 dias"`) e um **slider interativo de timeline das últimas 4 horas** para o escalador arrastar e observar a evolução das nuvens, neblina ou abertura de sol.
   - **Fusão com Radar/Satélite e Zero Dados Inventados**: quando a câmera possuir cobertura alta (`>= 90%` nos últimos `4 dias` e sem queda de sinal durante eco de radar na célula), a observação visual da câmera é **soberana** na avaliação de umidade do pico — podendo desmentir falsos positivos do radar regional ou confirmar chuva local não vista pelo satélite. Se houver queda relevante de energia/Wi-Fi na câmera, o sistema jamais presume que não choveu: aplica fusão conservadora com o radar e explicita a janela sem monitoramento (`"Câmera sem sinal das HH:MM às HH:MM"`). Se a câmera estiver offline no momento da consulta, exibe explicitamente há quanto tempo está sem sinal e o horário real da última captura.
   - **Modo Offline (no pé da via / sem sinal)**: fotos da câmera e os frames da timeline de `4 horas` operam **exclusivamente online** (não são pré-baixados nem cacheados em disco para uso offline, pois sem sinal no próprio pico o escalador já enxerga a parede presencialmente). Apenas o resumo textual ultraleve de última chuva observada e cobertura da câmera (`< 200 bytes`/pico) é sincronizado junto ao snapshot global de clima para consulta offline durante o deslocamento.

2. **Na Vitrine Web (`arestaclimb.com/croquis`)**:
   - Exibe gratuitamente a foto atual da câmera, o resumo de há quanto tempo choveu e o crédito clicável do anfitrião parceiro.
   - Reserva o **Slider Interativo das últimas 4 horas**, o histórico detalhado de secagem e os croquis offline como gancho direto de conversão (`"Abra no app gratuito Aresta Climb para arrastar as últimas 4h e baixar o croqui"`), acionando Universal Links / App Links ou redirecionando às lojas.

3. **Nos Grupos Regionais de WhatsApp (`waha-gcp`)**:
   - Aos sábados e domingos pela manhã, um número oficial dedicado dispara automaticamente no grupo específico de cada região/pico apenas o boletim do respectivo pico.
   - O envio ocorre dinamicamente **`~15 a 20 minutos` após o nascer do sol local do pico** (com *jitter* aleatório entre grupos para prevenção anti-spam), garantindo sempre a primeira foto com luz natural tanto no inverno quanto no verão, acompanhada de há quanto tempo choveu, menção discreta ao anfitrião parceiro e link curto rastreável para abrir a câmera no Aresta.
   - Caso a câmera do pico esteja offline (`> 45 min` sem imagem nova) na manhã do disparo, o bot **suprime a postagem no grupo** (evitando ruído ou foto defasada) e registra o incidente operacional no GitHub.

4. **Privacidade (LGPD) e Manutenção Física**:
   - Todas as imagens passam por desfoque gaussiano automático estilo *Street View* em rostos humanos e placas de veículos antes de qualquer gravação pública; quadros com pessoa obstruindo a lente em primeiro plano são descartados antes da publicação.
   - Falhas de campo nunca disparam alertas de emergência de software: se uma câmera ficar offline, suja (ex.: teia de aranha) ou desalinhada por `> 8 horas`, ou falhar no boletim de fim de semana, o sistema abre automaticamente uma GitHub Issue deduplicada com a label `manutencao-camera`, fechando-a automaticamente assim que leituras saudáveis forem restabelecidas.

## 4. Fora de Escopo

- **Streaming contínuo de vídeo ao vivo (RTSP/RTMP/HLS/WebRTC)** e instalação de Mini-Gateways Linux/Raspberry nos picos (bem como campos especulativos de vídeo nos contratos atuais — corte limpo *YAGNI*). O vídeo ao vivo adiciona pouco valor em cima de uma foto tirada nos últimos 3 minutos, mas complica significativamente o sistema e o custo para manter várias câmeras. Ter um histórico de fotos das últimas 4 horas é muito mais útil ao escalador do que vídeo ao vivo.
- **Cache offline de imagens ou timelapses das câmeras** no armazenamento local do dispositivo móvel.
- **Envio de mensagens diretas individuais (DMs)** no WhatsApp (a integração restringe-se estritamente aos grupos comunitários regionais cadastrados).
- **Coleta ou raspagem (*scraping*) de imagens de plataformas comerciais fechadas de terceiros** para montagem de dataset de treinamento.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

## 5. Impacto em Contratos e Repositórios

- **Contratos `aresta_api`**:
  - `proto/croqui.proto`: adição da mensagem `CameraPico` vinculada a `Pico` contendo estritamente metadados públicos (`id`, `nome`, `orientacao`, `localizacao`, `nome_anfitriao` e `url_anfitriao`, proibindo credenciais ou IPs internos).
  - `openapi/cameras.yaml`: novo contrato OpenAPI 3.1 para consulta pública do snapshot atual, lista de frames da timeline rolante de `4 horas`, série recente de estado visual (`seco`, `chovendo`, `superficie_molhada`, `neblina`) e saúde/cobertura da câmera por qualquer consumidor (`aresta_app`, `aresta_backend` e ferramentas externas), além da rota interna autenticada de ingestão a partir do receptor SFTP.
  - `openapi/clima.yaml`: extensão de `LinhaEstadoClimaPicos` com o resumo compacto de observação por câmera (`ultima_chuva_camera_em`, `cobertura_4d_percentual`, `status_camera` e `lacuna_durante_eco_radar`) para consumo unificado pelo app.
  - `openapi/app_links.yaml`, `sql/catalogo.sql` e `sql/catalogo_d1.sql`: inclusão dos metadados básicos de presença de câmera e anfitrião no índice compilado do catálogo para SSR em borda sem leitura extra de `.binarypb` quando desnecessário.
- **`aresta_db`**:
  - Compilação dos metadados públicos de `CameraPico` do YAML/Protobuf para o catálogo SQLite/D1 e cadastro inicial das câmeras nos croquis piloto (`br_mg_igarape_pedra_grande` e `br_mg_lagoa_santa_gruta_da_lapinha`).
- **`aresta_backend`** *(detentor exclusivo de toda infraestrutura `cloudflare/` e `supabase/`)*:
  - **Receptor SFTP e Anonimização LGPD (`cloudflare/alertas/infra`)**: micro-serviço containerizado na VM GCP `e2-micro` que recebe os uploads FTPS/SFTP agendados das câmeras IP (equipadas com cartão MicroSD *High Endurance* e *Automatic Network Replenishment* ativo, LED noturno desligado), executa detecção local ultraleve em ONNX Runtime (`face_detection_yunet.onnx` `340 KB` `Apache-2.0` + `yolo-v9-t-384-license-plate-end2end.onnx` `7,8 MB` `MIT`), descarta quadros com obstrução de pessoa em close por área de *bounding box*, aplica *blur* elíptico suave em rostos/placas, converte para `.webp` e envia ao Worker/Cloudflare R2.
  - **Worker de Câmeras, R2 e Gemini Decisions API (`cloudflare/cameras` + `supabase/migrations`)**: gerencia o bucket Cloudflare R2 em duas janelas (`2–3 min` retidos apenas pelas últimas `4 horas` em buffer rolante; `10 em 10 min` retidos por `90 dias` como fotos `.webp` individuais). A cada `10 min`, avalia o frame único em uma só passada via **Gemini Decisions API** (`gemini-decision-1` no SDK `@google/genai`, obtendo probabilidades calibradas `0..1` e zero tokens de saída para chuva ativa, estado de superfície, neblina, lente suja/desalinhada e PII escapado/obstrução, operando primariamente com chave do **Free Tier** do Google AI Studio e failover explícito em HTTP `429` para chave **Paid Tier 1** pré-paga), grava a série auditável no Supabase PostgreSQL (`leituras_cameras_picos` + consolidação em `estado_clima_picos`), gerencia abertura e auto-fechamento de GitHub Issues `manutencao-camera` (`> 8h` degradada ou falha no boletim) e aciona o boletim matinal de sábado/domingo por pico via `waha-gcp` (enviando a foto nativamente na mensagem `~15–20 min` após o nascer do sol calculado localmente por equação astronômica determinística NOAA sobre a `latitude`/`longitude` do pico, sem custo de IA ou API externa).
  - **Vitrine Web (`cloudflare/app-links`)**: enriquece o corpo da página `arestaclimb.com/croquis/<uid>/<slug>` com exibição aberta da foto atual + última chuva + anfitrião e CTA de bloqueio/conversão do slider de `4h` para o app, preservando inalterado o `og:image` oficial da capa do croqui (`thumbnail.webp`) e o cache SSR da página.
- **`aresta_app`**:
  - Consome exclusivamente os clientes e DTOs gerados de `frontend/lib/aresta_api`, atualiza `CalculadoraUmidadePico` com a regra de soberania/fusão conservadora da câmera e adiciona o componente online da câmera + slider fluido de `4 horas` no Hub do Pico respeitando o orçamento estrito de meio frame (`< 4 ms` a 120fps, com decodificação de imagens fora do caminho síncrono de pintura e zero bloqueio do UI Isolate).

## 6. Fluxo de Dados e Arquitetura

```mermaid
flowchart TD
    Cam["Camera IP Externa F1.0 com MicroSD ANR (Igarape / Lapinha)"] -->|"Upload agendado FTPS/SFTP a cada 2-3 min"| Receptor["Micro-Receptor na VM e2-micro (Blur ONNX YuNet + Placas + WebP)"]
    Receptor -->|"Descarta close-up obstruido ou envia WebP limpo"| WorkerCam["Worker cloudflare/cameras (aresta_backend)"]
    WorkerCam -->|"Buffer rolante 4h (2-3 min) + Arquivo 90d (10 min)"| R2["Cloudflare R2 (cameras.arestaclimb.com, Egress Zero)"]
    WorkerCam -->|"Cron 10 min: avalia 1 frame (chuva, solo, neblina, saude, PII) com failover 429 Free -> Tier 1"| DecisionsAPI["Gemini Decisions API (gemini-decision-1, 0 output tokens)"]
    DecisionsAPI -->|"Scores calibrados 0..1 + % cobertura 4d"| Supa["Supabase Postgres (leituras_cameras_picos + estado_clima_picos)"]
    WorkerCam -->|"Offline/suja > 8h ou falha boletim (auto-close ao recuperar)"| GHIssue["GitHub Issue label manutencao-camera"]
    WorkerCam -->|"Sab/Dom amanhecer NOAA + 15-20 min (com jitter)"| Waha["waha-gcp Numero Oficial -> Grupos Regionais WhatsApp"]
    R2 -->|"Foto atual no corpo da pagina (og:image segue capa do croqui)"| AppLinks["Vitrine SSR cloudflare/app-links (arestaclimb.com/croquis)"]
    AppLinks -->|"CTA Slider 4h + Deep Link"| App["aresta_app (Foto + Slider 4h Online + Umidade Soberana)"]
    R2 -->|"Frames WebP sob demanda"| App
    Supa -->|"API publica OpenAPI + calibracao satelite/radar 90d"| App
```

Na camada de apresentação do `aresta_app`, a troca de quadros durante o arraste do slider de `4 horas` utiliza pré-carregamento assíncrono controlado e `gaplessPlayback` sobre os `.webp` já redimensionados na ingestão, mantendo o custo de renderização no Isolate principal confortavelmente abaixo de `4 ms` por quadro.

## 7. Alternativas Descartadas e Riscos

- **Streaming de vídeo contínuo ou sob demanda (HLS/WebRTC) com Mini-Gateway local**: descartado para evitar instalar e manter mini-PCs Linux sujeitos a corrupção de cartão SD em quedas de energia rural, evitar violação dos Termos de Serviço do Cloudflare Tunnel gratuito para tráfego de vídeo público e porque fotos HD a cada `2–3 min` combinadas ao slider das últimas `4h` carregam instantaneamente em 3G/4G de estrada mostrando a tendência real do céu.
- **Uso do `EgoBlur Gen 2` (`~800 MB` em PyTorch) na VM `e2-micro` ou *Privacy Mask* preta fixa na câmera**: o `EgoBlur Gen 2` exige `~3–4 GB` de RAM e causaria *OOM-Kill* na VM `e2-micro` (`1 GB` RAM), enquanto retângulos pretos estáticos degradam a fotografia do pico; a dupla ONNX `YuNet + YOLOv9-t-plate` (`~8 MB`) entrega o mesmo desfoque estilo *Street View* em `< 40 ms` de CPU.
- **Armazenar o histórico de 90 dias como vídeo `.mp4` (diff inter-frame)**: descartado porque intervalos de `10 minutos` têm grande variação de nuvens e sombras (baixa compressão inter-frame adicional sobre WebP), inviabilizando o acesso aleatório `O(1)` por URL quando `90 dias` de fotos `.webp` separadas (`~1,4 GB`/pico) já cabem com folga na cota gratuita do Cloudflare R2 (`10 GB`).
- **Geração textual JSON via LLMs generativas (`Flash-Lite` / `Workers AI Llama Vision`) em vez da `Gemini Decisions API` (`gemini-decision-1`)**: descartada porque a Decisions API avalia todas as perguntas fechadas em uma única passada de *prefill* (`~150–250 ms`), elimina erros de formatação JSON e cobrança de tokens de saída (`0` output tokens), entrega probabilidades calibradas (`0..1`) para filtrar leituras noturnas inconclusivas e oferece `10.000 requisições/dia` gratuitas com transbordo barato (`US\$ 0,10 / 1M tokens`) em chave Tier 1.
- **Raspagem de imagens do `climaaovivo.com.br` para pré-treinar classificador**: descartada por restrições de Termos de Uso/direitos autorais e forte viés de domínio (*domain shift* de asfalto/telhados urbanos frente ao calcário e gnaisse dos picos), preferindo construir nosso próprio dataset rotulado nos picos piloto auditado contra pluviômetros públicos oficiais (CEMADEN e INMET/Confins).
- **Riscos mapeados e mitigação**:
  1. *Variação de suporte a FTP agendado entre sub-linhas Wi-Fi (`DS-2CV` vs. `DS-2CD`/`VIPW`)*: mitigado comprando e homologando `1 unidade` em bancada dentro do prazo de devolução antes de adquirir lotes.
  2. *Bloqueio anti-spam no WhatsApp (`waha:noweb`)*: mitigado operando número dedicado exclusivamente em grupos comunitários opt-in (zero DMs), `1 envio` matinal por pico sábado/domingo com *jitter* temporal e mensagem contextual útil com foto inédita.
  3. *Queda de energia durante tempestade mascarando chuva*: mitigado enquadrando superfície testemunha (solo/rocha que permanece molhada após religar) somada à fusão conservadora com radar sempre que houver lacuna de cobertura.
