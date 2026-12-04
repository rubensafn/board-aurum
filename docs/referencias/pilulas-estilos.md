<!-- REFERÊNCIA guardada a pedido do Rubão (04/12/2026) -->
# Estilo das pílulas do board

## PÍLULA PADRÃO (a que vale pra TODAS) = o jeito do HORÁRIO e do ESTÁTICO
- Fundo levemente tingido da cor (degradê 34% → 12%), contorno 1 px na cor, brilho leve (0 0 12px a 40%), DADO principal BRANCO (HOJE, horário, data/hora do PROD); complemento (ícone, nº de lâminas, %, a palavra PROD, divisória) NA COR DO CONTORNO.
- CSS de referência: `.pill.fmt` (camada do ESTÁTICO) e `.pill.hora[class*=" hn"]`; DIA e PROD usam a mesma receita (camada v123).

## Não usar
- Texto colorido em fundo escuro (como eram HOJE/AMANHÃ/PRODUTORA antes da v123).
- Fundo cheio/forte (tentativa v119–v122, ele não gostou).

## Exceção
- ⏱ de conflito de horário: PÍLULA PADRÃO laranja-avermelhada; número do post em pedaço mais escuro à direita, com sombra em gradiente (relevo).
