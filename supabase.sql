-- À coller dans Supabase : SQL Editor > New query > Run
create table if not exists public.state (
  user_id uuid primary key references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.state enable row level security;
create policy "ma ligne uniquement" on public.state
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
