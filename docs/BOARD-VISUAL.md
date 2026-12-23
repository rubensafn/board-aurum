<!-- CÓPIA de segurança (18/12/2026). O PRINCIPAL é `claude/BOARD-VISUAL.md` no projeto AURUM EDITS (claude.ai). Editar sempre lá. -->
# BOARD-VISUAL — padrão visual do board (LER ANTES DE QUALQUER COISA VISUAL)

**Pra que serve:** as MEDIDAS e RECEITAS fixas do visual do board.aurumcinema.com.br. Tudo que o Rubão já definiu e não pode ser pedido de novo. Vale pra QUALQUER elemento novo: pop-up, painel que cresce, gaveta, modal, nova sessão, botão, pílula, etiqueta, linha de lista.
**Quem lê:** sempre que o pedido mexer em visual do board (junto com o `claude/BOARD-SISTEMA.md`, que tem o que cada tela faz). Cada regra fica SÓ aqui; o BOARD-SISTEMA só aponta.

## 1. Checagem fixa (antes de entregar QUALQUER elemento novo)
Renderizar em 360, 393 e PC, olhar o print LADO A LADO com o que já existe e conferir:
1. ✕ de fechar = bolinha VERMELHA 36 px; se tem voltar, ‹ = bolinha LARANJA 36 px. Em TODA superfície que abre (pop-up, painel, gaveta, modal, sessão).
2. Cabeçalho = FAIXA arredondada colada no topo, com o título.
3. Todos os cantos arredondados; NADA cortado, nada encostando na borda, nada sobrando vazio.
4. Pílula/etiqueta = PÍLULA PADRÃO (seção 3). Botão dentro de linha = MESMA altura, MESMO raio e MESMA distância das pílulas vizinhas (seção 2).
5. Texto NUNCA quebra em 2 linhas nem sai do botão (medir `scrollWidth <= clientWidth`; pior caso: todas as pílulas ligadas, nome longo, 360 px).
6. Abre e fecha com animação fluida (seção 5).
7. Celular E PC avaliados; o que mudar em cada um é avisado.
8. PC/tablet (760 a 1920 px, abas PENDENTES/RESERVAS/APROVADOS/POSTADOS): NADA passa da borda direita da barra do topo, nada flutua por cima de outra coisa e nada cai pra linha de baixo. Medir com contador grande (ex.: POSTADOS 1.000) e conferir a seção 6.
9. **BORDAS DA BARRA DO TOPO (regra fixa, PC e tablet):** NADA abaixo da barra do topo passa das bordas dela nem encosta na tela — nem rolando, nem com brilho/neon. Caixa (card, painel) alinha com a BORDA da barra. Conteúdo solto (pílulas e botões da linha de dias) alinha com o RECHEIO da barra: começa e termina 10 px pra dentro, na mesma linha do AU e do SAIR. Fileira que rola esmaece nas duas pontas (esquerda só depois de rolar), nunca corte seco. Medir em 760, 900, 1280, 1366 e 1920: borda esquerda/direita de cada coisa ≥ a da barra (com o brilho).
Código: o cabeçalho é `.sh-head` (`data-h`), o ✕ é `<button class="icon-btn glass" aria-label="Fechar">` e o voltar `aria-label="Voltar…"` — o vermelho/laranja SÓ pega com esses nomes (nunca inventar outro `aria-label` nem outra classe).

## 2. Medidas (tabela)
| O quê | Medida |
|---|---|
| Altura da pílula (card, detalhes, AGENDA dia) | 24 px |
| Altura da pílula na AGENDA compacta (TODOS) e no PC das colunas | 22 px |
| Raio da pílula e do botão de linha | 8 px |
| Espaço entre pílulas vizinhas | 4 px no celular · 6 px no PC (`.meta`) |
| Linha a linha de pílulas (quando desce) | 5 px |
| Alinhamento | pílulas da mesma linha com o MESMO topo e a mesma altura (nenhuma margem própria numa só) |
| Margem do botão/pílula até o canto do card | 8 px |
| Botão só-ícone dentro de linha (aprovar na AGENDA) | altura = a da pílula vizinha (24/22), largura 30/28, centralizado nela, 4 px (celular) / 6 px (PC) de espaço até o horário |
| ✕ e ‹ | bolinha 36 px |
| Caixa grande (pop-up, painel) | raio 24 px; faixa de topo 52–62 px |
| Card do card principal | 3 linhas fixas: PROD+FORMATO · DIA+HORÁRIO · ETIQUETAS |
| Card da RESERVA | PROD+FORMATO na linha 1 · QUERO embaixo, tudo PÍLULA PADRÃO |
Detalhes da AGENDA (card aberto) = as MESMAS 3 linhas do card, em pílulas de 24 px; a produtora (claquete + data/hora) é pílula padrão rosa coral na linha 1, nunca embaixo nem pequena.

