# PMA-0058: Backups Diários Automáticos Criptografados (Pós-Quânticos) para o Google Drive

- **PMA**: PMA-0058
- **Autor**: Renato Utsch (@RenatoUtsch)
- **Data**: 2026-12-27
- **Repositórios Impactados**: aresta_backend, arestaclimb.com

## 1. Resumo

Esta proposta cria um sistema diário e automatizado de cópias de segurança para proteger todos os dados insubstituíveis do ecossistema Aresta Climb — contas de usuários, perfis, cadernetas privadas, contribuições comunitárias, laudos técnicos assinados do Fixalog, fotos de perfil e anexos de feedback — enviando tudo criptografado com proteção pós-quântica para uma pasta dedicada no nosso Google Drive, a custo mensal zero. A criptografia usa chaves assimétricas modernas para que o robô de backup consiga apenas trancar os arquivos novos sem jamais conseguir ler nenhum dado antigo, enquanto uma política clara de retenção e quarentena de 30 dias respeita a privacidade de quem exclui a conta e dispara alertas imediatos no celular caso qualquer laudo ou anexo suma de forma inesperada. O trabalho inclui testes automáticos reais de restauração, guia de recuperação de desastre, procedimento de remoção emergencial imediata e atualização transparente das Políticas de Privacidade nos 9 idiomas oficiais.

## 2. Problema e Motivação

À medida que o ecossistema Aresta Climb deixou de ser apenas um guia estático de croquis e passou a hospedar contas unificadas, cadernetas pessoais sincronizadas, contribuições comunitárias vivas ([PMA-0037](PMA-0037-comunidade-aberta-odbl-dados-dinamicos.md)) e laudos técnicos assinados de manutenção de vias no Fixalog, um risco silencioso cresceu nos bastidores: **hoje não possuímos cópias de segurança externas dos nossos bancos de dados nem dos arquivos enviados por usuários**.

Uma auditoria completa nos serviços em nuvem que usamos no plano gratuito revelou três pontos frágeis concretos:

- **Banco principal (Supabase, plano gratuito):** não oferece backups automáticos diários nem recuperação para um ponto anterior no tempo. Um erro em uma migração de banco, uma exclusão acidental ou uma falha na conta apagaria irreversivelmente contas de login, cadernetas esportivas, votos, comentários, alertas de segurança, cadastro de pontos privados de calibração climática e permissões administrativas.
- **Banco de borda do Fixalog (Cloudflare D1):** oferece histórico interno muito curto dentro da própria conta Cloudflare — sem proteção contra exclusão acidental do banco ou perda de acesso à conta.
- **Armazenamento de arquivos enviados por usuários (Cloudflare R2 e Supabase Storage):** laudos periciais assinados do Fixalog (com fotos e vídeos de chapeletas), fotos de perfil e capturas de tela de feedbacks não possuem versionamento nem cópia de segurança automática contra remoção acidental.

