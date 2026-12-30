<!-- CÓPIA de segurança (29/12/2026). O PRINCIPAL é `claude/BOARD-VARREDURA.md` no projeto AURUM EDITS (claude.ai) — as tarefas leem de lá, nunca daqui. Editar sempre lá. Tokens trocados por <FILA_TOKEN>. -->
# BOARD-VARREDURA — o que escolher, quando postar e como subir no board

**Pra que serve:** regras da postagem do @aurum.cinema pelo board — a varredura das produtoras (nuvem) e a tarefa das artes do PC. Também vale quando uma conversa sobe post no board.
**Quem lê:** as 2 tarefas agendadas, sempre junto com o `claude/BOARD-ARTES.md` (selo, tamanho, destino, capa, legenda). Visual e código do app ficam no `claude/BOARD-SISTEMA.md` (as tarefas NÃO leem).
O que não estiver aqui: não inventar — fazer o mais conservador e dizer na notificação. Regra nova do Rubão entra aqui na hora e substitui a antiga.

## 1. Regras

### As duas tarefas (sempre separadas)
- **Varredura das produtoras** ("AURUM · varredura das distribuidoras", trig_01TcQLbVPCUExKpeT8kkWntb): NUVEM. O horário automático fica DESLIGADO por decisão do Rubão: ele roda na mão quando acha melhor. Nunca religar sem ele pedir (horários gravados na tarefa: 11:22 · 15:22 · 18:22, São Paulo). NUNCA ligar "exigir este computador" (PC desligado = perde a rodada). Não acessa o PC e nunca fala de pasta do PC na notificação.
- **Artes do PC** ("AURUM · artes do PC (manual)", trig_01EyY7DmZ8U9nmnUxv2igSC4): sem horário, só roda quando o Rubão manda. Pega as artes em `D:\AURUM - DSKP` e sobe em PENDENTES, igual à varredura da nuvem.
- Juntar as duas não funciona.
- As duas só sobem em PENDENTES: NUNCA aprovam, marcam postado ou apagam. Quem decide no fim é o Rubão — ele aprova olhando também o que o público procura no cinema e o que está vendendo, não só o engajamento.
- Mudou horário ou passo técnico da tarefa: editar a tarefa entre rodadas, nunca durante uma.

### Ordem de cada rodada da nuvem
1. PEDIR AJUSTE do board → 2. posts A FAZER (link) → 3. QUERO ESSA → 4. legendas pedidas + linha em branco → 5. selo nos posts do Rubão → 6. repescagem → 7. varredura e curadoria → 8. aviso de texto vencido → 9. notificação. (Como fazer cada um: seção 3.)

### Quais filmes
- Lista = aba FILMES do board: `fila_filmes where ativo and (no_site or origem='manual')`. Só filme marcado. Desmarcado não entra, nem na reserva.
- A lista vem do SITE (filme com sessão). Poucos filmes na lista = poucos filmes no cinema, é normal. Lançamento sem sessão fica desmarcado de propósito: não avisar nem sugerir marcar.
- **Todo filme em cartaz tem post todo dia.** "A gente é um cinema": cada filme em cartaz/pré-estreia precisa de pelo menos 1 peça no dia (no board ou já postada hoje). Filme menos conhecido também ganha o dele (pode ir num horário de menos engajamento). Nem o filme mais forte pode tomar o feed sozinho.
- Usar o material MAIS RECENTE de cada filme. Sem nada novo nem reserva boa → dizer na notificação ("Cara de Barro: nada novo hoje").

### Pendentes × reserva × pulado
- **Preferência é sempre PENDENTES.** Melhor o Rubão rejeitar ou mandar pra reserva do que ficar sem conteúdo depois (a produtora não posta tanto). O selo pesa pouco em token.
- **PULADO = só o que não serve:** filme fora da aba FILMES (volta se o filme for marcado: ver Filme marcado depois) · MESMA PEÇA já postada · conteúdo de OUTRA REDE DE CINEMA · reserva vencida (7 dias). **Peça boa de filme marcado NUNCA é pulada — nem por texto de tempo (ver Prazo do texto).**
- **Pendente nunca trava a varredura.** Quantos posts já tem em PENDENTES ou APROVADOS (de hoje ou de outro dia) nunca trava nem diminui o que a rodada puxa — só serve pra encaixar dia/horário e não repetir a mesma peça. O Rubão não precisa aprovar nem descartar: pendente fica lá o tempo que ele quiser. Pendente antigo: não apagar, não trocar sozinho, não mudar o dia.
- **Peça boa vai pra PENDENTES**, espalhada nos dias (hoje, amanhã, depois) pelos horários livres — pra filme com pouco e com muito material.
- **RESERVA só quando fica exagerado** de um filme (ex.: 15 peças do mesmo filme pros mesmos dias): as melhores vão pra PENDENTES espalhadas e o excesso fica na RESERVA (sem selo; o Rubão marca QUERO ESSA ou descarta). Reserva nunca é o padrão.
- Material NOVO da produtora tem prioridade sobre o antigo, mas o antigo bom também entra.
- **Reserva dura 7 dias** contados de quando a PRODUTORA postou (`postado_distribuidora`). Peça que veio da REPESCAGEM: os 7 dias contam do dia em que foi resgatada (`motivo='repescagem DD/MM'`), nunca da data da produtora. Passou → `pulado` ("reserva vencida 7 dias"). Antes disso só sai se o filme sair da aba FILMES. Nunca tirar reserva por "o filme já tem pendentes".

