-- Supabase SQL Editor ga nusxalab "Run" bosing

create table if not exists public.mafia_rooms (
  code text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.mafia_messages (
  id bigserial primary key,
  room_code text not null,
  data jsonb not null,
  created_at timestamptz not null default now()
);

create index if not exists mafia_messages_room_code_idx
  on public.mafia_messages (room_code, id);

create table if not exists public.mafia_profiles (
  uid text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

-- Hamma o'yinchilar ro'yxatdan o'tmasdan o'ynay olishi uchun ochiq RLS siyosatlari
alter table public.mafia_rooms enable row level security;
alter table public.mafia_messages enable row level security;
alter table public.mafia_profiles enable row level security;

drop policy if exists "public_all_rooms" on public.mafia_rooms;
create policy "public_all_rooms" on public.mafia_rooms
  for all using (true) with check (true);

drop policy if exists "public_all_messages" on public.mafia_messages;
create policy "public_all_messages" on public.mafia_messages
  for all using (true) with check (true);

drop policy if exists "public_all_profiles" on public.mafia_profiles;
create policy "public_all_profiles" on public.mafia_profiles
  for all using (true) with check (true);

-- Realtime sinxronizatsiyani yoqish
alter publication supabase_realtime add table public.mafia_rooms;
alter publication supabase_realtime add table public.mafia_messages;

-- Anon va authenticated rollarga ruxsat berish
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.mafia_rooms to anon, authenticated;
grant select, insert, update, delete on public.mafia_messages to anon, authenticated;
grant select, insert, update, delete on public.mafia_profiles to anon, authenticated;
grant usage, select on sequence public.mafia_messages_id_seq to anon, authenticated;
