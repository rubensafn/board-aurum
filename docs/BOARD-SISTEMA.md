<!-- CÓPIA de segurança (04/12/2026). O PRINCIPAL é `claude/BOARD-SISTEMA.md` no projeto AURUM EDITS (claude.ai). Editar sempre lá. -->
# BOARD-SISTEMA — o app board.aurumcinema.com.br

**Pra que serve:** como o app do board funciona e como mexer nele — visual, botões, banco, Edge Function, publicação no Instagram.
**Quem lê:** só quando o Rubão manda mexer no board. As tarefas agendadas NÃO leem este doc. Regras da postagem: `claude/BOARD-VARREDURA.md`. Selo/tamanho/legenda: `claude/BOARD-ARTES.md`.
Código: GitHub `rubensafn/board-aurum` (a Vercel publica de lá). Regras: este doc (projeto).

> **CHECAGEM FIXA:** mexeu em botão, coluna, tabela, RPC ou Edge Function que a varredura usa → atualizar o `claude/BOARD-VARREDURA.md` (e o BOARD-ARTES, se for de selo/tamanho/legenda) NO MESMO TRABALHO, e a cópia no GitHub na mesma hora.

## 1. Regras

### Como trabalhar
- Responder curto, em português, exatamente o que ele perguntou. Pergunta ≠ pedido pra mexer. Se ele mandou parar, para.
- Antes de mudar como algo funciona (agendamento, frequência, banco, varredura, estrutura): explicar o que muda, o risco e o custo, e esperar o OK.
- Antes de afirmar algo sobre o código: conferir no código. Nunca responder de cabeça. Nunca inventar regra, número ou horário — o que não está nos docs do board: perguntar.
- Antes de mexer: `git pull` e conferir a versão no ar da edge (`list_edge_functions` → version). Edge: sempre editar a partir de `supabase/functions/fila-admin/index.ts` do repo e commitar junto do deploy (`verify_jwt: false`, arquivo único `index.ts`).
- Ordem: board primeiro; texto da tarefa da varredura por último; mexer na tarefa só entre rodadas (11:22 · 15:22 · 18:22).
- Pente fino = relatório antes de mexer.
- Mudou onde fica um botão ou como algo funciona: avisar onde estava, pra onde foi e por quê.
- **PENDÊNCIAS do board (`fila_pendencias`):** toda vez que reescrever o HANDOFF-BOARD, atualizar a tabela junto (SQL): `insert` do que entrou (`tipo` 'voce' = esperando o Rubão · 'conferir' = falta conferir), `update … set feita=true, feita_em=now()` do que resolveu. Mesmo conteúdo do HANDOFF, em frases curtas que ele entende; nada de regra.

### Celular E PC — sempre pensar nos dois
- Conferir no CELULAR (393 px, iPhone 14 Pro) E no PC (1366). Celular é prioridade, mas toda mudança é avaliada nos dois: "fica bom no PC? fica bom no celular?".
- Não é copiar igual: tem coisa que é de um só (ex.: o DOCK de arrastar é só do celular; no PC cabe tudo no topo). O que ficar estranho, vazio, esticado ou sem jeito de usar num dos dois → AVISAR com proposta ANTES de fazer.
- **Nada sai do lugar, fica apertado, sobreposto ou cortado.** Prever antes de entregar e já avisar. Falta espaço → propor solução (ex.: menu que expande), nunca espremer.
- **Texto cortado com "…" sem jeito de ler = proibido.** Se não cabe, o elemento expande no lugar (o card pode crescer). Única exceção: o TÍTULO do filme (uma linha com "…", expande no toque).
- **Texto/ícone nunca sai do botão.** Medir no Playwright `scrollWidth <= clientWidth` de todo botão em 360 e 393 antes de entregar.
- **Teste visual SEMPRE com as fontes reais** (Cinzel/Inter do Google Fonts) — sem elas o teste não pega aba encavalada nem card cortado (ver seção 4).
- **Nada nativo:** nunca `<select>` do navegador nem barra de rolagem padrão (ver NÃO DESFAZER).

### Branches e GitHub
- Toda mudança vai pra **dev E main juntas, no MESMO commit** (`git push origin HEAD:dev && git push origin HEAD:main`, com dev e main iguais antes). Só fica só na dev quando ele avisar.
- Push pela sessão: o repo precisa estar nas fontes da sessão (`add_repo` rubensafn/board-aurum, acesso push).
- **Sincronização projeto ↔ GitHub:** o principal das regras é o PROJETO (as tarefas leem daqui; nunca do GitHub). O GitHub (`board-aurum`) é SÓ do board e guarda: o código; cópia de segurança em `docs/` de BOARD-SISTEMA, BOARD-VARREDURA, BOARD-ARTES, dos textos das 2 tarefas e dos scripts do selo; `supabase/banco/` (estrutura do banco do board, sem senha/token/cron_key e NADA das cortesias); `tools/fila_push.py` (= `claude/fila-de-posts/fila_push.py` do projeto, o mesmo arquivo).
- **OBRIGATÓRIO, NA MESMA HORA:** atualizou um desses docs no projeto → atualizar a cópia no GitHub no mesmo momento (dev e main, mesmo commit), ANTES de responder ao Rubão. Mudou o banco → atualizar `supabase/banco/` no mesmo commit. A cópia é igual ao projeto, só com a 1ª linha de aviso "CÓPIA de segurança" e sem tokens/senhas.
- NUNCA vão pro GitHub: HANDOFF-BOARD, índice geral, programação (regular, Áurea, V2) e campanhas de filme.

