create table info_concelho(
 concelho int primary key check(concelho between 1 and 35),
 visitar text check(length(visitar)<=1500), comer text check(length(comer)<=1500),
 dormir text check(length(dormir)<=1500), horario text check(length(horario)<=300),
 contacto text check(length(contacto)<=200), site text check(site is null or site ~* '^https://'));
alter table info_concelho enable row level security;
create policy ler on info_concelho for select using(true);
create policy editar on info_concelho for all using(pode(concelho)) with check(pode(concelho));
