# PEA-0018: Blindagem de Segurança, Estabilidade e Arquitetura do Aplicativo

- **PEA**: PEA-0018
- **Status**: Em Revisão
- **Autor**: Eduardo Utsch (@eduardoutsch)
- **Data**: 2026-12-18
- **Repositórios Impactados**: aresta_api, aresta_backend, aresta_app

## 1. Resumo

Antes de abrirmos o Aresta Climb para uma base maior de escaladores, passamos um pente-fino completo nos 300 arquivos do aplicativo móvel procurando brechas de segurança, riscos de perda de dados, travamentos de navegação e gargalos de velocidade. Os fluxos principais do dia a dia estão sólidos, então esta proposta cuida da **fundação invisível de confiança do aplicativo**: guardar a sessão de login no cofre criptografado do celular, pedir confirmação antes de conectar o app a servidores externos de teste, impedir que oscilações de sinal apaguem uma ascensão recém-registrada, destravar armadilhas do botão Voltar, remover altitudes provisórias onde ainda não temos medição real e organizar os módulos mais antigos em quatro entregas enxutas.

## 2. Problema e Motivação

Quando testamos o aplicativo em condições ideais — celular próprio, internet rápida e caminho feliz pelas telas — quase nada disso aparece. Mas, na rotina real da escalada (sinal 3G oscilando na volta da serra, celular emprestado na base da falésia, links recebidos em grupos de WhatsApp e aparelhos intermediários), encontramos quatro frentes que precisamos blindar agora.

A primeira é a **proteção da conta e dos arquivos do escalador**. Hoje a chave que mantém o usuário conectado fica salva nas preferências comuns do aplicativo, sem criptografia de hardware e incluída no backup automático em nuvem do celular. Além disso, sair da conta em um aparelho compartilhado não limpa comentários escritos sem sinal que ainda aguardavam envio — o que pode publicá-los em nome da próxima pessoa que entrar naquele celular. Por fim, tocar em um link de prévia troca o app silenciosamente para um servidor externo de teste sem avisar o usuário, sem prender nomes de arquivos dentro da pasta de downloads, sem conferir o hash das fotos transmitidas online e sem validar se o arquivo inicial do banco de busca chegou íntegro antes de abri-lo.

A segunda frente é **garantir zero perda de ascensões e enxergar 100% dos erros reais**. Se o escalador registrar uma nova ascensão exatamente no segundo em que o aplicativo termina de baixar a caderneta antiga da nuvem em segundo plano, a lista que chega da rede passa por cima da memória local e apaga a conquista que acabou de ser salva. Ao mesmo tempo, descobrimos um ponto cego curioso no nosso monitoramento: como quase todo endereço de arquivo carrega um código longo de verificação, cerca de **1 em cada 5 links** contém por puro acaso sequências numéricas como `502`, `503` ou `504`. O filtro atual confunde esses números com "queda normal de internet" e deixa de nos avisar no painel de erros quando algo realmente falha.

A terceira frente são **armadilhas de navegação e do botão Voltar**. Apertar o botão físico Voltar do Android enquanto um croqui está carregando — ou abrir um pico ainda não baixado pela Busca Global — pode deixar um aviso de carregamento preso na tela ou fechar a tela principal em uma tela preta. Entrar em qualquer via ou mapa dentro de um croqui online também desarma sem querer o lembrete *"Salvar offline antes de sair?"*. E, quando um escalador desconectado toca para enviar um alerta ou dica dentro de uma via e faz login, o app o leva para a aba Perfil em vez de devolvê-lo para a via onde ele estava.

Por fim, há **transparência nos dados do mapa e leveza em celulares intermediários**. Picos que ainda não têm topografia real medida hoje exibem uma altitude padrão fixa de `"920 m"` e desenham colinas artificiais no Globo 3D. Enquanto isso, algumas leituras pesadas de arquivos e cálculos de relevo ainda rodam na mesma fila que desenha a tela (causando pequenos engasgos), cerca de 1.450 linhas de código antigo já não são usadas por nenhuma tela e 13 arquivos grandes acumularam funções demais ao longo do crescimento do app.

