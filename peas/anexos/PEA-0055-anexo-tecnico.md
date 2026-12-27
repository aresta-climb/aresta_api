# Anexo Técnico da PEA-0055: Internacionalização da Camada Web, E-mails OTP, Lojas e Paridade Final do Ecossistema (9 Idiomas)

> **Documento principal:** [PEA-0055: Internacionalização da Camada Web, E-mails de Login, Lojas e Paridade Final do Ecossistema (9 Idiomas)](../PEA-0055-internacionalizacao-web-emails-lojas-ecossistema.md).
>
> Este anexo consolida os contratos exatos de baixo nível, rotas Cloudflare, schemas OpenAPI, estrutura SSG do site, regras do hook de e-mail OTP, especificação de "Store Listings as Code", contrato JSON de `release_notes`, testes de paridade e fatiamento topológico em PRs para orientar a escrita dos OpenSpecs e a implementação sem ambiguidade nos seis repositórios impactados.

---

## 1. Contratos Canônicos em `aresta_api` (PR 1 — Pré-Requisito Global)

### 1.1. Expansão de `src/idiomas_oficiais.py` (Python, Dart e TypeScript)

Estender `aresta_api/src/idiomas_oficiais.py` (mantendo retrocompatibilidade de `IDIOMAS_OFICIAIS_ARESTA` / `idiomasOficiaisAresta`) para emitir o catálogo tipado de metadados dos **9 idiomas oficiais** em `openapi/generated/{python,dart,ts}/idiomas_oficiais.*`:

| `codigo_base` | `codigo_bcp47` | `nome_autonimo` | `eh_rtl` | `og_locale` | `locale_google_play` | `locale_app_store` | Prefixo Web |
|---|---|---|---|---|---|---|---|
| `pt` | `pt-BR` | Português | `false` | `pt_BR` | `pt-BR` | `pt-BR` | `/` *(raiz canônica)* |
| `en` | `en` | English | `false` | `en_US` | `en-US` | `en-US` | `/en` |
| `es` | `es` | Español | `false` | `es_ES` | `es-ES` | `es-ES` | `/es` |
| `fr` | `fr` | Français | `false` | `fr_FR` | `fr-FR` | `fr-FR` | `/fr` |
| `de` | `de` | Deutsch | `false` | `de_DE` | `de-DE` | `de-DE` | `/de` |
| `it` | `it` | Italiano | `false` | `it_IT` | `it-IT` | `it` | `/it` |
| `nl` | `nl` | Nederlands | `false` | `nl_NL` | `nl-NL` | `nl-NL` | `/nl` |
| `ja` | `ja` | 日本語 | `false` | `ja_JP` | `ja-JP` | `ja` | `/ja` |
| `ar` | `ar` | العربية | `true` | `ar_AR` | `ar` | `ar-SA` | `/ar` |

- **Símbolos emitidos**:
  - Python (`openapi/generated/python/idiomas_oficiais.py`): `IDIOMAS_OFICIAIS_ARESTA` + `MetadadosIdiomaAresta` (dataclass frozen) + `CATALOGO_IDIOMAS_OFICIAIS_ARESTA`.
  - Dart (`openapi/generated/dart/idiomas_oficiais.dart`): `idiomasOficiaisAresta` + `class MetadadosIdiomaAresta` (`const`) + `catalogoIdiomasOficiaisAresta`.
  - TypeScript (`openapi/generated/ts/idiomas_oficiais.ts`): `IDIOMAS_OFICIAIS_ARESTA`, `IdiomaOficialAresta`, `interface MetadadosIdiomaAresta` + `CATALOGO_IDIOMAS_OFICIAIS_ARESTA`.

### 1.2. Extensão do Contrato OTP em `openapi/perfil.yaml`

Atualizar o schema `RequisicaoOtpEmailAuth` em `openapi/perfil.yaml` (mantendo o endpoint `POST /auth/v1/otp`) para incluir o campo opcional `data`:

```yaml
RequisicaoOtpEmailAuth:
  type: object
  required:
    - email
  properties:
    email:
      type: string
      format: email
    create_user:
      type: boolean
    data:
      type: object
      description: Metadados iniciais opcionais gravados em user_metadata no primeiro cadastro via OTP.
      properties:
        idioma_preferido:
          type: string
          description: Código base ou tag BCP 47 do idioma ativo na tela do cliente (ex. pt-BR, en, ja, ar).
```

- Regenerar todos os stubs (`python`, `dart`, `ts`) e validar `src/idiomas_oficiais_test.py` + `src/gerador_openapi_test.py` com 100% de cobertura.
- **Proto de tradução de croquis**: `proto/generated/ts/traducao_croqui.ts` já existe e é consumido diretamente pelo Worker `app-links` sem alterações de `.proto`.

---

## 2. Site Institucional em 9 Idiomas (`arestaclimb.com` — PR 2)

### 2.1. Arquitetura SSG Multilíngue no Vite (Sem Duplicação Manual de HTML)

- **Dicionários estruturados**: `src/i18n/<lang>.json` para os 9 idiomas de `IDIOMAS_OFICIAIS_ARESTA` (com `pt` como fonte canônica), contendo títulos, meta descriptions, rótulos de navegação, seções da landing page, textos de `/app`, `/editor`, `/editor/beta`, `/editor/beta/certificado-instalado`, `/404`, textos do seletor de idioma e do banner discreto de sugestão na raiz `/`.
- **Geração no build (`vite.config.js` + plugin SSG)**:
  - Raiz `/` continua servindo `pt-BR` nas rotas atuais (`/`, `/app`, `/editor`, `/editor/beta/`, `/editor/beta/certificado-instalado/`, `/contato`, `/contribuir`, `/termos-de-uso`, `/politica-de-privacidade`, `/politica-de-privacidade-editor`, `/privacidade-contribuidores`, `/termos-de-uso-fixalog`, `/politica-de-privacidade-fixalog`, `/download`, `/comunidade`, `/404`).
  - Os outros 8 idiomas são emitidos sob prefixo `/<lang>/...` com **slugs canônicos idênticos** (ex.: `/en/termos-de-uso`, `/ja/editor`, `/ar/politica-de-privacidade`).
  - Páginas em `/ar/` recebem `<html lang="ar" dir="rtl">`, carregamento de `Noto Sans Arabic`, propriedades CSS lógicas (`margin-inline-start`, `padding-inline-end`, `text-align: start`) e **zero `letter-spacing > 0`** em seletores aplicados a texto árabe.
- **Tradução dos 4 documentos Markdown restantes em `public/docs/<lang>/`** (8 idiomas × 4 arquivos = 32 novos `.md`):
  - `contato.md`
  - `contribuir.md`
  - `politica-de-privacidade-editor.md` *(com aviso obrigatório de prevalência `pt-BR` e validação de linguagem acessível)*
  - `privacidade-contribuidores.md` *(com aviso obrigatório de prevalência `pt-BR` e validação de linguagem acessível)*
  - **Regra crítica de preservação legal**: os 4 documentos legais de aplicativo (`termos-de-uso.md`, `politica-de-privacidade.md`, `termos-de-uso-fixalog.md`, `politica-de-privacidade-fixalog.md`) na raiz `pt-BR` e nas 8 subpastas **NÃO devem ser alterados**, preservando as datas de vigência e impedindo qualquer incremento indevido de `kLegalVersion` (`aresta_app`) ou `kVersaoLegal` (`fixalog`).
- **Reescrita em build-time no `src/vitePluginMarkdownSsg.js`**:
  - Ao pré-renderizar `/<lang>/termos-de-uso` e `/<lang>/termos-de-uso-fixalog`, substituir `href="#privacy-policy"` no HTML compilado por `href="/<lang>/politica-de-privacidade"` e `href="/<lang>/politica-de-privacidade-fixalog"` respectivamente — mantendo os `.md` originais intactos com `(#privacy-policy)` para interceptação nos aplicativos Flutter.
