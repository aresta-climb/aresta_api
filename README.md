# 📡 aresta_api – Contratos Canônicos do Ecossistema Aresta (`proto`, `sql` e `openapi`)

## O que é?
`aresta_api` é a **Fonte Única de Verdade (Single Source of Truth)** para todos os contratos de comunicação e persistência compartilhados entre os repositórios do Aresta (`aresta_db` em Python, `aresta_backend` em Deno/TypeScript e `aresta_app` / `fixalog` em Flutter/Dart).

O repositório organiza os contratos em três pilares:
1. **`proto/` (Protocol Buffers)** – Mensagens binárias (`.binarypb`) para croquis e pacotes leves de tradução offline-first (`croqui.proto`), índice (`indice.proto`), betas (`beta.proto`), metadados experimentais (`croqui_experimental.proto`), serving (`serving.proto`), catálogo de picos parceiros (`picos_parceiros.proto`) e dados dinâmicos — consenso climático ONNX em shards, tempo real e pacotes comunitários abertos sob ODbL 1.0 (`dinamico.proto`).
2. **`sql/` (SQLite / Cloudflare D1)** – Esquemas relacionais canônicos em SQL puro (`catalogo.sql` para o banco local e borda, `catalogo_d1.sql` para a tabela de deltas na borda e `fixalog_d1.sql` para as tabelas de laudos periciais, versões e chaves do Fixalog no D1 compartilhado `aresta-catalogo`).
3. **`openapi/` (OpenAPI 3.1)** – Especificações formais de toda a superfície HTTP REST, PostgREST, Cloudflare R2 e Supabase Auth do ecossistema (`catalogo.yaml`, `serving.yaml`, `app_links.yaml`, `previa.yaml`, `colaboracao.yaml`, `feedback.yaml`, `clima.yaml`, `clima_dinamico.yaml`, `cemaden_proxy.yaml`, `perfil.yaml`, `perfil_admin.yaml`, `midia_perfil.yaml`, `caderneta.yaml`, `interacoes_comunidade.yaml`, `fixalog.yaml` e `painel.yaml`), incluindo URLs de servidores (`servers`), rotas (`paths`), parâmetros e schemas recursivos de payload (`components/schemas`).
4. **`pmas/` (Propostas de Melhoria do Aresta)** – Registro central e modelo em duas camadas (`PMA-modelo.md` + `anexos/PMA-anexo-modelo.md`) das propostas de produto e arquitetura transversal aprovadas antes da especificação OpenSpec e da codificação nos repositórios do ecossistema, acompanhado das skills compartilhadas em `skills/` (`/explorar-pma`, `/propor-pma`, `/implementar-pma` e `/investigacao-bugs-producao`).

## Estrutura de Diretórios
- **`src/`** – Bibliotecas modulares e testadas (100% de cobertura comportamental) responsáveis pela validação e geração multi-linguagem:
  - `gerador_proto_ts.py` / `gerador_proto_ts_test.py`: Compila `.proto` (incluindo Protobuf Edition 2023, proto3 e campos `map<string, V>` tipados como `Record<string, V>`) via `FileDescriptorSet` do `protoc` para interfaces TypeScript, decodificadores (`LeitorWire`) e serializadores (`EscritorWire`) binários wire (`Uint8Array`) sem dependências externas em `proto/generated/ts/`.
  - `gerador_sql.py` / `gerador_sql_test.py`: Valida `.sql` em SQLite `:memory:`, inspeciona metadados via `PRAGMA table_info` e emite `.py` (`TypedDict`), `.dart` (classes `fromMap`/`toMap`) e `.ts` (`interface`) além das constantes DDL.
  - `gerador_openapi.py` / `gerador_openapi_test.py`: Valida `.yaml` contra o schema oficial OpenAPI 3.1 via `openapi-spec-validator` e emite constantes de URLs, rotas e tipos estruturais recursivos (incluindo `additionalProperties`, matrizes aninhadas e omissão de opcionais ausentes em `toJson()` no Dart) em Python, Dart e TypeScript.
  - `identidade_perfil.py` / `identidade_perfil_test.py`: Fonte canônica multi-linguagem (Python, Dart e TypeScript) para endereçamento e validação de mídia de perfil no Cloudflare R2 (`serving.arestaclimb.com/perfil/{autor_id_publico}/avatar.webp?v={sha256}`), validação de nome público/associação/idioma preferido BCP-47, constantes de carência/sistema desvinculado e catálogo nacional de federações, associações e clubes de escalada do Brasil.
  - `idiomas_oficiais.py` / `idiomas_oficiais_test.py`: Fonte única canônica multi-linguagem (Python, Dart e TypeScript) da lista e do catálogo completo dos 9 idiomas oficiais do ecossistema (`IDIOMAS_OFICIAIS_ARESTA`, `MetadadosIdiomaAresta` e `CATALOGO_IDIOMAS_OFICIAIS_ARESTA` — PMA-0023 e PMA-0055: BCP 47, nomes autônimos, flag RTL, `og_locale`, locales oficiais do Google Play e da App Store Connect e prefixos web), consumida e validada em CI por todos os repositórios.
  - `ufs_brasil.py` / `ufs_brasil_test.py`: Fonte única canônica multi-linguagem (Python, Dart e TypeScript) das 27 Unidades Federativas do Brasil (`UFS_BRASIL` / `ufsBrasil`), consumida pelos coletores meteorológicos e pelo proxy de borda do CEMADEN.
  - `versao_serving.py` / `versao_serving_test.py`: Fonte única canônica multi-linguagem (Python, Dart e TypeScript) da versão vigente do serving estático (`VERSAO_SERVING_ATUAL = "v4"` / `NUMERO_VERSAO_SERVING_ATUAL = 4`). Qualquer migração futura no `aresta_db` com `AFETA_VERSAO_SERVING = True` que avance a versão do serving falhará propositalmente em CI até que um PR prévio no `aresta_api` atualize esta constante, prevenindo deriva silenciosa entre `aresta_db`, `aresta_pipelines` e `aresta_app`.
  - `validador_pma.py` / `validador_pma_test.py`: Validador estritamente estrutural das PMAs em `pmas/` (metadados, duas camadas, obrigatoriedade e link clicável do Anexo Técnico, prevenção de referências `PMA-0000` e isenção fechada para as 15 propostas históricas `PMA-0001`–`PMA-0049`).
  - `validador_paridade.py` / `validador_paridade_test.py`: Garante paridade estrita 1:1 de colunas, tipos e nulabilidade entre tabelas SQL e schemas OpenAPI correspondentes.
  - `triagem_github_bot.py` / `triagem_github_bot_fake.py` (+ testes 100% espelhados): Autenticação downscoped por repositório do `Aresta Climb Triagem` (JWT RS256 $\rightarrow$ *Installation Token* efêmero, sem bypass de proteção de branch), controle de fila priorizada anti-reprocessamento nos 6 repositórios de produto/analytics (`ia:pr-aberta`, `ia:investigado`, `ia:aguardando-humano`), fechamento auditável de issues comprovadamente já corrigidas (`fechar-issue`), detecção de `/ai-fix` de mantenedores e filtro anti-dev compartilhados pelas Scheduled Automations no Google Antigravity.
