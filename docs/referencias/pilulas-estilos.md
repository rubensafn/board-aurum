<!-- REFERÊNCIA guardada a pedido do Rubão (04/12/2026) -->
# Estilos de pílula do board (nomes pra pedir)

## PÍLULA CONTORNO (estilo antigo, até a v118)
- Fundo escuro levemente tingido (~10–30% da cor), CONTORNO vivo na cor, texto/ícone na MESMA cor do contorno (ou um pouco mais claro).
- Onde estava: DIA (HOJE/AMANHÃ/…), FORMATO (REELS/ESTÁTICO…), HORÁRIO, box PRODUTORA.
- Pra voltar: tirar os blocos `/* v119: PÍLULAS PREENCHIDAS */` e `/* v120: box PROD */` do fim do CSS do `index.html`.

## PÍLULA PREENCHIDA (estilo novo, v119+ — o preferido)
- Fundo de vidro NA COR (degradê ~78% → 45% da cor sobre escuro), contorno na cor, brilho (glow) da cor, texto e ícone BRANCOS. Igual ao horário escolhido na grade e ao ⏱.
- Usada hoje em: DIA, FORMATO, ⏱ e box PROD. O HORÁRIO ficou em PÍLULA CONTORNO (decisão do Rubão).
- Raio 8 px (não toda redonda) pra encaixar uma ao lado/embaixo da outra.