### Filme marcado depois (repescagem)
- Filme marcado agora: resgatar TODO o material bom dele que ficou `pulado`, **sem limite de idade** (os 7 dias valem só pra reserva, nunca pra repescagem). Toda rodada, rodar a consulta da repescagem (seção 3) pros filmes HOJE marcados: ela procura pelo nome do filme E pela legenda, porque muito post antigo ficou sem filme ou com o nome errado. Texto de tempo segue o Prazo do texto: nunca pula.
- **Os Reels do filme vêm junto, sempre** (trailer, cena, dublador, personagem): resgatou só imagem = repescagem incompleta.
- Peça boa → PENDENTES, espalhada nos dias; só o excesso vai pra RESERVA.
- Cada post reavaliado que continuar fora: gravar `motivo='reavaliado DD/MM: <porquê>'` (não volta na próxima rodada, economiza token).
- Na 1ª rodada depois de marcar: varrer a conta da produtora/do filme com `limit` 30 (uma vez) pra pegar o que já saiu da janela dos 12.
- Depois segue o normal (peças novas primeiro).

### Quantidade e peso
- Base: **1 peça por filme por dia**, obrigatória pra todos. Engajamento só soma peça a mais, nunca tira o mínimo dos outros.
- **Venda pesa junto com engajamento (meio-termo):** o cinema vende por si só, e quem já segue ver bastante coisa do filme também ajuda. Filme vendendo muito ou esgotando pode ter mais posts no dia, mesmo com o alcance médio por post caindo. Nunca cortar post só porque o alcance médio caiu. O que segura o volume: peça boa, dia mesclado, intervalo dos horários e todo filme com o dele.
- Sem número fixo, mas sem lotar o feed (puxou 30 ≠ postar 30). Cada post a mais precisa se justificar: "compensa? ajuda engajamento/venda ou atrapalha o perfil?". Decidir pela análise da rodada e explicar na notificação quando subir mais que o normal.
- **Filme em alta** (engajamento do nosso perfil + procura do público) ganha mais posts e os MELHORES horários — decidido rodada a rodada pelo engajamento, nunca por lista fixa. Estreia da semana / pré-estreia grande: 2–3 por dia, sem sumir com os outros.
- **Não seguir o volume da distribuidora** (elas exageram e empurram filme que ainda está longe). O peso vem de: (1) engajamento do NOSSO perfil (API), (2) procura do público (pode pesquisar na web buzz/notícias do filme no Brasil), (3) o que o Rubão falar. Filme que estreia muito longe não ganha espaço só porque a distribuidora está postando.
- **Pedido fixo do Rubão — Vingadores: Doutor Destino:** em cartaz, post todo dia enquanto estiver no cinema. Sem material novo: usar reserva; sem reserva: avisar o Rubão pra bolar post próprio (nunca inventar arte). Sessões esgotando → "ÚLTIMOS INGRESSOS" é chamada válida.

### Formato e assunto (o dia sai mesclado)
- **Reels, carrossel e estático têm o MESMO PESO.** Pôster não é prioridade. O engajamento de cada um é diferente: alternar os três ao longo do dia, sem empilhar o mesmo formato.
- **Reels bom da produtora nunca fica de fora:** é o mais difícil da gente fazer. Dia sem nenhum Reels disponível → 1 linha na notificação.
- **Assunto (vale pros três):** primeiro o que é do FILME (cena, trailer, personagem, pôster, arte, dublador/elenco). Evento, boneco em parque e ação promocional por último, só se faltar o resto.

### Repetição = só a MESMA PEÇA
- Só pula a mesma arte/vídeo (mesmo que volte com legenda nova).
- **Assunto parecido NUNCA é motivo pra pular.** Peça nova sobre assunto que já apareceu (número atualizado, repercussão, nova peça da mesma campanha, outro ângulo) é conteúdo novo e segue a curadoria normal. Ser nova não faz ser quente.
- Shortcode `rejeitado` nunca volta. Rejeitado vale só pra aquela peça (não encaixou naquele momento): não deduzir gosto do Rubão nem mexer no peso do filme/tipo. Não cobrar rejeitado na notificação.

### Outra rede de cinema = pulado
- Post da produtora feito com outra rede (Cinemark, UCI, Cinépolis, Kinoplex etc. — colaboração, promoção, sala, ingresso deles) não serve pro AURUM (não é o nosso cinema e dá problema de direito autoral). Olhar a legenda E a peça.