## 3. PÍLULA PADRÃO (receita)
Fundo tingido da cor (degradê 34% → 12%), contorno 1 px na cor, brilho leve, DADO PRINCIPAL em BRANCO, ícone e complemento na cor do contorno. Nunca texto colorido em fundo escuro, nunca fundo cheio/forte, nunca bolinha redonda. Contorno é `border` (nunca anel de `box-shadow`). Vale pra: DIA, FORMATO, HORÁRIO, PROD, ⏱ e TODAS as etiquetas (A FAZER ciano · VOCÊ laranja · SEU POST azul · SELO AU/NOVA LEG./SAI roxo · NO AR verde · ERRO vermelho · COPIADA amarelo · COMP. verde-água · APAGADO cinza) e o STATUS (PENDENTE laranja · APROVADO roxo · POSTADO verde · ERRO vermelho). Referência de estilos: GitHub `docs/referencias/pilulas-estilos.md`.

## 3b. Blocos do fim de PENDENTES e pílula REELS/STORY
- GUARDADOS e BIBLIOTECA = barra 52 px, raio 18, largura toda da lista: ícone + título Cinzel 13 px + contagem (pílula 24 px) + texto curto + › que gira 90° aberto. GUARDADOS ciano (caixa), BIBLIOTECA magenta `#FF3FD2` (livro). Botão USAR = largura do APROVAR, vidro magenta.
- PASTAS da BIBLIOTECA: barra 52 px, raio 18, tingida na COR DA PASTA (20% → 5%), ícone de pasta + nome Cinzel 12,5 px + contagem 24 px + › (gira 90°) + bolinha ⋯ 36 px. + NOVA PASTA = 46 px, tracejado magenta. **Níveis:** só as BARRAS recuam, 12 px por nível (pasta 12, subpasta 24), os cards das artes ficam na largura toda. Gancho em "L" de 8 px de largura, linha 1,5 px, canto 8 px, encostado na barra de cima, na cor do nível de cima (magenta da BIBLIOTECA ou a cor da pasta principal). SUBPASTA: barra 46 px, raio 16, nome Cinzel 11 px, ícone 16 px; + SUBPASTA = 40 px, tracejado na cor da principal. Botão da pasta no card = vidro AZUL `#4f8bff`. Cores possíveis: laranja, verde vivo, magenta, ciano, azul, roxo, branco. Bandeja de arrastar: fixa embaixo, raio 24, contorno magenta, casas de 54 px em 2 colunas; pasta com subpastas = grupo com contorno na cor dela, ela em cima na largura toda e as subpastas (46 px, só o nome, 9,5 px) em 2 colunas embaixo; a casa embaixo do dedo acende em branco; a miniatura arrastada (210 px) fica ACIMA do dedo pra não tampar o nome.
- REELS | STORY = 2 botões colados de 24 px (raio 8 só nas pontas), REELS ciano `#67e8f9`, STORY magenta `#FF3FD2`, receita da pílula padrão; desligado = cinza tracejado, palavra riscada, ✕.
- Chip selecionado dentro de pop-up (`.chip.on`) precisa `position:relative` no próprio chip (sem isso o contorno vira uma elipse do tamanho do pop-up).