### Banco (Supabase gdtfwmqbvsqtxtccrydv, plano grátis, MESMO banco do sistema de CORTESIAS)
- Nunca tocar nas tabelas das cortesias. Sempre olhar como está o banco antes de mexer.
- **Nunca** criar consulta periódica (cron de minuto em minuto etc.) — já derrubou board + cortesias uma vez.
- pg_cron hoje: só `fila-limpar` (diário 07:17 UTC = 04:17 Brasília: limpa arquivos + recalcula a tabela de horários) + toques de um disparo por post aprovado (`fila_toque_*`).
- O board consulta `fila_list` a cada 30 s com a aba aberta.
- **Nada no board apaga linha do banco:** lixeira = arquiva + rejeita a peça (`fila_vistos`); POSTADOS → APAGAR TODOS = `fila_arquivar_postados` (só arquiva); RESV → EXCLUIR TODAS = rejeita; MANDAR PRA RESERVA = arquiva o post e a peça volta pra `reserva`.
- Tirar post do board sem a senha: `update fila_posts set arquivado=true, arquivado_em=now()` (os arquivos saem na limpeza).

### O que sobe no board (conversa)
- TUDO que o Rubão aprovar sobe no board (campanhas, artes próprias, vídeos). Exceção: stories que ele posta à mão, e programação/foyer (só sobe se ele pedir na conversa — ex.: o carrossel do feed da programação sobe como um post CARROSSEL em PENDENTES).
- **Stories da programação** (quando ele pedir): um post por dia (mesma `serie`), com os stories na ORDEM que ele disser (`files` na ordem; todos 1080x1920) → card `N · STORIES`, dia + 09:00, sem legenda. Ele aprova e o servidor posta um depois do outro.
- **Postagem manual:** `fila_posts.manual` = o robô NUNCA posta; card mostra "VOCÊ POSTA" e "JÁ POSTEI".
- Como subir: `claude/BOARD-VARREDURA.md` (Subir no board).

### Visual
- **Direção (não mexer sem ele pedir):** ESCURO e minimalista, neon como identidade. Fundo com luz colorida difusa + grão + vinheta. Vidro só em navegação e botões; nunca brilho que corta/vaza; nada de glow branco. Cinzel em títulos/rótulos, Inter no texto. Contorno em degradê (ouro→rosa→roxo→ciano) é da marca. AU branco.
- Topo: AU volta pro topo; aba ativa com marcador que desliza; troca de aba desliza; recarregar mantém a aba. Todos os painéis abrem como pop-up no meio da tela, fundo travado. Confirmações sempre em pop-up no centro (`confirmar(titulo,texto,ok,fn,danger)`), nunca no aviso de baixo.
- **Nada pode ficar cortado** (canto, contorno, brilho/neon, card, pop-up). Conferir 360/393 e PC em print. Página no celular só rola pra cima/baixo.
- **Pop-up no modo app do iPhone:** elemento fixo/pop-up usa `env(safe-area-inset-top/bottom)`. Simular no Playwright com 59 px (topo) e 34 px (baixo).
- **Todo botão/aba colorido segue a MESMA receita de vidro:** cor forte translúcida em degradê + fundo escuro + contorno claro + neon, com **texto/ícone CLARO**. Nunca cor que obriga texto preto.
- **Degradê da ESTRUTURA DO APP (rosa → roxo → ciano, sem dourado):** só em peça de estrutura que não é ação — alça/contorno do DOCK e caixa da grade de horário. Dourado/amarelo: evitar no board.
- **Cores por significado:**
  - **Roxo `#a78bfa` = ação SUA:** APROVAR, + NOVO POST, aba APROVADOS.
  - **Laranja vibrante** (`--hot` `#FF9F1C`; vidro `rgba(255,170,40,.86) → rgba(255,92,0,.6)` sobre `#170a02`, contorno `#FFD1A3`, texto `#fff4e8`) = PENDENTE / HOJE / COPIAR / MICROFONE (em todo campo com voz: + NOVO POST, PEDIR AJUSTE, PEDIR ALTERAÇÃO da RESV; gravando = vermelho pulsando). Número do post dourado `#FFC21A`.
  - **Laranja-avermelhado `#FF6B35` = atenção forte / pede ação sua:** ATRASO, avisos do card ("VOCÊ POSTA", "Só FEED · story à mão"), horário fraco, ⏱ 30·06. Tem que ficar diferente do laranja do PENDENTE e do vermelho de apagar.
  - **Vermelho `#FF3B3B` = apagar / erro.**
  - **Verde `#4ade80` = postado / ok.**
  - **Ciano `#67e8f9` = baixar, ATUALIZAR, RESERVAS, FEED, COMPRIMIDO, MANDAR PRA RESERVA, A FAZER (info).**
  - **Magenta `#FF3FD2` = arte:** PEDIR AJUSTE, etiqueta STORY, box "PRODUTORA — data".
  - **Botões do topo, uma cor viva cada (escolhido pelo Rubão — não mudar):** HORÁRIOS azul `#3b82f6` · FILMES verde-menta `#6ee7b7` · PRODUTORAS magenta-rosa `#f43f5e` · AGENDA roxo vivo `#a855f7` no PC; no celular a AGENDA é o botão redondo ROSA `#ec4899` ao lado do menu. Vidro forte (degradê .9→.62 sobre fundo escuro, contorno claro, neon), texto e ícone BRANCOS com o brilho da cor do botão, no topo do PC e no menu do celular. Ele não quer: verde escuro/esmeralda, ciano (já usado), laranja escuro, amarelo/dourado fosco; quer cor viva e botões vizinhos bem diferentes.
