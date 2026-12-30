<!-- CÓPIA de segurança (18/12/2026). O PRINCIPAL é `claude/BOARD-ARTES.md` no projeto AURUM EDITS (claude.ai). Editar sempre lá. -->
# BOARD-ARTES — selo AU, tamanho, destino, capa e legenda dos posts

**Pra que serve:** como fica cada post que vai pro board — selo AU, tamanho, feed/story, capa do Reels e legenda. Vale pros posts das produtoras, artes do PC, posts que o Rubão sobe e post feito do zero pro AURUM.
**Quem lê:** as 2 tarefas da varredura e qualquer conversa que faça post pro board. O que escolher e quando postar: `claude/BOARD-VARREDURA.md`.
Só o que vale hoje. Regra nova entra aqui e substitui a antiga.

## 1. Regras

### Geral
- No material da produtora: só adaptar o tamanho, aplicar o selo e, se tiver inglês, pôr em português (Vídeo em inglês). Não mexer em corte, cor nem áudio.
- Post feito do zero pro AURUM também leva o selo AU.
- Nunca AU e logo AURUM CINEMA juntos na mesma peça.
- Ordem: primeiro adapta o tamanho, depois a legenda em português (vídeo em inglês), por último o selo.

### Vídeo em inglês = SEMPRE legendado em português (dentro do vídeo)
- **Vídeo com inglês nunca sobe sem português na tela.** A legenda do post não substitui a do vídeo.
  - Tem legenda em INGLÊS queimada → apagar a inglesa e pôr a nossa no mesmo lugar e no mesmo tempo.
  - Tem FALA em inglês sem legenda → legendar todas as falas.
  - Texto/cartela em inglês ("IN THEATERS EVERYWHERE NOW", frase de crítica, frase na tela) → trocar pelo português no mesmo lugar. Letreiro do filme → o BR (seção abaixo).
- Não legendar: letra de música, nome próprio, texto que faz parte da cena (objeto, placa, balão de quadrinho).
- **Achar o que tem de inglês, em TODO vídeo de conta gringa:** Whisper (`faster-whisper`, modelo `medium`, `language='en'`) + folha de frames a 2 fps do vídeo INTEIRO (o Whisper perde fala curta e não vê texto na tela).
- **Tradução:** português do Brasil natural e curto, não ao pé da letra; Doom = Destino. Fala que não deu pra entender: não inventar, usar a leitura mais segura e avisar na notificação.
- **Visual:** Open Sans SemiBold branca, sombra fina e suave, centralizada, 1 ou 2 linhas. Vertical: 56 px, acima do selo. Deitado: 54 px, embaixo. Selo nunca em cima da legenda.
- **Como:** `claude/kit-legenda-video/legendar.py` (instruções no topo do arquivo). Conferir um frame de cada legenda antes de subir.
- Não deu pra legendar: NÃO sobe. Fica na RESERVA e avisa o motivo na notificação.

### Letreiro do filme em PT-BR (trocar logo em inglês, NOTÍCIA, qualquer peça que precise do letreiro)
- Nunca escrever o nome com fonte. Falta o letreiro: BUSCAR SOZINHA, sem perguntar, nesta ordem:
  1. **Arquivo que o Rubão anexou no pedido** (quando o card tiver anexo) ou **arquivo do projeto** (Projects `project_info` → lista de arquivos; `project_read` baixa o PNG). Hoje: Vingadores: Doutor Destino = `avengersfundo_b666d350.png`.
  2. **TMDB em português:** id do filme = `curl -sL -A "Mozilla/5.0" "https://www.themoviedb.org/search/movie?query=<nome em inglês>&language=pt-BR" | grep -oE 'href="/movie/[0-9]+'`; letreiros = `curl -sL -A "Mozilla/5.0" "https://www.themoviedb.org/movie/<id>/images/logos?image_language=pt" | grep -oE 'image\.tmdb\.org/t/p/original/[^" ]*\.png'` (PNG sem fundo). Abrir e escolher o letreiro oficial do pôster nacional.
  3. **Recortar do pôster nacional** (post da distribuidora BR ou pôster pt do TMDB): máscara por luminância, fundo transparente.
  4. **Busca na web** por PNG oficial do letreiro BR: só vale se for o oficial e nítido.
