# PMA-0062 — Anexo Técnico (Especificação de Baixo Nível para OpenSpec)

> Este documento complementa a [PMA-0062](../PMA-0062-filtros-busca-exportacao-csv-caderneta.md) reunindo toda a especificação técnica de baixo nível necessária para a geração dos OpenSpecs, revisão adversarial (Swarm) e implementação em TDD — mantendo o documento principal leve e agradável para leitura humana.

---

## 1. Contratos Canônicos e Fronteiras (`aresta_api`)

Nenhum arquivo em `proto/`, `sql/` ou `openapi/` é criado ou modificado. A implementação consome exclusivamente os contratos locais já existentes:

- Modelo `Cadena` (`frontend/lib/data/modelos/cadena.dart`, alinhado a `openapi/caderneta.yaml`);
- Esquema SQLite local `catalogo.db` definido em `sql/catalogo.sql` (`catalogo_aresta` para dados da via, `croqui_uid` e `setor_uid`; `catalogo_croquis` para `croqui_uid` → `nome` do pico).

---

## 2. Alterações por Repositório e Módulo

### `aresta_app` (`frontend/`)

1. **`frontend/lib/services/caderneta/catalogo_vias_caderneta.dart` (+ `test/.../catalogo_vias_caderneta_test.dart`):**
   - Ampliar `_DadosEscaladaCatalogo` para hidratar em lote, a partir do `RepositorioCatalogo` (`catalogo.db`) com fallback imediato nos `Croqui` carregados em `DatasetRepository`:
     - `String croquiUid` (NanoID canônico de 14 caracteres do croqui — já presente em `_DadosEscaladaCatalogo` via `catalogo_aresta.croqui_uid` / `localizacao.croquiUid`);
     - `String? nomePico` (resolvido de `catalogo_croquis.nome` via `croqui_uid` ou `Pico.nome`);
     - `String? nomeSetor` (resolvido de `catalogo_aresta.nome` via `setor_uid` ou `Setor.nome`).
   - Expor getters síncronos `obterCroquiUidDaVia(String escaladaUid)`, `obterNomePicoDaVia(String escaladaUid)` e `obterNomeSetorDaVia(String escaladaUid)`.
2. **`frontend/lib/data/modelos/filtro_caderneta.dart` (+ `test/data/modelos/filtro_caderneta_test.dart`):**
   - Modelo imutável `FiltroCaderneta` e normalizador textual sem diacríticos para correspondência `O(1)` por registro pré-indexado.
3. **`frontend/lib/services/caderneta/exportador_csv_caderneta.dart` (+ `test/services/caderneta/exportador_csv_caderneta_test.dart`):**
   - Serializador puro RFC 4180 com `UTF-8 BOM`, blindagem contra *CSV Formula Injection* e inclusão obrigatória de **`escalada_uid` e `croqui_uid`**, mais gravação e limpeza em subpasta temporária dedicada.
4. **`frontend/lib/services/plataforma/compartilhador_arquivos_plataforma.dart` (+ teste espelhado 1:1) e `frontend/test/fakes/compartilhador_arquivos_plataforma_fake.dart` (+ `*_fake_test.dart`):**
   - Fronteira fina injetável encapsulando `share_plus` (`SharePlus.instance.share(ShareParams(...))`) para eliminar acoplamento direto de plugin nativo nos testes.
5. **`frontend/lib/view/view_models/perfil_view_model.dart` / `frontend/lib/view/function_library/funcoes_caderneta.dart` e `frontend/lib/pages/caderneta.dart` + widgets modulares em `frontend/lib/widgets/caderneta/`:**
   - Estado reativo de `FiltroCaderneta`, recálculo sincronizado de `EstatisticasCaderneta` + `piramideAtiva` + `historicoCadenas` sobre o subconjunto filtrado (preservando `meusAlertas` sem filtro), barra de busca/chips Dumb UI, banner *"Mostrando X de Y"* com botão *"Limpar filtros"* e ação de exportação CSV.