- BARRA DA PASTA fixa (`#pbar`): 8 px embaixo do menu, 44 px, raio 16, fundo escuro tingido na cor da pasta, contorno 1 px na cor; ícone 16 px, nome Cinzel 10,5 px (pasta principal a 70% + › + subpasta), contagem 22 px, ✕ bolinha vermelha 32 px (toque 46 × 44). Celular = largura do menu; PC = só do tamanho do texto, no canto esquerdo. Não coube numa linha: o nome da principal vai em cima do da subpasta (nunca "…"). Aparece/some em 0,2 s, atrás do menu (z 19).
- LISTA | GRADE: chave 36 px de altura (raio 12, fundo escuro, contorno magenta) dentro da barra da BIBLIOTECA, à esquerda do ›; ícones 16 px, o ligado em vidro magenta. GRADE: 3 colunas (PC 5 de 760 px pra cima, 7 de 1180 pra cima), 8 px entre colunas e 12 entre linhas; arte 3:4 raio 14, ▶ 22 px no canto de cima à direita (nunca embaixo: tampa o texto da arte), `N×` 20 px em cima à esquerda, USAR 34 px raio 11 a 6 px da arte (nunca por cima dela); arte aberta = contorno branco; card aberto na largura toda (PC até 640 px).
- FAIXA DO APROVADO no card: 56 px de altura, 6 px de folga até a fileira de baixo; à esquerda dia + horário (Cinzel 10,5 px) e embaixo onde sai (9,5 px); à direita EDITAR ROXO (a mesma receita de vidro do APROVAR) e DESFAZER LARANJA (a mesma receita da aba PENDENTES: `--hot-fill` sobre `#170a02`, contorno `--hot-line`; nunca laranja lavado), 42 × 42 px, raio 13, 6 px entre eles = o MESMO vão que se vê na fileira de baixo (lá são 8 px menos 1 px de contorno de cada lado) (até 380 px de tela: 38 × 40, sem o ✓ da esquerda). EDITAR é roxo em todo card (aprovado e série), nunca ciano (ciano é BAIXAR). Aviso dentro do pop-up (`.ed-av`) = caixa raio 12, verde ok / laranja-avermelhado atenção, texto branco.

## 3c. ANEXOS (PEDIR AJUSTE, PEDIR ALTERAÇÃO da RESV e A FAZER do link)
- Embaixo do campo de texto, 12 px acima. Rótulo: ícone de imagem 13 px na cor + "ANEXOS" (Cinzel 10 px, cor `--mute`) + "(opcional · letreiro, referência, pôster)" Inter 11 px.
- Miniaturas 64 × 64 px, raio 12, contorno 1 px branco 18%, 8 px entre elas, quebram de linha (nunca rolam pro lado). Subindo = imagem a 45% + rodinha branca 22 px no meio. ✕ = bolinha vermelha 22 px no canto de cima (4 px).
- + = 64 × 64 tracejado 1,5 px: MAGENTA `#FF3FD2` no PEDIR AJUSTE e no PEDIR ALTERAÇÃO (arte), CIANO `#67e8f9` no A FAZER. Some com 10 anexos.
- Botões do pé do PEDIR AJUSTE: ATUALIZAR PEDIDO nunca quebra em 2 linhas (`white-space:nowrap`; cabe a partir de 360 px).

## 4. Cores fixas
Roxo `#a78bfa` = ação sua (APROVAR; único roxo com avião) · laranja `#FF9F1C` = PENDENTE/HOJE/voltar · laranja-avermelhado `#FF6B35` = atenção · vermelho `#FF3B3B` = apagar/erro/fechar · verde `#4ade80` = ok · ciano `#67e8f9` = info/baixar · magenta `#FF3FD2` = arte. Receita de vidro com texto CLARO; nunca amarelo com texto preto; dourado evitado.

## 5. Abrir e fechar
- Pop-up: abre no MEIO da tela, fundo travado (NÃO mudar).
- Painel que cresce (ex.: PUXAR na AGENDA): NÃO é pop-up; não tampa o fundo (o fundo continua rolando); encostado no fundo da caixa que o contém, cantos de baixo iguais aos dela, mesma identidade (faixa, ✕ vermelho). Animação fluida obrigatória: sobe e abre ~0,4 s (`cubic-bezier(.22,1,.36,1)`), some descendo ~0,25 s, e o fundo ganha/perde espaço suave. Nunca cortar, nunca deixar faixa vazia embaixo.
- Troca de tela: a AGENDA nunca fecha e reabre (fica no fundo).