- Conferir antes de usar: é o letreiro BR oficial, nítido, sem fundo (com fundo → recortar). Nunca pixelado.
- Só perguntar ao Rubão se os 4 passos falharem, dizendo na resposta o que tentou.
- **Trocar o letreiro numa arte:** apagar o original sem deixar fantasma (inpaint / expansão generativa, mantendo a textura e a luz em volta), pôr o BR no mesmo lugar e na mesma proporção, e manter o resto da arte (selo, data, créditos) como estava.

### Tamanho
- **Nunca pôr faixa preta dentro do arquivo.** Se não dá pra adaptar sem cortar ou riscar, posta no tamanho ORIGINAL (o Instagram põe a borda sozinho).
- FEED: 1080x1440 é a prioridade. Story e Reels: 1080x1920.
- 4:5 (1088x1344, 1080x1350…) e quadrado 1080x1080: ver se dá pra levar pra 1080x1440 E se fica bom (sem cortar texto/logo/classificação, sem deformar). Se não der, mantém o original.
- Deitado 16:9 (1920x1080) e 4:3 (1440x1080): posta NATIVO, sem faixa, SÓ FEED. Capa sempre separada (o grid corta o meio 3:4).
- Carrossel: todas as lâminas no MESMO formato (o Instagram corta todas pelo formato da 1ª).
- Vídeo 720x1280 → escala lanczos pra 1080x1920 (crf 17). Vídeo de feed 720x960 → 1080x1440.

### Destino pelo formato
- 1080x1440, 1080x1350, quadrado ou deitado (estático ou vídeo) = SÓ FEED. Story fica pro Rubão encaminhar no app (o card avisa).
- Estático 1080x1920 = SÓ STORY (sem legenda).
- Carrossel = FEED (até 10 lâminas).
- Vários arquivos, todos 1080x1920 (vídeo até 60 s) = STORIES EM SEQUÊNCIA: saem um depois do outro, na ordem dos arquivos.
- Distribuidora com as duas versões (feed + story): a versão story leva `STORY_` no nome do arquivo → card SÓ STORY.
- **Reels 1080x1920 até 60 s = REELS + STORY por padrão** (o APROVAR grava `feed_story`); o Rubão desliga o + STORY tocando na pílula de formato. Quem sobe deixa `destino` vazio (NULL).
- Vídeo com mais de 60 s = só FEED (a API só aceita story até 60 s). Card mostra "Só FEED · story à mão". Sem corte automático.
- Story pela API é arquivo solto: sem legenda, figurinha, link, enquete, caixinha ou música. Não dá pra encaminhar post do feed pro story pela API.

### Aviso no card
- Peça que precisa de algo que só dá pra pôr no app (caixinha de pergunta, enquete, link, figurinha) → `fila_posts.aviso` com o que pôr + "baixa e posta na mão". Não esconder isso na legenda.
- **Música nunca gera aviso** nem vira VOCÊ POSTA. Post vai sem música (conta empresa não usa música com direito autoral e a API não põe música).