Ao mesmo tempo, descobrimos que **não precisamos desperdiçar espaço nem complicar o processo copiando tudo**. Os croquis, mapas e o catálogo publicado são 100% reconstruíveis a partir do GitHub (especialmente após o isolamento das fotos de perfil proposto na [PMA-0057](https://github.com/aresta-climb/aresta_api/pull/57)), os pacotes climáticos públicos são recalculados a cada 10 minutos e o arquivo histórico climático já possui arquivamento próprio no Google Drive definido na [PMA-0040](PMA-0040-datalake-climatico-escalavel-calibracao.md).

Com cerca de **29 TB livres** na conta Google One da manutenção — e já validada na PMA-0040 a integração oficial via API do Google Drive —, temos o destino ideal em um provedor independente (fora da Cloudflare e do Supabase) a custo adicional zero. Mas guardar cópias contendo dados pessoais e cadernetas privadas em nuvem externa exige dois cuidados inegociáveis desde o primeiro dia: **criptografia forte antes do envio** (resistente até a futuros computadores quânticos, sem deixar chave de leitura no servidor automático) e **retenção finita alinhada à nossa política de exclusão de conta ([PMA-0036](PMA-0036-carencia-exclusao-conta-e-purga-total.md))**.

## 3. Experiência do Usuário e Operação Offline

**Para quem escala usando o Aresta Climb, o Fixalog ou o Editor Aresta, o backup roda silenciosamente de madrugada sem alterar nenhuma tela nem o consumo de bateria ou internet do aparelho.**

**No pé da via, sem sinal de celular (operação 100% offline):** nada muda na experiência offline. Os croquis, previsões baixadas, caderneta local e rascunhos do Fixalog continuam funcionando normalmente sem internet.

O impacto visível para o usuário acontece exclusivamente no campo da **confiança e da transparência legal**:

- **Segurança contra perda de histórico:** mesmo diante de uma falha grave em um provedor de nuvem ou de um erro operacional, a equipe consegue restaurar cadernetas, contas, interações comunitárias e laudos técnicos assinados com perda máxima de até 24 horas.
- **Transparência na Política de Privacidade (9 idiomas):** as Políticas de Privacidade do Aresta Climb, do Fixalog e do Editor passam a informar em linguagem simples que mantemos cópias de segurança criptografadas no Google Drive, com **retenção máxima de até 30 dias** para dados de contas, perfis, cadernetas e contribuições comunitárias. Assim, quando um escalador confirma a exclusão da conta (após a carência de 7 dias da PMA-0036), suas informações também desaparecem automaticamente de todas as cópias de segurança ao final desse ciclo de 30 dias.
- **Proteção contínua de laudos técnicos no Fixalog:** laudos periciais publicados mantêm cópia de segurança criptografada permanente; caso algum laudo seja retirado do ar, entra em quarentena por até 30 dias antes da eliminação definitiva — com mecanismo imediato de exclusão sem espera sempre que houver remoção obrigatória por lei ou moderação grave.

Seguindo a regra absoluta de zero dados fabricados ou falhas ocultas, qualquer problema na geração, criptografia ou envio de uma cópia de segurança gera alerta imediato para a equipe de manutenção sem jamais apagar cópias antigas íntegras.

## 4. Fora de Escopo

Para manter a proposta focada no que realmente não pode ser reconstruído e evitar acoplamentos desnecessários, ficam explicitamente fora desta entrega:

- **Arquivos públicos de croquis, catálogo e instaladores do Editor (`aresta-serving`):** 100% reconstruíveis pelo pipeline do GitHub (`aresta_db`) após o isolamento das fotos de perfil na [PMA-0057](https://github.com/aresta-climb/aresta_api/pull/57).
- **Data Lake histórico climático (`aresta-clima-historico`) e logs operacionais de uptime (da [PMA-0044](PMA-0044-painel-observabilidade-e-dados.md)):** o histórico climático já possui arquivamento diário próprio no Google Drive (PMA-0040), e os logs operacionais de disponibilidade não são dados de usuários; mantê-los fora preserva o isolamento estrito de permissões entre os robôs de clima e de backup.
- **Camada dinâmica recalculada (`aresta-dinamico`), filas efêmeras de alertas (KV) e sessões temporárias de prévia (Durable Objects):** são reconstruídos automaticamente ou descartáveis por natureza.
- **Segredos de infraestrutura (Supabase Vault e variáveis da VM no Google Cloud):** credenciais de servidor nunca devem ser misturadas com backups automatizados de banco de dados; sua guarda permanece em cofre pessoal de senhas e folha física de emergência.
- **Analytics web (Umami) e estatísticas externas (Google Analytics / Sentry):** hospedados em fluxos independentes sem dados de conta vinculados.

---
> **Fim da Camada 1 (Produto):** A partir deste ponto inicia-se o detalhamento técnico de engenharia. Se você está revisando apenas a ideia de produto e a experiência de uso — ou submetendo uma proposta comunitária inicial — pode encerrar sua leitura ou escrita aqui.

> **Anexo Técnico (referência para implementação e OpenSpec):** [anexos/PMA-0058-anexo-tecnico.md](anexos/PMA-0058-anexo-tecnico.md).

## 5. Como Funciona por Baixo dos Panos

A arquitetura combina cinco camadas de proteção para garantir cópias confiáveis sem expor segredos nem dados pessoais: credenciais isoladas, criptografia assimétrica pós-quântica antes do envio, cópia diária adaptada a cada tipo de dado, quarentena inteligente com vigilância contínua e restauração provada automaticamente.

Primeiro, **separamos totalmente as credenciais**. O robô de backups ganha seu próprio aplicativo OAuth 2.0 no Google Drive com escopo mínimo restrito apenas à pasta que ele mesmo cria — ficando completamente cego tanto para arquivos pessoais quanto para a pasta do histórico climático da [PMA-0040](PMA-0040-datalake-climatico-escalavel-calibracao.md). Na origem, as credenciais do Cloudflare R2 têm permissão estritamente somente-leitura, limitada apenas aos espaços de fotos de perfil e laudos do Fixalog; o Supabase PostgreSQL é consultado via pooler IPv4 compatível com o GitHub Actions, e o acesso aos anexos de feedback usa a chave moderna resolvida dinamicamente.

Antes de qualquer dado sair do executor do GitHub Actions, ele é comprimido com `zstd` e criptografado com `age` usando o esquema híbrido pós-quântico **X-Wing** (combinando ML-KEM-768, padrão NIST resistente a computadores quânticos, com X25519 clássico). Como o esquema é assimétrico, o GitHub Actions guarda apenas a chave pública (com suporte a múltiplas chaves para facilitar rotação). Mesmo que o GitHub e o Google Drive fossem comprometidos ao mesmo tempo, ninguém conseguiria abrir nenhuma cópia; a chave privada jamais toca a nuvem e fica exclusivamente sob guarda física e em cofre pessoal da manutenção.

Todo dia de madrugada — logo após a purga diária de contas excluídas da [PMA-0036](PMA-0036-carencia-exclusao-conta-e-purga-total.md) —, o workflow no GitHub Actions executa cinco alvos independentes:

- **Bancos de dados (Supabase PostgreSQL e Cloudflare D1)**: geram cópias completas (sem esquemas internos nem segredos do Vault), passam por validação estrutural local antes de criptografar e sobem com conferência criptográfica SHA-256 devolvida pelo Google Drive. A rotação exclui definitivamente (sem Lixeira) arquivos com mais de 30 dias, sempre respeitando um piso mínimo de 7 cópias íntegras.
- **Armazenamentos de arquivos (fotos de perfil, laudos do Fixalog e anexos de feedback)**: como o robô não consegue abrir arquivos antigos já criptografados, ele mantém um manifesto técnico enxuto sem dados pessoais (apenas identificadores públicos opacos e hashes) para baixar, criptografar e enviar somente objetos novos ou alterados.

Quando um arquivo some ou é substituído na origem, ele não desaparece na hora do backup: entra em uma pasta de quarentena por 30 dias antes da exclusão definitiva sem Lixeira. Uma trava de segurança aborta imediatamente qualquer alvo se um espaço antes populado devolver listagem vazia. Além disso, o monitoramento no Sentry distingue mudanças normais de acidentes: qualquer remoção em laudos do Fixalog ou anexos de feedback dispara alerta imediato, enquanto fotos de perfil só disparam aviso se houver remoção em massa atípica. Um vigia diário no **Sentry Crons** fecha a malha avisando no mesmo dia se o backup atrasar, se o token OAuth perder validade ou se o GitHub pausar agendamentos por inatividade — e, se um dos cinco alvos falhar, os outros quatro continuam protegidos enquanto a rotação do alvo falho fica congelada.

Por fim, porque backup não testado não é backup, a própria esteira de testes do servidor executa em cada Pull Request o ciclo real de extração, compressão, criptografia pós-quântica, descriptografia e restauração em bancos efêmeros (Supabase em Docker e SQLite local). A entrega inclui ainda um guia de recuperação passo a passo e utilitários locais (executados com a chave privada fora da nuvem) para restauração integral ou seletiva e para exclusão emergencial sem espera de 30 dias em casos de moderação grave ou ordem judicial.

```mermaid
flowchart TD
    Cron["GitHub Actions diário de madrugada\n(Actions fixadas e binário age verificado)"] --> Fontes["5 alvos independentes\n(Postgres, D1, perfis, laudos e feedbacks)"]
    Fontes --> Val["Validação estrutural local\n+ trava contra listagem vazia"]
    Val --> Cripto["Compressão zstd + criptografia age PQC\n(somente chave pública no CI)"]
    Cripto --> Drive["Google Drive dedicado (OAuth isolado)\ncom conferência SHA-256"]
    Drive --> Ciclo["Rotação 30d (piso 7) + quarentena 30d\ne exclusão definitiva sem Lixeira"]
    Ciclo --> Vigia["Sentry Crons e alertas calibrados\n(atraso, falha parcial ou remoção anômala)"]
    Cripto -.->|"Testado a cada PR"| E2E["Restauração real em Docker e SQLite\n+ utilitários locais de recuperação/purga"]
```

## 6. Decisões, Alternativas e Riscos

### Alternativas avaliadas e descartadas

- **Contratar backups pagos em vários provedores separados (Supabase Pro + armazenamento extra)**: traria custo mensal recorrente sem resolver todos os cinco alvos de forma unificada, enquanto já dispomos de 29 TB livres em uma nuvem independente (Google One) com integração oficial validada na [PMA-0040](PMA-0040-datalake-climatico-escalavel-calibracao.md).
- **Usar criptografia simétrica (como `rclone crypt` ou `restic`)**: obrigaria a guardar no GitHub Actions a própria senha capaz de descriptografar todos os backups. Com `age` assimétrico pós-quântico, o executor só consegue trancar novos arquivos e nunca ler dados antigos.
- **Reutilizar o mesmo aplicativo OAuth da PMA-0040**: economizaria poucos minutos de configuração, mas quebraria o menor privilégio ao deixar o robô climático enxergar a pasta de backups e vice-versa. Credenciais separadas isolam completamente cada pasta no Google Drive.
- **Criptografar também o manifesto de sincronização com uma segunda chave**: obrigaria a manter uma segunda chave secreta fora do padrão `age` apenas para esconder identificadores já públicos nas URLs, sem ganho real de privacidade (pois todo dado pessoal fica dentro dos arquivos criptografados).
- **Mandar arquivos vencidos para a Lixeira do Google Drive em vez de excluir definitivamente**: a Lixeira retém arquivos por mais 30 dias extras, estendendo silenciosamente a retenção para 60 dias e contrariando o prazo informado na Política de Privacidade.
- **Executar os backups na nossa máquina virtual gratuita no Google Cloud**: ela possui apenas 1 GB de memória compartilhada com os serviços de alerta e monitoramento; rodar dumps e compressão no GitHub Actions entrega 7 GB de memória e disco efêmero sem risco de derrubar os alertas de produção.

### Riscos mapeados e proteções

- **Perda da chave privada `age` pós-quântica**: tornaria os backups permanentemente ilegíveis. Protegemos com guarda pessoal em camadas sem dependência circular (cofre de senhas + duas cópias físicas da Folha de Emergência em locais distintos + conferência semestral abrindo uma cópia real), além de suportar múltiplas chaves públicas para uma futura chave reserva.
- **Revogação do acesso OAuth (como troca de senha Google) ou pausa de 60 dias no GitHub Actions**: o monitoramento diário no Sentry Crons alerta no celular no mesmo dia em que o backup atrasar ou falhar, e nenhuma cópia anterior é apagada durante a correção.
- **Descoberta tardia de falha na restauração**: mitigada testando o ciclo completo de ida e volta em Supabase Docker e SQLite local em todo Pull Request, complementado pela verificação semestral com a chave privada real.
- **Remoção acidental em massa por falha na API de origem**: contida pela trava contra listagem vazia, isolamento entre os cinco alvos, quarentena de 30 dias e alertas imediatos no Sentry para qualquer sumiço em laudos do Fixalog ou anexos de feedback.
- **Risco de cadeia de suprimentos no workflow**: todas as GitHub Actions são fixadas por hash exato de commit e o binário do `age` tem sua assinatura SHA-256 conferida antes de rodar.

## 7. Repositórios e Contratos

- **Contratos aresta_api**: Nenhum (sem comunicação nova ou alterada entre processos; assume como pré-requisito arquitetural o isolamento do armazenamento de fotos de perfil definido na [PMA-0057](https://github.com/aresta-climb/aresta_api/pull/57)).

- **`aresta_backend`**: promove os clientes de Google Drive e Cloudflare R2 para biblioteca compartilhada (sem compartilhar credenciais), implementa o motor diário de backups criptografados para os 5 alvos no GitHub Actions com vigilância no Sentry Crons, adiciona testes reais de restauração no CI e entrega o guia e os utilitários locais de recuperação e purga emergencial.
- **`arestaclimb.com`**: atualiza as Políticas de Privacidade do Aresta Climb (9 idiomas), do Fixalog (9 idiomas) e do Editor Aresta em linguagem acessível, informando o Google Drive e a retenção máxima de 30 dias com alinhamento das datas de vigência para propagação automática aos aplicativos.
- **`aresta_api`, `aresta_app`, `fixalog` e `aresta_db`**: sem alterações diretas de código (os aplicativos recebem automaticamente a nova versão legal pelo fluxo já existente).
