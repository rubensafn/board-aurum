-- v176 (18/12): SÉRIE criada no servidor (uma chamada, mesmos arquivos — a limpeza v24 protege arquivo em uso)
create or replace function public.fila_serie_copiar(p_pin text, p_src text, p_serie text, p_dias date[], p_hora text)
 returns setof jsonb language plpgsql security definer set search_path to 'public','extensions' as $f$
declare r public.fila_posts; v_lote text := to_char(now() at time zone 'America/Sao_Paulo','DD.MM'); d date; i int := 0; ids text[] := '{}'; v_id text;
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  if p_serie is null or p_serie = '' then raise exception 'serie' using errcode='P0001'; end if;
  if p_hora is not null and p_hora !~ '^([01]\d|2[0-3]):[0-5]\d$' then raise exception 'hora' using errcode='P0001'; end if;
  select * into r from public.fila_posts where id=p_src and not arquivado and not biblioteca;
  if r.id is null then raise exception 'post' using errcode='P0001'; end if;
  if r.serie is not null and r.serie <> p_serie then raise exception 'outra serie' using errcode='P0001'; end if;
  update public.fila_posts set serie=p_serie where id=p_src and serie is null;
  foreach d in array coalesce(p_dias,'{}') loop
    continue when exists(select 1 from public.fila_posts x where x.serie=p_serie and x.dia=d and not x.arquivado);
    i := i + 1;
    v_id := replace(v_lote,'.','-') || '_U' || to_char(clock_timestamp(),'HH24MISSMS') || i;
    insert into public.fila_posts(id, num, nome, filme, tipo, lote, legenda_celular, legenda_pc, legenda_refazer, legenda_pedido, arquivos, destino, dia, hora, capa_ms, aviso, manual, subido, selo_pendente, comprimido, serie, biblioteca_de)
    values (v_id, public.fila_num_livre(v_lote), r.nome, r.filme, r.tipo, v_lote, r.legenda_celular, r.legenda_pc, r.legenda_refazer, r.legenda_pedido, r.arquivos, r.destino, d, coalesce(p_hora, r.hora), r.capa_ms, r.aviso, r.manual, true, r.selo_pendente, r.comprimido, p_serie, r.biblioteca_de);
    ids := ids || v_id;
  end loop;
  return query select to_jsonb(p) || '{"tem_peca":false}'::jsonb from public.fila_posts p where p.id = any(ids) or p.id = p_src;
end $f$;
grant execute on function public.fila_serie_copiar(text,text,text,date[],text) to anon, authenticated;

-- v176: BIBLIOTECA — usos separados REELS x STORY (cópias que não foram rejeitadas + o post original que já tinha saído antes da biblioteca)
create or replace function public.fila_bib_usos(p_id text) returns jsonb language sql stable security definer set search_path to 'public' as $f$
  with u as (
    select destino from public.fila_posts c where c.biblioteca_de = p_id and not c.biblioteca and (not c.arquivado or c.postado)
    union all
    select o.destino from public.fila_posts b join public.fila_posts o on o.id = b.biblioteca_de where b.id = p_id and o.postado
  )
  select jsonb_build_object('u_reels', count(*) filter (where destino in ('feed','feed_story')), 'u_story', count(*) filter (where destino in ('story','feed_story'))) from u;
$f$;
create or replace function public.fila_list(p_pin text)
 returns setof jsonb language plpgsql stable security definer set search_path to 'public','extensions' as $function$
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode = '28000'; end if;
  return query select to_jsonb(p) || coalesce((select jsonb_build_object('postado_distribuidora', v.postado_distribuidora, 'tem_peca', true)
      from public.fila_vistos v where v.post_id = p.id order by v.visto_em desc limit 1), '{"tem_peca":false}'::jsonb)
      || case when p.biblioteca then public.fila_bib_usos(p.id) else '{}'::jsonb end
    from public.fila_posts p where not p.arquivado order by p.lote desc, p.num asc;
end $function$;
-- histórico de uso de um post da BIBLIOTECA (abre no toque do USADO)
create or replace function public.fila_bib_hist(p_pin text, p_id text) returns setof jsonb language plpgsql stable security definer set search_path to 'public','extensions' as $f$
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  return query
    select jsonb_build_object('id',c.id,'num',c.num,'dia',c.dia,'hora',c.hora,'destino',c.destino,'aprovado',c.aprovado,'postado',c.postado,'postado_em',c.postado_em,'ig_status',c.ig_status,'antes',false)
      from public.fila_posts c where c.biblioteca_de = p_id and not c.biblioteca and (not c.arquivado or c.postado)
    union all
    select jsonb_build_object('id',o.id,'num',o.num,'dia',o.dia,'hora',o.hora,'destino',o.destino,'aprovado',o.aprovado,'postado',o.postado,'postado_em',o.postado_em,'ig_status',o.ig_status,'antes',true)
      from public.fila_posts b join public.fila_posts o on o.id = b.biblioteca_de where b.id = p_id and o.postado;
end $f$;
grant execute on function public.fila_bib_hist(text,text) to anon, authenticated;

-- backfill (18/12): dias de série feitos de uma cópia da biblioteca herdam o biblioteca_de
-- update fila_posts p set biblioteca_de=s.bde from (select serie, max(biblioteca_de) bde from fila_posts where serie is not null group by serie having max(biblioteca_de) is not null) s where p.serie=s.serie and p.biblioteca_de is null and not p.biblioteca;

-- v176: CAPA = frame do vídeo escolhido no board (capa_ms; tira a capa JPG, que ganharia dela no publicar)
create or replace function public.fila_set_capa_ms(p_pin text, p_id text, p_ms integer) returns void language plpgsql security definer set search_path to 'public','extensions' as $f$
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  if p_ms is not null and (p_ms < 0 or p_ms > 600000) then raise exception 'ms' using errcode='P0001'; end if;
  update public.fila_posts set capa_ms = p_ms, arquivos = arquivos #- '{0,capa}'
   where id=p_id and not postado and coalesce(ig_status,'') not in ('criando','publicado');
  if not found then raise exception 'travado' using errcode='P0001'; end if;
end $f$;
grant execute on function public.fila_set_capa_ms(text,text,integer) to anon, authenticated;