- **Navegação, SEO e Telemetria**:
  - **Cabeçalho**: seletor ISO + autônimo (`PT · Português`, `EN · English`, …, `AR · العربية`, sem bandeiras) trocando apenas o prefixo de idioma da rota atual (inclusive quando o link aponta para `/<lang>/croquis/`).
  - **Banner discreto na raiz `/` (sem redirect automático)**: script leve client-side verifica `navigator.languages`; se o primeiro idioma suportado não for `pt` e o usuário não tiver dispensado o aviso em `localStorage`, exibe banner discreto sugerindo navegar para `/<lang>/`. Googlebot e demais crawlers sempre recebem o HTML `pt-BR` puro na raiz.
  - **`hreflang` e `sitemap.xml`**: cada página pública indexável emite os 9 `<link rel="alternate" hreflang="<bcp47>" href="...">` + `<link rel="alternate" hreflang="x-default" href="https://arestaclimb.com/<rota>">` (apontando para `pt-BR`). `src/vitePluginSitemap.js` inclui todas as rotas públicas nos 9 idiomas com `xmlns:xhtml` e `xhtml:link rel="alternate"`.
  - **Sentry**: manter `src/telemetria.js` (same-origin com Debug IDs via `@sentry/vite-plugin`) ativo em todas as páginas geradas nos 9 idiomas.

### 2.2. Guardas Automatizados no CI (`arestaclimb.com`)

- `npm run coverage` mantendo **100%** em linhas, funções, ramos e instruções (`vitest`).
- Nova suíte `src/i18nSite.test.js` + atualização de `src/documentosLegais.test.js` garantindo:
  1. Paridade 1:1 dos 9 idiomas de `src/i18n/*.json` e `public/docs/<lang>/*.md` com `IDIOMAS_OFICIAIS_ARESTA` de `aresta_api`;
  2. Paridade exata de chaves, placeholders e valores não vazios entre `pt.json` e os 8 dicionários traduzidos;
  3. Presença de `dir="rtl"` no HTML gerado para `/ar/`, `hreflang` completo + `x-default` → `pt-BR` em todas as páginas indexáveis, reescrita correta de `#privacy-policy` no HTML web e zero referências quebradas.

---

## 3. Camada de Borda e E-mail OTP (`aresta_backend` — PRs 3a, 3b e 3c)

### 3.1. Edge Function `supabase/functions/enviar-email-auth` (PR 3a)

- **Gatilho**: Supabase *Send Email Auth Hook* (HTTPS `POST` com `verify_jwt = false` em `config.toml`, autenticado exclusivamente por verificação criptográfica HMAC `standardwebhooks` usando `SEND_EMAIL_HOOK_SECRET`).
- **Ações cobertas (`email_data.email_action_type`)**: `magiclink` / `signup` / `email` (login OTP de 6 dígitos), `recovery`, `email_change` (respeitando mapeamento duplo `token`+`token_hash_new` para e-mail atual e `token_new`+`token_hash` para novo e-mail quando Secure Email Change estiver ativo) e `reauthentication`.
- **Resolução de idioma determinística (cascata fechada)**:
  1. Consulta `public.perfis.idioma_preferido` por `user.id` (via `SUPABASE_SECRET_KEY` / `service_role`);
  2. Se ausente/vazio, lê `user.user_metadata.idioma_preferido`;
  3. Normaliza a tag base BCP 47 contra `IDIOMAS_OFICIAIS_ARESTA`;
  4. **Fallback obrigatório**: `"pt"` (`pt-BR`) tanto para valor ausente quanto para idioma fora dos 9 oficiais.
- **Renderização e entrega**:
  - Templates HTML + texto puro nos 9 idiomas (`templates_email_auth.ts`), com `lang="<bcp47>"`, `dir="rtl"` para `ar` e código OTP destacado (`{{token}}`).
  - Entrega pela API oficial do Resend (`POST https://api.resend.com/emails`) reutilizando `RESEND_API_KEY` e `REMETENTE_EMAIL_CONTA_ARESTA` com retentativa exponencial e erro higienizado sem PII.
