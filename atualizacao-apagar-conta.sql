create or replace function apagar_minha_conta() returns void
language plpgsql security definer set search_path=public as $$
begin
 if auth.uid() is null then raise exception 'sem sessao'; end if;
 if exists(select 1 from admins where user_id=auth.uid()) then raise exception 'conta de gestao'; end if;
 delete from auth.users where id=auth.uid(); -- os carimbos saem em cascata
end $$;
revoke execute on function apagar_minha_conta() from public, anon;
grant execute on function apagar_minha_conta() to authenticated;