### Selo AU — como é
- Monograma `AURUM_ENAGRAMA_AU.svg` (branco, raiz do projeto), salvo como `au.svg` ao lado do script.
- Vidro de verdade: o trecho atrás do selo desfocado (no vídeo, frame a frame: gblur sigma 14, saturação 1.2) + tinta da cor do filme + brilho diagonal + borda + glow na cor.
- **Nunca sombra preta** atrás do selo nem da setinha.
- AU sempre CENTRADO no quadrado e nunca cortado.
- **AU e chevrons da setinha SEMPRE BRANCOS**, em imagem, vídeo e capa, seja qual for o fundo (inclusive branco): o vidro colorido existe pra isso. Nunca AU preto no selo. (AU preto só quando vai SEM shape direto em fundo branco, ou sobre vidro totalmente branco.) Conferir na peça pronta antes de subir.
- **Imagem:** quadrado de 92 px (raio 20, borda 4, AU 72 px). Margem de canto 66 px. Estático NÃO anima.
- **Vídeo em pé (1080x1920):** quadrado de 132 px (raio 26, borda 5, AU 112 px). Padrão x=474, y=1560 (acima da barra de responder dos Stories), indo pra onde tiver mais espaço, fugindo das interfaces do Reels e dos Stories.
- **Vídeo de feed (1080x1440):** selo animado no tamanho de imagem (92 px, AU 72 px).
- **Vídeo deitado (1920x1080):** selo animado de 110 px no canto SUPERIOR DIREITO, dentro da imagem (x=1754; y = topo da imagem + 40 — com letterbox de 138 px, y=178), longe das legendas de baixo.
- **Animação (só vídeo):** entrada 1,6 s (vidro surge com pop, AU se desenha pelo contorno e preenche) + loop leve de 5 s (cheio ~3,4 s → esvazia pro contorno → luz corre pelo traço → preenche; borda/glow pulsa de leve). Rodar no fps do vídeo.

### Selo AU — onde fica
- **Imagem: não existe canto fixo.** Olhar cada arte e pôr onde fica mais bonito e faz sentido.
  - Arte centralizada → AU no centro (x=494; x=498 em arte de 1088 de largura), num respiro entre os elementos. Ex. aprovados: Cara de Barro → logo acima do selo DC STUDIOS; Jogos Vorazes → centro, embaixo, logo acima do bloco do título; carrossel Vingadores → no respiro entre o logo e a classificação, setinha na mesma linha.
  - Centro todo ocupado → canto livre (66,66 / 930,66), sempre no respiro.
  - Nunca encostar em texto, aspas, botões, logos ou nomes. Vidro sempre contrastando com o fundo logo atrás.
- **Vídeo: conferir o vídeo INTEIRO antes de fixar o Y.** O selo nunca fica em cima de LEGENDA (falas): varrer a faixa y 1480–1780 a 1–2 fps e escolher um Y livre. Texto de efeito/cartela que entra e sai rápido pode passar por baixo do selo; se a cartela ocupa a área, desce o selo pra faixa livre.
- Quando NENHUMA posição fica livre o vídeo todo: o selo pode sair (intro ao contrário ~0,55 s) e voltar — só por causa de LEGENDA.

### Carrossel
- Setinha de arrastar em TODAS as lâminas, menos na última. Post único: só o AU.
- Setinha: cápsula 84x44, raio total, mesmo vidro, borda 2,5 px, chevrons ››› com opacidade 0.32 / 0.62 / 1.0; padrão canto inferior direito (x=930).
- O selo segue um padrão entre as lâminas.
- **Um tom só pro carrossel inteiro:** o vidro é sempre o mesmo. Se em alguma lâmina o selo ou a setinha cair numa parte branca, usar um tom mais escuro da cor do filme, e esse mesmo tom vai em TODAS as lâminas.
  - Única exceção: Se Eu Fosse Você 3, que usa a cor oposta ao fundo (seção 4).
- **Carrossel-panorama** (pôsteres que emendam um no outro): preservar a emenda — ordem original, sem repetir pôster. Mais de 10: usar do 1 ao 10. Selo igual em todas, num lugar que não tampa rosto (pôster Marvel: centro, acima do logo MARVEL STUDIOS). Conferir se emendam antes de reordenar.