- **Observabilidade Sentry e Fail-Fast**:
  - Assinatura HMAC inválida retorna HTTP `401` (sem vazar segredo).
  - Erro HTTP definitivo do Resend ou falha na consulta a `public.perfis` chama `relatarErroSentry` (sem incluir e-mail ou código OTP) e retorna erro explícito (`500`) para que o Supabase Auth não silencie a falha.
  - Suporta rota/modo de saúde read-only (`GET` autenticado por segredo interno) no smoke test pós-deploy de `deploy-functions.yml`, garantindo que `RESEND_API_KEY` e `SEND_EMAIL_HOOK_SECRET` estejam configurados.
- **Passo único operacional documentado**: após o merge e deploy de `enviar-email-auth`, configurar `SEND_EMAIL_HOOK_SECRET` nos secrets do Supabase e habilitar o *Send Email Hook* no Dashboard do Supabase (rollback imediato basta desabilitar o hook).
- **Testes**: paridade 1:1 com `IDIOMAS_OFICIAIS_ARESTA`, verificação de assinatura HMAC válida/inválida, cascata de idioma (`perfis` > `user_metadata` > `pt`), `dir="rtl"` no Árabe, `email_change` com e sem Secure Email Change, micro-servidor HTTP local simulando Resend e PostgREST.

### 3.2. Portal de Verificação de Laudos `cloudflare/fixalog` (`fixalog.app/v/:id` — PR 3b)

- **Escopo**: localizar integralmente a casca HTML em `renderizador_pagina_laudo.ts` e `index.ts` nos **9 idiomas** (`renderizarPaginaPublicaLaudo`, `renderizarPaginaEmAnaliseLaudo`, páginas de erro `404`, `451` e estados de verificação).
- **Resolução de idioma (sem alterar URLs físicas de QR Code)**:
  1. Query string explícita `?lang=<codigo>` (se válido em `IDIOMAS_OFICIAIS_ARESTA`);
  2. Cabeçalho HTTP `Accept-Language` (negociação por `q`-value contra `IDIOMAS_OFICIAIS_ARESTA`);
  3. Idioma nativo extraído do pacote `.epub` (`dc:language` / `<html lang="...">` do `relatorio.xhtml`);
  4. **Fallback final**: `"pt"` (`pt-BR`).
- **Imutabilidade criptográfica e RTL**:
  - A casca do portal aplica `<html lang="<bcp47>" dir="rtl|ltr">` e seletor discreto ISO + autônimo no cabeçalho (navegando com `?lang=<base>`).
  - O container do miolo XHTML extraído do `.epub` recebe explicitamente seu próprio `lang` e `dir` originais (`ltr` ou `rtl`), preservando 100% da integridade da assinatura XML-DSig sem jamais reescrever o conteúdo pericial.
  - Incluir `Vary: Accept-Language` nas respostas HTML sem `?lang=` para evitar mistura de idioma em cache intermediário.
  - Atualizar e testar os hashes SHA-256 dos cabeçalhos `CABECALHO_CSP_LAUDO_PUBLICO` e `CABECALHO_CSP_EM_ANALISE` caso o seletor use script inline (ou implementá-lo em `<nav>` / links `<a>` puros sem JS adicional, mantendo a CSP inalterada).
- **Testes**: paridade 1:1 de todas as chaves de casca com `IDIOMAS_OFICIAIS_ARESTA`, cascata `?lang=` > `Accept-Language` > idioma do EPUB > `pt`, preservação de `dir` distinto entre casca e miolo assinado, e validação estrita de CSP/XSS.

### 3.3. Vitrine Web e Deep-Links `cloudflare/app-links` (PR 3c)

- **Novas rotas em `cloudflare/app-links/wrangler.jsonc`**:
  - Adicionar exatamente 8 padrões de rota:
    `arestaclimb.com/en/croquis*`, `arestaclimb.com/es/croquis*`, `arestaclimb.com/fr/croquis*`, `arestaclimb.com/de/croquis*`, `arestaclimb.com/it/croquis*`, `arestaclimb.com/nl/croquis*`, `arestaclimb.com/ja/croquis*`, `arestaclimb.com/ar/croquis*`.