## 3. Experiência do Usuário e Operação Offline

Para quem está escalando, o aplicativo continua simples e direto — apenas mais previsível, honesto e seguro nos bastidores:

- **Pedido de confirmação antes de entrar em modo de teste (prévia)**:
  - Ao abrir um link de prévia de croqui ou ler um QR Code do Editor Desktop, o aplicativo passa a mostrar um aviso claro com o código da sessão e pergunta se o usuário deseja realmente entrar no Modo Experimental. No primeiro uso do app, nenhuma conexão desse tipo acontece antes do aceite dos Termos de Uso.
  - Em compensação, se o escalador usar o leitor de QR Code das Configurações para ler uma placa na rocha ou um cartão oficial de compartilhamento (`aresta.cc`), o app reconhece que é um endereço oficial e abre direto o pico ou a via, em vez de falhar tentando conectar como servidor de edição.
- **Login que devolve você para onde estava e saída limpa da conta**:
  - Se você estiver lendo uma via, tocar para registrar um alerta de segurança ou comentário e precisar entrar na conta, concluir o login devolve você imediatamente para aquela mesma via. Ir para a tela de Perfil continua acontecendo normalmente quando o login parte da própria aba Perfil.
  - Ao tocar em *"Sair da conta"* (ou excluir a conta), o acesso é invalidado também no servidor e qualquer rascunho não enviado daquela pessoa é limpo do aparelho, evitando misturar autores em celulares emprestados.
- **Transparência total no Globo 3D (zero números inventados)**:
  - Quando um pico ainda não tiver medição real de altitude, simplesmente omitimos o selo de metros e mostramos o terreno local plano, sem exibir `"920 m"` nem curvas de nível artificiais.
  - A sigla do estado (`UF`) passa a vir apenas do cadastro oficial do croqui (sem tentar adivinhar o estado por retângulos aproximados no mapa), e no iOS não exibimos botão de atualização apontando para endereço provisório enquanto a página oficial na App Store não estiver no ar.
- **No pé da via, 100% offline**:
  - Todos os croquis baixados e a caderneta continuam funcionando integralmente sem sinal. Ascensões registradas na rocha ficam protegidas mesmo quando novas conquistas são salvas no meio da reconexão com a rede móvel.
  - Tocar em um link compartilhado inédito estando sem sinal avisa claramente que **o celular está sem internet**, em vez de dizer erroneamente que *"o link não foi encontrado"*.
  - O lembrete *"Salvar offline antes de sair?"* continua protegendo o escalador ao fechar um croqui online, independentemente de quantos setores, vias ou fotos ele tenha aberto lá dentro.

## 4. Fora de Escopo

- **Mudanças na forma de fazer login**: continuamos com código por e-mail e login social sem senha; muda apenas o cofre onde o celular guarda a sessão e como ela é renovada ou encerrada.
- **Alterar a sincronização incremental do catálogo (`catalogo.db`)**: o mecanismo atual de sincronização por deltas com o Cloudflare D1 permanece intocado; adicionamos apenas uma verificação rápida de saúde estrutural do arquivo SQLite quando o celular baixa um snapshot inicial completo.
- **Novas telas de produto ou camadas climáticas**: o foco aqui é blindar e organizar o que já existe, sem alterar regras de votação de grau, caderneta ou clima definidas nas propostas anteriores (`PEA-0014`, `PEA-0015` e `PEA-0017`).
- **Criptografar os pacotes públicos de croquis**: os guias do Aresta são abertos por natureza; o que garantimos neles é que não foram corrompidos nem adulterados no caminho, evitando gastar bateria à toa.
- **Redesenhar o visual dos mapas interativos ou páginas de setor**: a reorganização interna dos arquivos grandes na última etapa preserva exatamente a aparência e os gestos atuais.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** para manter esta proposta fluida e agradável de ler, nomes exatos de rotas de API, arquivos Dart, casos de borda e alvos de cobertura de testes estão concentrados em [anexos/PEA-0018-anexo-tecnico.md](anexos/PEA-0018-anexo-tecnico.md).