## 6. Barra do topo e linha de dias (PC e tablet)
- **Barra do topo** (largura máx. 1240 px, centralizada): tudo dentro dela, a última peça (SAIR) a 10 px da borda direita. Até 1259 px: só ÍCONES (38 px) nos botões; de 1260 px pra cima: botões com texto, 8 px entre si, SAIR só com o ícone (igual tablet/celular). De 760 a 949 px a AGENDA também só ícone. Menos de 760 px é o menu do celular (não mexe).
- **Barra que NÃO CABE vira o menu do iPhone (PC e tablet):** a função `topoCabe()` MEDE a barra (a cada render e ao mudar a janela). Se alguma peça encosta, se sobrepõe, sai da barra ou as abas transbordam (janela estreita ou número grande nas abas, ex.: POSTADOS 116 ou 1.000), a barra ganha `top-menu`: HORÁRIOS · FILMES · PRODUTORAS · SAIR vão pro botão de menu (grade/X ciano, mesma lista e cores do iPhone; PENDÊNCIAS continua na linha dos dias) e AGENDA + NOVO POST ficam na barra, encostados à direita (10 px da borda). Ainda não coube → `top-curto`: abas com nome curto (PND · RSV · APR · PST). Nunca resolver com largura fixa. Teste obrigatório: 760 a 1940 px de 10 em 10, com números normais e com 1.000 em TODAS as abas, zero peça encostando/fora.
- **Linha de dias** (abaixo da barra, mesma largura e mesmas bordas dela): UMA fila só, com 10 px de folga dos dois lados (o TODOS começa na linha do AU; o último botão termina na linha do SAIR; a rolagem dos dias para na borda da barra, nunca na tela), nesta ordem: [dias rolando, esmaecido no fim e, depois de rolar, também no começo] · [PENDÊNCIAS bolinha laranja 38 px] · [SELECIONAR (PENDENTES/APROVADOS)] · [APAGAR TODOS = bolinha VERMELHA 38 px só com a lixeira, em TODA aba que tem post], os botões com 38 px de altura e a borda direita alinhada com a do SAIR (10 px pra dentro da barra). Nada `absolute`/`fixed` no PC; no celular o APAGAR TODOS fica no DOCK.
- **Tela de login:** não mostra nada do board (nem barra, nem linha de dias, nem botões). A linha de dias só existe depois de entrar (classe `app-on` no `body`).

