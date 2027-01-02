# Propostas de Melhoria do Aresta (PMAs)

Este diretório concentra as **Propostas de Melhoria do Aresta (PMAs)** — o registro público e versionado de decisões de produto, experiência do usuário e arquitetura transversal do ecossistema **Aresta Climb**.

> Guia completo de participação para a comunidade: **[https://arestaclimb.com/contribuir](https://arestaclimb.com/contribuir)**

---

## O que exige uma PMA aprovada?

| Tipo de Mudança | Precisa de PMA aprovada antes? |
|---|---|
| Funcionalidade nova, tela nova, fluxo de UX ou regra de domínio nova | **Sim, obrigatória** |
| Mudança em contratos compartilhados (`proto/`, `sql/`, `openapi/`) | **Sim, obrigatória** |
| Correção de bug, issue do Sentry, otimização interna ou ajuste de croquis | **Não** (via rápida direta por PR) |
| Refatoração interna que preserva 100% do comportamento observável | **Não** (via rápida direta por PR; OpenSpec técnico opcional) |

---

## Ciclo de Vida de uma PMA

```mermaid
flowchart TD
    D["1. Ideia aberta opcional no GitHub Discussions (aresta-climb)"] --> E["2. Exploração transversal (/explorar-pma) + sabatina (/grill-me)"]
    E --> P["3. Abertura do Pull Request em aresta_api/pmas/ (/propor-pma)"]
    P --> R{"4. Revisão e Aprovação de Mantenedor"}
    R -- "Ajustes solicitados" --> P
    R -- "Merge na main (Aprovada)" --> O["5. Implementação multi-repositório (/implementar-pma): OpenSpec + TDD + Revisão Swarm"]
```

1. **Numeração sem colisão**: toda PMA recebe os 4 dígitos do seu Pull Request em `aresta-climb/aresta_api` (por exemplo, o PR `#70` origina `PMA-0070-meu-titulo.md` e `anexos/PMA-0070-anexo-tecnico.md`). Durante o rascunho local antes da abertura do PR, utilize `PMA-0000`.
2. **Modelo em duas camadas (`PMA-modelo.md`) focado em leitura humana**:
   - Toda PMA deve ser escrita como uma **história clara e fluida para humanos** (resumo executivo no início, parágrafos curtos confortáveis no celular e raciocínio passo a passo).
   - **Camada 1 (Produto)**: linguagem universal, sem exigir conhecimento do código interno. Contribuidores externos podem submeter um PR inicial adicionando `- **Status**: Rascunho` e preenchendo apenas até a linha de corte (`Fim da Camada 1 (Produto):`), dispensando a Camada 2 e o Anexo Técnico para coautoria técnica durante a revisão.
   - **Camada 2 (Engenharia)**: obrigatória para propostas completas — que dispensam qualquer linha `Status`, pois o próprio estado do Pull Request no GitHub (aberto vs. integrado na `main`) indica revisão vs. aprovação. Conta a arquitetura de forma leve (citando tecnologias e decisões, sem nomes de arquivo de código ou rotas literais) em três seções: `5. Como Funciona por Baixo dos Panos`, `6. Decisões, Alternativas e Riscos` e `7. Repositórios e Contratos`.
3. **Anexo Técnico obrigatório (`pmas/anexos/PMA-NNNN-anexo-tecnico.md`)**: toda nova PMA completa deve acompanhar seu Anexo Técnico (seguindo o molde guia `anexos/PMA-anexo-modelo.md` e vinculado na Camada 2), concentrando campos `.proto`, tabelas SQL/RLS, rotas OpenAPI, nomes de arquivos, fluxos de erro, cotas e estratégia de testes para o OpenSpec e implementação em TDD. As 15 propostas históricas integradas antes da [PMA-0064](PMA-0064-evolucao-pma-leitura-humana.md) possuem isenção estrutural fechada no validador (`src/validador_pma.py`).

---

## Índice de PMAs

| PMA | Título |
|---|---|
| [PMA-0001](PMA-0001-processo-evolucao-pea.md) | Processo de Propostas de Evolução do Aresta (PEAs) *(Substituída por PMA-0064)* |
| [PMA-0005](PMA-0005-cameras-clima-picos.md) | Câmeras Meteorológicas nos Picos, Detecção Visual de Chuva e Boletim Regional |
| [PMA-0014](PMA-0014-navegacao-quatro-abas-croquis-offline.md) | Barra Inferior de 3 Abas, Carrossel Offline no Início e Comunidade Integrada ao Perfil |
| [PMA-0015](PMA-0015-historico-chuva-observada-sem-open-meteo.md) | Histórico de 5 Dias de Chuva Observada e Remoção do Open-Meteo |
| [PMA-0017](PMA-0017-fundacao-previsao-climatica-multimodelo.md) | Fundação de Dados Dinâmicos, Previsão Climática Multimodelo e Data Lake Histórico (R2) |
| [PMA-0018](PMA-0018-blindagem-seguranca-estabilidade-arquitetura-app.md) | Blindagem de Segurança, Estabilidade e Arquitetura do Aplicativo |
| [PMA-0023](PMA-0023-internacionalizacao-global-ui-e-croquis.md) | Internacionalização Global do Aresta (9 Idiomas na UI e Tradução Offline-First de Croquis) |
| [PMA-0027](PMA-0027-agente-ia-embutido-editor-acp.md) | Assistente de IA Embutido no Editor Aresta via ACP e MCP |
| [PMA-0029](PMA-0029-padronizacao-feedback-e-fechamento-ios.md) | Padronização do Botão de Feedback e Controles de Voltar em Modais no iOS |
| [PMA-0035](PMA-0035-integracao-weathernext-3-bigquery-datalake.md) | Integração do Google DeepMind WeatherNext 3 no Data Lake Climático Privado |
| [PMA-0036](PMA-0036-carencia-exclusao-conta-e-purga-total.md) | Exclusão de Conta com Carência de 7 Dias, Ocultação Imediata e Purga Total de Contribuições |
| [PMA-0037](PMA-0037-comunidade-aberta-odbl-dados-dinamicos.md) | Comunidade Aberta (ODbL 1.0) em dinamico.arestaclimb.com e Unificação do Orquestrador Dinâmico |
| [PMA-0040](PMA-0040-datalake-climatico-escalavel-calibracao.md) | Data Lake Climático Escalável (500 Picos), Pontos Privados de Calibração e Arquivo Frio no Google Drive |
| [PMA-0043](PMA-0043-protecao-schema-auto-merge-e-alertas-editor.md) | Proteção de Versão de Schema, Auto-Merge Seguro de Croquis e Alertas de Release do Editor |
| [PMA-0044](PMA-0044-painel-observabilidade-e-dados.md) | Painel Unificado de Observabilidade, Métricas de Croquis e Explorador de Dados |
| [PMA-0049](PMA-0049-internacionalizacao-fixalog-9-idiomas-slang.md) | Internacionalização Global do Fixalog em 9 Idiomas com Motor Unificado (`slang`) |
| [PMA-0055](PMA-0055-internacionalizacao-web-emails-lojas-ecossistema.md) | Internacionalização da Camada Web, E-mails de Login, Lojas e Paridade Final do Ecossistema (9 Idiomas) |
| [PMA-0056](PMA-0056-avaliacao-lojas-nao-invasiva.md) | Avaliação Não Invasiva do Aplicativo nas Lojas |
| [PMA-0057](PMA-0057-isolamento-midia-perfil-r2.md) | Isolamento das Fotos de Perfil em Domínio e Armazenamento Dedicados (`perfil.arestaclimb.com`) |
| [PMA-0058](PMA-0058-backups-automaticos-pqc-google-drive.md) | Backups Diários Automáticos Criptografados (Pós-Quânticos) para o Google Drive |
| [PMA-0064](PMA-0064-evolucao-pma-leitura-humana.md) | Evolução para PMAs, Camada Técnica Narrativa e Anexo Técnico Obrigatório |
| [PMA-0068](PMA-0068-consenso-climatico-onnx-shards-borda.md) | Consenso Climático ONNX em Shards na Borda e Escala para Picos Parceiros |
| [PMA-0073](PMA-0073-historico-modelos-onnx-datalake-painel.md) | Histórico Imutável dos Modelos ONNX em Escala Nacional, 100% Open Data e Painel Climático Unificado |