## 5. Impacto em Contratos e Repositórios

- **Contratos aresta_api**: evolução pontual de dois contratos OpenAPI existentes — documentação da rota oficial de encerramento de sessão em `openapi/perfil.yaml` e formalização das faixas de IP privado permitidas para o atalho de rede local da prévia em `openapi/previa.yaml` (sem nenhuma alteração em arquivos `.proto` ou `.sql`; detalhes no [Anexo Técnico](anexos/PEA-0018-anexo-tecnico.md)).

O trabalho se divide de forma clara entre três repositórios, cada um no seu papel:

- **`aresta_api` (contratos compartilhados)**: formaliza a chamada padrão de logout no servidor de autenticação (para o cliente consumir via código gerado) e deixa explícito no contrato da prévia que o atalho opcional de conexão direta por Wi-Fi só aceita endereços de rede local privada.
- **`aresta_backend` (retransmissor de prévia `previa.arestaclimb.com`)**: preserva integralmente o funcionamento híbrido atual — quando computador e celular estão na mesma rede doméstica ou de escritório, o celular fala direto com o Editor pelo Wi-Fi local para economizar banda do túnel; quando estão em 4G/5G ou em um Wi-Fi público que isola os aparelhos, todo o tráfego continua passando normalmente pelo túnel `previa.arestaclimb.com`. A única mudança no Worker é ignorar endereços anunciados como "locais" que na verdade apontem para fora de faixas privadas de LAN (como `127.0.0.1` do próprio celular ou sites externos na internet), mantendo a sessão segura pelo túnel da Cloudflare nesses casos.
- **`aresta_app` (segurança, sincronização, navegação e organização interna)**: recebe as proteções e refatorações divididas em quatro ondas pequenas de Pull Requests, permitindo revisão tranquila sem travar o restante do time. O repositório `aresta_db` não sofre nenhum impacto.

## 6. Fluxo de Dados e Arquitetura

A arquitetura resolve quatro perguntas práticas, uma puxando naturalmente a seguinte.

### Passo 1 — Como blindamos a sessão do usuário, os downloads e o atalho de Wi-Fi da prévia?

As chaves que mantêm a conta conectada saem das preferências comuns do aplicativo e vão para o **cofre criptografado nativo do sistema operacional** (*Keystore* no Android e *Keychain* no iOS), desligando o backup automático em nuvem para dados privados. Na primeira abertura após a atualização, o app move a sessão atual para o cofre automaticamente, sem obrigar ninguém a fazer login de novo.

Do lado dos arquivos, criamos uma única "portaria" para qualquer download ou imagem citada em textos dos croquis: se o caminho tentar escapar da pasta `downloads/` ou acionar links fora do padrão web, a operação é recusada na hora e registrada no Sentry. As fotos abertas durante a navegação online passam a ter seu hash SHA-256 (já presente no croqui) conferido *antes* de irem para o cache em disco. Já para o catálogo global de busca (`catalogo.db`), mantemos intocada sua sincronização incremental por deltas com o Cloudflare D1 e adicionamos apenas uma checagem estrutural rápida do arquivo SQLite em segundo plano quando o app baixa um snapshot completo — impedindo que um download cortado pela metade ou uma página HTML de login de Wi-Fi de aeroporto seja entregue ao motor nativo do SQLite.

No Modo Experimental de prévia, mantemos a economia de banda do atalho em rede local com uma trava simples de segurança:
- **Mesma rede doméstica/escritório**: se o Editor Desktop anunciar um IP privado válido (`192.168.x.x`, `10.x.x.x` ou `172.16–31.x.x`) e o celular conseguir resposta rápida no teste local, a prévia roda direto pelo Wi-Fi local com latência zero e sem gastar tráfego na Cloudflare.
- **4G/5G, redes diferentes ou Wi-Fi público com isolamento entre clientes**: se o teste local não responder (ou se o endereço anunciado não for um IP privado de LAN válido), o celular ignora o atalho local e **continua operando normalmente pelo túnel `previa.arestaclimb.com`**, impedindo que um link malicioso use o celular para sondar portas internas do próprio aparelho (`127.0.0.1`) ou servidores externos.

