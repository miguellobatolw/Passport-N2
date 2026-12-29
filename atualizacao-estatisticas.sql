-- cada gestor só recebe os dados dos concelhos a que tem acesso
create or replace function estatisticas(de date, ate date) returns json
language sql stable security definer set search_path=public as $$
with c as (
 select k.user_id, k.concelho, p.nome, k.criado at time zone 'Europe/Lisbon' as q
 from carimbos k join pontos p on p.id=k.ponto_id
 where pode(k.concelho) and (k.criado at time zone 'Europe/Lisbon')::date between de and ate)
select json_build_object(
 'total',(select count(*) from c),
 'viajantes',(select count(distinct user_id) from c),
 'meses',(select coalesce(json_agg(json_build_array(m,n) order by m),'[]') from (select to_char(q,'YYYY-MM') m,count(*) n from c group by 1) a),
 'semana',(select coalesce(json_agg(json_build_array(d,n) order by d),'[]') from (select extract(isodow from q)::int d,count(*) n from c group by 1) b),
 'pontos',(select coalesce(json_agg(json_build_array(concelho,nome,n) order by n desc),'[]') from (select concelho,nome,count(*) n from c group by 1,2) e))
$$;
revoke execute on function estatisticas(date,date) from public, anon;
grant execute on function estatisticas(date,date) to authenticated;
