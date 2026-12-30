# ESTADO DO BOARD — ONDE FICA CADA COISA (atualizado 29/12/2026)

**O PRINCIPAL das regras é o projeto AURUM EDITS (claude.ai, ferramenta Projects)** — as tarefas leem de lá, nunca daqui:
- `claude/BOARD-SISTEMA.md` — o app: regras de trabalho, visual, NÃO DESFAZER, banco, edge, publicação.
- `claude/BOARD-VISUAL.md` — padrão visual: medidas, pílula padrão, ✕ e ‹, abrir/fechar.
- `claude/BOARD-VARREDURA.md` — o que escolher, quando postar e como subir (lido pelas tarefas).
- `claude/BOARD-ARTES.md` — selo AU, tamanho, feed/story, capa e legenda (lido pelas tarefas).
- `claude/HANDOFF-BOARD.md` — trabalho em andamento (só no projeto, nunca vem pra cá).

**Este repositório guarda:**
- O CÓDIGO (principal aqui): `index.html`, `supabase/functions/fila-admin/index.ts`, `tools/fila_push.py` (igual ao `claude/fila-de-posts/fila_push.py` do projeto).
- CÓPIA DE SEGURANÇA (pra puxar se algo quebrar no projeto): `docs/` (os 4 docs BOARD-*, textos das tarefas em `docs/tarefas/`, scripts do selo em `docs/selo/`) e `supabase/banco/fila_estrutura.sql` (estrutura do banco do board, sem senhas/tokens e sem nada das cortesias).

Sincronização: NA MESMA HORA — atualizou um doc do board no projeto, atualiza a cópia aqui no mesmo momento (dev e main, mesmo commit), antes de responder ao Rubão. Editar sempre no projeto, nunca nas cópias daqui. Tokens/senhas nunca entram no repositório. Este repositório é SÓ do board: índice geral, handoff, programação e campanhas de filme ficam só no projeto.