- Abas: PENDENTES laranja vibrante · RESERVAS ciano · APROVADOS violeta · POSTADOS verde.
- **Ícones:** traço claro (lucide, stroke 2), sem preenchimento grande. Testar no tamanho real.
- **Ícone do app:** AU do mesmo tamanho/posição do ícone do Cortesias (~52% da largura), sem brilho interno.
- **Cards:** altura MÍNIMA igual pra todos (276 px celular / 330 px PC) e CRESCEM o quanto precisar — nunca cortar botão/aviso. A prévia da legenda não cresce: 2 linhas no celular / 4 no PC (legenda inteira só no VER LEGENDA). Pílulas (`.meta`) quebram em 2 linhas. Não usar a classe genérica `.on` em botão novo. No máximo 5 botões na fileira.

## 2. NÃO DESFAZER (conferir antes de mexer)
- Aviso de baixo no RODAPÉ (não subir). Arrastar pro LADO (esquerda ou direita) some na hora — nunca voltar pra arrastar pra baixo (no iPhone brigava com o puxar da tela).
- Menu do celular cabe numa linha (botão que expande). Página só rola pra cima/baixo.
- Card nunca corta conteúdo (cresce inteiro, botões sempre dentro); prévia da legenda curta; no máximo 5 botões na fileira; MANDAR PRA RESERVA fica no pop-up da lixeira (decisão do Rubão — não mudar); texto/ícone nunca sai do botão (TENTAR DE NOVO/MUDAR HORÁRIO 9 px, sem ícone < 375 px).
- Nada dentro dos pop-ups encolhe quando o conteúdo cresce: o pop-up rola.
- Pop-ups respeitam a barra do iPhone no modo app (`env(safe-area-inset-*)`). Neon dos botões do card não é cortado (`.row .info{overflow:visible}`).
- Erro "NÃO POSTOU" com LER/FECHAR que expande o card. Data da PRODUTORA visível no celular (box magenta).
- Puxar pra atualizar (bolinha ciano). Ícone do app = AU do tamanho do Cortesias, sem brilho interno.
- Cores por significado e receita de vidro com texto claro — nunca amarelo com texto preto.
- Fundo vai até o fim da tela no modo app (`.bg` passa da barra do iPhone) — nunca faixa preta embaixo; o fim da página é o fim do último card (`main.wrap` 14 px + barra do iPhone).
- Horário sempre 24 h com máscara HH:MM; EDITAR do aprovado sem voltar pra pendente.
- Vídeo +60 s = só FEED + "Só FEED · story à mão", sem corte automático.
- **A GRADE de horário é uma CAIXA própria** (fundo LILÁS ESCURO, diferente do pop-up + contorno no degradê da ESTRUTURA DO APP rosa → roxo → ciano feito no PRÓPRIO elemento (border-box — nunca ::before, que rolava junto e sumia no fim) + sombra interna em cima/embaixo, rótulo "↕ ROLA NA CAIXA"): dentro rola a grade, fora da caixa rola o pop-up — nunca voltar pra grade sem caixa.
- **Horário = GRADE 09:00–22:00 de 30 em 30:** tocar só MARCA e mostra o alcance embaixo; grava no ✓ fixo do pé do pop-up (card e editar aprovado iguais). Nunca voltar pros botões que gravavam no toque nem pro "USAR".
- **Pop-up de HORÁRIO e EDITAR do aprovado:** ✕ (descarta, vermelho) e ✓ (salva, verde) FIXOS no pé do box, sem texto; só o conteúdo rola; TAMBÉM tem o ✕ no topo (descarta e sai, igual ao do pé) e a ‹ quando veio da AGENDA; sem USAR/SALVAR ALTERAÇÕES dentro. OUTRO HORÁRIO continua (o ✓ grava o que estiver no campo; tocar na grade preenche o campo).
- **Vermelho único:** TODO botão de apagar/sair/rejeitar (SAIR do menu, EXCLUIR TODAS, APAGAR TODOS, lixeira, confirmar) usa o vermelho da lixeira do card (`#FF3B3B`, camada v71 no fim do CSS). Botão vermelho novo entra nessa lista.
- **Pílula de horário do card:** SEMPRE numa linha só, na linha dela, cresce pra direita. Linha 1 = DIA + FORMATO; linha 2 = HORÁRIO sozinho (ao lado do dia não cabe quando tem aviso) — nunca quebra o texto. % do horário com ESCALA DE CORES (pílula inteira na cor): verde ≥ +15% · turquesa +5 a +15% · azul na média (−10 a +5%) · laranja −10 a −25% · vermelho abaixo de −25%. Estimativa = contorno TRACEJADO + "EST" lilás. Story não leva %.
- **Aviso de horário perto de outro post:** `⏱ 30 ·06` / `⏱ 00 ·06` (00 = mesmo horário), com o número do outro post numa pílula laranja; tocar leva até o post (troca de aba se precisar) e pisca roxo. Por isso o **número do post nunca repete** entre posts ativos. O número é o MENOR LIVRE (`fila_num_livre(lote)`, usado por `fila_novo_post` / `fila_novo_link` e pela varredura): pula os ativos e os já usados no lote do dia; fica sempre baixo. POSTADO mostra no lugar do número a DATA em que postou (`dd/mm`, card e AGENDA).
- **Pílula de FORMATO** em neon (no lugar do FEED/STORY): ESTÁTICO · REELS · `N · CARROSSEL` · STORY · `N · STORIES`. Reels 9:16 até 60 s = pílula em 2 partes **`REELS | ✓ STORY`** por padrão (o aprovar grava `feed_story`); tocar liga/desliga o Story e a palavra STORY NUNCA some: desligado = `REELS | ✕ STORY` (STORY apagado e riscado, divisória tracejada) + aviso embaixo ("Story DESLIGADO · esse Reels sai só no feed" / "Story LIGADO · sai no feed e no Story"). Igual no celular e no PC. Reels +60 s = REELS (só feed). FEED+STORY não volta pra só STORY.
- **Título do filme:** UMA linha com "…" (nunca 2 linhas); tocar expande ali mesmo, sem cara de botão.
- **DOCK do celular — UM SHAPE SÓ:** box + alça MEIA-LUA (meia elipse, 24×46 px) + curvas CÔNCAVAS ligando a alça à lateral do box (as côncavas TÊM que ficar). Desenho no JS (`linha()`), fundo `.dock-bg` recortado pelo desenho inteiro, POR BAIXO dos botões. Recheio = VIDRO LIMPO (o mais perto de LIQUID GLASS que o iPhone mostra): quase sem desfoque (3 px) + saturação/brilho, véu branco bem leve, brilho forte em cima à esquerda e leve arco-íris na borda — os cards aparecem quase nítidos atrás; nunca painel leitoso nem shape colorido; seta da alça BRANCA com brilho. (Liquid glass de verdade = distorção por filtro SVG no `backdrop-filter`: só Chromium; no iPhone todo navegador é WebKit e ignora — não usar.) botões: + NOVO em vidro ROSA → ROXO (`#ec4899` → `#a855f7`) com ícone BRANCO e neon na cor do botão (nunca ícone colorido), 📅 filtro em vidro CIANO com ícone branco; botões CENTRADOS no box (padding 13 esq. / 11 dir., o box encosta na borda); contorno no degradê da ESTRUTURA DO APP (rosa `#f472b6` → roxo `#c084fc` → ciano `#67e8f9`, svg `#dkgrad`) com neon — nunca roxo chapado, nunca recheio separado na alça.
  - **GAVETA:** box grudado na BORDA DIREITA da tela (cantos da direita retos, da esquerda redondos), alça meia-lua no MEIO da altura do box, encaixada por curvas CÔNCAVAS em cima e embaixo — parece que puxa e recolhe uma gaveta. Aberto, tem SOMBRA escura larga atrás (`.dock-sh`, svg com o mesmo desenho, borrado) pra separar dos cards. Nunca voltar a alça pra baixo do box nem o box solto do canto.
  - Posição: alça a ~60% da altura da tela (`bottom: calc(40vh - 57px)` = centro da alça no mesmo lugar de antes), na zona do polegar.
  - Destaque: meia-lua mais clara (magenta claro → lilás), contorno branco-lilás 1,9 px com neon lilás + magenta + roxo, brilho do contorno PULSANDO devagar (3 s, só opacidade), seta branca maior com brilho, SEMPRE no centro da meia-lua (medido no Playwright).
  - Box SEMPRE do mesmo tamanho (min-height 113 px) e com 📅 + NOVO nas 4 abas. O + NUNCA sai do shape (`html body #dock #dockBox #fabNovo`; testar com a barra do iPhone simulada, 34 px, nas 4 abas).
  - SÓ ARRASTAR (toque não abre). Abre/fecha fluido (desliza + fade, sem mola). Fecha ao rolar ou usar uma bolinha. Filtro de dia ligado = número na alça. Não voltar bolinhas fixas, sem espiadinha, sem pulinho, sem mola, alça nunca dourada.