- **Leitura de `traducoes/<locale>.binarypb` na borda**:
  - Estender `ClienteServingCdn` com `obterPacoteTraducaoCroqui(idSlug, locale, checksumSha256)` consumindo `https://serving.arestaclimb.com/v4/croquis/<idSlug>/traducoes/<locale>.binarypb?v=<checksum>` com cache imutável de 1 ano (`cf.cacheEverything`) e decodificação via `decodificarPacoteTraducaoCroqui` de `aresta_api/proto/generated/ts/traducao_croqui.ts`.
  - Verificar primeiro em `croqui.precomputado.idiomas_traducao_disponiveis` e em `croqui.arquivos_externos` se o idioma alvo existe para aquele croqui:
    - **Existente**: aplicar overlay sobre textos de croqui, setores, grupos, vias, páginas e `og:description`; renderizar selo discreto transparente caso `origem_traducao` indique IA ou `traducao_desatualizada == true`.
    - **Ausente para um croqui novo**: manter a casca da página no idioma da URL, exibir o conteúdo no `idioma_original` com aviso transparente de conteúdo no idioma original (zero tradução inventada).
    - **Erro inesperado (HTTP 5xx ou corrupção em arquivo listado em `arquivos_externos`)**: relatar obrigatoriamente ao Sentry via `relatarErroSentry` (com `croqui_uid` e `locale`) antes do fallback seguro da página.
- **SEO, `hreflang`, RTL e Deep-Links**:
  - Todas as páginas de `/croquis` e `/<lang>/croquis/...` emitem `lang`, `dir` (`rtl` para `ar`), `og:locale` (de `CATALOGO_IDIOMAS_OFICIAIS_ARESTA`), seletor ISO + autônimo no cabeçalho e `<link rel="alternate" hreflang="...">` + `x-default` apontando para a URL `pt-BR` sem prefixo.
  - `renderizarSitemapVitrine` emite URLs para todos os 9 idiomas com `xhtml:link rel="alternate"`.
  - Rotas sem prefixo de placas QR (`app.arestaclimb.com/...` e `aresta.cc`): resolvem `?lang=` → `Accept-Language` → `pt-BR` (com `Vary: Accept-Language` quando sem `?lang=`) e aplicam a mesma tradução na tela de fallback web.

---

## 4. Lojas como Código, `release_notes` JSON e Polimentos nos Apps (`aresta_app` e `fixalog`)

### 4.1. Estrutura Versionada das Fichas de Loja (`lojas/metadados/`)

Em ambos os repositórios (`aresta_app/lojas/metadados/` e `fixalog/lojas/metadados/`), versionar apenas texto puro (YAML/JSON) — **proibido versionar PNGs binários de screenshots no Git**:

```text
lojas/
  metadados/
    fichas/
      pt-BR.yaml   # Fonte canônica (título, subtítulo/descrição curta, descrição completa, keywords, promo, urls)
      en.yaml
      es.yaml
      fr.yaml
      de.yaml
      it.yaml
      nl.yaml
      ja.yaml
      ar.yaml
    screenshots/
      roteiro.yaml # Lista de 5 telas (chaves de rota/estado, dispositivo alvo, legendas por idioma e tema)
```

- **Validador de CI (executado em todo PR no `pr-code-validator.yml`)**:
  - Exige paridade 1:1 com `catalogoIdiomasOficiaisAresta` de `aresta_api`.
  - Valida limites duros das lojas (*Fail-Fast*):
    - Google Play: título ≤ 30 chars, descrição curta ≤ 80 chars, descrição completa ≤ 4000 chars.
    - App Store Connect: nome ≤ 30 chars, subtítulo ≤ 30 chars, palavras-chave ≤ 100 chars (separadas por vírgula), descrição ≤ 4000 chars, texto promocional ≤ 170 chars.
  - Valida que `url_privacidade` aponta para a URL localizada correspondente em `arestaclimb.com` (ex.: `https://arestaclimb.com/ja/politica-de-privacidade` / `.../politica-de-privacidade-fixalog`, raiz sem prefixo para `pt-BR`).
  - Valida paridade 1:1 das legendas em `screenshots/roteiro.yaml` nos 9 idiomas.

