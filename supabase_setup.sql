-- Moja Hodowla: wspólna baza danych Supabase
-- Uruchom cały skrypt w Supabase Dashboard > SQL Editor > New query.
-- Ta tabela przechowuje jedną kopię gospodarstwa dla zalogowanego konta.

create table if not exists public.farm_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{"sows":[],"pens":[],"breeds":[],"litters":[],"fatteningPens":[],"fattenings":[],"sales":[]}'::jsonb,
  version bigint not null default 1,
  updated_at timestamptz not null default now()
);

alter table public.farm_data enable row level security;

-- Uprawnienia otrzymują wyłącznie zalogowani użytkownicy aplikacji.
grant select, insert, update on table public.farm_data to authenticated;
revoke all on table public.farm_data from anon;

drop policy if exists "owner can access own farm data" on public.farm_data;
create policy "owner can access own farm data"
  on public.farm_data
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
