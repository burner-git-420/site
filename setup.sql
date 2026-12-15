-- Run this in Supabase > SQL Editor

create table public.visitors (
  id bigint generated always as identity primary key,
  ip text,
  user_agent text,
  created_at timestamptz not null default now()
);

alter table public.visitors enable row level security;

-- Allow the public (anon key) to INSERT only. Nobody can read rows via the anon key;
-- view them in the Supabase dashboard (Table Editor) instead.
create policy "anon can insert visitors"
  on public.visitors
  for insert
  to anon
  with check (true);
