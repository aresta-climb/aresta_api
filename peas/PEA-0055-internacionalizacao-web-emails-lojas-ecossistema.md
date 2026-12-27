# PEA-0055: Internacionalização da Camada Web, E-mails de Login, Lojas e Paridade Final do Ecossistema (9 Idiomas)

- **PEA**: PEA-0055
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_api, arestaclimb.com, aresta_backend, aresta_app, fixalog, aresta_db

## 1. Resumo

Esta proposta conclui a internacionalização do ecossistema **Aresta Climb** nos **9 idiomas oficiais** — Português, Inglês, Espanhol, Francês, Alemão, Italiano, Holandês, Japonês e Árabe — levando para a web, para os e-mails de acesso e para as lojas de aplicativos o mesmo padrão que já funciona dentro do Aresta Climb (PEA-0023) e do Fixalog (PEA-0049). Passam a falar os 9 idiomas (incluindo leitura da direita para a esquerda em Árabe) o site institucional em `arestaclimb.com`, a vitrine pública de croquis e links compartilhados (`arestaclimb.com/croquis` e `app.arestaclimb.com`), o portal de verificação de laudos por QR Code (`fixalog.app`), os e-mails de código de acesso sem senha enviados ao entrar na conta e as fichas completas das lojas Google Play e App Store (com textos, notas de versão e capturas de tela localizadas gerenciadas como código). Fecham também os últimos ajustes de paridade nos aplicativos (seleção nativa de idioma no Android 13+, tela de feedback em Italiano e Holandês no Aresta Climb e alinhamento da lista de idiomas na base de croquis), deixando explicitamente de fora a interface do Editor Desktop, ferramentas internas de revisão e automações recorrentes de tradução.

## 2. Problema e Motivação

Com a conclusão das PEAs 0023 e 0049, quem abre o aplicativo do Aresta Climb ou do Fixalog no celular já encontra uma experiência consistente nos 9 idiomas oficiais, incluindo todos os 43 croquis com texto traduzível da base já traduzidos e atualizados. O problema começa justamente **antes de abrir o aplicativo e fora dele** — em todos os pontos de contato que conectam o escalador global ao ecossistema.

Imagine um escalador japonês, alemão ou árabe procurando croquis ou recebendo o link de uma via no WhatsApp. Ao clicar, cai na vitrine web ou no site institucional completamente em português, mesmo com as traduções daquele croqui já prontas e publicadas nos nossos servidores. Quando decide baixar o aplicativo na Google Play ou na App Store, encontra título, descrição, capturas de tela e novidades da versão exclusivamente em português.

A fricção continua no primeiro acesso e no uso do Fixalog. Quem escolhe entrar com código numérico por e-mail no Aresta Climb recebe o e-mail de autenticação no template padrão genérico, ignorando o idioma selecionado na tela. E quando um conquistador estrangeiro gera um laudo pericial de proteção no Fixalog no seu próprio idioma e alguém escaneia o QR Code para conferir a autenticidade, a página de verificação em `fixalog.app` abre inteira em português.

Por fim, uma auditoria cruzada revelou três pequenas pontas soltas nos próprios aplicativos e na base de dados: o menu de feedback do Aresta Climb ainda cai em inglês para Italiano e Holandês (enquanto o Fixalog já traduz os 9 idiomas), nenhum dos dois aplicativos declara ao Android 13+ os 9 idiomas para troca nas Configurações do sistema (como já fazemos no iPhone), e a lista de idiomas na base de croquis ainda era mantida manualmente em vez de espelhar o catálogo central. Resolver todo esse conjunto em uma única proposta fecha de ponta a ponta a jornada internacional do Aresta Climb.

## 3. Experiência do Usuário e Operação Offline

Cada ponto de contato externo passa a respeitar o idioma do visitante de forma previsível, mantendo intacto o funcionamento offline dos aplicativos no pé da via:

- **Site institucional (`arestaclimb.com`) navegável nos 9 idiomas**: todas as páginas públicas — página inicial, aplicativo, editor, como contribuir, contato, termos de uso e políticas de privacidade — passam a existir nos 9 idiomas. A raiz (`https://arestaclimb.com/`) continua em português brasileiro para não quebrar links antigos nem o posicionamento atual nas buscas, enquanto os outros 8 idiomas ganham caminhos dedicados (`/en/`, `/es/`, `/fr/`, `/de/`, `/it/`, `/nl/`, `/ja/`, `/ar/`, com leitura da direita para a esquerda e fonte própria para Árabe). Um seletor discreto no cabeçalho (sigla e nome na própria escrita, sem bandeiras) permite trocar de idioma a qualquer momento sem perder a página atual; quando o navegador estiver em outro idioma na raiz, um aviso discreto sugere a versão correspondente sem redirecionar à força.
- **Vitrine web de croquis e links de placas QR traduzidos**: quem busca no Google ou navega em `/en/croquis/...`, `/ja/croquis/...` ou `/ar/croquis/...` vê tanto a interface da página quanto as descrições, acessos, histórias e notas das vias traduzidas diretamente dos pacotes oficiais da base, com selo transparente quando a tradução for assistida por inteligência artificial ou estiver desatualizada. Se algum croqui novo ainda não tiver tradução naquele idioma, a página exibe a interface traduzida e mantém o texto original do croqui com aviso claro — **sempre sem inventar ou fabricar traduções na hora**. Nos links curtos de placas QR físicas (`app.arestaclimb.com/...`), a página de fallback web detecta automaticamente o idioma do navegador (com seletor no topo e português brasileiro como padrão).
- **Portal de verificação de laudos do Fixalog (`fixalog.app`)**: ao escanear o QR Code de um laudo assinado, toda a casca do portal — veredito de autenticidade, datas, botões de exportar em PDF, avisos de moderação em análise e mensagens de erro — é exibida no idioma do navegador de quem está auditando (com fallback para o idioma em que o laudo foi gerado e, por fim, português brasileiro) e oferece um seletor discreto no topo. O corpo interno do laudo assinado permanece criptograficamente congelado e intacto no idioma original de emissão, preservando integralmente a assinatura digital.
- **E-mail de código de acesso (OTP) no idioma certo**: ao pedir um código numérico por e-mail para entrar na conta no Aresta Climb, o aplicativo informa o idioma ativo na tela; se a conta já existir e tiver preferência salva no perfil, o e-mail respeita a preferência da conta, caindo para o idioma informado no cadastro e, em último caso, para português brasileiro (incluindo formatação da direita para a esquerda em Árabe). No Editor Desktop, o código continua sendo enviado em português brasileiro.
- **Descoberta global nas lojas (Google Play e App Store)**: quem encontra o Aresta Climb ou o Fixalog nas lojas passa a ver título, descrição, palavras-chave, link de política de privacidade, notas de atualização e capturas de tela no próprio idioma, nos 9 idiomas oficiais. Todo novo lançamento exige notas de versão traduzidas para os 9 idiomas antes mesmo de iniciar a compilação dos binários.
- **Experiência offline preservada e paridade nativa nos aparelhos**: nenhuma funcionalidade offline no pé da via muda ou passa a exigir internet. O aplicativo principal do Aresta Climb e o Fixalog seguem funcionando 100% sem sinal com os pacotes já baixados, ganham suporte à escolha de idioma por aplicativo nas Configurações do Android 13+ e exibem a ferramenta de desenho/relato de feedback nos 9 idiomas (incluindo Italiano e Holandês no Aresta Climb).

## 4. Fora de Escopo

