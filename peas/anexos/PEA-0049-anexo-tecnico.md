# Anexo Técnico da PEA-0049: Migração do Fixalog para 9 Idiomas com `slang`, Protocolos, Laudos e Guardas de CI

> **Documento principal:** [PEA-0049: Internacionalização Global do Fixalog em 9 Idiomas com Motor Unificado (`slang`)](../PEA-0049-internacionalizacao-fixalog-9-idiomas-slang.md).
>
> Este anexo consolida os detalhes técnicos de baixo nível (configuração do `slang`, inventário de desvios auditados, estrutura dos protocolos YAML, preservação das fontes dos laudos EPUB/PDF, documentos legais, permissões nativas iOS, guardas de CI e fatiamento em PRs) para orientar o OpenSpec e a implementação sem ambiguidade nos repositórios `arestaclimb.com` e `fixalog`.

---

## 1. Catálogo Canônico de 9 Idiomas (Sem Novos Contratos em `aresta_api`)

O catálogo oficial de **9 idiomas** já está definido em `aresta_api/src/idiomas_oficiais.py` e gerado automaticamente em:

- `aresta_api/openapi/generated/dart/idiomas_oficiais.dart` (`idiomasOficiaisAresta`)
- `aresta_api/openapi/generated/ts/idiomas_oficiais.ts` (`IDIOMAS_OFICIAIS_ARESTA`)
- `aresta_api/openapi/generated/python/idiomas_oficiais.py` (`IDIOMAS_OFICIAIS_ARESTA`)

| Tag BCP 47 (`slang`) | Código curto (`SQLite` / `protocols/i18n` / `legal`) | Nome Autônimo | Direção | Fontes embarcadas (UI + EPUB 3) |
|---|---|---|---|---|
| `pt-BR` | `pt` *(docs legais na raiz `public/docs/`)* | Português | `LTR` | `NotoSans` (Regular + Bold) |
| `en` | `en` | English | `LTR` | `NotoSans` *(fallback global padrão)* |
| `es` | `es` | Español | `LTR` | `NotoSans` |
| `fr` | `fr` | Français | `LTR` | `NotoSans` |
| `de` | `de` | Deutsch | `LTR` | `NotoSans` |
| `it` | `it` *(novo)* | Italiano | `LTR` | `NotoSans` |
| `nl` | `nl` *(novo)* | Nederlands | `LTR` | `NotoSans` |
| `ja` | `ja` | 日本語 | `LTR` | `NotoSans` + `NotoSansJP` (Regular + Bold, ~5,45 MB) |
| `ar` | `ar` | العربية | `RTL` | `NotoSans` + `NotoSansArabic` (Regular + Bold, ~282 KB) |

- **Negociação hierárquica BCP 47**: `ResolvedorIdioma` deve aceitar tags curtas (`pt`, `it`, `nl`) e regionais (`pt-BR`, `pt-PT`, `en-US`, `it-IT`, `nl-NL`, `nl-BE`, `ar-SA`, `ja-JP`), normalizando para o código canônico suportado (com fallback global para `en`).
- **Compatibilidade de persistência SQLite (`configuracao_app.idioma_preferido`)**: manter armazenamento compatível com valores já persistidos (`'pt'`, `'en'`, `'es'`, `'fr'`, `'de'`, `'ar'`, `'ja'`) e novos (`'it'`, `'nl'`), sem exigir migração destrutiva de tabela.

---

## 2. Alterações em `arestaclimb.com` (PR 1 — Pré-Requisito Legal)

1. **Novos documentos legais do Fixalog (4 arquivos)**:
   - `public/docs/it/termos-de-uso-fixalog.md`
   - `public/docs/it/politica-de-privacidade-fixalog.md`
   - `public/docs/nl/termos-de-uso-fixalog.md`
   - `public/docs/nl/politica-de-privacidade-fixalog.md`
