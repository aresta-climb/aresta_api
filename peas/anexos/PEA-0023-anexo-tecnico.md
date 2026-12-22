# Anexo Técnico da PEA-0023: Especificação de Contratos, Migrações, Pipeline e Guardas de CI

> **Documento principal:** [PEA-0023: Internacionalização Global do Aresta (9 Idiomas na UI e Tradução Offline-First de Croquis)](../PEA-0023-internacionalizacao-global-ui-e-croquis.md).
>
> Este anexo concentra os detalhes técnicos de baixo nível (campos Protobuf, estrutura de arquivos YAML, migrações, regras de pontuação do Painel de Qualidade, pontos de código exatos e testes arquiteturais de CI) para orientar a geração dos OpenSpecs e a implementação sem ambiguidade nos repositórios `aresta_api`, `aresta_app`, `aresta_db` e `arestaclimb.com`.

---

## 1. Catálogo Oficial de Idiomas

Catálogo único de **9 idiomas** (tags IETF BCP 47 canônicas) compartilhado entre a UI do `aresta_app`, os documentos legais de `arestaclimb.com` e os sidecars/pacotes de tradução do `aresta_db`:

| Tag BCP 47 | Nome Autônimo | Escrita / Direção | Observações Técnicas |
|---|---|---|---|
| `pt-BR` | Português | Latino (`LTR`) | Idioma fonte da UI (`slang`, `base_locale: pt-BR`) e dos croquis brasileiros iniciais (`pt-PT` faz fallback hierárquico para `pt-BR`; docs legais em `arestaclimb.com/public/docs/pt/`) |
| `en` | English | Latino (`LTR`) | **Fallback global padrão** quando o locale do SO não pertence aos 9 suportados |
| `es` | Español | Latino (`LTR`) | — |
| `fr` | Français | Latino (`LTR`) | — |
| `de` | Deutsch | Latino (`LTR`) | Extremidade de expansão textual nos smoke tests de overflow |
| `it` | Italiano | Latino (`LTR`) | — |
| `nl` | Nederlands | Latino (`LTR`) | — |
| `ja` | 日本語 | CJK (`LTR`) | Fonte CJK nativa do SO com `Locale('ja')` no `MaterialApp` |
| `ar` | العربية | Árabe (`RTL`) | Fonte `NotoSansArabic` embutida (`~280 KB`); 6 categorias plurais CLDR (`zero`, `one`, `two`, `few`, `many`, `other`); `letterSpacing` proibido |

---

## 2. Contratos Compartilhados (`aresta_api`)

Todas as alterações de contrato residem exclusivamente em `proto/croqui.proto` e `proto/indice.proto`, com regeneração dos artefatos em `proto/generated/` (Dart, Python e TypeScript). **Nenhuma alteração** em `sql/` ou `openapi/`.

### 2.1. Alterações em `proto/croqui.proto`

1. **Idioma original do croqui (`message Croqui`, atualizar `NEXT_ID: 35`):**
   ```protobuf
   // Tag IETF BCP 47 do idioma em que o croqui foi redigido (ex.: "pt-BR", "en", "fr", "ja", "zh-Hans").
   string idioma_original = 34 [(aresta.texto_na_ui) = "Idioma Original"];
   ```
2. **Identificadores imutáveis (`uid` NanoID 14c) nas 4 entidades traduzíveis ainda sem `uid`:**
   - `TrechoNavegacao`: `string uid = 7 [(aresta.formato_na_ui) = INVISIVEL];`
   - `Estacionamento`: `string uid = 6 [(aresta.formato_na_ui) = INVISIVEL];`
   - `MarcoNavegacao`: `string uid = 7 [(aresta.formato_na_ui) = INVISIVEL];`
   - `Patrocinador`: `string uid = 5 [(aresta.formato_na_ui) = INVISIVEL];`