- **Traduzir a interface do Aresta Editor Desktop (`aresta_db`)**: a ferramenta de autoria de croquis permanece em português brasileiro por enquanto, até que haja uma comunidade ativa de autores internacionais criando croquis fora do Brasil.
- **Traduzir ferramentas internas de operação e revisão (`previa.arestaclimb.com` e `aresta_painel`)**: são painéis voltados à revisão técnica de Pull Requests e à observabilidade da equipe interna, onde manter o português brasileiro evita custo de manutenção sem retorno ao usuário final.
- **Automação recorrente de tradução de croquis no `aresta_db`**: o disparo periódico automático para traduzir novos croquis ou atualizar textos editados continua sob demanda e fora desta proposta.
- **Tradução dos slugs de URL na web**: os caminhos sob prefixo de idioma mantêm os mesmos identificadores canônicos (`/en/termos-de-uso`, `/en/croquis/...`) em vez de criar URLs traduzidas por idioma, reduzindo complexidade e risco de links quebrados.
- **Alterar laudos periciais já emitidos pelo Fixalog**: o conteúdo assinado dentro do pacote eletrônico continua estritamente imutável.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PEA-0055-anexo-tecnico.md](anexos/PEA-0055-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: expansão do catálogo canônico de idiomas (`src/idiomas_oficiais.py`, emitido em Python, Dart e TypeScript) para incluir metadados compartilhados de idioma e códigos oficiais das lojas (Google Play e App Store Connect); e extensão do contrato de autenticação sem senha (`openapi/perfil.yaml`) para aceitar o idioma inicial opcional no pedido de código OTP por e-mail. A vitrine web reutiliza diretamente o decodificador binário de traduções de croquis (`proto/traducao_croqui.proto`) já compilado em TypeScript.

Papel de cada repositório envolvido:

- **`aresta_api`**: consolida a fonte única dos 9 idiomas com seus códigos regionais (BCP 47), nomes autônimos, direção de leitura (RTL), códigos OpenGraph e códigos oficiais do Google Play e da App Store Connect, além do campo opcional de idioma na requisição de código por e-mail.
- **`arestaclimb.com`**: adota geração estática multilíngue no build do site (a partir de templates e dicionários estruturados, evitando duplicação manual de páginas HTML), traduz os quatro documentos institucionais/de privacidade ainda restritos ao português, reescreve os links internos de privacidade apenas no HTML web gerado (sem alterar os arquivos Markdown lidos pelos aplicativos móveis), emite mapa de site e etiquetas cruzadas de idioma (`hreflang` com padrão global apontando para português brasileiro) e instala testes automatizados exigindo cobertura de 100% e paridade completa nos 9 idiomas.
- **`aresta_backend`**: concentra exclusivamente toda a lógica de borda e servidor em três frentes — (1) no Worker `app-links`, registra as oito rotas de vitrine localizadas, lê e aplica os pacotes binários de tradução de croquis direto da rede de distribuição (CDN) com cache imutável e localiza os previews e links profundos; (2) no Worker `fixalog`, localiza toda a casca do portal de verificação de laudos sem tocar no conteúdo assinado; e (3) cria a função de borda (Edge Function) de gancho de envio de e-mail de autenticação do Supabase enviando códigos OTP nos 9 idiomas pelo provedor Resend já adotado pelo projeto.
- **`aresta_app`**: porta o tradutor da tela de feedback para cobrir Italiano e Holandês via `slang`, passa a enviar o idioma ativo na tela ao solicitar login por e-mail, adiciona a declaração nativa de idiomas para Android 13+, passa a exigir notas de lançamento em formato estruturado nos 9 idiomas no pipeline de release e versiona como código os textos das fichas e legendas de capturas de tela das lojas com workflow manual dedicado de captura em emulador e publicação.
- **`fixalog`**: adiciona a declaração nativa de idiomas para Android 13+, migra o pipeline de release para exigir notas de lançamento estruturadas nos 9 idiomas e versiona como código os textos das fichas e legendas de capturas de tela das lojas com o mesmo workflow manual de captura e publicação.
- **`aresta_db`**: substitui a lista manual de idiomas suportados pela referência validada contra o contrato canônico de `aresta_api` no CI e passa a informar explicitamente português brasileiro no pedido de código OTP do Editor Desktop.

*(Os códigos exatos de lojas, rotas Cloudflare, contrato JSON de notas de release, estrutura de metadados/screenshots, políticas de segurança CSP, assinatura de webhook e ordem de Pull Requests constam no [Anexo Técnico](anexos/PEA-0055-anexo-tecnico.md).)*

## 6. Fluxo de Dados e Arquitetura

A solução liga todos os canais públicos do ecossistema à mesma fonte canônica de 9 idiomas em `aresta_api`, mantendo separação estrita entre conteúdo estático (site), renderização na borda (Workers da Cloudflare), envio transacional seguro (Edge Function no Supabase + Resend) e automação determinística de lojas (GitHub Actions):

1. **Fonte única de verdade em `aresta_api`**: toda vez que qualquer repositório precisa listar os 9 idiomas, verificar direção RTL ou mapear um idioma para Google Play, App Store ou metadados OpenGraph, importa o módulo compilado de `aresta_api`. Testes de arquitetura nos seis repositórios falham o CI imediatamente se surgir qualquer divergência.
2. **Site estático pré-renderizado (`arestaclimb.com`)**: durante o empacotamento, o gerador combina os templates das páginas, os dicionários de interface nos 9 idiomas e os arquivos Markdown traduzidos, gerando arquivos HTML estáticos prontos na raiz (`pt-BR`) e nas oito subpastas de idioma. Cada página carrega os links cruzados `hreflang`, o atributo `dir="rtl"` no Árabe e o mesmo cliente leve de telemetria de erros para o Sentry já existente no site.
3. **Vitrine de croquis e portal Fixalog na borda (`aresta_backend`)**: nas rotas `/<idioma>/croquis/...`, o Worker da Cloudflare busca o pacote principal do croqui e, quando o índice interno confirma a existência da tradução, busca o arquivo binário `traducoes/<idioma>.binarypb` usando a impressão digital (hash SHA-256) imutável já compartilhada com os aplicativos, decodificando-o com o leitor gerado em TypeScript e mantendo cache separado por URL. Em `fixalog.app/v/:id`, o Worker detecta o idioma na cascata parâmetro explícito → cabeçalho do navegador → idioma do laudo → português brasileiro e renderiza a casca traduzida preservando o miolo assinado do EPUB sob política estrita de segurança de scripts (CSP).
4. **Gancho de envio de e-mail OTP (`enviar-email-auth` no Supabase)**: ao receber um pedido de login por código numérico, o serviço de autenticação do Supabase dispara um webhook assinado criptograficamente para nossa Edge Function em `aresta_backend`. A função valida a assinatura, resolve o idioma na cascata preferência salva no perfil → metadado enviado no cadastro → português brasileiro, renderiza o e-mail em HTML e texto puro (com RTL no Árabe) e envia pela API do Resend com retentativa controlada.
5. **Lojas como código sem inflar o Git (`aresta_app` e `fixalog`)**: os textos das fichas nos 9 idiomas e as legendas das capturas de tela ficam versionados em texto puro no repositório, sob validação contínua de paridade e limites de caracteres das lojas no CI. Quando a equipe deseja atualizar as lojas, dispara o workflow manual `sincronizar_fichas_lojas.yml`: ele sobe o aplicativo no emulador, captura telas reais nos 9 idiomas, compõe as molduras com fontes apropriadas (Latim, Árabe RTL e Japonês), gera um pacote de pré-visualização para conferência humana (modo *dry-run*) e, confirmado o envio, publica na Google Play e na App Store Connect. Já no workflow de lançamento de versão, o campo de notas de release exige um objeto JSON estrito com os 9 idiomas (validado antes de qualquer compilação) para que o agente ou mantenedor forneça todas as traduções sem rodar modelos de linguagem dentro do CI.
6. **Fail-Fast e observabilidade obrigatória no Sentry**: nenhuma falha inesperada de tradução, assinatura de webhook, entrega de e-mail ou leitura de pacote binário é engolida silenciosamente. Erros HTTP definitivos no Resend, falhas ao consultar o perfil do usuário, corrupção ou falha ao baixar um pacote de tradução listado como existente no croqui e exceções de renderização na borda são relatados imediatamente ao Sentry (sem vazar endereços de e-mail ou códigos OTP). Os únicos caminhos de degradação explícitos são os acordados em produto: exibir o texto original do croqui com aviso transparente quando a tradução daquele croqui ainda não existir, e adotar português brasileiro como fallback final de idioma nos e-mails OTP e nas rotas web sem prefixo.

```mermaid
flowchart TD
    API["aresta_api\n(Catalogo 9 idiomas + locales de loja + contrato OTP)"]

    API --> SITE["arestaclimb.com\n(SSG Vite 9 idiomas + hreflang + RTL + 100% testes)"]
    API --> VIT["aresta_backend: Worker app-links\n(/{idioma}/croquis + traducao_croqui.ts via CDN)"]
    API --> FXW["aresta_backend: Worker fixalog.app\n(Casca /v/:id em 9 idiomas + EPUB intacto)"]
    API --> OTP["aresta_backend: enviar-email-auth\n(Send Email Hook HMAC + Resend em 9 idiomas)"]
    API --> APPS["aresta_app + fixalog\n(Android localeConfig + BetterFeedback it/nl + Lojas as Code)"]
    API --> DB["aresta_db\n(Paridade idiomas + OTP pt)"]

    APPS -->|"POST /auth/v1/otp (idioma ativo)"| OTP
    DB -->|"POST /auth/v1/otp (pt)"| OTP
    APPS -->|"Workflow manual: emulador + moldura + preview"| LOJAS["Google Play + App Store Connect\n(Fichas, screenshots e release_notes nos 9 idiomas)"]

    SITE -->|"Erros cliente"| SENTRY["Sentry\n(Fail-Fast sem PII)"]
    VIT -->|"Falha CDN / decode"| SENTRY
    FXW -->|"Falha render / laudo"| SENTRY
    OTP -->|"Falha HMAC / Resend / DB"| SENTRY
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Negociar idioma apenas por cabeçalho do navegador (`Accept-Language`) na mesma URL do site e da vitrine**: além de impedir o Google de indexar separadamente as versões em Inglês, Espanhol, Japonês ou Árabe, quebra o cache público de sete dias na borda da Cloudflare e cria risco de entregar uma página em Árabe em cache para um visitante brasileiro. Prefixos explícitos sob a raiz `pt-BR` resolvem SEO e cache ao mesmo tempo sem quebrar links existentes.
- **Traduzir slugs de URL por idioma (`/en/terms-of-use`, `/de/nutzungsbedingungen`)**: multiplicaria a tabela de roteamento entre site estático, sitemap, seletor de idioma e regras do Worker da Cloudflare com ganho marginal de SEO. Slugs canônicos sob prefixo de idioma mantêm mapeamento direto 1:1.
- **Templates estáticos do Supabase (`config.toml`) para e-mails OTP**: não conseguem consultar o idioma salvo na tabela de perfis para contas já existentes, dificultam o teste de paridade automatizado contra o catálogo de 9 idiomas no CI e não integram observabilidade estruturada no Sentry. O gancho oficial *Send Email Hook* reutilizando nossa conta Resend já validada é muito mais determinístico e auditável.
- **Rodar modelo de linguagem (LLM) dentro do CI de release para traduzir notas de versão**: introduziria dependência externa não determinística e custo/chave de IA no pipeline crítico de publicação nas lojas. Aceitar JSON estrito nos 9 idiomas permite que o desenvolvedor ou o assistente no ambiente de trabalho revise e forneça as traduções determinísticas antes de disparar o workflow.
- **Versionar os ~180 PNGs finais de capturas de tela das lojas no Git**: inflaria o histórico dos dois repositórios móveis em dezenas de megabytes a cada ajuste visual. Versionar apenas textos e legendas em texto puro e gerar as imagens no workflow dedicado (com pré-visualização em artifact antes do upload) mantém o Git leve e sempre sincronizado com a interface real do app.

### Riscos mapeados e como protegemos o projeto

- **Ativação manual única do gancho de e-mail no painel do Supabase**: o deploy da Edge Function `enviar-email-auth` em si não substitui o envio padrão do Supabase até que o *Send Email Hook* e o segredo HMAC sejam ativados no painel do projeto. Mitigaremos mantendo um teste de fumaça pós-deploy em modo somente-leitura e registrando o roteiro exato de ativação e rollback instantâneo (desativar o hook volta imediatamente ao envio SMTP atual).
- **Rejeição da App Store ao enviar notas de versão para idiomas ainda não criados na loja**: a Apple exige que a localização exista na versão editável antes de aceitar `whats_new` naquele idioma. Mitigaremos vinculando a primeira execução do workflow `sincronizar_fichas_lojas.yml` (ou a aplicação dos metadados versionados durante a preparação da versão no Fastlane) antes do envio das notas de lançamento nos 9 idiomas.
- **Quebra de política de segurança de scripts (CSP) em `fixalog.app/v/:id` ou regressão no contrato móvel dos documentos legais**: qualquer alteração no script inline do portal altera o hash SHA-256 exigido pelo cabeçalho CSP, e alterar os arquivos Markdown em `public/docs/` quebraria a interceptação de modais nos aplicativos móveis. Mitigaremos validando automaticamente o hash CSP nos testes unitários do Worker, mantendo a reescrita de links legais exclusivamente no build HTML do site e rodando testes de paridade de 100% em todos os repositórios impactados.
- **Estouro de tempo ou diferenças de renderização de fontes (Árabe/Japonês) na geração automática de capturas de tela**: a captura em emulador pode levar alguns minutos e exige fontes completas para evitar quadrados vazios em Japonês ou desconexão em Árabe. Mitigaremos rodando a geração exclusivamente no workflow manual (nunca bloqueando PRs comuns nem o release binário), incluindo pré-visualização obrigatória em *artifact* antes da publicação (`dry_run: true` por padrão) e validando dimensões e presença das fontes nos testes do compositor.
