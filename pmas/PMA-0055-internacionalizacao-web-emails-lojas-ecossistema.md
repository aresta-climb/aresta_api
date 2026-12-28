# PMA-0055: Internacionalização da Camada Web, E-mails de Login, Lojas e Paridade Final do Ecossistema (9 Idiomas)

- **PMA**: PMA-0055
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_api, arestaclimb.com, aresta_backend, aresta_app, fixalog, aresta_db

## 1. Resumo

Esta proposta conclui a internacionalização do ecossistema **Aresta Climb** nos **9 idiomas oficiais** — Português, Inglês, Espanhol, Francês, Alemão, Italiano, Holandês, Japonês e Árabe — levando para a web, para os e-mails de acesso e para as lojas de aplicativos o mesmo padrão que já funciona dentro do Aresta Climb ([PMA-0023](PMA-0023-internacionalizacao-global-ui-e-croquis.md)) e do Fixalog ([PMA-0049](PMA-0049-internacionalizacao-fixalog-9-idiomas-slang.md)). Passam a falar os 9 idiomas (incluindo leitura da direita para a esquerda em Árabe) o site institucional em `arestaclimb.com`, a vitrine pública de croquis e links compartilhados (`arestaclimb.com/croquis` e `app.arestaclimb.com`), o portal de verificação de laudos por QR Code (`fixalog.app`), os e-mails de código de acesso sem senha enviados ao entrar na conta e as fichas completas das lojas Google Play e App Store (com textos, notas de versão e capturas de tela localizadas gerenciadas como código). Fecham também os últimos ajustes de paridade nos aplicativos (seleção nativa de idioma no Android 13+, tela de feedback em Italiano e Holandês no Aresta Climb e alinhamento da lista de idiomas na base de croquis), deixando explicitamente de fora a interface do Editor Desktop, ferramentas internas de revisão e automações recorrentes de tradução.

## 2. Problema e Motivação

