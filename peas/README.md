# Propostas de Evolução do Aresta (PEAs)

Este diretório concentra as **Propostas de Evolução do Aresta (PEAs)** — o registro público e versionado de decisões de produto, experiência do usuário e arquitetura transversal do ecossistema **Aresta Climb**.

> Guia completo de participação para a comunidade: **[https://arestaclimb.com/contribuir](https://arestaclimb.com/contribuir)**

---

## O que exige uma PEA aprovada?

| Tipo de Mudança | Precisa de PEA aprovada antes? |
|---|---|
| Funcionalidade nova, tela nova, fluxo de UX ou regra de domínio nova | **Sim, obrigatória** |
| Mudança em contratos compartilhados (`proto/`, `sql/`, `openapi/`) | **Sim, obrigatória** |
| Correção de bug, issue do Sentry, otimização interna ou ajuste de croquis | **Não** (via rápida direta por PR) |
| Refatoração interna que preserva 100% do comportamento observável | **Não** (via rápida direta por PR; OpenSpec técnico opcional) |

---

## Ciclo de Vida de uma PEA

```mermaid
flowchart TD
    D["1. Ideia aberta opcional no GitHub Discussions (aresta-climb)"] --> E["2. Exploração transversal (/explorar-pea) + sabatina (/grill-me)"]
    E --> P["3. Abertura do Pull Request em aresta_api/peas/ (/propor-pea)"]
    P --> R{"4. Revisão e Aprovação de Mantenedor"}
    R -- "Ajustes solicitados" --> P
    R -- "Merge na main (Aprovada)" --> O["5. Implementação multi-repositório (/implementar-pea): OpenSpec + TDD + Revisão Swarm"]
```

1. **Numeração sem colisão**: toda PEA recebe os 4 dígitos do seu Pull Request em `aresta-climb/aresta_api` (por exemplo, o PR `#42` origina `PEA-0042-meu-titulo.md`). Durante o rascunho local antes da abertura do PR, utilize `PEA-0000-meu-titulo.md`.
2. **Modelo em duas camadas (`PEA-modelo.md`) focado em leitura humana**:
   - Toda PEA deve ser escrita como uma **história clara e fluida para humanos** (com resumo executivo no início, parágrafos curtos confortáveis no celular e raciocínio passo a passo compreensível mesmo sem contexto prévio).
   - **Camada 1 (Produto)**: escrita em linguagem acessível, sem exigir conhecimento do código interno. Contribuidores externos podem submeter um PR inicial adicionando `- **Status**: Rascunho` e preenchendo apenas até a linha de corte (`Fim da Camada 1 (Produto):`), deixando a Camada 2 em aberto para coautoria técnica na revisão.
   - **Camada 2 (Engenharia)**: obrigatória para propostas completas — que dispensam qualquer linha `Status`, pois o próprio estado do Pull Request no GitHub (aberto vs. integrado na `main`) indica se a PEA ainda está em revisão ou já foi aprovada.
3. **Anexo técnico opcional (`peas/anexos/PEA-NNNN-anexo-tecnico.md`)**: detalhes de baixo nível (campos exatos de `.proto`, tabelas SQL, parâmetros de API e cotas) úteis para gerar os OpenSpecs e o código podem ser separados em `peas/anexos/` e referenciados na Camada 2, mantendo a PEA principal leve e fácil de ler.

---

## Índice de PEAs

| PEA | Título |
|---|---|
| [PEA-0001](PEA-0001-processo-evolucao-pea.md) | Processo de Propostas de Evolução do Aresta (PEAs) |
| [PEA-0014](PEA-0014-navegacao-quatro-abas-croquis-offline.md) | Barra Inferior de 3 Abas, Carrossel Offline no Início e Comunidade Integrada ao Perfil |
| [PEA-0015](PEA-0015-historico-chuva-observada-sem-open-meteo.md) | Histórico de 5 Dias de Chuva Observada e Remoção do Open-Meteo |
| [PEA-0017](PEA-0017-fundacao-previsao-climatica-multimodelo.md) | Fundação de Dados Dinâmicos, Previsão Climática Multimodelo e Data Lake Histórico (R2) |
| [PEA-0018](PEA-0018-blindagem-seguranca-estabilidade-arquitetura-app.md) | Blindagem de Segurança, Estabilidade e Arquitetura do Aplicativo |
| [PEA-0023](PEA-0023-internacionalizacao-global-ui-e-croquis.md) | Internacionalização Global do Aresta (9 Idiomas na UI e Tradução Offline-First de Croquis) |
| [PEA-0027](PEA-0027-agente-ia-embutido-editor-acp.md) | Assistente de IA Embutido no Editor Aresta via ACP e MCP |
| [PEA-0029](PEA-0029-padronizacao-feedback-e-fechamento-ios.md) | Padronização do Botão de Feedback e Controles de Voltar em Modais no iOS |
| [PEA-0035](PEA-0035-integracao-weathernext-3-bigquery-datalake.md) | Integração do Google DeepMind WeatherNext 3 no Data Lake Climático Privado |
| [PEA-0036](PEA-0036-carencia-exclusao-conta-e-purga-total.md) | Exclusão de Conta com Carência de 7 Dias, Ocultação Imediata e Purga Total de Contribuições |
| [PEA-0037](PEA-0037-comunidade-aberta-odbl-dados-dinamicos.md) | Comunidade Aberta (ODbL 1.0) em dinamico.arestaclimb.com e Unificação do Orquestrador Dinâmico |
| [PEA-0040](PEA-0040-datalake-climatico-escalavel-calibracao.md) | Data Lake Climático Escalável (500 Picos), Pontos Privados de Calibração e Arquivo Frio no Google Drive |
| [PEA-0043](PEA-0043-protecao-schema-auto-merge-e-alertas-editor.md) | Proteção de Versão de Schema, Auto-Merge Seguro de Croquis e Alertas de Release do Editor |
| [PEA-0044](PEA-0044-painel-observabilidade-e-dados.md) | Painel Unificado de Observabilidade, Métricas de Croquis e Explorador de Dados |
| [PEA-0049](PEA-0049-internacionalizacao-fixalog-9-idiomas-slang.md) | Internacionalização Global do Fixalog em 9 Idiomas com Motor Unificado (`slang`) |
| [PEA-0055](PEA-0055-internacionalizacao-web-emails-lojas-ecossistema.md) | Internacionalização da Camada Web, E-mails de Login, Lojas e Paridade Final do Ecossistema (9 Idiomas) |
