-- Fitness Tracker — Supabase setup
-- Paste this whole file into your Supabase project:
--   Dashboard → SQL Editor → New query → paste → Run
--
-- Design: one row per user. The whole tracker state (goals, diary days,
-- water, exercise, weights, custom foods) is stored as JSONB in `state`.
-- Row Level Security makes sure each signed-in user can only ever read or
-- write the row whose user_id matches their own auth id — so friends who
-- create accounts on the same site can never see each other's data.

create table if not exists public.tracker_state (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  state      jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Keep updated_at fresh on every write.
create or replace function public.touch_tracker_state()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists tracker_state_touch on public.tracker_state;
create trigger tracker_state_touch
  before update on public.tracker_state
  for each row execute function public.touch_tracker_state();

-- Row Level Security: on, with owner-only policies.
alter table public.tracker_state enable row level security;

drop policy if exists "own row: select" on public.tracker_state;
create policy "own row: select"
  on public.tracker_state for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "own row: insert" on public.tracker_state;
create policy "own row: insert"
  on public.tracker_state for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "own row: update" on public.tracker_state;
create policy "own row: update"
  on public.tracker_state for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "own row: delete" on public.tracker_state;
create policy "own row: delete"
  on public.tracker_state for delete
  to authenticated
  using (auth.uid() = user_id);

-- Table privileges for signed-in users (RLS above still decides which
-- rows they can touch). Anonymous visitors get nothing.
grant select, insert, update, delete on public.tracker_state to authenticated;
revoke all on public.tracker_state from anon;
