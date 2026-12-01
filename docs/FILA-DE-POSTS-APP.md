<!-- CÓPIA de segurança — o PRINCIPAL é o doc claude/FILA-DE-POSTS-APP.md do projeto AURUM EDITS (claude.ai). Editar lá, não aqui. -->
# BOARD AURUM (board.aurumcinema.com.br) — ESTADO + REGRAS (LUGAR ÚNICO)

**ESTE DOC (projeto AURUM EDITS) É O LUGAR PRINCIPAL DAS REGRAS E DO ESTADO DO BOARD.** Regras da varredura/postagem: `claude/AUTO-POSTAGEM-AURUM.md`. Toda conversa nova lê os dois antes de mexer. Toda mudança termina atualizando AQUI. O CÓDIGO (index.html, edge function, tools) tem o principal no GitHub `rubensafn/board-aurum` (a Vercel publica de lá). O GitHub guarda também uma CÓPIA de segurança dos docs em `docs/` (ver Sincronização).

Atualizado em: 01/12/2026, 15h40 — board **v90**, edge `fila-admin` **v22**.

## 1. Regras do Rubão (não quebrar)

**Como trabalhar**
- Responder curto, em português, exatamente o que ele perguntou. Pergunta ≠ pedido pra mexer. Se ele mandou parar, para.
- Antes de mudar como algo funciona (agendamento, frequência, banco, varredura, estrutura): explicar o que muda, o risco e o custo, esperar o OK.
- Antes de afirmar algo sobre o código: conferir no código. Nunca responder de cabeça.
- **NUNCA inventar regra, número ou horário.** O que não está documentado AQUI ou no AUTO-POSTAGEM: PERGUNTAR. Regra nova entra no doc certo NA HORA.
- Antes de mexer: `git pull` e conferir a versão no ar da edge (`list_edge_functions` → version). Edge: sempre editar a partir de `supabase/functions/fila-admin/index.ts` do repo e commitar junto do deploy (`verify_jwt: false`, arquivo único `index.ts`).
- Ordem: board primeiro; texto da varredura por último; mexer na tarefa só entre rodadas (11:22 · 15:22 · 18:22).
- Pente fino = relatório antes de mexer. Confirmações sempre em pop-up no centro (`confirmar(titulo,texto,ok,fn,danger)`), nunca no aviso de baixo.
- Conferir no CELULAR (393 px, iPhone 14 Pro) **E no PC (1366) — SEMPRE PENSAR NOS DOIS (Rubão 30/11).** Celular é prioridade, mas toda mudança é avaliada nos dois: "isso fica bom no PC? fica bom no celular?". Não é copiar igual — tem coisa que é de um só e é normal (ex.: o DOCK de arrastar é só do celular; no PC cabe tudo no topo, NOVO POST e a barra dos dias). O que ficar estranho/vazio/esticado/sem jeito de usar num dos dois → AVISAR com uma proposta ANTES de fazer (ex.: seleção só por toque não existia no PC → botão SELECIONAR; VER DIAS esticado no PC → pop-up). Classes como `.fname` ficam escondidas no celular.
- **Texto cortado com "…" sem jeito de ler = proibido.** Se não cabe, o elemento expande no lugar (o card pode crescer). Única exceção: o TÍTULO do filme fica numa linha com "…" e expande no toque (v78).
- **Texto/ícone nunca sai do botão.** Medir no Playwright `scrollWidth <= clientWidth` de todo botão em 360 e 393 antes de entregar.
- **NADA sai do lugar, fica apertado, sobreposto ou cortado (Rubão 25/11 — regra pra tudo).** Antes de entregar, PREVER e já avisar. Falta espaço → propor solução (ex.: menu que expande), nunca espremer. Erro de 25/11: v64/v65 puseram HORÁRIOS no topo e o 6º botão no card → abas do topo encavaladas e card do Rocky cortado no iPhone real; o teste não pegou porque rodou SEM as fontes reais.
- **Teste visual SEMPRE com as fontes reais** (Cinzel/Inter do Google Fonts): no Playwright passar o proxy da sessão (`proxy={'server': HTTPS_PROXY}`, `--ignore-certificate-errors`) e esperar `document.fonts.ready`. Auditar também: abas do topo (filho fora da aba, aba encostando na vizinha), botões fora da barra do topo, card cortando conteúdo.