2. **Requisitos obrigatórios de conteúdo**:
   - Manter a mesma data de vigência localizada dos documentos canônicos em `pt-BR` na raiz (`public/docs/termos-de-uso-fixalog.md` e `public/docs/politica-de-privacidade-fixalog.md`).
   - Preservar a âncora interna `(#privacy-policy)` nos Termos de Uso.
   - Incluir o aviso explícito de prevalência jurídica da versão em português brasileiro (`pt-BR`):
     - Italiano (`it`): `portoghese brasiliano (pt-BR)`
     - Holandês (`nl`): `Braziliaans-Portugees (pt-BR)`
   - **Não alterar** os documentos canônicos em `pt-BR` na raiz, garantindo que `AtualizadorVersaoLegal` no `fixalog` atualize `kHashesLegais` sem incrementar `kVersaoLegal` (zero pedido indevido de re-aceite).
3. **Unificação de testes em `src/documentosLegais.test.js`**:
   - Substituir o array manual `IDIOMAS_TRADUZIDOS_FIXALOG = ['en', 'es', 'fr', 'de', 'ar', 'ja']` por `IDIOMAS_TRADUZIDOS_ARESTA` (derivado diretamente de `IDIOMAS_OFICIAIS_ARESTA` de `aresta_api`), garantindo paridade permanente entre Aresta Climb e Fixalog nos 9 idiomas.
   - Confirmar que `.github/workflows/notify_update_in_terms.yml` propaga o commit para o submódulo `app/legal/repo` do `fixalog`.

---

## 3. Alterações em `fixalog` (PR 2 — Migração `slang` + 9 Idiomas + Qualidade RTL/iOS)

### 3.1. Motor de UI (`slang` + `slang_flutter`)

- **Dependências em `app/pubspec.yaml`**:
  - Adicionar `slang` e `slang_flutter` em `dependencies` (mesmas faixas de versão já validadas no `aresta_app`); manter `flutter_localizations` (SDK) e `intl`.
  - Remover `flutter: generate: true` (desativando `flutter gen-l10n`).
  - Adicionar `legal/repo/public/docs/it/`, `legal/repo/public/docs/nl/`, `assets/protocols/i18n/it/` e `assets/protocols/i18n/nl/` em `flutter: assets:`.
- **Arquivo de configuração `app/slang.yaml`** (paridade com `aresta_app/frontend/slang.yaml`):
  ```yaml
  base_locale: pt-BR
  fallback_strategy: base_locale
  input_directory: lib/core/l10n/i18n
  input_file_pattern: .i18n.yaml
  output_directory: lib/core/l10n/generated
  output_file_name: strings.g.dart
  namespaces: true
  flutter_integration: true
  translate_var: t
  lazy: false
  timestamp: false
  string_interpolation: braces
  ```
- **Organização modular das traduções (`app/lib/core/l10n/i18n/<locale>/<modulo>.i18n.yaml`)**:
  - Dividir as 181 chaves atuais + novas chaves (eliminando textos hardcoded de desvios `ehPt` e do `EpubDocumentBuilder`) em módulos coesos: `comum`, `termos`, `identidade`, `navegacao`, `protocolos`, `historico`, `wizard`, `relatorios` e `configuracoes`.
  - Converter quaisquer quantidades que hoje usam `(ns)` / `(s)` (ex.: `wizardMinimoItensObrigatorios`) para plurais CLDR nativos do `slang` (cobrindo as 6 categorias plurais do Árabe: `zero`, `one`, `two`, `few`, `many`, `other`).
- **Corte limpo (Princípio VIII — Fail-Fast)**:
  - Remover integralmente `app/l10n.yaml`, `app/lib/core/l10n/arb/*.arb` e `app/lib/core/l10n/generated/app_localizations*.dart`.
  - Envolver a raiz do app em `TranslationProvider` (sincronizado reativamente com `idiomaAtivoProvider` via `LocaleSettings.setLocaleRaw` / `AppLocaleUtils.parse`) e configurar `MaterialApp` com `GlobalMaterialLocalizations.delegate`, `GlobalWidgetsLocalizations.delegate`, `GlobalCupertinoLocalizations.delegate` e `AppLocaleUtils.supportedLocales` (mantendo `BetterFeedback` sincronizado com `localeOverride`).

### 3.2. Eliminação dos Desvios Inline `ehPt`, Limpeza de `ResolvedorIdioma` e Seletor nos Termos

