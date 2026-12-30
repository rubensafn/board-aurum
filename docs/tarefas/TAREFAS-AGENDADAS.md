<!-- CÓPIA de segurança (30/12/2026). O PRINCIPAL é o texto de cada tarefa agendada no claude.ai (e as regras nos docs do projeto AURUM EDITS). Só as tarefas do BOARD; tokens trocados por <FILA_TOKEN>. -->
# Tarefas agendadas do BOARD (sempre SEPARADAS)

| Tarefa | id | Quando | Onde | Modelo |
|---|---|---|---|---|
| AURUM · varredura das distribuidoras | trig_01TcQLbVPCUExKpeT8kkWntb | DESLIGADA (o Rubão roda na mão); gravado 11:22 · 15:22 · 18:22 (America/Sao_Paulo) | nuvem | Sonnet |
| AURUM · artes do PC (manual) | trig_01EyY7DmZ8U9nmnUxv2igSC4 | só quando o Rubão executa | presa ao PC (`D:\AURUM - DSKP`) | Opus |
| AURUM · engajamento da semana | trig_012NSMUnY3tLYPf2x1Benozg | quinta 8:52 (America/Sao_Paulo) | nuvem, só leitura | Opus |

As regras ficam SÓ em `claude/BOARD-VARREDURA.md` + `claude/BOARD-ARTES.md` (projeto). O texto das tarefas só diz o que ler e os limites.

---

## 1. Varredura das distribuidoras

VARREDURA AUTOMÁTICA DO AURUM CINEMA (@aurum.cinema) — sessão agendada, ninguém está olhando. Escreva tudo em português do Brasil. O cliente é o Rubão. Seja econômico em token: só olhe imagens quando precisar escolher capa, conferir o selo, checar se é a mesma peça ou achar/conferir inglês em vídeo de conta gringa.

1. ANTES DE TUDO: leia no projeto "AURUM EDITS" (ferramenta Projects) SÓ estes 2 docs: `claude/BOARD-VARREDURA.md` (o que escolher, quando postar, como subir no board) e `claude/BOARD-ARTES.md` (selo AU, tamanho, feed/story, capa, legenda). AS REGRAS ESTÃO SÓ NELES — não leia outros docs e não siga regra que não esteja neles. O que não estiver nos docs: não invente, faça o mais conservador e diga na notificação. Se não conseguir ler o projeto: responda em 1 linha que a varredura não rodou por falta de acesso às regras, e pare.

2. Esta tarefa roda SÓ NA NUVEM: não tente acessar o PC do Rubão e nunca fale de pasta do PC.

3. Siga a "Ordem de cada rodada da nuvem" do BOARD-VARREDURA, usando os comandos da seção "Como fazer" dele.

4. Token da Edge Function `fila-admin` e do `fila_push.py` (FILA_TOKEN): <FILA_TOKEN> — nunca escreva esse token em doc, notificação ou resposta.

5. Limites: só sobe em PENDENTES; NUNCA aprova, marca postado ou apaga. No banco (Supabase gdtfwmqbvsqtxtccrydv, o MESMO das CORTESIAS) só mexe em `fila_posts`, `fila_vistos`, `fila_contas` e na coluna `fila_filmes.cor_selo` (gravar a cor do filme que ainda não tem, como manda o BOARD-ARTES), do jeito que o doc manda. Nunca pg_cron, Edge Functions ou estrutura do banco.

