-- PCS Margdarshan: one row of saved progress per user.
-- Run this once in Supabase: SQL Editor > New query > paste > Run.

create table if not exists public.pcsm_progress (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  state      jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  constraint pcsm_progress_state_size check (pg_column_size(state) < 2000000)
);

-- Row-level security: each signed-in user can see and change only their own row.
alter table public.pcsm_progress enable row level security;

drop policy if exists "read own progress"   on public.pcsm_progress;
drop policy if exists "insert own progress" on public.pcsm_progress;
drop policy if exists "update own progress" on public.pcsm_progress;
drop policy if exists "delete own progress" on public.pcsm_progress;

create policy "read own progress" on public.pcsm_progress
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "insert own progress" on public.pcsm_progress
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "update own progress" on public.pcsm_progress
  for update to authenticated using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "delete own progress" on public.pcsm_progress
  for delete to authenticated using ((select auth.uid()) = user_id);

-- Visitors who are not signed in get no access at all.
revoke all on public.pcsm_progress from anon;
grant select, insert, update, delete on public.pcsm_progress to authenticated;
