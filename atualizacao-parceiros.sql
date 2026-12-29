create table parceiros(
 id uuid primary key default gen_random_uuid(),
 concelho int not null check(concelho between 1 and 35),
 nome text not null check(length(nome) between 1 and 100),
 oferta text not null check(length(oferta) between 1 and 200),
 minimo int not null default 1 check(minimo between 1 and 35),
 morada text check(length(morada)<=150));
alter table parceiros enable row level security;
create policy ler on parceiros for select using(true);
create policy gerir on parceiros for all using(pode(concelho)) with check(pode(concelho));