### 4.2. Workflow Manual `sincronizar_fichas_lojas.yml` (Captura + Composição + Publicação)

Em `aresta_app/.github/workflows/sincronizar_fichas_lojas.yml` e `fixalog/.github/workflows/sincronizar_fichas_lojas.yml`:

- **Gatilho**: exclusivamente `workflow_dispatch` com inputs:
  - `dry_run` (`boolean`, padrão `true`): executa captura + composição + validação e sobe o **artifact de pré-visualização** (`preview-fichas-lojas`) sem publicar nas lojas.
  - `publicar_google_play` (`boolean`, padrão `true`) e `publicar_app_store` (`boolean`, padrão `true`).
  - `versao_app_store` (`string`, opcional): versão editável alvo no App Store Connect (quando omitido, detecta versão `PREPARE_FOR_SUBMISSION` existente).
- **Pipeline de screenshots automatizado**:
  1. **Captura real**: sobe o app em modo determinístico de captura (fixture de croqui traduzido real no `aresta_app`; dados de vistoria reais de demonstração no `fixalog`) no emulador Android KVM (mesma infraestrutura já usada no smoke test de `build_android.yml`) iterando sobre os **9 idiomas** para gerar telas brutas sem dados fictícios vazando para código de produção (código de captura confinado a `integration_test/` / `tool/`).
  2. **Composição com moldura e legenda localizada**: compositor Flutter (via `flutter test` / renderizador Skia/Impeller com `Montserrat`/`NotoSans`, `NotoSansArabic` RTL e `NotoSansJP` disponíveis apenas no pacote de ferramentas de teste) gera os PNGs finais nas resoluções exatas exigidas:
     - Google Play: `1080×1920` (9:16).
     - App Store Connect: iPhone 6.9" (`1320×2868`) ou 6.5" (`1284×2778`).
  3. **Publicação (somente quando `dry_run == false`)**:
     - Google Play: script Python com `google-api-python-client` (`androidpublisher v3`) atualiza `edits.listings.update` e `edits.images` para todos os 9 `locale_google_play` em uma única transação atômica.
     - App Store Connect: gera a árvore temporária no formato esperado pelo Fastlane `deliver` (`metadata/<locale_app_store>/` + `screenshots/<locale_app_store>/`) e executa a lane dedicada `sincronizar_fichas` no `Fastfile` criando/atualizando as 9 localizações com `submit_for_review: false`.

### 4.3. Contrato JSON Estrito de `release_notes` (`release_new_app_version.yml`)

- Em `aresta_app` e `fixalog`, o input `release_notes` de `release_new_app_version.yml` passa a exigir **JSON estrito** mapeando os 9 idiomas canônicos (`pt-BR`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar`), por exemplo:
  ```json
  {"pt-BR":"...","en":"...","es":"...","fr":"...","de":"...","it":"...","nl":"...","ja":"...","ar":"..."}
  ```
- **Validação Fail-Early em `prepare_release`** (via script versionado e testado em `tool/release_tools/`):
  - Rejeita texto solto não-JSON, idioma ausente, chave desconhecida, texto vazio ou qualquer idioma acima de **500 caracteres** (limite duro do Google Play).
- **Consumo no Android (`build_android.yml`)**:
  - Gera os 9 arquivos `whatsnew-<locale_google_play>` em `build/whatsnew/` para `r0adkll/upload-google-play` e o array completo `[{"language": "<locale_google_play>", "text": "..."}]` no fallback `androidpublisher v3` (Fixalog).
- **Consumo no iOS (`submit_ios_review.yml` + `Fastfile`)**:
  - Converte o JSON para o mapa `{ '<locale_app_store>' => texto }` + `'default' => notas['pt-BR']` passado a `deliver(..., release_notes: mapa_notas)`.

### 4.4. Polimentos Técnicos nos Apps

- **Android 13+ Per-App Language (`aresta_app` e `fixalog`)**:
  - Criar `android/app/src/main/res/xml/locales_config.xml` declarando os 9 locales BCP 47 (`pt-BR`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar`).
  - Referenciar `android:localeConfig="@xml/locales_config"` em `<application>` no `AndroidManifest.xml` (com teste arquitetural garantindo paridade 1:1 com `idiomasOficiaisAresta`).