**Tarefas agendadas (decidido 21/11, confirmado 25/11): SEMPRE SEPARADAS**
- Varredura das distribuidoras = NUVEM (3x/dia). Nunca "exigir este computador".
- Artes do PC (Farofeiros etc.) = tarefa MANUAL separada, sem horário (só roda quando o Rubão manda). Juntar as duas NÃO funciona (PC desligado = perde a rodada inteira).

**Branches**
- Toda mudança vai pra **dev E main juntas, no MESMO commit** (`git push origin HEAD:dev && git push origin HEAD:main`, com dev e main iguais antes). Só fica só na dev quando ele avisar.
- Push pela sessão: o repo precisa estar nas fontes da sessão (`add_repo` rubensafn/board-aurum, acesso push).

**Sincronização projeto ↔ GitHub (Rubão, 26/11)**
- PRINCIPAL: docs/regras = PROJETO (a varredura lê daqui); código = GitHub.
- O GitHub (`board-aurum`) é SÓ DO BOARD: guarda cópia de segurança de `docs/` (docs do board/varredura/tamanhos/selo + textos das tarefas + scripts do selo), `supabase/banco/` (estrutura do banco do board, sem senha/token/cron_key e NADA das cortesias), `tools/fila_push.py` (= `claude/fila-de-posts/fila_push.py` do projeto, o mesmo arquivo). Índice geral, programação (regular, Áurea, V2) e campanhas de filme NUNCA vão pro GitHub.
- **OBRIGATÓRIO — NA MESMA HORA:** atualizou um doc do board no projeto → atualizar a cópia no GitHub no mesmo momento (dev e main, mesmo commit), ANTES de responder ao Rubão. Nunca deixar pro fim da sessão. Mudou o banco → atualizar `supabase/banco/` no mesmo commit. A cópia é igual ao projeto, só com a 1ª linha de aviso "CÓPIA de segurança" e sem tokens/senhas. A varredura NUNCA lê o GitHub.

**Banco (Supabase gdtfwmqbvsqtxtccrydv, plano grátis, MESMO banco do sistema de CORTESIAS)**
- Nunca tocar nas tabelas das cortesias. Sempre olhar como está o banco antes de mexer.
- **Nunca** criar consulta periódica (cron de minuto em minuto etc.). Já derrubou board + cortesias em 16/11.
- pg_cron hoje: só `fila-limpar` (diário 07:17 UTC = 04:17 Brasília: limpa arquivos + recalcula a tabela de horários) + toques de um disparo por post aprovado (`fila_toque_*`, 15 min antes / na hora / +2 min).
- O board consulta `fila_list` a cada 30 s com a aba aberta.
- **Nada no board apaga linha do banco**: lixeira = arquiva + rejeita a peça (`fila_vistos`); POSTADOS → APAGAR TODOS = `fila_arquivar_postados` (só arquiva); RESV → EXCLUIR TODAS = rejeita; MANDAR PRA RESERVA = arquiva o post e a peça volta pra `reserva`. Reserva NÃO sai sozinha por idade — o Rubão limpa.
- Tirar post do board sem a senha: `update fila_posts set arquivado=true, arquivado_em=now()` (os arquivos saem na limpeza).

**Botão PRODUTORAS (`fila_contas`, v87 — Rubão 01/12)**
- Contas do Instagram que a varredura busca (regras da varredura no AUTO-POSTAGEM, seção CONTAS VARRIDAS). PC: botão ciano no topo, ao lado de FILMES. Celular: no menu (grade), entre FILMES e SAIR.
- Pop-up: campo (@, link do perfil ou só o nome) + escolha "Produtora / geral" ou "Só do filme X" (filmes marcados) + ADICIONAR. @ ou link → o board confere na hora (edge `conta_check`, 1 chamada na Meta) e mostra ok/erro. Só o nome → fica "A PRÓXIMA VARREDURA VAI ACHAR O @".
- Seções: PRECISA DE VOCÊ (magenta: @ achado pela varredura com NÃO É / É ESSA; e contas com erro) · PRODUTORAS · CONTAS DE FILME. Chave liga/desliga (salva na hora). ✕ tira da lista (com confirmação) — as 7 de base não têm ✕, só desligam. Conta de filme desmarcado mostra "FILME DESMARCADO, NÃO VARRE".
- Só consulta o banco quando abre o pop-up. Nada de consulta periódica.

**Aba FILMES (`fila_filmes`)**
- Filme do site com SESSÃO (`/api/programacao`: em cartaz OU pré-venda) entra MARCADO. Só lançamento (`/api/upcoming`, sem sessão) entra DESMARCADO. Desmarcado que ganha sessão e nunca foi mexido (`mexido=false`) marca sozinho. O que ele marcou/desmarcou (`mexido=true`) NUNCA muda por causa do site.