3. **Novas mensagens do pacote leve de tradução (`traducoes/<locale>.binarypb`, listado em `Croqui.arquivos_externos`):**
   ```protobuf
   // Origem editorial de um campo traduzido.
   enum OrigemTraducao {
     ORIGEM_TRADUCAO_INDEFINIDA = 0;
     ORIGEM_TRADUCAO_IA = 1;
     ORIGEM_TRADUCAO_HUMANO = 2;
   }

   // Valor traduzido de um único campo textual de uma entidade do croqui.
   message CampoTraduzido {
     // Texto traduzido no idioma alvo (Markdown ou texto simples, conforme o campo original).
     string texto = 1;

     // Indica se a tradução atual foi produzida por IA ou revisada por humano.
     OrigemTraducao origem = 2;

     // Verdadeiro quando hash_origem no sidecar diverge do SHA-256 atual do texto original no build.
     bool desatualizada = 3;
   }

   // Conjunto de campos traduzidos de uma entidade identificada por seu uid NanoID 14c.
   message TraducaoEntidade {
     // Chave: nome canônico do campo traduzível (ver tabela na seção 2.2).
     map<string, CampoTraduzido> campos = 1;
   }

   // Pacote binário leve contendo todas as traduções de um croqui para um único idioma.
   // Servido no R2 em `<croqui_id>/traducoes/<idioma>.binarypb` e indexado em `Croqui.arquivos_externos`.
   message PacoteTraducaoCroqui {
     // UID NanoID 14c do Croqui correspondente.
     string croqui_uid = 1;

     // Tag IETF BCP 47 canônica do idioma deste pacote (ex.: "pt-BR", "en", "ja", "ar").
     string idioma = 2;

     // Tag IETF BCP 47 do idioma original do croqui no momento da compilação (ex.: "pt-BR").
     string idioma_original = 3;

     // Mapa indexado pelo uid NanoID 14c de cada entidade traduzível.
     map<string, TraducaoEntidade> entidades = 4;
   }
   ```

### 2.2. Matriz Canônica de Campos Traduzíveis por Entidade (`uid` + `campo`)

Compatível com a estrutura simétrica `SecaoPaginas` em `PaginasCroqui` (PR `#22` do `aresta_api`):

| Entidade (`uid`) | Chaves canônicas em `TraducaoEntidade.campos` | Preservados sem tradução |
|---|---|---|
| `Croqui` (`Croqui.uid`) | `resumo`, `paginas.regras.conteudo`, `paginas.explorar.conteudo`, `paginas.comunidade.conteudo` | `nome`, `cidade`, `estado`, `creditos`, `nome_associacao`, URLs, Pix |
| `PaginaTexto` (`PaginaTexto.uid`, dentro de `subpaginas` de `regras`/`explorar`/`comunidade`) | `titulo`, `subtitulo`, `conteudo` | — |
| `Grupo` (`Grupo.uid`) | `descricao` | `nome` |
| `Setor` (`Setor.uid`) | `descricao` | `nome` |
| `Escalada` (`Escalada.uid`, incluindo cada enfiada em `ViaMultiplasEnfiadas.enfiadas`) | `descricao`, `protecoes_moveis`, `equipamento_recomendado`, `tipo_ancoragem`, `descricao_acesso`, `descricao_ancoragem` | `nome`, `conquistadores`, graus, datas, URLs, Pix |
| `Mapa.PontoDeInteresse` (`PontoDeInteresse.uid`) | `texto_visivel` *(somente quando não vazio)* | `rotulo` (números/siglas na rocha), geometrias |
| `Estacionamento` (`Estacionamento.uid`) | `nome`, `descricao` | `localizacao`, `url_google_maps` |
| `TrechoNavegacao` (`TrechoNavegacao.uid`) | `nome` *(somente quando não vazio)* | `pontos`, enum `modalidade`/`sentido` (UI do app) |
| `MarcoNavegacao` (`MarcoNavegacao.uid`) | `titulo`, `descricao` | `localizacao`, enum `tipo` (UI do app), `caminho_foto` |
| `Patrocinador` (`Patrocinador.uid`) | `mensagem` *(somente quando não vazio)* | `nome`, URLs |

### 2.3. Limpeza em `proto/indice.proto`

Em `message ResumoCroqui`, remover os campos não consumidos por nenhum cliente (`descricao` tag `3` e `resumo` tag `13`), substituindo por:

```protobuf
reserved 3, 4, 7, 13;
reserved descricao, data_update, nome_arquivo, resumo;
```