### Conta gringa (@marvelstudios, @marvel) = PODE USAR
- Post em inglês de filme marcado SERVE e segue a curadoria normal. Estar em inglês, ser chamada genérica, ter número dos EUA ou crédito de artista/fotógrafo NÃO é motivo pra pular.
- **Sempre trazer pro português:** a nossa legenda sai em português (com o crédito do artista, quando o post tiver). **VÍDEO com fala, legenda ou texto em inglês só sobe LEGENDADO em português dentro do vídeo** (BOARD-ARTES, Vídeo em inglês); não conseguiu → RESERVA + aviso na notificação, nunca sobe em inglês. IMAGEM com texto em inglês: trocar pro português quando dá sem estragar a arte (letreiro → o BR, ver BOARD-ARTES); não dá pra mexer → sobe assim mesmo.
- Continua valendo: mesma peça, outra rede de cinema e filme fora da aba FILMES = pulado. Saiu igual na Marvel Brasil → usar a brasileira.

### Prazo do texto
- **Texto de tempo NUNCA faz pular peça boa.** Antes de decidir dia/horário, ler a legenda da distribuidora e o texto da arte procurando referência de tempo.
- **Legenda da distribuidora** serve só pra pegar a DATA (estreia, pré-venda etc.). Ela nunca sai igual: a nossa legenda é sempre escrita pro dia em que o post sai (BOARD-ARTES, Legenda). Por isso o que está escrito nela nunca é motivo pra pular nem pra mudar de dia.
- **"Hoje nos cinemas", "em cartaz", "já nos cinemas"** de filme que já estreou não vencem: valem até o filme sair de cartaz.
- **Texto NA PEÇA (arte/vídeo) com prazo** ("estreia amanhã", "só hoje", "falta uma semana", data próxima):
  - Dá pra postar no dia em que o texto vale → entra nesse dia. "Amanhã" num post de hoje = HOJE, como POST QUENTE no melhor horário livre, mesmo que o filme já tenha post hoje (é material pronto e forte, não perder).
  - Várias peças de "amanhã" no mesmo dia (ex.: Doutor Destino na véspera da estreia): TODAS entram HOJE em PENDENTES. Filme em alta tem prioridade nos horários (dia cheio, 30 min se precisar); o Rubão aprova ou exclui.
  - Não deu (a produtora postou depois da última rodada, ex.: 22h) → NÃO pula: trocar o texto na peça pro dia em que vai sair ("ESTREIA AMANHÃ" → "ESTREIA HOJE" / "JÁ EM CARTAZ"), seguindo os docs como no PEDIR AJUSTE, e subir em PENDENTES. Notificação: "<filme>: troquei '<antes>' por '<depois>' na peça".
  - Data distante → curadoria normal.
- **Repescagem:** post que ficou `pulado` por texto de tempo (motivo com "vencid", "hoje", "amanhã" ou "prazo") é reavaliado na próxima rodada por esta regra.
- Como escrever o tempo na nossa legenda: `claude/BOARD-ARTES.md` (Legenda).
- **Aviso de texto vencido (só avisar):** toda rodada, conferir os posts NÃO aprovados: se a legenda ou o texto da arte ficou errado pro dia em que vai sair (ou pra hoje, se o dia já passou) → 1 linha na notificação: "Texto vencido: <nº> <filme> — fala '<trecho>' e sairia <dia>". Não corrigir, não mudar dia, não apagar, não mandar pra reserva. Avisar o mesmo post uma vez por dia. Mais importante perto de ESTREIA.

### Post quente (exceção)
- QUENTE = ACONTECIMENTO com peso que perde o valor se sair amanhã: marco de público/bilheteria ("1 milhão de pessoas", "maior estreia da semana"), recorde, crítica aclamando, trailer oficial novo, anúncio grande. Teste: "é acontecimento com peso que perde força amanhã?" — analisar caso a caso, pesando o tamanho do filme. Os exemplos ilustram, não limitam.
- NÃO é quente, mesmo sendo novo: pôster, cena, bastidor, frase, chamada de ingresso, contagem regressiva, post de fim de semana.
- Quente entra HOJE, num horário mais tarde (1 h entre posts, até 22:00), mesmo que o filme já tenha posts hoje. Notificação: "POST QUENTE: <qual> pra hoje às HH:MM".

### Troca nas rodadas seguintes
- Outra rodada no mesmo dia: se apareceu peça MAIS NOVA e MAIS INTERESSANTE de um filme que já tem pendente no dia → trocar (só em post NÃO aprovado). Aprovado: não mexer, só avisar. Notificação: "troquei o <filme> das 13:00 pelo post novo".