- **`proto/generated/`**, **`sql/generated/`**, **`openapi/generated/`** – Artefatos gerados deterministicamente para consumo direto nos projetos.

## Como compilar os contratos e rodar os testes (`uv`)

O `aresta_api` utiliza o **[uv](https://docs.astral.sh/uv/)** para gerenciamento determinístico de dependências (`pyproject.toml` + `uv.lock`).

Para instalar o plugin Dart do `protoc` (necessário apenas ao regenerar `.proto`):
```bash
dart pub global activate protoc_plugin
```

Para validar todos os contratos e gerar os artefatos Python, Dart e TypeScript:
```bash
uv run python build.py
```

Para executar a suíte de testes unitários e de integração com verificação de cobertura e tipagem:
```bash
uv run pytest
uv run ruff check .
uv run mypy .
```

## Como Contribuir

Todas as contribuições seguem o fluxo unificado documentado em **[https://arestaclimb.com/contribuir](https://arestaclimb.com/contribuir)** (com commits assinados via DCO `git commit -s` e submissão via Pull Request; novas funcionalidades ou mudanças de contrato exigem uma `PMA-NNNN` aprovada em [`pmas/`](pmas/README.md)).

## Licença
- O código está licenciado sob **Mozilla Public License 2.0 (MPL-2.0)** (arquivo `LICENSE`).
- **Dados de Croquis e Camada Comunitária (ODbL 1.0)**: os dados descritos para croquis (`aresta_db`) e pacotes comunitários publicados em `https://dinamico.arestaclimb.com/v1/picos/*/comunidade.{binarypb,yaml}` são disponibilizados sob **Open Database License (ODbL) v1.0** (atribuição requerida: *"Contém dados comunitários do Aresta Climb (arestaclimb.com), disponibilizados sob licença ODbL 1.0."* — sujeitos à remoção nas republicações periódicas após exclusão de conta).
- **Dados Meteorológicos, Consenso ONNX e Índice Dinâmico Global (NÃO ODbL 1.0)**: os arquivos `v2/consenso/*`, `v1/indice.binarypb` e `v1/sem_wn3/indice.binarypb` em `dinamico.arestaclimb.com` seguem exclusivamente as licenças e atribuições das fontes meteorológicas originais que alimentam o consenso derivado (ECMWF IFS/AIFS via Open-Meteo, NOAA/NCEP GFS/AIGFS/GEFS/HGEFS, DWD ICON/AICON, UKMO Global 10 km, MET Norway CC BY 4.0, Google DeepMind WeatherNext 3, Google DeepMind PARDIG-NRT, CPTEC/INPE MERGE, NASA GPM IMERG, NOAA GOES-19 GLM, CEMADEN, INMET, RainViewer e NASA FIRMS/INPE), conforme delimitado em `https://dinamico.arestaclimb.com/LICENCA.txt` e no [Resumo de Licenças e Direitos Autorais](https://github.com/aresta-climb/aresta_db/blob/main/LICENCAS_RESUMO.md).