- Wire-compatible com versões antigas do aplicativo (Protobuf ignora ausência de campos escalares opcionais).
- Elimina a necessidade de qualquer arquivo `indice_i18n/` e reduz o tamanho de `indice.binarypb`.
- **Sincronização atômica obrigatória na Fase 2 (mesmo PR do bump de `aresta_api`)**: nenhum cliente exibe visualmente esses campos na UI, mas existem mapeamentos residuais que devem ser removidos junto com a atualização do submódulo `aresta_api` para evitar quebra de compilação:
  - **`aresta_app`**: remover a leitura de `ResumoCroqui.descricao` em `ExtensaoMetadadosIndice.paraResumoPico` (`frontend/lib/services/dataset/modelos/metadados_indice.dart`, consumido por `DatasetRepository.loadIndiceToMemory`), em `_CardCroquiDeMetadados.descricao` (`frontend/lib/view/view_models/card_croqui_view_model.dart`) e em `_MapaPicoDeMetadados.descricao` (`frontend/lib/view/view_models/mapa_pico_view_model.dart`), simplificando os mapeamentos mortos em `resumo_pico.dart` / `conjunto_dados_croqui.dart` e atualizando os testes correspondentes (`repositorio_dataset_test.dart`, `metadados_indice_test.dart`, `card_croqui_view_model_test.dart`, `mapa_pico_view_model_test.dart` e `test/caos/fabrica_dataset_caos.dart`).
  - **`aresta_db`**: remover o preenchimento de `ResumoCroqui.resumo` e `ResumoCroqui.descricao` em `scripts/deploy_generated.py` e remover `sintetizar_retrocompatibilidade_resumo_v4` em `scripts/preparar_submissao_lib.py` (junto com seus testes).
  - **`aresta_backend`**: confirmado em auditoria que `cloudflare/app-links/src/cliente_serving_cdn.ts` e `supabase/functions/sincronizar-clima-picos/leitor_indice_catalogo.ts` não leem `ResumoCroqui.resumo` nem `ResumoCroqui.descricao` (sem impacto de compilação).
- Teste arquitetural de fronteira em `aresta_app` e `aresta_db` garante que nenhum código novo referencia `ResumoCroqui.resumo` ou `ResumoCroqui.descricao`.

---

## 3. Especificação Técnica da Fase 1 (`aresta_app` + `arestaclimb.com`)

### 3.1. Motor de UI (`slang` + `slang_flutter` + `flutter_localizations` + `intl`)

- **Dependências em `frontend/pubspec.yaml`**: adicionar `flutter_localizations` (SDK Flutter), `intl`, `slang` e `slang_flutter` (e `slang_build_runner` ou CLI `dart run slang` em `dev_dependencies`).
- **Organização modular das traduções**: `frontend/lib/i18n/<locale>/<modulo>.i18n.yaml` (incluindo os resumos dos contribuidores do time em `comunidade.i18n.yaml`), com `base_locale: pt-BR` e validação de CI exigindo 100% de paridade nos 9 idiomas.
- **Código gerado (`lib/i18n/generated/`)**:
  - Saída em Dart puro síncrono (`O(1)` em memória, `< 1 ms` no UI Isolate).
  - Acesso reativo na UI via `TranslationProvider` / `context.t.<modulo>.<chave>(...)` e acesso síncrono fora de `BuildContext` (os ~452 usos em ViewModels, serviços de auth, notificações e clima) via `t.<modulo>.<chave>(...)` sincronizado com `LocaleSettings.setLocale(...)`.
  - Migração dos pares binários manuais (`Um`/`Varios`, `Singular`/`Plural`) para plurais CLDR nativos do `slang` (cobrindo as 6 formas do Árabe).
  - Substituição das datas por extenso manuais (`TradutorApp.formatarDataExtensoLegal` e `formatLegalDate` em `termos_de_uso.dart`) por `DateFormat.yMMMMd(localeTag)` do `intl`.
  - Cabeçalho SPDX MPL-2.0 nos arquivos gerados ou inclusão do diretório `lib/i18n/generated/` na lista `kDiretoriosIgnorados` de `test/legal/conformidade_spdx_test.dart` (além da exclusão no espelhamento 1:1 de testes).
  - Remoção integral de `lib/idioma/modelo_idioma_app.dart` (`ChaveTexto`), `lib/idioma/dicionario_*.dart` e `lib/idioma/tradutor_app.dart` (corte limpo, Princípio VIII).