**Visual**
- **Nada pode ficar cortado** (canto, contorno, brilho/neon, card, pop-up). Conferir 360/393 e PC em print. Página no celular só rola pra cima/baixo.
- **Pop-up no modo app do iPhone**: elemento fixo/pop-up usa `env(safe-area-inset-top/bottom)`. Simular no Playwright trocando por 59 px (topo) e 34 px (baixo).
- **Todo botão/aba colorido segue a MESMA receita de vidro (v41)**: cor forte translúcida em degradê + fundo escuro + contorno claro + neon, com **texto/ícone CLARO**. Nunca cor que obriga texto preto.
- **CORES POR SIGNIFICADO**:
  - **Roxo `#a78bfa` = ação SUA**: APROVAR, + NOVO POST, aba APROVADOS, microfone.
  - **Laranja vibrante** (v79; `--hot` `#FF9F1C`; vidro `rgba(255,170,40,.86) → rgba(255,92,0,.6)` sobre `#170a02`, contorno `#FFD1A3`, texto `#fff4e8`) = PENDENTE / HOJE / COPIAR. Número do post continua dourado `#FFC21A`.
  - **Laranja-avermelhado `#FF6B35` (v79) = atenção forte / pede ação sua**: ATRASO, avisos do card (VOCÊ POSTA, "Só FEED · story à mão"), horário fraco, ⏱ 30·06. Tem que ficar diferente do laranja do PENDENTE e do vermelho de apagar.
  - **Vermelho `#FF3B3B` = apagar / erro**.
  - **Verde `#4ade80` = postado / ok** (aviso de baixo de sucesso).
  - **Ciano `#67e8f9` = baixar, ATUALIZAR, RESERVAS, FEED, COMPRIMIDO, PRODUTORAS, MANDAR PRA RESERVA, A FAZER (info)**.
  - **Botões do topo, uma cor cada (v90, Rubão 01/12)**: HORÁRIOS **azul** `#60a5fa` · FILMES **dourado** `#f3d977` · PRODUTORAS **ciano** — mesma receita de vidro com texto claro, no topo do PC e no menu do celular.
  - **Magenta `#FF3FD2` = arte**: PEDIR AJUSTE, etiqueta STORY, box "PRODUTORA — data".
  - Contorno em degradê (ouro→rosa→roxo→ciano) é da marca. AU branco.
- **Ícones**: traço claro (lucide, stroke 2), sem preenchimento grande. Testar no tamanho real.
- **Ícone do app**: AU do mesmo tamanho/posição do ícone do Cortesias (~52% da largura), sem brilho interno.
- Abas: PENDENTES laranja vibrante · RESERVAS ciano · APROVADOS violeta · POSTADOS verde.
- **Cards: altura MÍNIMA igual pra todos** (276 px celular / 330 px PC) e CRESCEM o quanto precisar pra caber tudo (v66) — nunca cortar botão/aviso. A prévia da legenda NÃO cresce junto: 2 linhas no celular / 4 no PC (v68); legenda inteira só no VER LEGENDA. Fim da página no celular: sem sobra (v75 — o último card encosta no fim, só 14 px + barra do iPhone). Pílulas (`.meta`) quebram em 2 linhas. Não usar a classe genérica `.on` em botão novo.

