# PEA-0049: Internacionalização Global do Fixalog em 9 Idiomas com Motor Unificado (`slang`)

- **PEA**: PEA-0049
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-25
- **Repositórios Impactados**: fixalog, arestaclimb.com

## 1. Resumo

Esta proposta eleva o **Fixalog** ao mesmo patamar de internacionalização global já consolidado no aplicativo principal do Aresta Climb pela PEA-0023, passando de **7 para 9 idiomas** — Português, Inglês, Espanhol, Francês, Alemão, **Italiano**, **Holandês**, Japonês e Árabe — sobre um motor moderno e unificado de traduções (`slang`). Além de traduzir toda a interface, os cinco protocolos técnicos de vistoria e os documentos legais para Italiano e Holandês, a proposta elimina falhas reais descobertas em auditoria no aplicativo atual: dezenas de telas com textos em inglês vazando para outros idiomas, espaçamento entre letras quebrando a leitura cursiva do Árabe, ausência de seletor de idioma no primeiro acesso aos Termos de Uso e pedidos de permissão do iPhone presos em português. Ficam de fora a alteração de laudos já assinados (que permanecem criptograficamente imutáveis), a tradução de textos livres digitados pelo usuário em campo e qualquer mudança nos identificadores técnicos em inglês usados nos protocolos e registros.

## 2. Problema e Motivação

Com a entrega da PEA-0023, o aplicativo principal do Aresta Climb passou a atender escaladores em **9 idiomas** com um motor moderno, seguro contra erros de tradução e preparado para leitura da direita para a esquerda. O **Fixalog**, por outro lado, já havia sido pioneiro no suporte multilíngue dentro do ecossistema, mas parou em **7 idiomas** — deixando de fora comunidades muito ativas de conquistadores e mantenedores de vias que falam **Italiano** e **Holandês** — e continuou usando o gerador padrão antigo baseado em arquivos planos.

Quando auditamos o código atual do Fixalog para avaliar a unificação, descobrimos que o problema ia além dos dois idiomas faltantes. Em sete telas centrais do aplicativo, cerca de setenta textos ainda usavam desvios manuais testando se o idioma era português — e, em vários trechos (como a configuração da identidade técnica e o pedido de permissões), o caminho alternativo trazia texto fixo em inglês, fazendo palavras em inglês vazarem para usuários em Espanhol, Francês, Alemão, Árabe e Japonês.

Também encontramos problemas visuais e de experiência que afetam diretamente o uso em campo. Mais de trinta títulos e botões aplicam espaçamento extra entre letras, um recurso estilístico que **desconecta fisicamente as letras cursivas do Árabe** e dificulta a leitura. Além disso, mais de uma dezena de margens e alinhamentos foram fixados "à esquerda" ou "à direita" sem espelhar corretamente na leitura da direita para a esquerda, o primeiro acesso exibe os Termos de Uso sem oferecer troca rápida de idioma no topo, e todos os avisos nativos de câmera, microfone, galeria, localização e biometria no iPhone ainda aparecem exclusivamente em português.

Unificar o Fixalog no mesmo padrão de engenharia do Aresta Climb resolve esses defeitos de uma só vez, nivela todo o ecossistema nos mesmos 9 idiomas oficiais e reduz o custo de manutenção para quem desenvolve novas telas nos dois aplicativos.

## 3. Experiência do Usuário e Operação Offline

O Fixalog foi projetado para quem está pendurado na parede, em trilhas remotas ou organizando mutirões de reequipagem sem sinal de celular. Toda a experiência multilíngue continua **100% offline**:

- **Idioma certo desde o primeiro segundo — com troca imediata nos Termos de Uso**: ao abrir o aplicativo pela primeira vez, o Fixalog detecta automaticamente o idioma do aparelho entre os 9 suportados (`pt-BR`, `en`, `es`, `fr`, `de`, `it`, `nl`, `ja`, `ar`), usando Inglês como padrão global para qualquer outro idioma. Já no topo da tela inicial de **Termos de Uso**, um seletor discreto exibe a sigla do idioma e o nome na própria escrita (como `IT · Italiano`, `NL · Nederlands` e `AR · العربية`, sem bandeiras), permitindo ler e aceitar os termos no idioma preferido antes mesmo de concluir o cadastro.
- **Interface coerente sem vazamentos nem quebras no Árabe**: todas as telas — do cadastro da identidade técnica ao histórico de auditorias, seleção de protocolos, assistente passo a passo e visualizador de laudos — passam a exibir 100% dos textos no idioma ativo, sem palavras soltas em português ou inglês. No Árabe, os textos cursivos ficam contínuos (sem espaçamento artificial entre letras) e os elementos direcionais espelham corretamente da direita para a esquerda.
- **Protocolos técnicos completos em Italiano e Holandês**: os cinco protocolos de coleta em campo (Inspeção Visual, Manutenção, Abertura de Via, Registro Expresso e Cadastro de Material) passam a funcionar integralmente nos 9 idiomas, mantendo os códigos internos em inglês nos arquivos assinados para que qualquer auditoria internacional entenda o mesmo registro. Se algum campo futuro ainda não tiver tradução em determinado idioma, o aplicativo usa Inglês de forma transparente sem interromper o trabalho na rocha.
- **Laudos periciais fiéis, legíveis e imutáveis**: laudos já emitidos e assinados digitalmente permanecem exatamente como foram gerados, preservando integralmente sua assinatura e cadeia de custódia. Novos laudos gerados em qualquer um dos 9 idiomas (incluindo Italiano e Holandês) usam textos coerentes com o idioma selecionado — sem botões ou sufixos presos em português — e continuam embutindo as fontes completas (Latim, Árabe e Japonês) dentro do pacote offline para abrir com fidelidade em qualquer computador ou leitor, sem depender de internet.
- **Permissões nativas e documentos legais alinhados**: no iPhone, todos os pedidos de acesso à câmera, microfone, fotos, GPS e Face ID passam a aparecer no idioma do usuário. Os Termos de Uso e a Política de Privacidade do Fixalog ficam disponíveis nos 9 idiomas, mantendo o aviso claro de que a versão em português brasileiro é a referência jurídica oficial.

## 4. Fora de Escopo

