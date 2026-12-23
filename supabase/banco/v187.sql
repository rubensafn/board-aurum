-- v187 (23/12): ONDE POSTA no EDITAR do aprovado. Função NOVA (a fila_set_destino continua travada pra aprovado). Só vídeo único; ligou o Reels: legenda e capa que faltam vêm do original da BIBLIOTECA. Postando/postado = travado.
create or replace function public.fila_set_onde(p_pin text, p_id text, p_destino text) returns jsonb language plpgsql security definer set search_path to 'public','extensions' as $f$
declare r public.fila_posts; b public.fila_posts;
begin
  if not public.fila_ok(p_pin) then raise exception 'senha invalida' using errcode='28000'; end if;
  if p_destino is null or p_destino not in ('feed','story','feed_story') then raise exception 'destino invalido' using errcode='P0001'; end if;
  select * into r from public.fila_posts where id=p_id and not postado and not arquivado and not biblioteca and coalesce(ig_status,'') not in ('criando','publicado') for update;
  if r.id is null then raise exception 'travado' using errcode='P0001'; end if;
  if jsonb_array_length(coalesce(r.arquivos,'[]'::jsonb))<>1 or r.arquivos->0->>'kind' is distinct from 'video' then raise exception 'formato' using errcode='P0001'; end if;
  if p_destino<>'story' and r.biblioteca_de is not null then
    select * into b from public.fila_posts where id=r.biblioteca_de and biblioteca and not arquivado;
    if b.id is not null then
      if coalesce(r.legenda_pc,'')='' and coalesce(r.legenda_celular,'')='' and not coalesce(r.legenda_refazer,false) then r.legenda_pc:=b.legenda_pc; r.legenda_celular:=b.legenda_celular; end if;
      if r.arquivos->0->>'capa' is null and r.capa_ms is null then
        if b.arquivos->0->>'capa' is not null then r.arquivos:=jsonb_set(r.arquivos,'{0,capa}',b.arquivos->0->'capa'); else r.capa_ms:=b.capa_ms; end if;
      end if;
    end if;
  end if;
  update public.fila_posts set destino=p_destino, legenda_pc=r.legenda_pc, legenda_celular=r.legenda_celular, arquivos=r.arquivos, capa_ms=r.capa_ms where id=p_id;
  return jsonb_build_object('destino',p_destino,'legenda_pc',r.legenda_pc,'legenda_celular',r.legenda_celular,'arquivos',r.arquivos,'capa_ms',r.capa_ms);
end $f$;
revoke execute on function public.fila_set_onde(text,text,text) from public;
grant execute on function public.fila_set_onde(text,text,text) to anon, authenticated, service_role;