## 1b. JÁ CORRIGIDO — NÃO DESFAZER (conferir antes de mexer)
- Aviso de baixo no rodapé (não subir). Confirmações sempre pop-up no centro.
- Menu do celular cabe numa linha (v66: botão que expande). Página só rola pra cima/baixo.
- Card nunca corta conteúdo (cresce inteiro, botões sempre dentro); prévia da legenda curta; no máximo 5 botões na fileira; MANDAR PRA RESERVA fica no pop-up da lixeira (decisão do Rubão 25/11 — não mudar); texto/ícone nunca sai do botão (v63: TENTAR DE NOVO/MUDAR HORÁRIO 9 px, sem ícone < 375 px).
- Nada dentro dos pop-ups encolhe quando o conteúdo cresce: o pop-up rola (v69; TIRAR O HORÁRIO/O DIA tinham amassado).
- Pop-ups respeitam a barra do iPhone no modo app (`env(safe-area-inset-*)`, v63). Neon dos botões do card não é cortado (`.row .info{overflow:visible}`, v63).
- Erro "NÃO POSTOU" com LER/FECHAR que expande o card (v63). Data da PRODUTORA visível no celular (box magenta, v62).
- Puxar pra atualizar (bolinha ciano, v59/v60). Ícone do app = AU do tamanho do Cortesias, sem brilho interno (v58/v61).
- Cores por significado (seção 1) e receita de vidro com texto claro (v41/v56) — nunca amarelo com texto preto.
- Fundo vai até o fim da tela no modo app (v79: `.bg` passa da barra do iPhone) — nunca faixa preta embaixo quando a lista é curta; o fim da página é o fim do último card.
- Horário sempre 24 h com máscara HH:MM; FEED+STORY não volta pra só STORY; EDITAR do aprovado sem voltar pra pendente (v50).
- Vídeo +60 s = só FEED + "Só FEED · story à mão" (v48), sem corte automático.
- Horário = GRADE 09:00–22:00 de 30 em 30 (v71): tocar só MARCA e mostra o alcance embaixo; grava no ✓ fixo do pé do pop-up (v78; card e editar aprovado iguais). Nunca voltar pros 5 botões que gravavam no toque.
- Vermelho único (v71): TODO botão de apagar/sair/rejeitar (SAIR do menu, EXCLUIR TODAS, APAGAR TODOS, lixeira, confirmar) usa o vermelho vivo da lixeira do card (`#FF3B3B`, camada v71 no fim do CSS). Botão vermelho novo entra nessa lista.
- Pílula de horário do card (v73): SEMPRE numa linha só, na linha dela, cresce pra direita. Ordem no card: linha 1 = DIA + FORMATO (v78; cabe sempre: medido 360/393); linha 2 = HORÁRIO sozinho (ao lado do dia NÃO cabe quando tem aviso: AMANHÃ 78 px + horário até 188 px > 207/240 px) — nunca quebra o texto. Mostra o % do horário com ESCALA DE CORES (pílula inteira na cor): verde ≥ +15% · turquesa +5 a +15% · azul na média (−10 a +5%) · laranja −10 a −25% · vermelho abaixo de −25% (pedido do Rubão). Estimativa = contorno TRACEJADO + "EST" lilás. Menos de 1 h de outro post de feed do dia = ⏱ laranja `30 ·04` / `00 ·04` (v78, ver abaixo). Story não leva %.
- DOCK do celular (v76, aprovado; v81 Rubão 30/11): UM SHAPE SÓ — box PÍLULA (todos os cantos redondos) + alça MEIA-LUA (meia elipse, 24×46 px) + curva CÔNCAVA ligando a alça à lateral do box (a côncava TEM que ficar). Desenho no JS (`linha()`), o fundo `.dock-bg` recortado pelo desenho inteiro, POR BAIXO dos botões. Recheio = VIDRO DE VERDADE com roxo (translúcido: vê os cards borrados atrás; `backdrop-filter: blur(14px) saturate(1.7)`, degradê lilás claro na alça → roxo → roxo escuro, brilho branco suave em cima, contorno lilás #ddd6fe com neon) — NUNCA roxo chapado/sólido nem preto, nunca recheio separado na alça. POSIÇÃO (v82): alça a ~60% da altura da tela (`bottom: calc(40vh - 23px)`), na zona do polegar; o box abre pra cima a partir dela. DESTAQUE (v82): meia-lua mais clara (magenta claro → lilás), contorno branco-lilás 1,9 px com neon lilás + magenta + roxo, brilho do contorno PULSANDO devagar (3 s, só opacidade — não mexe o lugar), seta branca maior com brilho. Box SEMPRE do mesmo tamanho (min-height 113 px, cabe os 2 botões) e com 📅 + NOVO nas 4 abas (v81: RESV também tem calendário). O + NUNCA sai do shape em nenhuma aba (v80b: `html body #dock #dockBox #fabNovo`; testar SEMPRE com a barra do iPhone simulada — env(safe-area-inset-bottom)=34 px — e nas 4 abas). Seta no CENTRO da meia-lua recolhida (vertical e horizontal; medido no Playwright). Não voltar bolinhas fixas, não abrir por toque, sem espiadinha, sem pulinho, sem mola, alça nunca dourada. Fim da página sem sobra (`main.wrap` 14 px + barra do iPhone).
- **v88 PC (Rubão 01/12):** SELECIONAR = pílula toda redonda, vidro ciano (38 px), com a borda direita NA MESMA LINHA da borda direita da barra do topo (v90; medir: `#selPc` right = `.top .bar` right). Regra geral: tudo abaixo da barra do topo respeita o começo e o fim dela. Abas (PENDENTES…POSTADOS) encostadas no AU (sem vão); os botões do topo ficam à direita. Entre 760 e 1199 px os botões do topo viram só ícone redondo (38 px, nome no `title`) pra caber com o PRODUTORAS. Medido em 800/1024/1366: nada sai da barra.
- **v89 (Rubão 01/12) — NADA NATIVO:** nunca `<select>` do navegador (menu feio do Windows) nem barra de rolagem padrão. Escolha de opções = lista própria que abre NO LUGAR (ex.: \"Produtora / geral · Só do filme X\" no PRODUTORAS, seta ciano, opção marcada com ✓). Barra de rolagem da marca (6 px, lilás → ciano, `.sh-body` e página), sempre DENTRO do shape do pop-up (trilho com 18 px de folga em cima/embaixo, não encosta nos cantos redondos).
- Sem zoom no iPhone (v71: viewport sem zoom + `touch-action` + bloqueio da pinça). Não tirar.
- **v78 (Rubão 29/11):** pop-up de HORÁRIO e EDITAR do aprovado = ✕ (descarta, vermelho) e ✓ (salva, verde) FIXOS no pé do box, sem texto; só o conteúdo rola; sem ✕ no topo; sem USAR/SALVAR ALTERAÇÕES dentro. OUTRO HORÁRIO continua (o ✓ grava o que estiver no campo; tocar na grade preenche o campo).
- Título do filme: UMA linha com "…" (nunca quebrar em 2 — come espaço); tocar no título expande ali mesmo, sem cara de botão.
- Aviso de baixo: arrastar pra baixo some na hora.
- FEED/STORY saiu do card: pílula de FORMATO em neon (estilo da pílula de horário): ESTÁTICO · REELS · `N · CARROSSEL` · STORY · `N · STORIES`. Reels 9:16 até 60 s = **REELS + STORY** por padrão (o aprovar grava `feed_story`); tocar na pílula liga/desliga o + STORY (pra encaminhar à mão). Reels +60 s = REELS (só feed).
- Aviso de horário perto de outro post: `⏱ 30 ·06` / `⏱ 00 ·06` (00 = mesmo horário), com o número do post numa pílula laranja em destaque; tocar leva até o post (troca de aba se precisar) e pisca roxo.
- SELECIONAR VÁRIOS (PEND e APROV): segurar um card (~0,5 s) entra no modo seleção (PC, v85: botão ciano SELECIONAR no fim da barra dos dias); **v86: na seleção, tocar no card da SÉRIE marca/desmarca TODOS os dias dela de uma vez (✓; em parte mostra `1/7`); VER DIAS continua abrindo pra marcar dia por dia; segurar o card da série também entra na seleção com a série inteira**, toque marca/desmarca; barra fixa embaixo: ✕ · contador · APROVAR (PEND) ou DESAPROVAR (APROV) · lixeira (REJEITAR, com confirmação). Aprovar em lote pula quem está sem dia/horário, A FAZER ou com horário já passado/menos de 5 min, e diz quais ficaram de fora.
- STORIES RECORRENTES: no + NOVO POST, com destino STORY dá pra marcar VÁRIOS dias (até 8). Sobe UM card por dia, cada um com a SUA cópia dos arquivos (a limpeza de 3 dias de um não apaga o outro), ligados pela coluna `serie`. Em TODOS a série aparece como UM card (`N×`, formato, `dd/mm → dd/mm · N DIAS`, horário) que abre no toque (VER OS N DIAS) mostrando cada dia; no filtro por dia, cada dia aparece normal. **v81:** o card da série tem fileira de pílulas por dia com o status (laranja pendente · roxo aprovado · verde postado · vermelho erro), **APROVAR OS N DIAS** (roxo, confirmação em pop-up; usa a mesma regra do aprovar em lote: pula dia sem horário/horário passado e diz quais) — no APROV vira DESAPROVAR OS N DIAS — e no pé VER DIAS (ciano) + EDITAR (lápis, v82) + lixeira que rejeita a série inteira. Botões no pé do card (sem meio vazio). **v82/v83 ÁLBUM:** card da série com CONTORNO NEON em degradê SEMPRE (fechado e aberto); fechado mostra 2 folhas empilhadas atrás (sombra); aberto = CASCATA de cartas: cada dia com contorno inteiro (nunca a linha só na esquerda), encaixado ~16 px ATRÁS do card de cima (PC, v85: VER DIAS abre um POP-UP largo com os dias em 2 colunas, contorno neon e entrada em cascata — nunca expande na lista, que deixava vazio do lado; no PC as pílulas dos dias mostram também o horário `01/12 · 09:00`); VER DIAS = os dias saem da pilha em cascata pra baixo; FECHAR = voltam pra pilha (animação só no toque, não repete no recarregar de 30 s). **v82 EDITAR:** pop-up com a grade de horário (✕/✓ fixos no pé) que muda o horário de TODOS os dias + chips de 14 dias pra pôr/tirar dia. Dia novo = cópia dos arquivos (o celular baixa e sobe de novo, `fila_novo_post` + `fila_set_serie`), entra PENDENTE; dia tirado = rejeitado (`fila_apagar`, com confirmação). Contorno do selecionado (grade e chips) fica NO botão (`position:relative`) — antes vazava pro pop-up inteiro.
- Troca de aba mais rápida (v78: animação 90 + 200 ms). PEND/APROV/POST NÃO consultam o banco ao trocar (RESV tem filtro por dia desde v81 = data em que a PRODUTORA postou, `postado_distribuidora`, conta local sem consulta nova) (a lista já está no celular); só RESV busca.

## 2. O que existe hoje (no ar)
- `index.html` — board inteiro (HTML/CSS/JS num arquivo). Camadas de CSS por versão no fim do `<style>` (… v62, v63, v64/v65 no final).
- `manifest.webmanifest` + `icons/` — modo app no celular ("Board AU", sem service worker).
- Abas: PENDENTES · RESERVAS · APROVADOS · POSTADOS (celular: PEND · RESV · APROV · POST). Topo no PC: HORÁRIOS, FILMES, PRODUTORAS, + NOVO POST, SAIR. **Topo no celular (v66): AU + abas + UM botão (grade/X) que abre, animado pra baixo, HORÁRIOS · FILMES · PRODUTORAS · SAIR** (fundo escurece; toque fora fecha). + NOVO POST e calendário no celular ficam num **DOCK** (v76, aprovado pelo Rubão em 28/11): ALÇA ROXA (v80: UM shape só de vidro roxo com a alça mais clara e o box continuando o degradê, sem emenda; 46 px de altura; seta SEMPRE no meio da alça; box com altura fixa) alinhada no FIM do box, alça + box = UM SHAPE SÓ com UM contorno só (SVG desenhado no JS), claro lilás #ddd6fe com neon roxo (o mesmo no box); box pílula, alça meia-lua e curva CÔNCAVA ligando a alça à lateral do box (v81). Fechada: colada no canto de baixo da tela, parada. Box = o mesmo vidro roxo da alça, mais escuro (nunca preto), solto 12 px da borda; bolinhas de 42 px. **SÓ ARRASTAR** (toque não abre). Abre/fecha fluido (desliza + fade, sem mola). Fecha ao rolar ou usar uma bolinha. Alça sempre visível. Filtro de dia ligado = número na alça. Sem espiadinha.
- **Card**: (v71) post com vários arquivos TODOS em pé (9:16) = **STORIES EM SEQUÊNCIA**: destino fixo STORY, pílula `N · STORIES` (v78); saem um depois do outro, na ordem dos arquivos.
- **Card**: capa + número + filme + box PRODUTORA (data em que a distribuidora postou, quando o post veio da varredura) + DIA + FORMATO (v78, no lugar do FEED/STORY) + HORÁRIO + status do Instagram + avisos + prévia da legenda + APROVAR + copiar / baixar / PEDIR AJUSTE / postado / lixeira — **no máximo 5 botões**. A lixeira de pendente que veio da varredura abre pop-up com 3 opções: RESERVA (volta pra aba RESV) · CANCELAR · REJEITAR (v66).
- **Horários (v71)**: GRADE rolável 09:00 até 22:00, de 30 em 30 min (4 por linha), cada um com o alcance × média (verde = acima, vermelho = abaixo, contorno verde = os melhores). Hora com menos de 5 posts mostra a ESTIMATIVA com "EST" (vem da edge v21: vizinhos com dado + curva de uso do Instagram no Brasil). Tocar só marca: o painel embaixo mostra alcance, interações e quantos posts; ‹ 30 MIN / 30 MIN › anda meia hora; o **✓ fixo do pé do pop-up** grava (v78; ✕ descarta). OUTRO HORÁRIO (digitar) continua pra minuto quebrado. A mesma grade está no + NOVO POST. Dados: TABELA AO VIVO (`fila_config.horarios`, RPC `fila_horarios`; sem ela, a fixa `HDADOS` de 14/11). Pop-up HORÁRIOS no topo: Reels, Estático e TESTE DA NOITE (7 dias).
- **+ NOVO POST**: dois modos. No campo FILME, além dos filmes da aba FILMES e do OUTRO, tem **SEM FILME** (v70): grava `filme = 'SEM FILME'` (sem mudar o banco) pra conteúdo do AURUM que não é de filme — a varredura faz a legenda e o selo dourado pela regra CONTEÚDO SEM FILME do AUTO-POSTAGEM.
  - ARTE PRONTA (v71): vários arquivos ganham número e setas ‹ › pra mudar a ORDEM. Vários em pé (9:16) = STORIES EM SEQUÊNCIA (aviso magenta embaixo).
  - ARTE PRONTA: arquivo próprio, filme, onde posta, legenda ou GERAR LEGENDA, dia/hora, selo AU ✓/✗ → PENDENTES.
  - LINK DO INSTAGRAM (v65): link do post + O QUE QUERO (texto ou microfone — reconhecimento de voz do navegador, pt-BR; sem suporte, usa o microfone do teclado) + SEGUIR NOSSO PADRÃO (vem marcado) + filme + onde posta (opcional) + legenda/GERAR + dia/hora → card A FAZER em PENDENTES. A próxima varredura baixa e faz (regra no AUTO-POSTAGEM). Não dá pra aprovar enquanto A FAZER (trava no banco).
- **Avisos de baixo**: NO RODAPÉ (18–20 px acima da barra do iPhone — v66 corrigiu o v65 que tinha subido), pílula grande com contorno e brilho fortes na cor do significado (verde ok, vermelho erro, laranja atenção), barrinha de tempo; 3,5 s (DESFAZER 6 s, erro 5 s). Arrastar pra baixo some na hora (v78).
- **Abrir post do Instagram (RESV e NO INSTAGRAM)**: no modo app do iPhone abre direto o app do Instagram (`instagram://media?id=` calculado do código do link) — com `window.open` ficava uma tela em branco por cima do board ao voltar (v66). No navegador normal: nova aba.
- Vídeo +60 s: card mostra "Só FEED · story à mão" (a API só aceita story até 60 s). Sem corte automático (Rubão, 25/11).
- `supabase/functions/fila-admin/index.ts` — edge v22 (v22: ação `conta_check` (senha) do PRODUTORAS; `varrer` aceita até 40 contas. v21: stories em sequência pelo `ig_seq`, um por vez, esperando cada um ficar pronto; erro para ali com "parou no story X de N" e TENTAR DE NOVO continua do mesmo; capa do Reels por `cover_url` quando o arquivo tem `capa`; tabela de horários 9h–22h com `est_alcance`/`est_inter`). Ações: sign/upsert/varrer/feed/set_meta (token), publicar (cron_key), delete/cleanup/upload_sign/filmes/reservas (senha). `cleanup` com cron_key também recalcula `fila_config.horarios` (90 dias, sem programação; nunca com a senha do board).
- Tabelas: `fila_contas` (v87, PRODUTORAS), `fila_posts` (+ `serie` v78, `ig_seq` v71, `selo_pendente`, `manual`, `ajuste_pedido`, `ajuste_em`, `ajuste_resposta`, `a_fazer`, `link_origem`, `pedido_arte`, `seguir_padrao`), `fila_filmes` (+ `mexido`), `fila_config`, `fila_vistos` (+ `quero`, `quero_em`, `postado_distribuidora`).
- RPCs (senha): `fila_contas_list`, `fila_conta_add`, `fila_conta_set`, `fila_conta_del`, `fila_conta_confirmar` (v87), `fila_list` (traz `postado_distribuidora` e `tem_peca` do `fila_vistos`), `fila_set_*`, `fila_novo_post`, `fila_novo_link`, `fila_mandar_reserva`, `fila_horarios`, `fila_filmes_list`, `fila_filme_set/add/del`, `fila_reservas_list`, `fila_reserva_quero`, `fila_reserva_rejeitar`, `fila_reservas_excluir_todas`, `fila_apagar`, `fila_set_legenda`, `fila_pedir_legenda`, `fila_pedir_ajuste`, `fila_set_serie` (v78). Gatilhos: `fila_posts_agenda`, `fila_posts_nao_apaga`, `fila_posts_trava_afazer`.

## 3. Pendências
- Nenhuma (30/11, v80). Ideia guardada (ele ainda não pediu): link sem senha pro cliente só ver/aprovar.

## 4. Como testar visual sem a senha
Playwright com dados falsos: `add_init_script` com `localStorage fila_sess = {pin:'x', exp: agora+1h}` e `fila_view`; interceptar `*supabase.co/**` — RPCs devolvem listas, `fila_horarios` devolve o json da tabela, a edge devolve `{}` (ou `{reservas:[…]}`). Print 360/393 (`is_mobile`, `has_touch`) e 1280 com `device_scale_factor=2`. Script de auditoria: mede `scrollWidth>clientWidth` em todo `button/[data-act]` e rolagem lateral.

## 5. Referência
- Board: **https://board.aurumcinema.com.br** (Vercel, deploy automático do GitHub). Pede senha; sessão de 8 horas. A senha o Rubão tem; não guardar aqui. Trocar: `update public.fila_config set v = extensions.crypt('<nova>', extensions.gen_salt('bf')) where k='pin_hash'`.
- Ele quer oferecer o board pra outros clientes: logo e cores num bloco "TEMA DO CLIENTE" no CSS (+ constante AU); ícone/manifest também são do cliente.
- **STORIES DA PROGRAMAÇÃO (Rubão, 28/11)**: quando ele pedir pra subir os stories da programação (vários dias: um post por dia, mesma `serie`), sobem como UM post só por dia, com os stories na ORDEM que ele disser (`files` na ordem; todos 1080x1920) → card `N · STORIES`, dia + 09:00, sem legenda. Ele aprova e o servidor posta um depois do outro.
- **REGRA GERAL**: TUDO que ele aprovar sobe no board (campanhas, artes próprias, vídeos). Exceção: stories que ele posta à mão e programação/foyer (só sobe se ele pedir na conversa — ex.: o carrossel do feed da programação, que é subido como um post CARROSSEL em PENDENTES).
- **POSTAGEM MANUAL**: `fila_posts.manual` = o robô NUNCA posta; card mostra "VOCÊ POSTA" e "JÁ POSTEI".
- Estrutura: `arquivos` = lista de `{path, url, poster, w, h, nome, kind, dur?}`. Bucket público `fila-posts` (máx. 50 MB por arquivo). Caminho FIXO `<DD-MM>/<DD-MM>_<num>/<arquivo>` (o fila_push sobrescreve a versão anterior: mesmo post, sem arquivo sobrando); + NOVO POST em `manual/`. Limites do grátis: 1 GB, ~5 GB/mês de tráfego.

## 6. Como subir lote (selo AU e varredura)
1. `lote.json`: `{"lote": "DD-MM", "posts": [{"num","nome","filme","tipo": "POST"|"CARROSSEL"|"VIDEO","legenda_celular","legenda_pc","comprimido","files": ["/caminho"]}]}`.
2. `FILA_TOKEN=<FILA_TOKEN — está no doc do projeto> python3 fila_push.py lote.json` (script `claude/fila-de-posts/fila_push.py` do projeto = `tools/fila_push.py` do GitHub). Precisa de ffmpeg/ffprobe. Capa do Reels com selo: `"capa": "/caminho/capa.jpg"` no post (vira `cover_url`).
3. Depois, por SQL (o push não manda): `dia`, `hora`, `aviso`, `capa_ms`, `destino` quando for fixo; `dur` no json do vídeo.
4. Arquivo > 50 MB: cópia de ~46 MB marcada `"comprimido": true`.
Alteração de arte: mesmo lote+num+nome → substitui. Não apagar nem mexer em dia/postado sem ele pedir.
Entrega de lote feito em conversa: (1) subir no board, (2) mandar no chat cada arquivo, (3) mandar o ZIP. Cópia no PC em `D:\AURUM - DSKP\<MÊS>\<DD.MM>\BAIXADOS|FINAIS`.

## 7. Direção visual — não mexer sem ele pedir
- ESCURO e minimalista, neon como identidade. Fundo com luz colorida difusa + grão + vinheta.
- Vidro só em navegação e botões; nunca brilho que corta/vaza; nada de glow branco.
- Cinzel em títulos/rótulos, Inter no texto.
- Topo: AU volta pro topo; aba ativa com marcador que desliza; troca de aba desliza; recarregar mantém a aba. Todos os painéis abrem como pop-up no meio da tela, fundo travado. Celular: DOCK de arrastar (vidro roxo translúcido, pílula + meia-lua, v81) na borda direita com o calendário (filtro por dia) e + NOVO POST (v76); puxar pra atualizar (bolinha ciano).
