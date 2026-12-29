create table agenda(
 id uuid primary key default gen_random_uuid(),
 concelho int not null check(concelho between 1 and 35),
 titulo text not null check(length(titulo) between 1 and 120),
 inicio date not null, fim date not null check(fim>=inicio),
 local text check(length(local)<=120),
 link text check(link is null or link ~* '^https://'));
alter table agenda enable row level security;
create policy ler on agenda for select using(true);
create policy gerir on agenda for all using(pode(concelho)) with check(pode(concelho));