- **Retraduzir ou alterar laudos periciais já emitidos**: cada laudo é congelado e assinado criptograficamente no momento da emissão; alterar textos depois invalidaria a assinatura digital e a cadeia de custódia.
- **Traduzir conteúdo livre digitado em campo pelo usuário**: descrições livres, nomes de vias, setores, observações de corrosão ou anotações manuscritas permanecem no idioma em que o técnico ou conquistador os escreveu.
- **Alterar identificadores canônicos em inglês dos protocolos ou contratos binários**: chaves estruturais dos protocolos e do formato binário de registro continuam em inglês para interoperabilidade internacional; a futura convergência dos contratos locais do Fixalog para o repositório central de contratos pertence a outra iniciativa.
- **Remover a fonte japonesa embutida no aplicativo**: diferente do aplicativo principal do Aresta Climb (que só desenha telas nativas), o Fixalog gera pacotes de laudo eletrônico offline que precisam embutir as fontes dentro do próprio documento para abrir corretamente em qualquer dispositivo.
- **Traduzir toda a vitrine web em `arestaclimb.com`**: no repositório web entram apenas os documentos legais do Fixalog em Italiano e Holandês, acompanhando o padrão já adotado na PEA-0023.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PEA-0049-anexo-tecnico.md](anexos/PEA-0049-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: Nenhum (o catálogo canônico de 9 idiomas já está publicado e compilado em `aresta_api`; não há criação nem alteração de rotas, tabelas compartilhadas ou esquemas binários).

Veja o papel de cada repositório envolvido:

- **`arestaclimb.com`**: adiciona as versões em **Italiano (`it`)** e **Holandês (`nl`)** dos Termos de Uso e da Política de Privacidade do Fixalog, seguindo o modelo já adotado (texto canônico em português brasileiro na raiz, traduções nas subpastas com aviso explícito de prevalência jurídica em `pt-BR`), e unifica a lista de idiomas testados do Fixalog com a fonte canônica de 9 idiomas do ecossistema.
- **`fixalog`**: migra a camada de tradução da interface do gerador antigo (`.arb`) para o motor compilado **`slang`** (organizado em arquivos YAML modulares por área do aplicativo, usando português brasileiro como idioma-base), elimina todos os desvios manuais por idioma, remove o espaçamento entre letras que quebra o Árabe, ajusta margens e alinhamentos para espelhamento direcional, adiciona o seletor discreto de idioma nos Termos de Uso, inclui os dicionários dos cinco protocolos em Italiano e Holandês, localiza as permissões nativas do iOS nos 9 idiomas, limpa atalhos de ambiente de teste do código de produção e instala guardas automáticas de qualidade no CI.
- **Sem impacto nesta PEA**: `aresta_api` (sem novos contratos), `aresta_backend` (nenhuma Edge Function, Worker ou tabela de banco alterada), `aresta_app` e `aresta_db`.

*(Os caminhos exatos de arquivos, organização dos módulos `slang`, inventário dos desvios auditados, protocolos, chaves de permissão iOS e guardas de CI estão detalhados no [Anexo Técnico](anexos/PEA-0049-anexo-tecnico.md).)*

## 6. Fluxo de Dados e Arquitetura

A arquitetura preserva integralmente o modelo em **quatro camadas offline-first** do Fixalog, substituindo o motor fragmentado da interface pela base compilada já validada no Aresta Climb e estendendo todas as camadas para os 9 idiomas oficiais:

1. **Interface compilada em memória (`slang` + infraestrutura oficial do Flutter)**: as traduções saem de arquivos planos gigantes e passam a viver em módulos pequenos por domínio (comum, termos, identidade, histórico, protocolos, assistente passo a passo, laudos e configurações). Durante o build, o `slang` compila tudo em código Dart síncrono e tipado: qualquer tela, ViewModel ou serviço em segundo plano acessa os textos instantaneamente sem depender de contexto de tela e sem custar tempo no orçamento de meio quadro da interface (4 a 8 milissegundos). Parâmetros nomeados e plurais completos (incluindo as seis formas gramaticais do Árabe) passam a ser verificados pelo compilador.
2. **Resolução limpa de idioma e persistência local**: o resolvedor consome o catálogo canônico de 9 idiomas com negociação hierárquica de códigos regionais (por exemplo, tratando variantes regionais de português ou italiano de forma consistente), lê a preferência salva no banco local SQLite quando existe, cai para o idioma do sistema operacional quando suportado e usa Inglês como fallback global explícito. A persistência existente no banco local continua compatível sem exigir migração destrutiva.
3. **Protocolos técnicos e geração de laudos em segundo plano**: os cinco protocolos continuam separados entre estrutura canônica (com chaves em inglês) e dicionários traduzidos por idioma, agora nos 9 idiomas. Na geração dos laudos eletrônicos (EPUB 3 com assinatura digital e resumo em PDF), o trabalho pesado de montagem, compressão e assinatura continua fora da fila de interface gráfica, consumindo os novos textos compilados do `slang` sem trechos fixos em português e mantendo embarcadas as fontes Google Noto Sans necessárias para renderização fiel em Latim, Árabe e Japonês.
4. **Documentos legais sincronizados sem re-aceite indevido**: ao publicar as traduções em Italiano e Holandês no repositório web, o atualizador automático de termos no Fixalog registra os novos hashes sem incrementar a versão legal obrigatória — pois o texto jurídico canônico em português brasileiro na raiz permanece inalterado, evitando pedir novo aceite aos usuários atuais.
5. **Fail-Fast e observabilidade no Sentry**: qualquer erro inesperado de infraestrutura — falha ao carregar arquivo de protocolo, dicionário ausente no pacote do aplicativo, erro de leitura de documento legal ou ausência de fonte na montagem do laudo — não é engolido silenciosamente: o aplicativo reporta imediatamente ao Sentry (via registrador oficial de erros, preservando o rastreamento completo) e falha de forma explícita nos testes e no CI. Os únicos fallbacks autorizados são os de produto definidos acima (Inglês para idioma não suportado do aparelho e Inglês para eventual campo ainda não traduzido em um protocolo).

```mermaid
flowchart TD
    Cat["Catalogo canonico de 9 idiomas\n(aresta_api: pt-BR, en, es, fr, de, it, nl, ja, ar)"] --> Res["Resolvedor de idioma\n(SQLite -> SO -> fallback EN)"]
    Mod["Modulos YAML por dominio\n(slang -> Dart sincrono tipado)"] --> App["Fixalog App\n(UI direcional RTL, sem letterSpacing)"]
    Res --> App
    Proto["5 protocolos estruturais (IDs em ingles)\n+ 45 dicionarios YAML (9 idiomas)"] --> App
    Leg["Documentos legais em 9 idiomas\n(arestaclimb.com: pt-BR na raiz + 8 traducoes)"] --> App
    IOS["Permissoes nativas iOS\n(InfoPlist.strings nos 9 idiomas)"] --> App
    Fontes["Fontes Noto Sans embarcadas\n(Latim, Arabe e Japones)"] --> App
    App -->|"Isolate / background"| Laudo["Gerador de Laudos Offline\n(EPUB 3 assinado XML-DSig + PDF)"]
    Fontes -->|"Embutidas no pacote offline"| Laudo
    App -->|"Erro de asset, protocolo ou legal"| Sentry["Observabilidade no Sentry\n(Fail-Fast sem engolir falhas)"]
    Laudo -->|"Erro de fonte ou montagem"| Sentry
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Manter o gerador `.arb` antigo (`gen-l10n`) no Fixalog e apenas adicionar Italiano e Holandês**: manteria dois ecossistemas diferentes de tradução dentro da mesma organização, continuaria exigindo camadas auxiliares para acessar textos fora das telas (como nos geradores de laudo e ViewModels) e dificultaria o reaproveitamento de guardas, padrões e ferramentas entre Aresta Climb e Fixalog.
- **Fazer apenas uma limpeza técnica mantendo 7 idiomas**: resolveria os bugs atuais sem passar por proposta de produto, mas deixaria o Fixalog desalinhado do restante do ecossistema (que já opera em 9 idiomas no aplicativo principal, nos croquis e no site jurídico), exigindo retrabalho posterior nos protocolos, nos termos legais e nas permissões iOS.
- **Remover a fonte japonesa (`NotoSansJP`) como fizemos no `aresta_app`**: no Aresta Climb, a remoção economizou mais de 5 MB porque o aplicativo só desenha telas nativas. No Fixalog, porém, o empacotador de laudos EPUB 3 embute as fontes dentro do próprio documento assinado para garantir leitura offline consistente em qualquer aparelho ou sistema operacional; removê-las comprometeria a portabilidade dos laudos em Japonês.
- **Reescrever ou migrar laudos históricos já emitidos para o novo idioma selecionado**: violaria a integridade criptográfica (assinatura digital XML-DSig X.509) e a natureza probatória dos relatórios periciais.

### Riscos mapeados e como protegemos o projeto

- **Usuários existentes com preferência salva no formato curto (`pt`) no banco local**: o resolvedor aceitará e normalizará tanto o formato curto salvo historicamente quanto tags regionais (como `pt-BR` e `pt-PT`), evitando perda de preferência após a atualização.
- **Testes automatizados existentes esperando Português em ambientes de CI em inglês (`en_US`)**: hoje o código de produção carrega uma detecção artificial do ambiente de teste para contornar esse efeito. Na migração, removeremos esse atalho do código de produção e fixaremos o idioma padrão de teste exclusivamente na camada de testes, com testes dedicados validando detecção real de `en_US`, `it`, `nl`, `ar` e outros idiomas.
- **Regressões visuais em Árabe (RTL), Alemão longo e Japonês — e estabilidade gráfica no Android**: a remoção de espaçamentos entre letras e a troca para margens direcionais podem deslocar botões ou campos em telas densas do assistente técnico. Mitigaremos com guardas automáticas no CI proibindo a reintrodução de `letterSpacing > 0` e de desvios inline por idioma, além de testes de tela sem estouro de layout nos idiomas mais exigentes (`ar`, `de`, `ja`, `it` e `nl`), preservando as proteções já existentes contra travamentos gráficos no Android.
- **Desincronização entre chaves de interface, 45 arquivos de protocolo e 18 documentos legais**: expandiremos os testes arquiteturais existentes para exigir 100% de paridade entre os 9 idiomas nas quatro camadas (incluindo verificação do aviso de prevalência em `pt-BR` nos novos documentos em Italiano e Holandês e cobertura completa dos identificadores dos cinco protocolos).