- **PC — barra do topo:** SELECIONAR = pílula toda redonda, vidro ciano (38 px), com a borda direita NA MESMA LINHA da borda direita da barra do topo (medir: `#selPc` right = `.top .bar` right). Tudo abaixo da barra do topo respeita o começo e o fim dela. Abas encostadas no AU (sem vão); botões do topo à direita. Entre 760 e 1199 px os botões do topo viram só ícone redondo (38 px, nome no `title`). Medido em 800/1024/1366: nada sai da barra.
- **NADA NATIVO:** nunca `<select>` do navegador (menu feio do Windows) nem barra de rolagem padrão. Escolha de opções = lista própria que abre NO LUGAR (seta ciano, opção marcada com ✓). Barra de rolagem da marca (6 px, lilás → ciano, `.sh-body` e página), sempre DENTRO do shape do pop-up (trilho com 18 px de folga em cima/embaixo).
- **✕ e ‹ SEMPRE VISÍVEIS (todo pop-up, celular e PC):** ✕ de fechar = bolinha 36 px de vidro VERMELHO (receita da lixeira, contorno claro, neon, ícone branco grosso) — vale também pro ✕ da barra de SELECIONAR. ‹ de voltar = bolinha 36 px de vidro LARANJA vibrante (o do PENDENTE; vermelho fecha tudo, laranja volta um passo). Nunca amarelo. ✕ e ‹ em TODO pop-up, inclusive HORÁRIO/EDITAR. Nunca voltar pro botão transparente cinza. Pop-up aberto pela AGENDA (EDITAR horário, ver mídia) ganha a ‹ no topo, que volta pra onde estava.
- **ARRASTAR PRA VOLTAR:** em todo pop-up que tem voltar (‹, ou o EDITAR que abriu pela AGENDA), arrastar da esquerda pra direita volta, igual ao iPhone. Começa a 16 px da borda (a borda é do iOS) até 45% da largura; NÃO pega os 150 px de baixo (zona do aviso, que some arrastando pro lado); não pega lista que rola pro lado nem campo de texto. O pop-up acompanha o dedo; soltou antes de ~110 px, volta pro lugar.
- Sem zoom no iPhone (viewport sem zoom + `touch-action` + bloqueio da pinça). Não tirar.
- **SELECIONAR VÁRIOS (PEND e APROV):** segurar um card (~0,5 s) entra no modo seleção (PC: botão ciano SELECIONAR no fim da barra dos dias); tocar no card da SÉRIE marca/desmarca TODOS os dias dela (em parte mostra `1/7`); segurar o card da série entra com a série inteira. Barra fixa embaixo: ✕ · contador · APROVAR (PEND) ou DESAPROVAR (APROV) · lixeira (REJEITAR, com confirmação). Aprovar em lote pula quem está sem dia/horário, A FAZER ou com horário passado/menos de 5 min, e diz quais ficaram de fora.
- **STORIES RECORRENTES (série):** no + NOVO POST, destino STORY permite marcar VÁRIOS dias (até 8). Sobe UM card por dia, cada um com a SUA cópia dos arquivos (a limpeza de um não apaga o outro), ligados pela coluna `serie`. Em TODOS a série aparece como UM card (`N×`, formato, `dd/mm → dd/mm · N DIAS`, horário).
  - Card da série: fileira de pílulas por dia com o status (laranja pendente · roxo aprovado · verde postado · vermelho erro); APROVAR OS N DIAS (roxo, confirmação; mesma regra do aprovar em lote) — no APROV vira DESAPROVAR OS N DIAS; no pé VER DIAS (ciano) + EDITAR (lápis) + lixeira que rejeita a série inteira. Botões no pé (sem meio vazio).
  - ÁLBUM: contorno NEON em degradê SEMPRE; fechado mostra 2 folhas empilhadas atrás; aberto = CASCATA de cartas (cada dia com contorno inteiro, nunca a linha só na esquerda, encaixado ~16 px ATRÁS do de cima). VER DIAS = saem da pilha em cascata; FECHAR = voltam (animação só no toque, não repete no recarregar de 30 s). PC: VER DIAS abre um POP-UP largo com os dias em 2 colunas (pílulas com horário `01/12 · 09:00`) — nunca expande na lista.
  - EDITAR: pop-up com a grade de horário (✕/✓ no pé) que muda o horário de TODOS os dias + chips de 14 dias pra pôr/tirar dia. Dia novo = cópia dos arquivos (o celular baixa e sobe de novo, `fila_novo_post` + `fila_set_serie`), entra PENDENTE; dia tirado = rejeitado (`fila_apagar`, com confirmação). Contorno do selecionado (grade e chips) fica NO botão (`position:relative`).