6. **`frontend/lib/i18n/<9-idiomas>/caderneta.i18n.yaml`:**
   - Chaves novas nos 9 idiomas (`pt-BR`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ar`, `ja`) compiladas via `slang`.

---

## 3. Modelagem de Dados, Filtragem e Especificação do CSV

### 3.1 Regras de Filtragem (`FiltroCaderneta`)

- Campos: `termoBusca` (`String`), `croquiUidSelecionado` (`String?`), `estilosSelecionados` (`Set<TipoAscensao>`), `modalidadesSelecionadas` (`Set<TipoEscalada>`), `anoSelecionado` (`int?`).
- `possuiFiltroAtivo`: verdadeiro quando qualquer um dos 5 critérios não está no estado neutro.
- Interseção `AND` entre dimensões (`OR` dentro dos conjuntos `estilosSelecionados` e `modalidadesSelecionadas`); `termoBusca` tokenizado por espaço exige todos os tokens na versão sem acentos/minúsculas de `nomeVia`, `nomePico`, `nomeSetor` ou `notasPrivadas`.
- Opções de `picosDisponiveis` e `anosDisponiveis` derivadas estritamente da totalidade de `historicoCadenasBruto` do usuário (zero anos ou picos vazios inventados).

### 3.2 Esquema Canônico do Arquivo CSV (Preparado para Reimportação Futura)

- **Codificação e formato:** bytes `UTF-8` precedidos por BOM (`[0xEF, 0xBB, 0xBF]`), separador `,`, fim de linha `\r\n` (RFC 4180), nome `aresta_caderneta_AAAA-MM-DD.csv` (relógio injetável).
- **Ordem exata das 12 colunas:**
  1. `data_ascensao` (`YYYY-MM-DD`)
  2. `pico` (`nomePico ?? ''`)
  3. `setor` (`nomeSetor ?? ''`)
  4. `via` (`nomeVia ?? ''`)
  5. `grau_oficial` (`grauOficial ?? ''`)
  6. `modalidade` (rótulo de `TipoEscalada`)
  7. `estilo` (rótulo de `TipoAscensao`)
  8. `tentativas` (`int >= 1`)
  9. `grau_sugerido` (grau formatado quando `grauSugerido != null`; `''` quando `null` — proibido gravar `0`)
  10. `notas_privadas` (`notasPrivadas`)
  11. **`escalada_uid`** (`Cadena.escaladaUid`, NanoID canônico de 14 caracteres da via)
  12. **`croqui_uid`** (`croquiUid ?? ''`, NanoID canônico de 14 caracteres do croqui resolvido via `CatalogoViasCaderneta` — obrigatório para reimportação futura determinística)
- **Blindagem contra *CSV Formula Injection* (OWASP):** qualquer célula textual livre iniciando por `=`, `+`, `-`, `@`, `\t` ou `\r` recebe prefixo `'` antes do encapsulamento entre aspas duplas `"..."` (duplicando `"` internas como `""`).

---

## 4. Comportamento Fail-Fast, Observabilidade (Sentry), Performance e Cotas

- **Orçamento de meio frame (`< 4 ms` a 120fps):** filtragem e recálculo de `EstatisticasCaderneta` operam em `O(N)` sobre chaves normalizadas pré-computadas (`< 0,5 ms` para `2.000` registros) com uma única chamada coalescida a `notifyListeners()`. Acima de `200` linhas, a geração dos bytes UTF-8 do CSV roda via `Isolate.run`.
- **Fail-Fast e Sentry:** falhas de gravação em disco (`FileSystemException`) ou erro da plataforma nativa no compartilhamento são reportadas via `AppLogger.instance.logError` com `StackTrace` completo ao Sentry e exibem feedback explícito na UI (proibido `catch (_) {}`).
- **Cotas externas:** zero chamadas de rede ou consumo de banco remoto.

---

## 5. Estratégia de Testes, Fakes Determinísticos e Plano de Migração/Rollout

- **100% de cobertura LCOV** e espelhamento 1:1 em todos os arquivos novos e alterados, sem mocks internos (`mocktail`/`mockito` proibidos):
  1. Testes unitários de `FiltroCaderneta` e `funcoes_caderneta` validando busca sem acentos, combinações de filtros, recálculo simultâneo da pirâmide de vias/boulders e restauração integral ao limpar filtros;
  2. Testes reais de `ExportadorCsvCaderneta` em `Directory.systemTemp` validando BOM UTF-8, presença exata de `escalada_uid` e `croqui_uid`, quebras de linha em notas, proteção OWASP contra `=`, `+`, `-`, `@`, limpeza de arquivos `.csv` anteriores e ausência de valores fabricados quando metadados forem `null`;
  3. Teste de jornada ponta a ponta (`testWidgets`) em `CadernetaPage` cobrindo busca, filtragem com atualização viva da Pirâmide de Graus, preservação intacta de *"Meus Alertas"*, exportação via `CompartilhadorArquivosPlataformaFake`, falha simulada reportada ao `AppLoggerFake`, layout `320 px` e RTL (`ar`);
  4. Teste determinístico de escala sobre fixture sintética fixa (`1.500` ascensões) e integração aplicável nos harnesses do repositório.
