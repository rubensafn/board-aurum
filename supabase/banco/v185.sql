-- v185 (23/12): SUBPASTAS NA BIBLIOTECA — só acrescenta `pai` (2 níveis: pasta → subpasta). Apagar nunca apaga arte: subpasta devolve as artes pra pasta principal; principal leva as subpastas e deixa as artes sem pasta.
alter table public.fila_bib_pastas add column if not exists pai text references public.fila_bib_pastas(id) on delete set null;

create or replace function public.fila_bib_pastas_list(p_pin text) returns setof jsonb language plpgsql stable security definer set search_path to 'public','extensions' as $f$
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  return query select jsonb_build_object('id',id,'nome',nome,'cor',cor,'ordem',ordem,'pai',pai) from public.fila_bib_pastas order by ordem, criada_em;
end $f$;

create or replace function public.fila_bib_pasta_salvar(p_pin text, p_pasta jsonb) returns jsonb language plpgsql security definer set search_path to 'public','extensions' as $f$
declare r public.fila_bib_pastas; v_id text := nullif(p_pasta->>'id',''); v_nome text := upper(left(trim(coalesce(p_pasta->>'nome','')),16)); v_cor text := p_pasta->>'cor'; v_pai text := nullif(p_pasta->>'pai','');
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  if v_nome = '' then raise exception 'nome' using errcode='P0001'; end if;
  if v_cor is null or v_cor !~ '^#[0-9A-Fa-f]{6}$' then v_cor := '#FF3FD2'; end if;
  if v_pai is not null and (v_pai = v_id or not exists(select 1 from public.fila_bib_pastas where id=v_pai and pai is null) or exists(select 1 from public.fila_bib_pastas where pai=v_id)) then raise exception 'pai' using errcode='P0001'; end if;
  if v_id is null then
    insert into public.fila_bib_pastas(id,nome,cor,ordem,pai) values ('p_'||substr(md5(random()::text||clock_timestamp()::text),1,10), v_nome, v_cor, (select coalesce(max(ordem)+1,0) from public.fila_bib_pastas), v_pai) returning * into r;
  else
    update public.fila_bib_pastas set nome=v_nome, cor=v_cor, pai=case when p_pasta ? 'pai' then v_pai else pai end where id=v_id returning * into r;
    if r.id is null then raise exception 'pasta' using errcode='P0001'; end if;
  end if;
  return jsonb_build_object('id',r.id,'nome',r.nome,'cor',r.cor,'ordem',r.ordem,'pai',r.pai);
end $f$;

create or replace function public.fila_bib_pasta_apagar(p_pin text, p_id text) returns void language plpgsql security definer set search_path to 'public','extensions' as $f$
declare v_pai text;
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  select pai into v_pai from public.fila_bib_pastas where id=p_id;
  update public.fila_posts set pasta=v_pai where pasta=p_id or pasta in (select id from public.fila_bib_pastas where pai=p_id);
  delete from public.fila_bib_pastas where pai=p_id;
  delete from public.fila_bib_pastas where id=p_id;
end $f$;