- **RESV — QUERO ESSA com pedido de alteração:** QUERO ESSA continua 1 toque. Fileira de baixo do card da RESV = Instagram (ciano) · PEDIR ALTERAÇÃO (paleta magenta cheia, igual ao PEDIR AJUSTE do PENDENTES, SEMPRE visível) · lixeira. A paleta abre o pop-up "O QUE MUDAR NA PEÇA?" (texto ou microfone) → salvar grava o pedido e JÁ MARCA o QUERO ESSA. O pedido aparece no card num box magenta (toque = editar); TIRAR PEDIDO limpa; desmarcar o QUERO também limpa.
- **PEDIR AJUSTE (PENDENTES)** tem microfone no campo, igual ao + NOVO POST.
- Troca de aba rápida (animação 90 + 200 ms). PEND/APROV/POST NÃO consultam o banco ao trocar (a lista já está no celular); só RESV busca. RESV tem filtro por dia = data em que a PRODUTORA postou (`postado_distribuidora`, conta local).

## 3. O que existe hoje (no ar)
- `index.html` — board inteiro (HTML/CSS/JS num arquivo). Camadas de CSS por versão no fim do `<style>`.
- `manifest.webmanifest` + `icons/` — modo app no celular ("Board AU", sem service worker).
- **Abas:** PENDENTES · RESERVAS · APROVADOS · POSTADOS (celular: PND · RSV · APR · PST — cada aba com a largura do conteúdo, número de 3 dígitos 1 px menor; nunca encosta na borda).
- **Topo no PC:** HORÁRIOS, FILMES, PRODUTORAS, AGENDA, + NOVO POST, SAIR. **Topo no celular:** AU + abas + botão AGENDA (redondo, rosa) + botão do menu (grade/X, ciano) que abre, animado pra baixo, HORÁRIOS · FILMES · PRODUTORAS · PENDÊNCIAS · SAIR (fundo escurece; toque fora fecha). + NOVO POST e calendário no celular ficam no DOCK.
- **Card:** capa + número + filme + box PRODUTORA (data em que a distribuidora postou, quando veio da varredura) + DIA + FORMATO + HORÁRIO + status do Instagram + avisos + prévia da legenda + APROVAR + copiar / baixar / PEDIR AJUSTE / postado / lixeira (no máximo 5 botões). Lixeira de pendente que veio da varredura abre pop-up: RESERVA · CANCELAR · REJEITAR. Post com vários arquivos todos em pé (9:16) = STORIES EM SEQUÊNCIA (`N · STORIES`).
- **Horários:** GRADE rolável 09:00–22:00 de 30 em 30 (4 por linha), cada um com alcance × média (verde acima, vermelho abaixo, contorno verde = os melhores). Hora com menos de 5 posts mostra a ESTIMATIVA ("EST"). Tocar só marca: o painel mostra alcance, interações e quantos posts; ‹ 30 MIN / 30 MIN › anda meia hora; o ✓ grava. OUTRO HORÁRIO (digitar) pra minuto quebrado. A mesma grade está no + NOVO POST. Dados: tabela ao vivo (`fila_config.horarios`, RPC `fila_horarios`; sem ela, a fixa `HDADOS`). Pop-up HORÁRIOS no topo: Reels, Estático e noite (7 dias).
- **+ NOVO POST:**
  - Campo FILME: filmes da aba FILMES + OUTRO + **SEM FILME** (grava `filme='SEM FILME'` — conteúdo do AURUM que não é de filme; legenda e selo dourado pelo BOARD-ARTES).
  - ARTE PRONTA: arquivo próprio, filme, onde posta, legenda ou GERAR LEGENDA, dia/hora, selo AU ✓/✗ → PENDENTES. Vários arquivos ganham número e setas ‹ › pra mudar a ORDEM; vários em pé = STORIES EM SEQUÊNCIA (aviso magenta).
  - LINK DO INSTAGRAM: link do post + O QUE QUERO (texto ou microfone — reconhecimento de voz do navegador, pt-BR; sem suporte, usa o do teclado) + SEGUIR NOSSO PADRÃO (vem marcado) + filme + onde posta (opcional) + legenda/GERAR + dia/hora → card A FAZER em PENDENTES. A próxima varredura faz. Não dá pra aprovar enquanto A FAZER (trava no banco).