### Cor do selo
- Sai da marca do filme: VIVA e saturada. Borda num tom mais claro da mesma cor. Brilho branco bem leve.
- **Onde fica a cor:** no banco, `fila_filmes.cor_selo` (texto `tinta / borda / glow`, com tema/nome da cor na frente quando tiver). ANTES de aplicar o selo: `select cor_selo from fila_filmes where chave = <chave do filme>`. Tem cor → usa ESSA, sempre a mesma em todo post do filme.
- **Filme sem cor (`cor_selo` vazio):** NÃO perguntar. Escolher a cor mais marcante do filme (P&B/neutro → vidro escuro) e GRAVAR NA HORA, antes de subir o post: `update fila_filmes set cor_selo = '<nome da cor>: rgba(..) / rgb(..) / rgba(..)' where chave = '<chave>' and cor_selo is null`. Avisar na notificação qual cor escolheu. Nunca dizer que "registrar é com o Rubão".
- Filmes que NÃO estão na aba FILMES (campanhas, casos especiais): seção 4 deste doc.
- Conteúdo SEM FILME: tema `dourado`.

### Capa do Reels
- Todo vídeo de feed tem capa escolhida: frame do PRÓPRIO vídeo, uma CENA que mostre que é o filme (personagem/momento marcante). Nunca a cartela com nome/data; evitar gente correndo, borrada ou cortada.
- **TODO Reels de feed (produtora ou nosso) sai com CAPA JPG COM SELO AU — sempre, sem exceção.** Nunca subir só com `capa_ms` (frame sem selo): quem entra no perfil vê a grade e tem que ver o selo. Capa = frame da cena (do vídeo SEM selo) + selo AU estático (tamanho de IMAGEM: 92 px, AU 72 px, mesma cor/vidro do filme), JPG 1080x1920. **O selo fica DENTRO da área que a grade mostra** (o recorte 3:4 do meio = y 240 a 1680): nunca acima de y 260 nem abaixo de y 1560, no respiro da cena, sem tampar rosto nem texto. Vai como imagem separada (`"capa"` no post do `lote.json` → `cover_url`). Antes de subir, conferir a capa no recorte 3:4.
- O Rubão pode trocar a capa no board (pop-up CAPA: anexar imagem ou escolher um frame); o que ele escolheu manda.
- Vídeo deitado: capa sempre separada.
- Arte de capa desenhada: NÃO (gasta token), só se o Rubão pedir.
- **Peça animada NOSSA que tem versão feed (1080x1440) e story (1080x1920):** sobe UM post só, com o vídeo 1080x1920 (REELS + STORY, `destino` NULL) e a CAPA = a ESTÁTICA 1080x1440 da mesma peça (`"capa"` no lote.json), que fica no tamanho certo da grade do perfil. Animado é SEMPRE só 1080x1920, mesmo se ele pedir "story e feed" animado: vídeo nosso 1080x1440 nunca (na tela cheia do Reels fica espaço preto em cima e embaixo), e nunca um post de story separado. O arquivo de vídeo NÃO pode ter `STORY_` no nome (o board trava o card em SÓ STORY): renomear pra `REELS_…_1080X1920.mp4`.