### 3.2. Detecção de Locale, `MaterialApp` e Seletor de Idioma

- **Ordem de resolução no Cold Start (`ControladorIdiomaApp`)**:
  1. Preferência salva em `SharedPreferences` (`idioma_app_selecionado`) resolvida via negociação hierárquica BCP 47 (aceitando tanto `"pt-BR"` quanto código legado `"pt"` ou variante `"pt-PT"` → `pt-BR`);
  2. Lista ordenada completa `PlatformDispatcher.instance.locales` (Android `LocaleList` / iOS `preferredLanguages`), escolhendo a primeira tag compatível via resolução hierárquica BCP 47 (exato → idioma+script → idioma-base);
  3. Fallback global `Locale('en')`.
- **Isolamento da suíte de testes existente**: configurar `PlatformDispatcher.instance` / `LocaleSettings` padrão em `frontend/test/flutter_test_config.dart` para `pt_BR`, evitando quebra em massa dos testes existentes que assertem textos em português e sem inserir código de detecção de ambiente de teste na produção.
- **`MaterialApp` em `frontend/lib/main.dart`**: configurar `locale`, `supportedLocales` (os 9 `Locale`s) e `localizationsDelegates` (`GlobalMaterialLocalizations.delegate`, `GlobalCupertinoLocalizations.delegate`, `GlobalWidgetsLocalizations.delegate`), integrando também `BetterFeedback`.
- **Seletor de idioma**:
  - Remoção integral de `lib/widgets/idioma/botao_bolha_idioma.dart` e `lib/widgets/idioma/bandeira_idioma_app.dart` (e seus usos em `funcoes_home.dart` e `pico.dart`, mais seus testes).
  - Atualização de `CartaoPreferenciaIdioma` (`configuracoes.dart`) para exibir chips/lista com sigla ISO + nome autônimo (`PT · Português`, `JA · 日本語`, `AR · العربية`), sem bandeiras.
  - Adição de seletor compacto no `AppBar` de `TermsOfUsePage` (`lib/pages/termos_de_uso.dart`), recarregando os Markdowns legais no idioma selecionado imediatamente.

### 3.3. Tipografia, Remoção Global de `letterSpacing` e RTL

- **Fontes em `frontend/pubspec.yaml` e `lib/theme/temas.dart`**:
  - Embutir `NotoSansArabic-Regular.ttf` e `NotoSansArabic-Bold.ttf` (licença SIL OFL, `~280 KB` somados) em `frontend/fonts/`.
  - Configurar `fontFamily: 'Montserrat'` e `fontFamilyFallback: const ['NotoSansArabic']` globalmente no `ThemeData` claro e escuro (deixando o fallback de sistema do Android/iOS resolver CJK com `Locale('ja')`).
  - Nos 4 pontos que usam `BebasNeue` (`grupo.dart:338,459` e `setor.dart:316,437`), aplicar `fontFamilyFallback: const ['Montserrat', 'NotoSansArabic']` ou usar `Montserrat` quando o script ativo não for latino.
- **Remoção global de `letterSpacing`**: eliminar todas as `110` ocorrências de `letterSpacing` em `frontend/lib/`.
- **Direcionalidade RTL**:
  - Migrar as `69` ocorrências de `EdgeInsets.fromLTRB`/`.only(left:/right:)`, `26` de `Alignment.*Left/Right` e `2` de `TextAlign.left/right` para `EdgeInsetsDirectional`, `AlignmentDirectional` e `TextAlign.start`/`end` (exceto quando explicitamente justificado para componentes técnicos/geográficos).
  - Substituir setas literais em strings (`'VER MAIS ->'`, `'VER TODOS ->'`, `'voltar (←)'`) por `Icon` direcional com `matchTextDirection` nativo do Material.
  - Envolver expressamente em `Directionality(textDirection: TextDirection.ltr, ...)` os componentes cartográficos/técnicos que não devem espelhar em Árabe: `MapaInterativo` (desenho sobre foto da rocha), `SuperficieGloboExplorar`, mapa de navegação topográfico, coordenadas GPS e badges/filtros de grau de escalada.
  - Adicionar `android:supportsRtl="true"` na tag `<application>` de `frontend/android/app/src/main/AndroidManifest.xml`.
  - Criar `InfoPlist.strings` em `frontend/ios/Runner/<locale>.lproj/` para os 9 idiomas cobrindo **exclusivamente** as 3 permissões mantidas pela PEA-0018 (`aresta_app#80`): `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription` e `NSLocationWhenInUseUsageDescription`, além de registrar `CFBundleLocalizations` no `Info.plist`. Em conformidade com o teste arquitetural `frontend/test/architecture/seguranca_configuracao_nativa_test.dart`, **não** declarar nem localizar `NSMicrophoneUsageDescription`, `NSLocationAlwaysAndWhenInUseUsageDescription` ou `NSLocationAlwaysUsageDescription`.