- **AGENDA (visão geral):** botão AGENDA (roxo vivo `#a855f7`, mesma receita de vidro dos botões do topo) — PC: no topo antes do + NOVO POST. Celular: FORA do menu, redondo 38 px ao lado ESQUERDO do botão do menu, vidro ROSA `#ec4899` (contorno `#fbcfe8`, neon rosa), ícone LISTA + RELÓGIO (nunca calendário — o 📅 é o filtro do DOCK). Medido em 360/393: cabe na barra sem apertar as abas. Abre pop-up com os posts por dia e horário (09:00–22:00 de 30 em 30; vazio = "livre").
  - Pílula do post: fundo NEUTRO escuro; o STATUS vem num degradê na ponta esquerda + barrinha + palavra colorida (laranja pendente · roxo aprovado · verde postado · vermelho erro). Miniatura da capa + número dourado + filme ABREVIADO (parte antes do ":"; passou de 14 letras, as palavras seguintes viram inicial — ex.: O NASCIMENTO D. C.; nunca quebra no meio da palavra) + formato. Horário na linha de baixo = a MESMA pílula de horário do card (escala de cores do engajamento, % e EST, ⏱ de post perto).
  - Tocar no HORÁRIO = abre direto o pop-up de DIA + HORÁRIO (o EDITAR, ✕/✓ no pé), pendente ou aprovado; ao fechar volta pra AGENDA no mesmo dia e na mesma rolagem. Postado/A FAZER/postando = horário travado (avisa embaixo).
  - Tocar no RESTO do post = pop-up de DETALHES: capa (toque = ver o post/vídeo), status, formato, dia, horário (clicável), MUDAR DIA E HORÁRIO, data da PRODUTORA, aviso, LEGENDA inteira, COPIAR LEGENDA e IR PRO CARD. ‹ ou ✕ voltam pra AGENDA.
  - **A AGENDA NUNCA FECHA E REABRE:** tocar no post ou no horário deixa a AGENDA NO FUNDO (cópia escurecida e um pouco menor, `#sheetUnder`) e o pop-up abre POR CIMA (o box só troca o conteúdo, com um zoom curto). Voltar (‹, ✕, ✓, toque fora, arrastar) troca de novo sem fechar. Fechar a AGENDA tira o fundo junto. O recarregar de 30 s atualiza o fundo também.
  - Celular: fileira de dias (bolinhas de contagem por status) + linha do tempo do dia. O 1º chip da fileira é **TODOS** (com o total): mostra todos os dias juntos, um bloco por dia (cabeçalho HOJE/dia + contagem por status) só com os posts, em ordem de horário; pílula compacta (capa 26 px) e o HORÁRIO sempre visível à direita. PC: semana em 7 colunas, atrasados e sem dia em cima. Usa a lista já carregada (nenhuma consulta nova).
