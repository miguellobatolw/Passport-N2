-- lista pública dos pontos ativos (sem o código do QR)
create or replace function pontos_mapa() returns table(concelho int, nome text, lat double precision, lng double precision)
language sql stable security definer set search_path=public as
$$ select concelho,nome,lat,lng from pontos where ativo order by concelho $$;
grant execute on function pontos_mapa() to anon, authenticated;