### 3.4. Documentos Legais (`arestaclimb.com` + `aresta_app`)

- Em `arestaclimb.com/public/docs/<locale>/` (para `pt`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar`): criar `termos-de-uso.md` e `politica-de-privacidade.md` usando a âncora canônica `(#privacy-policy)` para o link interno da Política de Privacidade.
- Em `aresta_app/frontend/pubspec.yaml`: declarar os 9 diretórios `legal/repo/public/docs/<locale>/` nos assets.
- Em `TermsOfUsePage`: carregar `legal/repo/public/docs/<locale>/termos-de-uso.md` e `politica-de-privacidade.md` conforme o idioma ativo e detectar `href == '#privacy-policy' || href.toUpperCase().contains('PRIVACIDADE')`.
- `tool/legal_updater/bin/update_legal_version.dart` mantém `kLegalVersion` derivado dos arquivos canônicos em PT-BR (evitando re-aceite forçado quando apenas uma tradução é ajustada).

### 3.5. Guardas Automatizados de CI (`aresta_app`)

1. `test/architecture/proibicao_letter_spacing_test.dart`: bloqueia qualquer ocorrência de `letterSpacing:` em `frontend/lib/` (exceto `aresta_api/`).
2. `test/architecture/paridade_i18n_test.dart`: executa a verificação de paridade dos 9 idiomas (equivalente a `slang analyze`: zero traduções faltantes, zero chaves não usadas, zero placeholders divergentes), verifica existência e não-vazio dos 9 pares de documentos legais + âncora `(#privacy-policy)` e valida que todos os 9 `frontend/ios/Runner/<locale>.lproj/InfoPlist.strings` localizam exclusivamente as 3 chaves permitidas (`NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription` e `NSLocationWhenInUseUsageDescription`), sem reintroduzir as permissões proibidas por `seguranca_configuracao_nativa_test.dart`.
3. `test/architecture/rtl_direcionalidade_test.dart`: alerta/bloqueia `EdgeInsets.fromLTRB`, `EdgeInsets.only(left/right)` e `Alignment.*Left/Right` em `frontend/lib/` fora de allowlist explícita documentada (componentes cartográficos/técnicos).
4. Smoke tests parametrizados de layout nas telas principais (Home, Explorar, Detalhes do Pico, Detalhes da Via, Configurações e Termos de Uso) em `ar` (`TextDirection.rtl`), `de` (expansão longa) e `ja` (CJK) garantindo zero `RenderFlex overflowed`.

---

## 4. Especificação Técnica da Fase 2 (`aresta_db` + `aresta_app`)

### 4.1. Migração e Sidecars no `aresta_db`

- **Migração `migracoes/0010_idioma_original_e_uids_traducao.py`**:
  - Preenche `idioma_original: pt-BR` em todos os `croqui.yaml` existentes que ainda não possuem o campo.
  - Gera `uid` (NanoID 14c único no escopo do croqui) para todo `Estacionamento`, `TrechoNavegacao`, `MarcoNavegacao`, `Patrocinador` e enfiadas de `ViaMultiplasEnfiadas` sem `uid`.
- **Formato dos sidecars em `database/<croqui_id>/i18n/<locale>.yaml`** (um arquivo por idioma-alvo diferente de `idioma_original`):
  ```yaml
  # SPDX-License-Identifier: ODbL-1.0
  # Copyright (C) 2026 Aresta Climb Contributors
  idioma: ja
  entidades:
    Cj7ql1orkaqEyg:
      resumo:
        texto: "ミナスジェライス州パインスに位置する石灰岩の岩場..."
        hash_origem: "a1b2c3d4"
        origem: ia
      paginas.regras.conteudo:
        texto: "..."
        hash_origem: "e5f60718"
        origem: humano
  ```
  - `hash_origem`: primeiros 8 (ou 16) caracteres hexadecimais do SHA-256 UTF-8 do texto original normalizado (line endings `\n`, trim de espaços finais).
  - `origem`: exclusivamente `ia` ou `humano`.
  - **Regra de atualização sobre `origem: humano`**:
    - Se `hash_origem == hash_atual`: entrada intocada pelo job de IA.
    - Se `hash_origem != hash_atual`: o job/agente MCP recebe `(texto_original_novo, traducao_humana_anterior)` para atualizar a tradução preservando estilo e terminologia, grava o novo `hash_origem` e define `origem: ia` até nova revisão humana.

### 4.2. Compilação, Validação de Integridade e Publicação (`aresta_db/scripts/deploy_generated.py`)

- Durante a compilação de cada croqui em `deploy_generated.py`:
  1. Extrai todos os pares `(uid, campo, texto_original, hash_atual)` presentes no croqui compilado conforme a matriz da seção 2.2.
  2. Para cada arquivo existente em `database/<croqui_id>/i18n/<locale>.yaml`:
     - Valida sintaxe YAML, `idioma` válido nos 9 suportados e diferente de `idioma_original`, e existência de cada `uid` na árvore do croqui (falha ruidosa no CI/build em caso de YAML corrompido ou `uid` órfão após exclusão — ou limpeza determinística explícita no pipeline).
     - **Validador de integridade Markdown**: compara o conjunto de URLs em links `[...](url)` e caminhos locais em imagens `![...](imagens/...)` entre o texto original e o texto traduzido; divergência **falha o build** (impedindo a IA de alterar caminhos de imagem ou inventar URLs).
     - Monta `PacoteTraducaoCroqui` definindo `desatualizada = (entry.hash_origem != hash_atual)`.
     - Serializa em `<output_dir>/<croqui_id>/traducoes/<locale>.binarypb`, calcula seu SHA-256 e adiciona `{caminho: "traducoes/<locale>.binarypb", checksum_sha256: "..."}` em `Croqui.arquivos_externos`.
  3. `diff_croqui_pr_lib.py` e `update_serving.py` passam a publicar e auditar automaticamente os pacotes `traducoes/*.binarypb` no R2 via `arquivos_serving.yaml`.
  4. `deploy_generated.py` deixa de popular `ResumoCroqui.resumo` e `ResumoCroqui.descricao` ao construir `indice.binarypb`/`indice.yaml`, removendo também `sintetizar_retrocompatibilidade_resumo_v4` em `scripts/preparar_submissao_lib.py` no mesmo PR do bump de `aresta_api`.

### 4.3. Painel de Qualidade, Aba "Traduções" e Ferramentas MCP (`aresta_db/editor/`)

- **Tarefa no `CATALOGO_ESPECIFICACOES_TAREFAS` (`editor/core/avaliador_nota_qualidade.py`):**
  - `id_tarefa = "etapa2_traducoes_croqui"`, `etapa = 2`, `pontos_maximos = 100`, `tipo_pontuacao = "proporcional"`, `meta_proporcao = 1.0`, `autonomia_ia = "autonoma"`.
  - Cálculo: proporção de pares `(uid, campo, locale_alvo)` com tradução não vazia e `hash_origem == hash_atual` sobre o total esperado (`num_campos_traduziveis × 8 idiomas-alvo`). Se o croqui tiver 0 campos traduzíveis, aplica a regra existente de aplicabilidade automática (`100 pts`).
  - Ação rápida no Painel aponta para `page:traducoes` e lista as ferramentas MCP correspondentes.
- **Nova aba "Traduções" (`page:traducoes`) no Editor Desktop**:
  - Seletor de idioma-alvo (os 8 idiomas diferentes de `idioma_original`) + filtros de status (`Faltando`, `Desatualizada`, `IA`, `Humano`).
  - Visualização lado a lado (texto original somente leitura à esquerda × editor de tradução com preview Markdown à direita).
  - Edição integrada à pilha global `QUndoCommand` (Undo/Redo), gravando `origem: humano` e `hash_origem` atual em `database/<pico>/i18n/<locale>.yaml`, incluído automaticamente no fluxo "Propor Mudança" (PR em `database/`).
- **Ferramentas no `ServidorMCP` (`editor/mcp/`)**:
  - `aresta_listar_traducoes_pendentes`: retorna todos os campos faltantes ou com `hash_origem` desatualizado (incluindo `traducao_anterior` e `origem_anterior` quando existir revisão humana prévia).
  - `aresta_salvar_traducoes_croqui`: valida integridade de links/imagens Markdown, calcula `hash_origem` determinístico do estado atual do croqui e persiste entradas no sidecar `i18n/<locale>.yaml` com `origem` explícita (`ia` ou `humano`).
  - Integrado aos jobs recorrentes de hillclimbing sobre a base `aresta_db` (sem dependência de `aresta_backend`).

### 4.4. Sincronização, Overlay em Isolate, Transparência e Sentry (`aresta_app`)

- **Sincronização offline (`lib/services/http/sync_isolate.dart`)**:
  - Os arquivos `traducoes/<locale>.binarypb` são baixados automaticamente no lote concorrente de `arquivos_externos` com validação SHA-256 incremental.
  - **Correção obrigatória na faxina de recuperação de `sync_isolate.dart`**: substituir a condição genérica `filePath.endsWith('.binarypb') || filePath.endsWith('.binarypb.tmp')` na faxina do ramo `else` (recuperação) por verificação restrita ao arquivo raiz (`filePath == picoFilePath || filePath == tmpPicoFilePath`), garantindo limpeza de `traducoes/*.binarypb` órfãos.
- **Navegação online (`lib/services/http/servico_croqui_online.dart`)**:
  - Ao abrir um croqui online cujo `idioma_original != idiomaAtivo`, localizar `traducoes/<idiomaAtivo>.binarypb` em `croqui.arquivosExternos` e baixar **somente esse arquivo** no cache volátil (`temp_cache/<picoId>/traducoes/<idiomaAtivo>.binarypb.<sha256>`), validando o SHA-256 antes do parse.
  - Ao trocar de idioma durante uma sessão online, buscar sob demanda apenas o pacote do novo idioma ativo.
- **Resolução `O(1)` fora do UI Isolate**:
  - Parser de `PacoteTraducaoCroqui` executado em `Isolate.run` / `SyncIsolate`, produzindo um índice imutável `ResolvedorTraducaoCroqui` indexado por `(uid, campo)` em memória (`O(1)`).
  - Flag de sessão local `exibirOriginal` (por croqui/seção) permite alternar instantaneamente entre tradução e texto original já presente em `Croqui` sem recarregar do disco nem da rede.
- **Regras de UI para o selo de transparência**:
  - Se `idiomaAtivo == croqui.idiomaOriginal`: nenhum selo.
  - Se a página/seção exibida possuir qualquer campo com `desatualizada == true`: selo discreto *"Tradução pode estar desatualizada · Ver original"*.
  - Caso contrário, se possuir qualquer campo com `origem == ORIGEM_TRADUCAO_IA`: selo discreto *"Traduzido por IA · Ver original"*.
  - Se 100% dos campos exibidos tiverem `origem == ORIGEM_TRADUCAO_HUMANO` e `desatualizada == false`: nenhum selo.
  - Se um campo/seção não possuir tradução no pacote ativo: exibe texto do `idioma_original` com aviso discreto de fallback (ex.: *"Original (PT)"*).
- **Observabilidade Fail-Fast no Sentry**:
  - `aresta_app`: erro de SHA-256, corrupção de bytes Protobuf ou erro HTTP definitivo (não-offline) ao carregar `traducoes/<locale>.binarypb` dispara `AppLogger.instance.logFalhaSyncOuDownload` / `logError` com `StackTrace` completo, `picoId`, `idioma` e `checksum`, seguindo com fallback explícito para `idioma_original` sem bloquear a abertura do croqui.
  - `aresta_db`: falhas de build/validação em `deploy_generated.py` e falhas inesperadas no Editor/MCP são reportadas via SDK Python do Sentry já configurado no repositório.