## 6b. Modo JOBS (celular e PC — nunca esconder no PC)
- A barra do topo do JOBS é a MESMA do board (classes `.seg`/`.tab`, mesmas medidas): trocar de modo só troca as abas pelo botão FILTRO. Nunca uma barra própria maior.
- No lugar das abas: botão FILTRO (38 px, vidro ciano, encostado no AU) + LIMPAR vermelho quando tem filtro ligado (celular: só ✕ 38 px). Nada de rótulo parado/sem clique na barra. O `#jseg` no JOBS fica sem fundo e sem contorno.
- **QUADRO (celular e PC):** caixa do quadro = MESMAS bordas da barra do topo (`width: calc(100% - 28px)`, máx. 1240 px); a 1ª coluna começa na borda esquerda da barra. Nada entre a barra e o quadro (12 px de espaço). Quadro com altura da tela (sem rolar a página); cada coluna rola por dentro. Quando passa da borda: FADE de 40 px no fim (e no começo, depois de rolar) — nunca corte seco, nunca passa da barra.
- Coluna: 290 px no PC (celular: largura do quadro − 34 px, encaixa ao arrastar), raio 20, contorno 1 px branco 10%, fundo escuro com leve tom da cor no topo; faixa do topo 50 px tingida da cor (bolinha 9 px com brilho, nome Cinzel 12 px, contagem 22 px, + e ⋯ = bolinhas 32 px); 12 px entre colunas (10 no celular); 10 px de recheio e 10 px entre cards. + ADICIONAR COLUNA = 230 px × 50, tracejado lilás.
- Card no PC (compacto): recheio 11 px, raio 16, título 12,5 px (quebra linha, nunca "…"), sub 11 px, pílulas 22 px (fonte 9,5), botões 32 px. Celular: medidas do card normal. Arrastando: card fantasma inclinado 2° com sombra; lugar de soltar = caixa tracejada na cor da coluna.
- Capa do card: largura toda do card, 118 px (celular) / 104 px (PC), raio 13/11, contorno 1 px branco 14%, `object-fit: cover`; vídeo com ▶ branco 38 px no meio.
- Lista FILTRO: desce do botão da barra, alinhada com a esquerda dele (270 px, raio 18, contorno ciano, fundo OPACO `#0a0812`), grupos PRAZO/TIPO, opção 40 px com contagem e ✓ ciano.
- Contorno de quadradinho/ícone = `border` de verdade (1 px; degradê por `background` padding-box/border-box) — NUNCA máscara com `::before` e 1,5 px (fica com espessura diferente em cada lado na escala do Windows).
- Troca FILA/JOBS. **Cores dos 2 modos (próprias, nenhuma das cores que já têm significado):** FILA = GRADIENTE DA MARCA (ouro `#f3d977` → rosa `#fb7185` → roxo `#a78bfa` → ciano `#67e8f9`, var `--fA`, contorno `#fff1d6`) · JOBS = BRANCO / PRATA (vidro claro, var `--jW`, contorno branco, ícone escuro `#14121c` em cima do branco). Nunca rosa → roxo, azul ou laranja pra identificar modo. **No JOBS a barra do topo vira VIDRO BRANCO** (fundo branco 27% → 10% com desfoque, contorno branco no lugar do degradê da marca, brilho branco) — é o que diz na hora em que modo você está. **Celular = GAVETA DA ESQUERDA** (`#dke`, fora do menu): copia do DOCK SÓ o SHAPE (alça meia-lua 24 × 46 + curvas côncavas + box colado na borda, aqui na ESQUERDA, espelhado), com a alça na MESMA altura da alça do DOCK. Box do tamanho do que tem dentro (12 px em cima/embaixo, nunca os 165 px do DOCK). Contorno BRANCO vivo com brilho branco e alça em vidro branco com a seta branca — nunca o degradê do DOCK. Dentro: a CHAVE EM PÉ 42 × 94 px (trilho `#0c0814`, contorno no degradê da ESTRUTURA; EM CIMA só o ícone dos JOBS, EMBAIXO só o da FILA; bolinha 42 px arrasta pra cima/baixo ou toque na metade; número laranja-avermelhado de pendentes/jobs urgentes do lado). SÓ ARRASTAR abre (toque na alça não abre); trocou = fecha sozinha; fecha ao rolar; abrir uma gaveta fecha a outra. Some com pop-up, confirmação, menu, seletor do AU e SELECIONAR. Os estilos do DOCK são copiados no JS (`dkeCss`); o diferente fica no CSS v180. **PC = chave deitada** na barra antes de HORÁRIOS: de 1260 px pra cima 156 × 38 px com ícone + nome (FILA | JOBS, Cinzel 10,5 px; FILA em branco com sombra escura em cima do gradiente, JOBS em `#14121c` em cima do branco); abaixo de 1260 px 78 × 38 px só ícones; bolinha desliza 0,42 s com leve quique, brilha no hover. Quando a barra vira menu, a chave CONTINUA na barra. Pra caber, de 1260 px pra cima os botões do topo são compactos (recheio 9 px, ícone 15 px, letra 9,5 px, espaçamento .08em; abas com recheio 8 px; 6 px entre peças) — cores iguais. **Fundo do JOBS** = grafite frio (`#14161b` → `#0d0f13`) com luz difusa branca/prata, mesmo grão e vinheta (`.bg.bgj`, aparece com fade 0,55 s); a FILA mantém o fundo roxo/ciano/âmbar/rosa.
- Seletor do AU (segurar o AU): caixa 214 px, raio 24, fundo `#0a0812`, contorno 1 px no degradê da ESTRUTURA, título TROCAR, abre embaixo do AU CRESCENDO a partir dele (escala .55 → 1, 0,36 s) e as opções entram em cascata. Opções 52 px, raio 18, bolinha de ícone 36 px na cor do modo; FILA tingida no gradiente da marca, JOBS em vidro branco (ícone escuro); a atual mais forte + ✓ branco; a marcada pelo dedo (arrastando) acende com contorno branco e cresce 2,5%.
- Segurar não seleciona texto: o app todo tem `user-select:none` (iPhone marcava o texto dos cards e abria Copiar/Pesquisar); só campo de texto e a legenda inteira (`.captext`) selecionam.
- Card do job = mesmo vidro/raio 20 dos cards, pílulas PADRÃO 24 px, botões 40 px (mover = largo, microfone laranja, lixeira vermelha).
- Pop-up JOB: escolha nunca em fileira de chips espalhada — botão compacto que mostra o escolhido e abre a lista/calendário/grade NO LUGAR (animação 0,25 s), fecha ao escolher. Data e horário = 2 botões lado a lado, 42 px. Calendário e grade em caixa com contorno lilás; escolhido = vidro ciano; hoje = contorno laranja.
- Texto com acento dentro de caixa com `overflow` precisa `line-height` ≥ 1.3 (senão o til some).

## 7. Como entregar
Mostrar UMA peça-chave antes de derivar o resto; renderizar com as fontes reais; mandar o print ao Rubão com as medidas conferidas. Regra visual nova entra AQUI (no mesmo arquivo, substituindo a antiga), e a cópia do GitHub `docs/BOARD-VISUAL.md` é atualizada na mesma hora.