Com a conclusão das PMAs 0023 e 0049, quem abre o aplicativo do Aresta Climb ou do Fixalog no celular já encontra uma experiência consistente nos 9 idiomas oficiais, incluindo todos os 43 croquis com texto traduzível da base já traduzidos e atualizados. O problema começa justamente **antes de abrir o aplicativo e fora dele** — em todos os pontos de contato que conectam o escalador global ao ecossistema.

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

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0055-anexo-tecnico.md](anexos/PMA-0055-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

A ideia central é amarrar todos os canais externos do ecossistema — site, vitrine de croquis, portal de laudos, e-mails de login e lojas de aplicativos — à mesma fonte canônica dos 9 idiomas mantida no `aresta_api`, eliminando listas duplicadas que acabam saindo de sincronia.

Para isso, ampliamos o catálogo central de idiomas com tudo o que as diferentes plataformas precisam: códigos regionais, nome na própria escrita, indicação de leitura da direita para a esquerda, tags de compartilhamento social e os identificadores oficiais da Google Play e da App Store. Sempre que qualquer repositório gera páginas, valida fichas ou dispara e-mails, ele consome esse catálogo compilado automaticamente.

No site institucional, adotamos geração estática multilíngue no empacotamento com Vite. Em vez de manter nove cópias manuais de cada página, o processo combina templates únicos, dicionários por idioma e os documentos traduzidos para produzir o site em português na raiz e os outros oito idiomas em subpastas dedicadas — já com etiquetas cruzadas de idioma para os buscadores e suporte completo a leitura da direita para a esquerda no Árabe. Os documentos legais em Markdown consumidos pelos aplicativos móveis permanecem intocados; somente no HTML web gerado os links internos de privacidade passam a apontar para a página correspondente daquele idioma.

Na borda da Cloudflare, dois Workers fecham a experiência web dinâmica. O serviço da vitrine pública ganha rotas para os oito novos prefixos de idioma e reaproveita os próprios pacotes binários de tradução de croquis (Protobuf) já publicados no CDN, mantendo cache imutável por impressão digital e exibindo o texto original com aviso transparente quando um croqui novo ainda não foi traduzido. Já o portal de verificação do Fixalog traduz toda a moldura da página respeitando a escolha explícita do visitante, o idioma do navegador ou o idioma original do documento — mantendo o conteúdo assinado do laudo eletrônico congelado e intacto para preservar a assinatura digital.

Para os e-mails de código numérico sem senha, ativamos o gancho oficial de envio de e-mail do Supabase apontando para uma Edge Function nossa autenticada por assinatura criptográfica. Ao receber o pedido, ela verifica se a conta já tem idioma preferido salvo no perfil, cai para o idioma enviado pela tela de login no primeiro cadastro e, na ausência de ambos, usa português brasileiro — montando o e-mail em HTML e texto puro (com suporte a Árabe) e entregando pela conta Resend já adotada pelo projeto.

Por fim, gerenciamos as fichas das lojas como código sem engordar o Git com centenas de imagens: ficam versionados apenas os textos das lojas e o roteiro de legendas, verificados automaticamente quanto aos limites de caracteres da Apple e do Google. Quando queremos renovar as lojas, um workflow manual no GitHub Actions sobe os aplicativos em emulador, tira capturas reais nos 9 idiomas, compõe as molduras com fontes completas (Latim, Japonês e Árabe) e entrega uma prévia para conferência humana antes de publicar via API do Google Play e Fastlane. Já no lançamento de versões, o fluxo passa a exigir um pacote estruturado com as notas de atualização nos 9 idiomas antes mesmo de compilar os binários.

```mermaid
flowchart TD
    Cat["Catálogo canônico de 9 idiomas\n(aresta_api: códigos web e lojas)"] --> Site["Site institucional estático\n(Vite: raiz pt-BR + 8 prefixos e busca)"]
    Cat --> Vit["Vitrine de croquis na Cloudflare\n(pacotes binários de tradução no CDN)"]
    Cat --> Fixa["Portal de laudos Fixalog\n(moldura traduzida + laudo assinado intacto)"]
    Cat --> Auth["E-mails de código de acesso\n(gancho no Supabase + envio via Resend)"]
    Cat --> Apps["Apps Aresta e Fixalog + Editor\n(Android 13+, feedback 9 idiomas e paridade)"]
    Apps -->|"Workflow manual: emulador e prévia"| Lojas["Google Play e App Store\n(fichas, capturas e notas nos 9 idiomas)"]
```

## 6. Decisões, Alternativas e Riscos

### Alternativas avaliadas e descartadas

- **Escolher idioma só pelo cabeçalho do navegador na mesma URL do site e da vitrine**: além de impedir o Google de indexar separadamente cada idioma, quebraria o cache público de longa duração na Cloudflare e criaria o risco de entregar uma página em Árabe em cache para um visitante brasileiro. Prefixos explícitos sob a raiz em português resolvem buscas e cache sem quebrar links existentes.
- **Traduzir também os nomes das rotas na URL em cada idioma**: multiplicaria a tabela de roteamento entre site estático, mapa do site, seletor de idioma e regras da Cloudflare com ganho mínimo. Manter caminhos canônicos sob cada prefixo de idioma garante correspondência direta um para um.
- **Usar templates estáticos embutidos do Supabase para e-mails de acesso**: não permitem consultar o idioma salvo no perfil de contas antigas, dificultam validar a paridade dos 9 idiomas no CI e não integram o monitoramento de erros. O gancho autenticado reutilizando o Resend deixa o envio determinístico e auditável.
- **Chamar uma IA durante o pipeline de lançamento para traduzir notas de versão**: colocaria uma dependência externa imprevisível e com custo dentro do processo crítico de publicação nas lojas. Exigir um bloco estruturado com os 9 idiomas já revisados na hora do disparo mantém o lançamento rápido e determinístico.
- **Versionar quase duas centenas de imagens finais das lojas no Git**: inflaria o histórico dos dois repositórios móveis a cada ajuste de tela. Versionar apenas textos e legendas e compor as imagens sob demanda no GitHub Actions mantém o repositório leve e sempre alinhado à interface real.

### Riscos mapeados e proteções

- **Ativação manual única do gancho de e-mail no painel do Supabase**: publicar a Edge Function não substitui o envio padrão até que o gancho e seu segredo de assinatura sejam ativados no painel. Mitigamos incluindo um teste de fumaça pós-deploy e documentando o roteiro de ativação com retorno imediato ao envio anterior caso necessário.
- **Rejeição da App Store ao enviar notas de versão para idiomas ainda não cadastrados**: a Apple exige que cada localização já exista na ficha editável antes de aceitar suas notas de lançamento. Mitigamos executando a sincronização inicial das fichas nos 9 idiomas antes do primeiro lançamento multilíngue.
- **Quebra da política de segurança de scripts no portal Fixalog ou dos documentos legais nos aplicativos**: qualquer script inline alterado no portal exige atualização correspondente do cabeçalho de segurança, e mexer nos arquivos Markdown compartilhados quebraria a abertura de modais nos aplicativos. Mitigamos validando a política de segurança em testes automatizados, reescrevendo links exclusivamente na geração HTML do site e rodando testes de paridade em todos os repositórios.
- **Lentidão ou falhas de fonte (Árabe e Japonês) ao gerar capturas de tela**: a captura em emulador leva alguns minutos e exige fontes completas para evitar caracteres ausentes ou desconexão na escrita árabe. Mitigamos isolando a geração no workflow manual (nunca travando PRs comuns nem compilações de lançamento), exigindo pré-visualização obrigatória em modo de teste por padrão e cobrindo dimensões e fontes nos testes do compositor.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: expansão do catálogo canônico de idiomas (`src/idiomas_oficiais.py`, com bindings gerados em Python, Dart e TypeScript) para incluir metadados compartilhados e códigos oficiais das lojas, e extensão do contrato de login sem senha (`openapi/perfil.yaml`) para aceitar o idioma ativo no pedido de código por e-mail; a vitrine reutiliza diretamente o decodificador binário já existente (`proto/traducao_croqui.proto`).

- **`aresta_api`**: concentra a fonte única de metadados dos 9 idiomas (incluindo códigos de lojas e redes sociais) e o campo opcional de idioma na solicitação de código de acesso.
- **`arestaclimb.com`**: migra o site para geração estática nos 9 idiomas, traduz os documentos institucionais restantes sem alterar os arquivos legais lidos pelos apps, gera mapa de site com tags cruzadas de idioma e valida 100% de paridade no CI.
- **`aresta_backend`**: estende o Worker da vitrine de croquis para servir os 8 novos idiomas com pacotes binários do CDN, traduz a moldura do portal do Fixalog preservando o laudo assinado e implementa a Edge Function de e-mails de autenticação via Resend.
- **`aresta_app`**: completa a tela de feedback em Italiano e Holandês via `slang`, envia o idioma ativo no login por código, declara os 9 idiomas para o Android 13+, exige notas de lançamento estruturadas e versiona as fichas das lojas com workflow manual de captura e publicação.
- **`fixalog`**: declara os 9 idiomas para o Android 13+, adota notas de lançamento estruturadas nos 9 idiomas e versiona as fichas das lojas com o mesmo workflow manual de captura e publicação.
- **`aresta_db`**: substitui a lista manual de idiomas pela validação direta contra o catálogo do `aresta_api` e informa explicitamente português brasileiro no login por código do Editor Desktop.