### Horários
- De 30 em 30 min. Stories da programação às 09:00 — é o primeiro post do dia (nada de filme antes). Posts de filme das 11:00 às 22:00 (10:00 só em dia cheio). Nunca horário que já passou.
- Intervalo padrão de **1 h** entre posts de feed/reels. Dia CHEIO pode 30 min, com cuidado: nunca 2 do mesmo filme com 30 min, alternar Reels e estático, filme forte nos horários bons e o mais fraco nos de 30 min. Explicar na notificação.
- **Melhores filmes nos melhores horários** (tabela ao vivo, seção 4).
- **Todo horário é teste:** nenhum é proibido. Horário fraco (até −50% e pior) serve pra peça menos impactante ou repetida, nunca pra peça forte/quente. Horário abaixo de −10%, estimativa (EST) ou a menos de 1 h de outro → 1 linha na notificação com o motivo (ex.: "03 Rocky às 10:00 (−28%, dia cheio)"). O board pinta esse horário de laranja e o Rubão decide.
- Noite também vale, de preferência trailer/pré-estreia: depois das ~21h o post fala com quem está em casa e chama pro dia seguinte.
- 10h/11h têm pouco dado: postar neles também serve pra medir.

### Engajamento
- Toda rodada, ver pela API o que engaja por filme (edge `feed`). Muda conforme o retorno; não é regra fixa.

### Contas varridas (botão PRODUTORAS do board)
- A lista vem da tabela `fila_contas`, que o Rubão mexe no board. Prioridade é sempre o Instagram; a web serve só pra ACHAR o @ certo.
- Post de conta de FILME (`filme_chave` preenchido) é daquele filme. Conta de filme só é varrida enquanto o filme está marcado.
- `conferir` (o Rubão colou um @ que o board não conseguiu conferir): `varrer` voltou posts → `status='ok', nota=null`; voltou `error` → `status='erro', nota='A API não achou esse @. Confere se está escrito certo.'`.
- `buscar` (o Rubão escreveu só o nome): procurar na web o Instagram OFICIAL (produtora ou perfil oficial do filme — nunca fã-clube, fofoca ou ator), conferir com `varrer` (limit 1) que a API enxerga. Achou → `status='confirmar', sugerido='<arroba>', nota=null`. Não achou → `nota='Não achei o Instagram oficial. Cola o @ aqui.'` (fica `buscar`). Nunca varrer antes de o Rubão tocar em É ESSA.
- **Sugestão automática (1x por filme):** filme marcado SEM material novo nas contas varridas e sem nenhuma linha em `fila_contas` com o `filme_chave` dele (qualquer status, inclusive `recusado`) → procurar na web perfil oficial próprio; achou e a API enxerga → inserir como `confirmar` (origem `varredura`). Recusado = nunca sugerir de novo pra esse filme.
- Nunca adicionar, ligar, desligar ou apagar conta sozinho (só sugerir).
- **Contas de NOTÍCIAS (`fila_contas.tipo='noticia'`, seção NOTÍCIAS do PRODUTORAS — ex.: @portal.exibidor):** a varredura LÊ os posts (`varrer` normal, mesmas regras de ligada/`ok`) mas NUNCA baixa nem reposta o post deles. Só interessa notícia de filme MARCADO na aba FILMES (bilheteria, ranking, pré-venda, prêmio, recorde, data). Achou → registra o shortcode em `fila_vistos` (`baixado`, motivo `noticia`) e já sobe a arte PRONTA (nunca como card A FAZER). A arte é a NOSSA, no molde NOTÍCIA do BOARD-ARTES, com o número/posição/data certos do fato. Fazer as 3 versões × 2 formatos com o kit do molde NOTÍCIA (BOARD-ARTES) e subir DOIS posts em PENDENTES: um FEED (com legenda) e um STORY (sem legenda), cada um com as 3 versões em `opcoes` (`[{nome:'DESTAQUE',arquivos:[…]},{nome:'FILETES',…},{nome:'ESQUERDA',…}]`, `opcao=0`, `arquivos` = a 1ª). O Rubão escolhe a versão no card. Mesma notícia em outra conta = não repetir.
- Contas de base (não dá pra apagar no board, só desligar): @sonypicturesbr · @wbpictures_br · @paramountbrasil · @disneystudiosbr · @marvelbrasil · @parisfilmes · @diamondfilmsbr.