1. **Remoção dos ~70 desvios `ehPt = locale.languageCode == 'pt'`** identificados em auditoria:
   - `app/lib/features/history/views/history_screen.dart`
   - `app/lib/features/home/views/home_screen.dart`
   - `app/lib/features/home/views/new_protocol_screen.dart`
   - `app/lib/features/identity/views/identity_setup_screen.dart` (incluindo strings em inglês vazando: `'Switch'`, `'Choose photo'`, `'CAMERA ACCESS'`, `'LOCATION (GPS)'`)
   - `app/lib/features/pdf_generation/ui/generation_progress_dialog.dart`
   - `app/lib/features/pdf_generation/views/visualizador_relatorio_screen.dart`
   - `app/lib/features/settings/views/tela_configuracoes.dart`
   - `app/lib/features/wizard/views/wizard_screen.dart`
   - `app/lib/core/services/epub_document_builder.dart` (localizar `← Voltar para a página anterior` sem seta direcional fixa no texto e o sufixo `(Versão Resumida)`).
2. **Remoção do hack de teste em código de produção (`app/lib/core/l10n/resolvedor_idioma.dart`)**:
   - Remover `ehLocalePadraoRunnerTeste` (`localeSistema.languageCode == 'en' && localeSistema.countryCode == 'US'`) de `ResolvedorIdioma.obterLocaleEfetivo`.
   - Em produção, o app respeita sempre `SQLite -> idioma do SO -> fallback 'en'`. Nos testes unitários/widget legados que pressupõem Português, sobrescrever explicitamente `localeSistemaProvider` ou o locale inicial em helper de teste em `app/test/`.
3. **Seletor discreto de idioma na tela de Termos de Uso (`app/lib/features/onboarding/views/tela_termos_de_uso.dart`)**:
   - Exibir seletor compacto no cabeçalho da tela de Termos de Uso com sigla ISO + nome autônimo (sem bandeiras, mesmo padrão de `TelaConfiguracoes`), recarregando imediatamente o Markdown dos Termos e da Política de Privacidade no idioma escolhido e persistindo no `ControladorIdiomaAtivo`.

### 3.3. Correções de RTL, Tipografia e Estabilidade Android

- **Remoção global de `letterSpacing > 0`**: eliminar todas as 34 ocorrências mapeadas em `main.dart`, `history_screen.dart`, `home_screen.dart`, `new_protocol_screen.dart`, `identity_setup_screen.dart`, `visualizador_relatorio_screen.dart`, `tela_configuracoes.dart` e `wizard_screen.dart` (evitando desconexão de glifos cursivos em Árabe e melhorando o encaixe de rótulos longos em Alemão/Holandês).
- **Direcionalidade RTL**: migrar as 14 ocorrências de `EdgeInsets.only(left/right)` e `Alignment.*Left/Right` para `EdgeInsetsDirectional` e `AlignmentDirectional` (e revisar `Positioned(left/right:)` / `border-left` em CSS de EPUB para `border-inline-start` ou ajuste RTL).
- **Preservação obrigatória das fontes Google Noto Sans**: manter `NotoSans`, `NotoSansArabic` e `NotoSansJP` em `app/assets/fonts/` e `app/pubspec.yaml`, pois `EpubPackagerService` (`carregarFontesNotoSansParaIdioma`) e o gerador de PDF embutem os arquivos `.ttf` dentro dos pacotes periciais offline.
- **Preservação das salvaguardas gráficas Android**: não introduzir `BackdropFilter` em `IndexedStack` nem reverter `ZoomPageTransitionsBuilder(allowSnapshotting: false)` em `app/lib/main.dart`.

### 3.4. Protocolos Técnicos YAML (45 Dicionários) e Laudos Periciais

- **10 novos arquivos em `app/assets/protocols/i18n/{it,nl}/`**:
  - `visual_inspection.yaml`, `maintenance.yaml`, `route_opening.yaml`, `express_log.yaml` e `material_registration.yaml` em Italiano (`it/`) e Holandês (`nl/`).
- **Invariantes preservadas**:
  - Nenhum identificador técnico canônico (`id` de protocolo, blocos, steps, conteúdos e `valor` de opções) é alterado — mantendo compatibilidade 100% com `registro.binarypb`, `MigradorProtocoloRegistro` e assinaturas XML-DSig existentes.
  - `ProtocolParser` continua aplicando fallback em Inglês (`en`) caso alguma chave esteja ausente, registrando aviso/erro no `RegistroLogger` (Sentry) se um arquivo de protocolo esperado falhar ao carregar.
