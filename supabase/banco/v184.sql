-- v184 (22/12): PASTAS DA BIBLIOTECA — só acrescenta (coluna + tabela + funções); nada existente muda. Apagar pasta nunca apaga arte (fica sem pasta).
create table if not exists public.fila_bib_pastas (id text primary key, nome text not null, cor text not null default '#FF3FD2', ordem int not null default 0, criada_em timestamptz not null default now());
alter table public.fila_bib_pastas enable row level security;
revoke all on public.fila_bib_pastas from anon, authenticated;
alter table public.fila_posts add column if not exists pasta text;

create or replace function public.fila_bib_pastas_list(p_pin text) returns setof jsonb language plpgsql stable security definer set search_path to 'public','extensions' as $f$
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  return query select jsonb_build_object('id',id,'nome',nome,'cor',cor,'ordem',ordem) from public.fila_bib_pastas order by ordem, criada_em;
end $f$;

create or replace function public.fila_bib_pasta_salvar(p_pin text, p_pasta jsonb) returns jsonb language plpgsql security definer set search_path to 'public','extensions' as $f$
declare r public.fila_bib_pastas; v_id text := nullif(p_pasta->>'id',''); v_nome text := upper(left(trim(coalesce(p_pasta->>'nome','')),16)); v_cor text := p_pasta->>'cor';
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  if v_nome = '' then raise exception 'nome' using errcode='P0001'; end if;
  if v_cor is null or v_cor !~ '^#[0-9A-Fa-f]{6}$' then v_cor := '#FF3FD2'; end if;
  if v_id is null then
    insert into public.fila_bib_pastas(id,nome,cor,ordem) values ('p_'||substr(md5(random()::text||clock_timestamp()::text),1,10), v_nome, v_cor, (select coalesce(max(ordem)+1,0) from public.fila_bib_pastas)) returning * into r;
  else
    update public.fila_bib_pastas set nome=v_nome, cor=v_cor where id=v_id returning * into r;
    if r.id is null then raise exception 'pasta' using errcode='P0001'; end if;
  end if;
  return jsonb_build_object('id',r.id,'nome',r.nome,'cor',r.cor,'ordem',r.ordem);
end $f$;

create or replace function public.fila_bib_pastas_ordem(p_pin text, p_ids text[]) returns void language plpgsql security definer set search_path to 'public','extensions' as $f$
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  update public.fila_bib_pastas p set ordem=x.n-1 from unnest(p_ids) with ordinality x(id,n) where p.id=x.id;
end $f$;

create or replace function public.fila_bib_pasta_apagar(p_pin text, p_id text) returns void language plpgsql security definer set search_path to 'public','extensions' as $f$
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  update public.fila_posts set pasta=null where pasta=p_id;
  delete from public.fila_bib_pastas where id=p_id;
end $f$;

create or replace function public.fila_bib_mover(p_pin text, p_id text, p_pasta text) returns void language plpgsql security definer set search_path to 'public','extensions' as $f$
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  if p_pasta is not null and not exists(select 1 from public.fila_bib_pastas where id=p_pasta) then raise exception 'pasta' using errcode='P0001'; end if;
  update public.fila_posts set pasta=p_pasta where id=p_id and biblioteca and not arquivado;
  if not found then raise exception 'biblioteca' using errcode='P0001'; end if;
end $f$;

revoke execute on function public.fila_bib_pastas_list(text), public.fila_bib_pasta_salvar(text,jsonb), public.fila_bib_pastas_ordem(text,text[]), public.fila_bib_pasta_apagar(text,text), public.fila_bib_mover(text,text,text) from public;
grant execute on function public.fila_bib_pastas_list(text), public.fila_bib_pasta_salvar(text,jsonb), public.fila_bib_pastas_ordem(text,text[]), public.fila_bib_pasta_apagar(text,text), public.fila_bib_mover(text,text,text) to anon, authenticated, service_role;