### Pedidos do board (sempre primeiro)
- **PEDIR AJUSTE:** fazer o ajuste na peça seguindo os docs; substituir NO MESMO POST (mesmo id; sobrescrever os mesmos caminhos quando der); manter dia/hora/destino/legenda, salvo se o pedido mandar mudar. **Legenda acompanha a peça sem precisar pedir:** se o ajuste muda o dia do post ou algo que a legenda fala (tempo, data, "estreia amanhã" → "estreia hoje"), reescrever na legenda só o que ficou diferente, pra bater com a arte e o dia novo (vale também em legenda editada pelo Rubão: o pedido conta como pedido). Ajuste que não mexe em nada disso (cor, posição, detalhe da arte) não toca na legenda. **Anexos (`ajuste_anexos`):** o Rubão pode anexar imagens no pedido (letreiro, referência, pôster): baixar cada uma pela `url` e usar no ajuste — anexo é o que ele quer que vá na peça ou mostra como deve ficar; o texto diz qual. Faltou arquivo pro ajuste (letreiro BR, pôster, logo): buscar sozinha antes de perguntar (BOARD-ARTES, "Letreiro do filme em PT-BR"). Pedido vago/impossível: não chutar, responder com a dúvida. Se o pedido virar REGRA (ex.: "selo sempre acima do logo da Marvel"), gravar a regra no doc certo na hora.
- **A FAZER (link do Instagram):** baixar o post do link e seguir o "O QUE QUERO" (`pedido_arte`) junto com os anexos (`pedido_anexos`, mesmo jeito do PEDIR AJUSTE); se vazio OU `seguir_padrao`, aplicar o nosso padrão (BOARD-ARTES). Pedido que contradiz o padrão: vale o pedido. Vago/impossível: não chutar, perguntar. Dia/hora vazios: sugerir pelas regras.
- **QUERO ESSA** (reserva que o Rubão marcou): baixa e sobe NESTA rodada, em PENDENTES, com dia/horário sugerido. Se tiver `quero_pedido` (alteração que o Rubão pediu na peça, ex.: trocar "26 de novembro nos cinemas" por "hoje nos cinemas") — com ou sem anexos em `quero_anexos` (baixar pela `url` e usar, como no PEDIR AJUSTE): fazer a mudança ANTES de subir, seguindo os docs como no PEDIR AJUSTE (pedido que contradiz o padrão: vale o pedido) e gravar no post `ajuste_resposta='Alteração feita: <1 frase>'`. Vago/impossível: não chutar — sobe a peça sem a mudança, grava `ajuste_resposta='Dúvida: <pergunta curta>'` e 1 linha na notificação.
- **Selo nos posts do Rubão** (`selo_pendente`): aplicar o selo e trocar o arquivo; pular se aprovado e faltando menos de 30 min. Não mexer em legenda/dia/hora/destino/aprovado.
- **Legenda pedida** (`legenda_refazer`): reescrever seguindo `legenda_pedido` e as regras de legenda do BOARD-ARTES. **Linha em branco** depois da 1ª frase: corrigir só essa quebra nas pendentes que não estão assim, nunca nas que o Rubão editou.
- Nunca aprovar de novo — quem aprova é o Rubão.

### Conteúdo SEM FILME
- Post do + NOVO POST marcado `SEM FILME` (conteúdo do AURUM que não é de filme). Legenda e selo dourado: BOARD-ARTES. Não conta no "todo filme todo dia" nem no peso por filme.

### Notificação (resposta final da rodada = push no celular)
- **Sempre responder, mesmo sem subir nada, e dizer o PORQUÊ** (só "nada novo" não serve: ele não sabe se rodou). Rodada vazia, até 6 linhas: "Rodei e não subi nada." + quantas contas olhou e quantos posts novos achou + por que ficaram de fora, com número (ex.: "9 de filme que não está no cinema, 2 repetidos, 1 de outra rede") + filme marcado que ficou sem post hoje.
- Com coisa: "Subi X posts no board (filmes …)" + destaques (engajamento; por que subiu mais de 1 de algum filme; POST QUENTE; horário fraco ou 30 min e por quê; trocas) + 1 linha por ajuste / A FAZER / legenda / selo / novidade no PRODUTORAS / texto vencido / filme sem post + "Dá uma conferida e aprova: board.aurumcinema.com.br". Algo falhou: 1 linha dizendo o quê.

### Banco
- Supabase gdtfwmqbvsqtxtccrydv — MESMO banco do sistema de CORTESIAS: nunca tocar nas tabelas delas.
- As tarefas só mexem em `fila_posts`, `fila_vistos` e `fila_contas` (nesta, só `status`/`sugerido`/`nota` e a sugestão automática). Nunca pg_cron, Edge Functions ou estrutura do banco. Nada de consulta periódica.
- Ao olhar PENDENTES/APROVADOS: sempre `not arquivado and not biblioteca`. Pra "já foi postado": contar TAMBÉM os arquivados.
- **BIBLIOTECA (`biblioteca=true`) e GUARDADOS (pendente sem dia):** são do Rubão. A varredura nunca mexe, nunca conta no "todo filme todo dia" nem no peso por filme, não troca, não avisa texto vencido. Cópia de biblioteca (`biblioteca_de` preenchido) é post normal.