- **PENDÊNCIAS (só leitura):** celular = item laranja vibrante no menu (entre PRODUTORAS e SAIR); PC = bolinha laranja 38 px (só ícone, `title`) na barra dos dias, antes do SELECIONAR (no topo não cabia). Pop-up: ESPERANDO VOCÊ (laranja) · FALTA CONFERIR (ciano) · FEITAS (7 dias, apagadas e riscadas); vazio = "NADA EM ANDAMENTO". RPC `fila_pendencias_list` só ao abrir (sem consulta periódica). Quem escreve é o Claude (ver Como trabalhar).
- **Botão PRODUTORAS (`fila_contas`):** contas do Instagram que a varredura busca (o que a varredura faz com elas: BOARD-VARREDURA, Contas varridas). PC: botão no topo, ao lado de FILMES. Celular: no menu, entre FILMES e SAIR.
  - Pop-up: campo (@, link do perfil ou só o nome) + escolha "Produtora / geral" ou "Só do filme X" (filmes marcados) + ADICIONAR. @ ou link → o board confere na hora (edge `conta_check`, 1 chamada na Meta) e mostra ok/erro. Só o nome → "A PRÓXIMA VARREDURA VAI ACHAR O @".
  - Enquanto digita: embaixo do campo aparecem (1) a conferência AO VIVO do @ — pausa de 0,7 s → edge `conta_preview` (1 chamada grátis na Meta, não grava): card verde com foto, nome e nº de posts (toque = adiciona) ou aviso laranja "não achei"; (2) sugestões das contas que a varredura já viu (`fila_contas_conhecidas`) e as que já estão na lista. A API da Meta NÃO busca por nome: só confere @ exato.
  - Seções: PRECISA DE VOCÊ (magenta: @ achado pela varredura com NÃO É / É ESSA, e contas com erro) · PRODUTORAS · NOTÍCIAS · CONTAS DE FILME.
  - **NOTÍCIAS:** na escolha de baixo do campo tem "Notícias (lê o post e a gente faz a nossa arte)" → grava `fila_contas.tipo='noticia'` (RPC `fila_conta_set_tipo`). A conta aparece na seção NOTÍCIAS com "NOTÍCIA · A GENTE FAZ A NOSSA ARTE" em amarelo. O que a varredura faz com ela: BOARD-VARREDURA (Contas de NOTÍCIAS). Chave liga/desliga (salva na hora). ✕ tira da lista (com confirmação) — as 7 de base não têm ✕, só desligam. Conta de filme desmarcado mostra "FILME DESMARCADO, NÃO VARRE".
  - Só consulta o banco quando abre o pop-up.
- **Aba FILMES (`fila_filmes`):** filme do site com SESSÃO (`/api/programacao`: em cartaz OU pré-venda) entra MARCADO. Só lançamento (`/api/upcoming`, sem sessão) entra DESMARCADO. Desmarcado que ganha sessão e nunca foi mexido (`mexido=false`) marca sozinho. O que o Rubão marcou/desmarcou (`mexido=true`) NUNCA muda por causa do site.
- **Avisos de baixo:** no rodapé (18–20 px acima da barra do iPhone), pílula grande com contorno e brilho na cor do significado (verde ok, vermelho erro, laranja atenção), barrinha de tempo; 3,5 s (DESFAZER 6 s, erro 5 s).
- **VERSÕES (`fila_posts.opcoes` jsonb + `opcao` int):** post com várias versões da arte mostra no card a caixa magenta "ESCOLHE A VERSÃO" com as miniaturas; tocar troca `arquivos` pela versão (RPC `fila_escolher_opcao`, otimista). Aprovado não troca (avisa pra desaprovar). Cada miniatura tem um botão ⤢ SEPARADO (tocar nele só amplia, nunca escolhe) que abre a versão em TELA CHEIA, fundo opaco, com ✕ FECHAR e USAR ESSA. ⤢ pequeno (22 px). Segurar a miniatura = menu normal do iPhone (permitido) e NUNCA entra no SELECIONAR VÁRIOS (toque dentro da caixa ESCOLHE A VERSÃO não conta como segurar o card). Nunca usar a classe `.on` em elemento novo (ela desenha o contorno colorido — foi o que bugou o fundo). Usado no molde NOTÍCIA.
- **Abrir post do Instagram (RESV e NO INSTAGRAM):** no modo app do iPhone abre direto o app do Instagram (`instagram://media?id=` calculado do código do link) — `window.open` deixava tela em branco ao voltar. No navegador normal: nova aba.

### Edge Function `supabase/functions/fila-admin/index.ts`
- Ações: sign / upsert / varrer / feed / set_meta (token) · publicar (cron_key) · delete / cleanup / upload_sign / filmes / reservas / conta_check / conta_preview (senha).
- `varrer` aceita até 40 contas. `cleanup` com cron_key também recalcula `fila_config.horarios` (90 dias, sem programação; nunca com a senha do board).
- Stories em sequência pelo `ig_seq`, um por vez, esperando cada um ficar pronto; erro para ali com "parou no story X de N" e TENTAR DE NOVO continua do mesmo.
- Capa do Reels por `cover_url` quando o arquivo tem `capa`; senão `thumb_offset` do `capa_ms`.