### Passo 2 — Como impedimos perda de dados na sincronização e pontos cegos de erro?

Colocamos uma **fila única organizada** em três pontos que antes podiam se atropelar quando o sinal de celular voltava de repente: sincronização da caderneta, envio de comentários/votos da comunidade e renovação de sessão expirada. Assim, se uma nova ascensão for salva enquanto a listagem antiga está chegando da nuvem, ela fica protegida como pendente em vez de ser apagada; e duas tarefas nunca tentam gastar a mesma chave de renovação ao mesmo tempo.

No monitoramento de erros (Sentry), fazemos dois ajustes simples com efeito enorme: ligamos a captura logo na primeira linha da inicialização do app (filtrando automaticamente tokens, e-mails e códigos de sessão) e limpamos códigos longos de verificação das URLs antes de decidir se uma falha foi só falta de internet — recuperando os ~22% de alertas reais que antes eram descartados por engano.

### Passo 3 — Como destravamos a navegação e mantemos a tela lisa?

Os avisos de carregamento ao abrir um pico passam a proteger a tela raiz contra fechamento acidental pelo botão Voltar e encerram o diálogo pela própria referência, sem depender de a tela de Busca Global continuar aberta por trás. Os avisos de saída (*"Salvar offline antes de sair?"*) ficam presos ao pico correspondente na árvore de navegação, sem se perderem quando o escalador entra em setores ou vias, e o carrossel de mapas passa a identificar cada imagem pelo caminho completo da pasta para nunca confundir dois mapas com o mesmo nome.

Para manter animações fluidas em celulares intermediários, todo trabalho pesado que ainda rodava junto com o desenho da tela — leitura de arquivos grandes no envio de feedback e cálculo das curvas de nível do Globo 3D — passa para trabalhadores em segundo plano, mantendo cada quadro da interface abaixo de meio frame (`4 a 8 milissegundos`).

### Passo 4 — Como entregamos tudo sem um Pull Request gigante?

Dividimos a entrega no aplicativo em **4 ondas independentes**, da proteção mais urgente até a arrumação interna da casa:

| Onda | Foco da Entrega | Resultado Prático |
|---|---|---|
| **Onda 1** | Segurança, Contratos, Sincronização e Sentry | Cofre criptografado de login, downloads presos na pasta correta, hash de fotos online, checagem estrutural de snapshots SQLite, atalho LAN restrito a IPs privados (com fallback pelo `previa.arestaclimb.com`), logout limpo, fim da perda de cadenas e 100% de visibilidade no Sentry. |
| **Onda 2** | Navegação Previsível e Proteção contra Crashes | Confirmação antes de entrar em prévia, leitura de QR `aresta.cc` nas Configurações, retorno direto para a via após login e fim das telas pretas ou carregamentos travados. |
| **Onda 3** | Dados Reais no Globo 3D e Fluidez | Fim da altitude provisória de `"920 m"` e das colinas artificiais, estado (`UF`) vindo do cadastro oficial e cálculos pesados rodando fora da fila da tela. |
| **Onda 4** | Limpeza de Código Antigo e Modularidade | Remoção de ~1.450 linhas sem uso, correção do único teste intermitente e divisão dos 13 arquivos grandes em módulos menores e testados sem simulações frágeis. |