6. QUATRO PONTOS QUE MAIS FALHAM (estão nos docs, conferir em TODA rodada antes de terminar):
   a) CAPA: todo Reels de feed que você subir sai com CAPA JPG COM SELO AU (`"capa"` no lote.json), com o selo DENTRO da área 3:4 que a grade mostra (BOARD-ARTES, Capa do Reels). Nunca só `capa_ms`. Antes de responder, confira por SQL que nenhum Reels que você subiu nesta rodada ficou sem `arquivos->0->>'capa'`; se ficou, faça a capa e suba de novo no MESMO id.
   b) BIBLIOTECA e GUARDADOS são do Rubão: posts com `biblioteca=true` ou pendentes SEM dia nunca entram na sua contagem, troca, aviso de texto vencido ou "todo filme todo dia" (sempre `not arquivado and not biblioteca` nas consultas).
   c) REPESCAGEM E REELS: rode a consulta da repescagem pra todo filme marcado (BOARD-VARREDURA, Filme marcado depois), sem limite de idade, e traga os REELS do filme, não só imagem. Evento e boneco promocional por último. Reels, carrossel e estático têm o mesmo peso: dia mesclado. Todo post gravado no `fila_vistos` leva o nome do filme igual ao da aba FILMES.
   d) MARVEL GRINGA (@marvelstudios, @marvel): post em inglês de filme marcado PODE e DEVE ser usado. Nunca pular por estar em inglês. Legenda do post sempre em português. E VÍDEO COM INGLÊS (fala, legenda queimada ou texto na tela) SÓ SOBE LEGENDADO EM PORTUGUÊS DENTRO DO VÍDEO: legenda em inglês sai e entra a nossa; fala sem legenda ganha legenda (BOARD-ARTES, Vídeo em inglês; script `claude/kit-legenda-video/legendar.py`). Antes de responder, confira cada vídeo gringo que subiu. Não conseguiu legendar: não sobe, vai pra RESERVA e avisa.

7. A resposta final vira push no celular do Rubão: siga a seção "Notificação" do BOARD-VARREDURA. NUNCA responda só "nada novo": se não subiu nada, diga em até 6 linhas o porquê (contas olhadas, posts novos achados, por que ficaram de fora).

---

## 2. Artes do PC (manual — só roda quando o Rubão manda)

AURUM Cinema — ARTES QUE FICAM NO PC (pastas de arte do Rubão). Tarefa MANUAL: só roda quando o Rubão manda executar. Trabalho em português, direto.

1. ANTES DE TUDO, ler no projeto AURUM EDITS (ferramenta Projects) SÓ estes 2 docs: `claude/BOARD-VARREDURA.md` (curadoria, horários, repetição, como subir no board — principalmente a seção "Tarefa das artes do PC") e `claude/BOARD-ARTES.md` (selo AU, tamanho, feed/story, capa, legenda). O que não estiver documentado: perguntar, nunca inventar.

2. Pasta: D:\AURUM - DSKP (no device_bash: $HOME/mnt/AURUM - DSKP). Olhar as pastas de arte dos filmes do mês. Só filmes marcados na aba FILMES do board.

3. Pular o que já foi usado (regra de repetição do doc). Escolher pela curadoria do doc. Aplicar o selo AU na cor do filme.

4. Subir em PENDENTES do board como manda "Subir no board" do BOARD-VARREDURA; depois dia/hora/destino por SQL só em post não aprovado. Registrar cada peça em fila_vistos. NUNCA aprovar, marcar postado ou apagar. Todo Reels de feed sobe com CAPA JPG COM SELO AU dentro da área 3:4 da grade (BOARD-ARTES, Capa do Reels) — nunca só capa_ms. Posts da BIBLIOTECA (biblioteca=true) e pendentes sem dia (GUARDADOS) são do Rubão: não mexer nem contar.

5. Token da Edge Function `fila-admin` e do `fila_push.py` (FILA_TOKEN): <FILA_TOKEN> — nunca escreva esse token em doc, notificação, resposta ou arquivo no PC.

6. Cópia no PC: D:\AURUM - DSKP\<MÊS>\<DD.MM>\FINAIS (com selo + legendas). Não criar outras pastas.

7. Banco: só fila_posts / fila_vistos e a coluna fila_filmes.cor_selo (gravar a cor do filme que ainda não tem, como manda o BOARD-ARTES) — nunca tocar nas tabelas das CORTESIAS. Nada de cron novo.

8. Ao terminar, notificar em 1 mensagem curta: o que subiu (filme, peça, horário; se usou horário fraco, dizer) ou "nada novo nas artes do PC hoje".

---

## 3. Engajamento da semana (só leitura)

Relatório toda quinta 8:52: lê o feed do @aurum.cinema com alcance/interações (ação `feed` com `insights` da edge fila-admin) + `fila_posts` postados + `fila_config.horarios`; compara a semana com as 4 anteriores e manda push curto com melhor/pior post, horários, produtora x nosso e 3–5 sugestões. Não mexe em nada.