### Tabelas, RPCs e gatilhos
- Tabelas: `fila_contas` (+ `tipo` produtora | noticia), `fila_posts` (+ `serie`, `ig_seq`, `selo_pendente`, `manual`, `ajuste_pedido`, `ajuste_em`, `ajuste_resposta`, `a_fazer`, `link_origem`, `pedido_arte`, `seguir_padrao`, `hora`, `aprovado`, `aprovado_em`, `ig_status` (null | criando | publicado | erro), `ig_container`, `ig_media_id`, `ig_permalink`, `ig_erro`, `ig_tentativas`, `destino` (feed | story | feed_story | null), `aviso`, `capa_ms`, `ig_story_*`, `arquivado`, `arquivos_apagados`), `fila_filmes` (+ `mexido`), `fila_config`, `fila_pendencias` (texto, tipo voce|conferir, feita, feita_em), `fila_vistos` (+ `quero`, `quero_em`, `quero_pedido`, `postado_distribuidora`).
- RPCs (senha): `fila_escolher_opcao`, `fila_contas_list`, `fila_conta_add`, `fila_conta_set_tipo`, `fila_conta_set`, `fila_conta_del`, `fila_conta_confirmar`, `fila_contas_conhecidas`, `fila_list` (traz `postado_distribuidora` e `tem_peca` do `fila_vistos`), `fila_set_*` (`fila_set_hora`, `fila_set_dia` — não deixam aprovado sem dia/hora; `fila_set_destino`; `fila_set_aprovado` — exige dia, hora e destino), `fila_novo_post`, `fila_novo_link`, `fila_mandar_reserva`, `fila_horarios`, `fila_filmes_list`, `fila_filme_set/add/del`, `fila_reservas_list`, `fila_reserva_quero` (desmarcar limpa o `quero_pedido`), `fila_reserva_pedido` (grava o pedido e marca QUERO), `fila_reserva_rejeitar`, `fila_reservas_excluir_todas`, `fila_apagar`, `fila_set_legenda`, `fila_pedir_legenda`, `fila_pedir_ajuste`, `fila_set_serie`, `fila_arquivar_postados`, `fila_num_livre` (interna, sem senha exposta), `fila_pendencias_list`. `fila_vencidos()` só service_role.
- Gatilhos: `fila_posts_agenda`, `fila_posts_nao_apaga` (a lixeira ARQUIVA: `arquivado=true`, `arquivos_apagados=true`; post apagado sem ter sido postado marca o `fila_vistos` como `rejeitado`, motivo "rejeitado no board"), `fila_posts_trava_afazer`.
- Estrutura de `arquivos`: lista de `{path, url, poster, w, h, nome, kind, dur?}`. Bucket público `fila-posts` (máx. 50 MB por arquivo). Caminho FIXO `<DD-MM>/<DD-MM>_<num>/<arquivo>` (o fila_push sobrescreve: mesmo post, sem arquivo sobrando); + NOVO POST em `manual/`. Limites do grátis: 1 GB, ~5 GB/mês de tráfego.

### Publicação automática no Instagram
- Ao aprovar, o banco agenda 3 toques só daquele post (15 min antes, na hora, +2 min) → `fila-admin` ação `publicar` (cron_key): cria o container (REELS com share_to_feed + thumb_offset ou cover_url; imagem; carrossel até 10; STORIES) e publica quando FINISHED. Não existe consulta periódica.
- `feed_story` → posta no feed e, logo depois, o mesmo arquivo como Story (`ig_story_status`, `ig_story_id`). `story` → só Story.
- Erro → "ERRO AO POSTAR" / "TENTAR DE NOVO" no board.
- Post NÃO aprovado nunca sai, mesmo com horário vencido. Aprovar com horário já passado (ou a menos de 5 min): o board avisa e só aprova se ele tocar em POSTAR AGORA.
- Legenda publicada: `legenda_pc`.

### Limpeza do armazenamento
- Arquivos de post POSTADO saem do storage depois de **3 dias** (`DIAS_LIMPEZA = 3` no `fila-admin`). A linha fica (`arquivos_apagados=true`).
- Roda sozinha no job `fila-limpar` (04:17 Brasília). Também roda quando o board abre (com a senha — aí só limpa, nunca chama a Meta).
- Post apagado/rejeitado no board: arquivos saem NA HORA (ação `delete`).

## 4. Como fazer

### Testar visual sem a senha
- Playwright com dados falsos: `add_init_script` com `localStorage fila_sess = {pin:'x', exp: agora+1h}` e `fila_view`; interceptar `*supabase.co/**` — RPCs devolvem listas, `fila_horarios` devolve o json da tabela, a edge devolve `{}` (ou `{reservas:[…]}`).
- Fontes reais: passar o proxy da sessão (`proxy={'server': HTTPS_PROXY}`, `--ignore-certificate-errors`) e esperar `document.fonts.ready`.
- Print 360/393 (`is_mobile`, `has_touch`) e 1280/1366 com `device_scale_factor=2`; simular barra do iPhone (59 px topo / 34 px baixo).
- Auditoria: `scrollWidth>clientWidth` em todo `button/[data-act]`, rolagem lateral, abas do topo (filho fora da aba, aba encostando na vizinha), botões fora da barra do topo, card cortando conteúdo.

## 5. Referência
- Board: **https://board.aurumcinema.com.br** (Vercel, deploy automático do GitHub). Pede senha; sessão de 8 horas. A senha o Rubão tem (não guardar aqui). Trocar: `update public.fila_config set v = extensions.crypt('<nova>', extensions.gen_salt('bf')) where k='pin_hash'`.
- **API da Meta:** app AURUM POSTAGEM (ID 3431092340432303), portfólio AURUM Cinema (business_id 1602586997592492), modo desenvolvimento (cuidado: existem portfólios "CineX" e "Cinex - Geral"). Usuário do sistema AURUM POSTAGEM BOT (ID 61596417217078) com Conteúdo + Insights na Página e no IG. Token NUNCA EXPIRA; limite 100 publicações/24h; fica no servidor em `fila_config` (meta_token, meta_ig_user), gravado pelo PC via `set_meta` (cópia no PC em `AUTO-POSTAGEM\META_TOKEN.txt`); nunca passa pelo chat. IDs: Página 1089344114255522 · IG user 17841457591465631. Perdeu o token: Business Settings → Usuários do sistema → AURUM POSTAGEM BOT → Gerar token → app AURUM POSTAGEM → Nunca → mesmas permissões; depois `set_meta`.
- **Plano (ainda não pedido):** oferecer o board pra outros clientes — logo e cores num bloco "TEMA DO CLIENTE" no CSS (+ constante AU); ícone/manifest também são do cliente. Ideia guardada: link sem senha pro cliente só ver/aprovar.