- **Laudos EPUB 3 (`EpubDocumentBuilder`) e PDF**:
  - `EpubDocumentBuilder` consome as traduções compiladas do `slang` para o idioma do laudo (via `AppLocaleUtils.parse(codigoNorm).buildSync()`), sem depender de `BuildContext`, preservando `lang` e `dir="rtl"` no XHTML para Árabe.
  - Laudos históricos já gerados no armazenamento local não são reescritos nem re-assinados.

### 3.5. Permissões Nativas iOS (`InfoPlist.strings`)

Criar `app/ios/Runner/<locale>.lproj/InfoPlist.strings` para todos os **9 idiomas** (`pt-BR.lproj`, `en.lproj`, `es.lproj`, `fr.lproj`, `de.lproj`, `it.lproj`, `nl.lproj`, `ja.lproj`, `ar.lproj`), registrando `CFBundleLocalizations` em `app/ios/Runner/Info.plist` e vinculando os grupos localizados em `app/ios/Runner.xcodeproj/project.pbxproj`, cobrindo as 7 chaves:

- `NSCameraUsageDescription`
- `NSMicrophoneUsageDescription`
- `NSPhotoLibraryUsageDescription`
- `NSPhotoLibraryAddUsageDescription`
- `NSLocationWhenInUseUsageDescription`
- `NSLocationAlwaysAndWhenInUseUsageDescription`
- `NSFaceIDUsageDescription`

---

## 4. Guardas Automáticas de CI no `fixalog`

Expandir a suíte arquitetural em `app/test/architecture/` (mantendo 100% de cobertura comportamental e espelhamento 1:1 exigidos pelo `AGENTS.md` do Fixalog):

1. **Paridade integral do `slang` (`l10n_parity_test.dart`)**: todas as chaves e placeholders idênticos nos 9 idiomas, zero strings vazias, zero chaves órfãs sem uso em `app/lib/`, e validação dos 45 dicionários YAML de protocolos + 18 documentos legais (incluindo ausência de `legal/repo/public/docs/pt/` e presença do aviso de prevalência `pt-BR` nos 8 idiomas traduzidos).
2. **Proibição de `letterSpacing > 0` (`proibicao_letter_spacing_test.dart`)**: falha o CI se qualquer arquivo de produção em `app/lib/` introduzir `letterSpacing` positivo.
3. **Proibição de desvios inline por idioma (`proibicao_desvio_idioma_inline_test.dart`)**: falha o CI se código de UI em `app/lib/features/` reintroduzir `ehPt` ou `locale.languageCode == '...'` fora do `slang` / `ResolvedorIdioma`.
4. **Direcionalidade RTL e Overflow Multilíngue (`rtl_direcionalidade_test.dart` e smoke tests de tela)**: bloqueia `EdgeInsets.only(left/right)` / `Alignment.*Left/Right` em telas novas e renderiza fluxos centrais (Termos, Identidade, Home/Novo Protocolo, Histórico, Wizard e Configurações) em `ar` (RTL), `de`, `ja`, `it` e `nl` verificando ausência de `RenderFlex overflowed`.
5. **Paridade de `InfoPlist.strings` iOS**: garante presença das 7 chaves `*UsageDescription` não vazias nos 9 diretórios `.lproj`.

---

## 5. Plano de Fatiamento em PRs (Após Aprovação desta PEA)

1. **PR 1 (`arestaclimb.com`)**: adicionar os 4 documentos legais do Fixalog (`it/` e `nl/`) com aviso de prevalência `pt-BR` + unificar `src/documentosLegais.test.js` com `IDIOMAS_OFICIAIS_ARESTA`.
2. **PR 2 (`fixalog`)**: atualizar submódulo `app/legal/repo` + `aresta_api`, migrar `gen-l10n` → `slang` (`pt-BR` base, 9 idiomas), eliminar desvios `ehPt`, `letterSpacing > 0` e hack de `en_US`, ajustar RTL e seletor nos Termos de Uso, adicionar os 10 dicionários YAML de protocolos (`it/`, `nl/`), adicionar `InfoPlist.strings` iOS nos 9 idiomas e ativar todas as guardas arquiteturais de CI (100% de cobertura).