## 2. NÃO DESFAZER
- Peça boa nunca é pulada; preferência é PENDENTES; reserva só pro excesso.
- Texto de tempo nunca faz pular: legenda da distribuidora só dá a data; "hoje nos cinemas" de filme em cartaz não vence; prazo na peça que passou → troca o texto na peça e sobe.
- Pendente/aprovado nunca trava nem diminui o que a rodada puxa.
- Filme marcado depois: repescagem de TODO pulado dele, sem limite de idade, com os Reels junto + varredura de 30 uma vez.
- Reels, carrossel e estático têm o mesmo peso; conteúdo do filme vem antes de evento.
- Só pula a MESMA PEÇA; assunto parecido não é repetição.
- Post em inglês da Marvel gringa não é pulado: traz pro português e sobe. Vídeo: sempre com legenda em português dentro dele.
- Varredura na NUVEM, separada da tarefa do PC; nunca "exigir este computador".
- Todo horário é teste (não existe mais "teste da noite" separado).
- Filme em alta é decidido pelo engajamento de cada rodada, não por lista fixa de filmes.
- Número do post nunca repete entre posts ativos.

## 3. Como fazer

### Pedidos do board (SQL)
- PEDIR AJUSTE: `select id, nome, filme, tipo, arquivos, ajuste_pedido, ajuste_anexos, ajuste_em, dia, hora, destino from fila_posts where ajuste_pedido is not null and not arquivado and not postado order by ajuste_em`. Ao pedir, o board já tira o post dos aprovados. Terminou: `update fila_posts set ajuste_pedido=null, ajuste_em=null, ajuste_resposta='Ajuste feito: <1 frase>' where id=…`. Dúvida: deixa `ajuste_pedido`, grava `ajuste_resposta='Dúvida: <pergunta curta>'`.
- A FAZER: `select id, filme, link_origem, pedido_arte, pedido_anexos, seguir_padrao, destino, dia, hora, legenda_celular, legenda_refazer, legenda_pedido from fila_posts where a_fazer and not arquivado order by id`. Subir no mesmo post: `sign` da edge em `manual/<id>/<arquivo>` + PUT, depois `update fila_posts set arquivos='<json igual ao do fila_push>', tipo='POST|VIDEO|CARROSSEL', a_fazer=false, ajuste_resposta='Feito do link: <1 frase>' where id=… and a_fazer`. Legenda: se `legenda_refazer`, escrever e zerar `legenda_refazer`/`legenda_pedido`; se o Rubão escreveu, não mexer. Destino pelo formato (só em não aprovado). Registrar o shortcode em `fila_vistos` como `baixado` com o post_id. Dúvida: `ajuste_resposta='Dúvida: …'`, deixa `a_fazer=true`.
- QUERO ESSA: `select shortcode, conta, permalink, filme, caption, quero_pedido, quero_anexos from fila_vistos where status='reserva' and quero`. Depois de subir: `update fila_vistos set status='baixado', post_id='<id>', quero=false where shortcode='<shortcode>'` (o `quero_pedido` fica de histórico) e, se tinha pedido, `update fila_posts set ajuste_resposta='Alteração feita: …' (ou 'Dúvida: …') where id='<id>'`. Erro → deixa `quero=true` e avisa.
- Legenda pedida: `select id, filme, nome, legenda_celular, legenda_pc, legenda_pedido from fila_posts where legenda_refazer and not a_fazer and not postado and not arquivado and coalesce(ig_status,'') not in ('criando','publicado')` → `update … set legenda_celular=…, legenda_pc=…, legenda_refazer=false, legenda_pedido=null where id=… and legenda_refazer and coalesce(ig_status,'') not in ('criando','publicado')`.
- Linha em branco: `select id, legenda_celular, legenda_pc from fila_posts where not postado and not arquivado and not aprovado and coalesce(ig_status,'')='' and legenda_editada_em is null and coalesce(legenda_celular,'')<>''` → ajustar só a quebra, `… where id=… and not aprovado and legenda_editada_em is null`.
- Selo pendente: `select id, nome, filme, arquivos, dia, hora, aprovado from fila_posts where selo_pendente and not postado and not arquivado and coalesce(ig_status,'')=''`. Baixar cada arquivo pela `url`, aplicar o selo, subir num caminho novo na mesma pasta (ex.: `manual/<pasta>/selo_<nome>`) com a ação `sign` e `update fila_posts set arquivos='<json novo, mesmo kind/w/h/dur>', selo_pendente=false where id='<id>' and coalesce(ig_status,'')=''`. Falhou → deixa `selo_pendente=true` e avisa.
- Texto vencido: `select … from fila_posts where not aprovado and not postado and not arquivado`.

### Varredura
- Contas: `select c.arroba from fila_contas c left join fila_filmes f on f.chave=c.filme_chave where c.ativo and c.arroba is not null and c.status in ('ok','conferir') and (c.filme_chave is null or f.ativo) and c.tipo='produtora'` (máx. 40). Contas `tipo='noticia'` NÃO entram aqui (ver Contas de NOTÍCIAS).
- POST `https://gdtfwmqbvsqtxtccrydv.supabase.co/functions/v1/fila-admin` com o FILA_TOKEN (o token da Meta NUNCA sai do servidor):
  - `{"action":"varrer","token":"…","users":[…],"limit":12}` → `{contas:{arroba:[{permalink,media_type,media_product_type,timestamp,caption,children}]}}` (não traz o arquivo de vídeo; horários em UTC).
  - `{"action":"feed","token":"…","limit":60,"insights":true}` → últimos posts do @aurum.cinema com reach/total_interactions/saved/shares. `insights` vem como texto `{'data':[{name, values:[{value}]}]}` → `ast.literal_eval`.