- **`BetterFeedback` nos 9 idiomas no `aresta_app`**:
  - Portar `DelegadoLocalizacaoFeedback` via `slang` (mesmo padrão da PEA-0049 no `fixalog`), adicionando as chaves de feedback em `frontend/lib/i18n/<locale>/` para todos os 9 idiomas (inclusive `it` e `nl`), registrando o delegado em `BetterFeedback(localizationsDelegates: [...])` e removendo o fallback `localeFeedbackCompativel` de `catalogo_idiomas_app.dart` (corte limpo, Princípio VIII).
- **Envio de `idioma_preferido` no login OTP (`aresta_app`)**:
  - Passar `data: DadosOtpEmailAuth(idiomaPreferido: controladorIdioma.idiomaAtual.codigoBcp47)` na chamada `POST /auth/v1/otp` do `ServicoAutenticacao`.

---

## 5. Paridade Canônica e OTP no `aresta_db` (PR 4)

1. **`editor/core/traducoes_croqui.py`**: derivar/validar `IDIOMAS_SUPORTADOS` diretamente contra `aresta_api/openapi/generated/python/idiomas_oficiais.py` (`CATALOGO_IDIOMAS_OFICIAIS_ARESTA`), incluindo teste automatizado em `editor/core/traducoes_croqui_test.py` garantindo paridade 1:1 de códigos BCP 47, nomes autônimos e flag RTL.
2. **Cliente Auth OTP do Editor Desktop**: atualizar a chamada `POST /auth/v1/otp` (usando o DTO gerado de `aresta_api`) para enviar `data: {"idioma_preferido": "pt-BR"}`.

---

## 6. Fatiamento Topológico de PRs e Matriz de Verificação

| Ordem | Repositório | Escopo do PR | Dependência |
|---|---|---|---|
| **1** | `aresta_api` | Expansão de `idiomas_oficiais` (metadados + locales de loja) e `data.idioma_preferido` em `openapi/perfil.yaml` + stubs gerados | Nenhuma (merge primeiro) |
| **2** | `arestaclimb.com` | SSG Vite em 9 idiomas, 4 novos `.md` traduzidos (32 arquivos), reescrita web `#privacy-policy`, `hreflang`/`sitemap`, RTL e suíte Vitest 100% | PR 1 |
| **3a** | `aresta_backend` | Edge Function `enviar-email-auth` (Send Email Hook HMAC + Resend nos 9 idiomas + Sentry + smoke test read-only) | PR 1 |
| **3b** | `aresta_backend` | Worker `fixalog` (`fixalog.app/v/:id` em 9 idiomas + RTL + preservação de miolo XML-DSig e CSP) | PR 1 |
| **3c** | `aresta_backend` | Worker `app-links` (8 rotas `/<lang>/croquis*`, `traducao_croqui.ts` via CDN, `hreflang`, RTL e deep-links) | PR 1 e PR 2 *(links cruzados com site)* |
| **4** | `aresta_db` | Paridade `traducoes_croqui.py` com `aresta_api` + `data.idioma_preferido: "pt-BR"` no login OTP | PR 1 |
| **5a** | `aresta_app` | `DelegadoLocalizacaoFeedback` (`it`/`nl`), `android:localeConfig` e envio de `data.idioma_preferido` no OTP | PR 1 |
| **5b** | `aresta_app` | `lojas/metadados/` (9 idiomas), `release_notes` JSON estrito e workflow `sincronizar_fichas_lojas.yml` | PR 1 e PR 2 *(URLs localizadas de privacidade)* |
| **6a** | `fixalog` | `android:localeConfig` + teste de paridade com `aresta_api` | PR 1 |
| **6b** | `fixalog` | `lojas/metadados/` (9 idiomas), `release_notes` JSON estrito e workflow `sincronizar_fichas_lojas.yml` | PR 1 e PR 2 *(URLs localizadas de privacidade)* |
