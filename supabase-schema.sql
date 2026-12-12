-- GI Rebound Hammer App – Supabase schema (authenticated user ownership)
-- Run this in Supabase Dashboard > SQL Editor.
create table if not exists public.rebound_tests (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  project text not null,
  area text not null,
  test_date date,
  instrument text,
  standard text,
  direction text,
  readings jsonb not null default '[]'::jsonb,
  reading_count integer,
  mean_rebound numeric,
  notes text,
  created_at timestamptz not null default now()
);

alter table public.rebound_tests enable row level security;

drop policy if exists "Users can read own rebound tests" on public.rebound_tests;
create policy "Users can read own rebound tests"
on public.rebound_tests for select to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert own rebound tests" on public.rebound_tests;
create policy "Users can insert own rebound tests"
on public.rebound_tests for insert to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update own rebound tests" on public.rebound_tests;
create policy "Users can update own rebound tests"
on public.rebound_tests for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete own rebound tests" on public.rebound_tests;
create policy "Users can delete own rebound tests"
on public.rebound_tests for delete to authenticated
using (auth.uid() = user_id);

create index if not exists rebound_tests_user_created_idx
on public.rebound_tests (user_id, created_at desc);