### Legenda
- **Sempre duas versões, sem perguntar:** CELULAR (máx. 5 hashtags) e PC (~10–11: filme PT + EN, elenco/estúdio, nicho/gênero + #AURUMCinema #CinemaGoiania #Goiania). Mesmo texto, muda só o bloco de hashtags. No board: `legenda_celular` e `legenda_pc` (a publicação usa a `legenda_pc`).
- Sempre UMA LINHA EM BRANCO depois da 1ª frase de impacto.
- **Tempo certo pro dia em que o post sai**, com base na legenda da distribuidora: estreia dia 26 postada no dia 25 = "ESTREIA AMANHÃ" (nunca "estreia dia 26"); no dia = "ESTREIA HOJE" / "já em cartaz"; data distante = a data. Post que pode sair hoje ou amanhã: frase que vale nos dois (ex.: "Estreia da semana, já em cartaz no AURUM Cinema."). Na dúvida, não cravar o dia. (Quando um post pode ou não sair: PRAZO DO TEXTO no `claude/BOARD-VARREDURA.md`.)
- Não citar IMAX / D-BOX / Infinity Vision sem confirmar que o AURUM tem.
- Música marcante: a legenda manda pro Spotify. Nunca aviso de música.
- Legenda que o Rubão editou (`legenda_editada_em` preenchido) é dele: nunca reescrever sem pedido.
- **Conteúdo SEM FILME** (post do + NOVO POST com filme `SEM FILME` — conteúdo do AURUM que não é de filme). Ordem:
  1. O que ele pediu (`pedido_arte` / `legenda_pedido`) manda sobre o resto.
  2. A legenda original do post do link (no HTML de `/p/<shortcode>/embed/captioned/`) é a base.
  3. Sem legenda (arquivo dele): arte → ler a imagem; vídeo com fala → Whisper na nuvem (`pip install faster-whisper --break-system-packages`, modelo `small`, `language='pt'`); vídeo sem fala → 2 ou 3 frames soltos. Nunca analisar frame a frame.
  - Escrever sobre o que está no post: sem chamada de filme/ingresso. Hashtags do tema + #AURUMCinema #CinemaGoiania #Goiania. Sem crédito nem marcação do perfil original.
  - Nos posts de filme isso NÃO vale: lá a base é a legenda da distribuidora, sem ver vídeo, sem Whisper.

### Molde NOTÍCIA (conta de notícias, ex.: @portal.exibidor)
- A arte é SEMPRE nossa — nunca o post da conta. Kit: `claude/kit-noticia/noticia.py` + `base.html` (`python3 noticia.py noticia.json saida/`). Sai em 3 VERSÕES × 2 formatos: **B DESTAQUE** (número/fato grande), **C FILETES** (rótulo entre filetes + manchete), **D ESQUERDA** (alinhado à esquerda, aguenta texto corrido) — STORY 1080x1920 e FEED 1080x1440.
- Quem escolhe a versão é o RUBÃO (botão ESCOLHE A VERSÃO no card). Nunca escolher por ele nem subir só uma.
- Fundo: close do vilão/personagem em cima sumindo no meio + pôster nacional com o elenco, escondendo o letreiro do pôster. Pode realçar a peça (ex.: olho do Doutor Destino em verde neon) como no Photoshop: pincel macio verde claro em modo SOBREPOR (+ luz suave leve nas fibras) por cima da foto — mantém textura, sombra da pálpebra, pupila escura e reflexo. Nunca pintar cor chapada nem desenhar íris falsa. 1x por filme, guardar a imagem tratada.
- Topo: pílula NOTÍCIA (neon dourado só nos cantinhos). SEM classificação. Letreiro oficial do filme (nunca nome digitado). Pílula pequena de contexto opcional (PRÉ-VENDA, ESTREIA…). Manchete em DM Serif Display (números na altura das letras, ordinal alinhado pelo topo — o kit faz), linhas de apoio em Playfair 700 creme. Sem "fonte".
- **Texto nunca é cortado nem resumido a ponto de perder informação:** se não cabe, o kit diminui a fonte. Texto longo → escrever pensando na D (texto corrido).
- Rodapé = a ASSINATURA FIXA (a mesma da Programação INSTA): AU 80 px (r18, borda 3,5, vidro dourado) + pílula aurumcinema.com.br. Nunca mexer no AU.
- Legenda: só no post do FEED (celular + PC, regras de legenda abaixo), contando a notícia com o dado certo; o post do STORY vai sem legenda.

### Entrega em conversa
- No chat: cada arte como arquivo + as legendas CELULAR e PC no texto da resposta, cada uma num bloco de código (botão de copiar). Mais o ZIP organizado.
- Lote misto (vídeos + posts + carrosséis): saída em `VIDEOS/`, `POSTS/` e uma pasta por carrossel, numerados, + `LEGENDAS_<data>.txt` (uma legenda por arquivo, mesmo número e nome).
- Nomes em CAIXA ALTA com underscore e o tamanho no fim (ex.: `04_VINGADORES_DOUTOR_DESTINO_1080X1920.mp4`).
- Arquivo repetido no lote (mesmo hash): entra só um.
- Depois de entregar, subir no board (como subir: `claude/BOARD-VARREDURA.md`). "Subir no board" = subir sem perguntar. Cada peça é UM post só: a cada alteração, subir por cima do MESMO id (mesmo lote + num), nunca post novo por versão.

## 2. NÃO DESFAZER
- Nada de faixa preta dentro do arquivo.
- Vídeo em inglês nunca sobe sem português dentro do vídeo.
- Selo sem sombra preta; vidro de verdade (desfoque), nunca vidro chapado.
- AU e setinha sempre brancos; carrossel com um tom só.
- O vidro do selo não muda (transparência e desfoque): em parte branca só a cor escurece.
- Selo nunca em cima de fala/legenda do vídeo.
- Posição do selo analisada arte por arte (não existe canto fixo).
- O Gatola da Cartola: turquesa SEMPRE, nunca vermelho.
- Cor do filme: uma só por filme, gravada em `fila_filmes.cor_selo` na primeira vez (nunca escolher de novo).
- Reels até 60 s = REELS + STORY por padrão (não voltar pra "nada pré-marcado").
- Música nunca gera aviso nem VOCÊ POSTA.
- Legenda sempre nas duas versões, sem perguntar.

## 3. Como fazer
- **Imagem:** `claude/au-make.py` (Playwright: HTML com a imagem de fundo + elementos com backdrop-filter, screenshot no tamanho original).
- **Vídeo:** `claude/au-anim.js` gera os frames, `claude/au-vidanim.sh` compõe no ffmpeg.
  - `node au-anim.js <tema> <fps> <pasta> [S]` (S = 132 padrão; 92 em vídeo de feed). `au.svg` ao lado do anim.js.
  - `au-vidanim.sh <in> <tema> <fps> <out> [X Y S largura altura]`. Deitado: `vid.sh in.mp4 <tema> <fps> out.mp4 1754 178 110 1920 1080`.
  - Temas prontos: red, blue, green, purple, orange, rocky, gatola, gelo, dourado, starwars, nascimento.
- **Na nuvem:** os scripts esperam `/home/claude/au2/anim.js`, `au.svg` ao lado e `vid.sh` (copiar de `claude/au-anim.js` e `claude/au-vidanim.sh`). Chromium em `/opt/pw-browsers/chromium-1243/chrome-linux64/chrome`.
- **Vídeo final:** H.264 + AAC 48 kHz, 30 fps, sem música por cima. Gravar `dur` (segundos) no json do arquivo.
- **Adaptar pra 1080x1440 quando a borda é fundo escuro/liso:** redimensionar pra 1080 de largura e completar em cima/embaixo esticando a própria borda (6 px) com desfoque + degradê de 14 px na emenda. Borda com detalhe (tijolo, prédio, rosto) risca → manter o original (ou expansão generativa, só testando antes e mostrando ao Rubão).
- **Script de capa:** amostra a 2 fps, nota nitidez + luz, pula 1 s do início e 1,5 s do fim, folha com 6 candidatos espaçados ≥ 2 s; olhar a folha e escolher.
- Arquivo maior que 50 MB: cópia de ~45 MB (`-b:v 2500k`) marcada `"comprimido": true`.

## 4. Cores fora da aba FILMES (o resto está em `fila_filmes.cor_selo`)
- O Outro Lado das Redes: rgba(52,132,228,0.60) / rgb(150,206,255) / rgba(56,146,245,0.55).
- Carros (vermelho McQueen): rgba(214,14,22,0.68) / rgb(255,70,70) / rgba(255,20,30,0.55).
- Verity: rgba(200,16,40,0.62) / rgb(255,64,82) / rgba(230,18,44,0.50).
- Sessão Unimed: verde Unimed #00995D.
- Street Fighter: rgba(255,72,12,0.64) / rgb(255,150,70) / rgba(255,80,16,0.55).
- Se Eu Fosse Você 3: vidro na cor OPOSTA ao fundo — rosa rgba(228,30,138,0.64) / rgb(255,120,192); azul rgba(18,150,228,0.66) / rgb(120,210,255).
- SEM FILME (tema `dourado`, o #FFC200 do AURUM): rgba(255,194,0,0.62) / rgb(255,224,130) / rgba(255,194,0,0.50).