- Shortcodes já em `fila_vistos` não são reavaliados, exceto os de status `falha` (tentar baixar de novo) e a repescagem.
- **Repescagem** (uma consulta só, com os termos de todos os filmes marcados): `select shortcode, conta, permalink, filme, caption, motivo, postado_distribuidora from fila_vistos where status='pulado' and coalesce(motivo,'') !~* '^(reavaliado|reserva vencida|mesma peça|mesma notícia|repetido)|outra rede|parece de fã' and coalesce(filme,'')||' '||coalesce(caption,'') ~* '(<termos>)' order by postado_distribuidora desc`. `<termos>` = por filme: o nome sem número/subtítulo, o título original e as variações (ex.: `angry ?birds|ilha dos pássaros`), diretor, elenco/dubladores e personagens principais. Termo solto demais (ex.: `red`) traz post de outro filme: conferir pela legenda antes de usar. `caption` vazia ou curta não é motivo pra descartar: abrir o post.
- Contra repetição: feed + `select id, nome, filme, dia, hora, aprovado, postado, arquivado from fila_posts order by id desc limit 80`. Olhar a PEÇA (frame/imagem), não só a legenda.

### Download
- Vídeo/Reels: `yt-dlp -o "<pasta>/<shortcode>.%(ext)s" https://www.instagram.com/p/<shortcode>/` (sem login; `pip install yt-dlp --break-system-packages`). Dá 1080x1920.
- yt-dlp bloqueado ("rate-limit… login page"): pegar o `video_url` no HTML de `/p/<shortcode>/embed/captioned/` (desfazer `\/`) e baixar com curl. Vem 720x1280 (escalar — BOARD-ARTES).
- Imagem e carrossel: `curl -A "Mozilla/5.0" https://www.instagram.com/p/<shortcode>/embed/captioned/` → post único: `<img class="EmbeddedMediaImage" src=...>` (html-unescape); carrossel: cada `display_url\":\"...\"` no JSON (desfazer `\\\/`→`/`, `\\u0025`→`%`, `\\u0026`→`&`; o 1º se repete = capa). A última URL às vezes vem sem quebra de linha: conferir que baixou TODAS as lâminas.
- gallery-dl sem login NÃO funciona. Se o Instagram bloquear o servidor: baixar pelo shell do PC do Rubão numa conversa (plano B).
- **Registro do download (sempre):** baixou → no `fila_vistos` do post, `motivo='via yt-dlp'` / `'via embed'` / `'via PC'` (+ `'(2ª tentativa)'` se veio de `falha`). Não baixou → gravar a linha com `status='falha'` e `motivo='falha <data hora>: <passo> — <erro curto>'` (ex.: `falha 03/12 15:22: yt-dlp login page; embed barrado pela permissão`). Na rodada seguinte, `falha` é tentado de novo: se baixar, vira `baixado` (o motivo novo guarda "antes: <falha>"); se falhar de novo, ACRESCENTA a nova falha no `motivo` (não apaga a anterior). Depois de 3 falhas do mesmo post: para de tentar e avisa na notificação ("<filme>: não baixou 3x, baixar pelo PC").