```mermaid
flowchart TD
    Boot["Partida do App: Sentry ativo desde o início (sem dados pessoais)"] --> Termos{"Termos de Uso aceitos?"}
    Termos -- "Ainda não" --> TelaTermos["Tela de Termos (aguarda aceite antes de abrir links na rede)"]
    Termos -- "Sim" --> Cofre["Cofre do Sistema (Keystore / Keychain): restaura sessão criptografada"]

    Cofre --> Entrada{"Link externo ou QR Code?"}
    Entrada -- "Link oficial (aresta.cc)" --> AbrirDestino["Abre pico ou via (fecha modais abertos; avisa se estiver offline)"]
    Entrada -- "Prévia do Editor" --> Confirmar["Pede confirmação clara antes de entrar no Modo Experimental"]

    Confirmar --> RedeLocal{"IP privado na mesma LAN respondeu?"}
    RedeLocal -- "Sim (Wi-Fi doméstico/escritório)" --> LanDireta["Conexão direta na LAN (economiza banda)"]
    RedeLocal -- "Não (4G, Wi-Fi público ou sem IP privado)" --> Relay["Segue pelo túnel seguro previa.arestaclimb.com"]

    LanDireta --> Downloads["Downloads em segundo plano (arquivos confinados em downloads/)"]
    Relay --> Downloads
    AbrirDestino --> Downloads

    Downloads --> Integridade["Confere hash das mídias e saúde estrutural do SQLite antes de ativar"]
    Integridade --> Tela["Navegação previsível e interface leve (< 4–8 ms por quadro)"]
    Tela --> Nuvem["Sincronização em fila única (protege cadenas, comentários e login)"]
```

## 7. Alternativas Descartadas e Riscos

### Caminhos que consideramos e descartamos

- **Exigir assinatura SHA-256 do arquivo binário `catalogo.db`**: avaliado e descartado na revisão porque o `catalogo.db` foi desenhado para receber atualizações incrementais por deltas lógicos sincronizados com o Cloudflare D1. Como a organização interna de páginas do SQLite muda após aplicar deltas, dois bancos com exatamente os mesmos dados lógicos (`versao_catalogo`) terão hashes binários diferentes. Manter o delta sync atual com D1 e validar apenas a saúde estrutural do SQLite quando um snapshot completo é baixado resolve o risco de arquivo truncado ou corrompido sem criar conflito com os deltas.
- **Apenas desligar o backup na nuvem e manter a sessão nas preferências comuns**: evitaria que a chave subisse para o Google Drive, mas continuaria deixando a credencial da conta salva em texto aberto dentro do aparelho, abaixo do padrão de segurança esperado hoje em Android e iOS.
- **Criptografar também o banco de vias e os croquis baixados**: gastaria bateria e deixaria a abertura dos guias mais lenta sem necessidade, já que os croquis do Aresta são públicos.
- **Desativar por completo o atalho de rede local da prévia**: obrigaria todo teste do Editor Desktop (mesmo com celular e computador lado a lado no mesmo Wi-Fi) a trafegar fotos pesadas pelo túnel da Cloudflare. Filtrar o atalho para aceitar apenas faixas privadas de LAN e cair automaticamente para o `previa.arestaclimb.com` nos demais casos preserva toda a economia de banda com segurança.
- **Entregar tudo em um único pacote de código**: misturar segurança de conta, navegação, Globo 3D e divisão de arquivos grandes deixaria a revisão cansativa e arriscada. Fatiar em quatro ondas coloca as proteções críticas no ar rápido sem travar outras melhorias do aplicativo.

### Riscos mapeados e como protegemos o projeto

- **Migração silenciosa para quem já está logado**: ao abrir a versão nova pela primeira vez, o app copia a sessão antiga para o cofre criptografado e apaga a gravação antiga automaticamente. Se o cofre nativo de algum aparelho muito antigo falhar, avisamos o Sentry e mantemos o app aberto em modo visitante, sem jamais tocar nas ascensões já salvas na caderneta local.
- **Redes Wi-Fi corporativas ou públicas com isolamento entre aparelhos**: em cafés, hotéis ou redes públicas onde o roteador atribui IPs privados (`192.168.x.x`), mas bloqueia comunicação direta entre dois dispositivos na mesma rede, o teste rápido de 1 segundo falha silenciosamente e o aplicativo continua usando o túnel `previa.arestaclimb.com` sem interromper a sessão do autor.
- **Um clique extra ao abrir links de prévia**: quem está editando um croqui passará a confirmar um aviso rápido ao abrir links `previa.arestaclimb.com`, trocando a conexão automática invisível por transparência total sobre qual sessão de teste está sendo aberta.