### Subir no board
1. `lote.json`: `{"lote":"DD-MM","posts":[{"num","nome","filme","tipo":"POST"|"CARROSSEL"|"VIDEO","legenda_celular","legenda_pc","comprimido","capa"?,"files":["/caminho"]}]}`. Lote = data de hoje.
2. `FILA_TOKEN=<FILA_TOKEN> python3 fila_push.py lote.json` — script `claude/fila-de-posts/fila_push.py` do projeto (ler com a ferramenta Projects e salvar como fila_push.py; não precisa do GitHub). Precisa de ffmpeg/ffprobe. O FILA_TOKEN fica no texto das 2 tarefas agendadas e, pras conversas, em `claude/CHAVES-BOARD.md` do projeto (nunca no GitHub nem em outro doc).
3. **Número do post = o MENOR número livre:** `select public.fila_num_livre('<lote>')` (pula os usados por posts no board — pendente/aprovado de qualquer lote — e TODOS os já usados no lote de hoje, inclusive postados). Vários posts na mesma rodada: pegar o livre, e pro próximo pular os que você já reservou nesta rodada. O id fica `<lote>_<num>`.
3a. **Story em VÁRIOS DIAS (série):** no post do `lote.json`, `"dias":["AAAA-MM-DD",…]` + `"nums":[n1,n2,…]` (um número livre por dia, mesma ordem, regra do item 3) + `"hora":"HH:MM"` (opcional). O push sobe UMA cópia dos arquivos por dia (id e pasta próprios), cada uma com o seu dia/hora, e no fim imprime o SQL pra ligar os dias (`serie` + `destino='story'`) — rodar esse SQL logo depois. No board vira UM card de série.
3b. **Peça com versão FEED + STORY (feita por nós):** subir em PAR, com números seguidos — o FEED (com legenda) e logo embaixo o STORY correspondente (sem legenda, `destino='story'`) —, nunca todos os feeds e depois todos os stories. O Rubão aprova os dois juntos.
4. Só posts NOVOS — nunca reenviar id existente (exceto PEDIR AJUSTE, troca e alteração de arte: mesmo lote + num + nome = substitui).
5. Depois, por SQL e só em não aprovados (o push só manda dia/hora no story em vários dias, item 3a): `dia`, `hora` (texto SEMPRE `'HH:MM'`, sem segundos — `'19:00'`, nunca `'19:00:00'`: com segundos o board não acha o horário na tabela e some a % e a cor), `capa_ms`, `aviso`, `destino` fixo quando o formato manda (BOARD-ARTES: feed / story / NULL pro Reels até 60 s); `dur` vai no json do vídeo.
6. Marcar em `fila_vistos`: `baixado` com o post_id (todo post avaliado TEM que ser gravado: filme — escrito IGUAL ao `titulo` da aba FILMES, nunca vazio quando dá pra saber qual é, marcado ou não —, conta, permalink, caption curta, `postado_distribuidora`, `motivo` quando pulado).
7. Arquivo maior que 50 MB: cópia de ~46 MB com `"comprimido": true`.

### Tarefa das artes do PC
- Pasta `D:\AURUM - DSKP` (no device_bash: `$HOME/mnt/AURUM - DSKP`). Olhar as pastas de arte dos filmes do mês (ex.: `<MÊS>\<FILME>\POSTS <FILME>`, com subpasta `Story` de stories datados `[DOWNTOWN]MM-DD_...` — usar só no dia da data). Só filmes marcados na aba FILMES.
- Repetidos "(1)"/"(2)": usar hash. PNG → JPG.
- Mesmas regras de curadoria, horário e repetição deste doc; sobe no board do mesmo jeito (Subir no board). Cópia final em `D:\AURUM - DSKP\<MÊS>\<DD.MM>\FINAIS` (com selo + legendas). Não criar outras pastas.

### Cópia no PC (conversa com o PC ligado)
- `D:\AURUM - DSKP\<MÊS>\<DD.MM>\` com SÓ `BAIXADOS\` (originais, nome legível; só carrossel ganha subpasta `CAR - <FILME>`) e `FINAIS\` (com selo + LEGENDAS + ZIP). Pastas por filme dentro do mês são do Rubão. `D:\AURUM - DSKP\AUTO-POSTAGEM\` fica só com `META_TOKEN.txt` e `META_IDS.txt`. A limpeza do PC é ele que faz.
- device_bash: `$HOME/mnt/AURUM - DSKP`. Arquivo > ~10 MB volta pro PC via SendUserFile + fileUuid no device_commit_files.

## 4. Referência

### `fila_vistos` (nunca baixar o mesmo post duas vezes)
- Colunas: `shortcode` (código do link /p|reel/<shortcode>/, chave), conta, permalink, filme, caption, status, motivo, post_id, `postado_distribuidora`, visto_em, `quero`, `quero_em`, `quero_pedido` (alteração pedida no QUERO ESSA), `quero_anexos` (imagens anexadas nesse pedido).
- Status: **baixado** (virou post — nunca baixar de novo; `motivo` diz por onde baixou) · **falha** (download deu erro; tentado de novo nas próximas rodadas, até 3x — ver Download) · **reserva** (boa, ainda não usada; aparece na aba RESV) · **pulado** (não serve — ver PULADO na seção 1) · **rejeitado** (o Rubão apagou no board sem postar, ou rejeitou na RESV — nunca sugerir de novo).
- Nunca mexer em `quero`/`quero_em`/`quero_pedido`/`quero_anexos` fora do QUERO ESSA.

### Tabela de horários ao vivo
- `select v::jsonb from fila_config where k='horarios'`. Recalculada 1x por dia às 04:17 (Brasília). Nunca chamar a Meta pra montar tabela de horário. Se o recálculo falhar, fica a do dia anterior (`atualizado` mostra a data).
- Conteúdo: últimos 90 dias do @aurum.cinema, sem posts de programação, horário de Brasília. `reels` e `estatico` separados, cada um com `media_alcance`, `media_inter` e `faixas` (h = 9…22): `alcance` e `inter` = × média (1.0 = na média), `n` posts, `pouco` = menos de 5 posts → não confiar e usar a estimativa `est_alcance`/`est_inter` (vizinhos + curva de uso do Instagram no Brasil) como palpite. `noite` (20:30 e 21:30 dos últimos 7 dias) é só referência.
