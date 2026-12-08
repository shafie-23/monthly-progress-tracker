-- Monthly Progress Tracker v3.2 Cloud database
-- Run this entire script in Supabase SQL Editor.

create table if not exists public.tracker_activities (
  user_id uuid primary key references auth.users(id) on delete cascade,
  activities jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.tracker_months (
  user_id uuid not null references auth.users(id) on delete cascade,
  year integer not null check (year between 2026 and 2030),
  month integer not null check (month between 0 and 11),
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, year, month)
);

alter table public.tracker_activities enable row level security;
alter table public.tracker_months enable row level security;

drop policy if exists "tracker activities own rows" on public.tracker_activities;
create policy "tracker activities own rows"
on public.tracker_activities
for all
to authenticated
using (user_id = auth.uid())
with check (user_id = auth.uid());

drop policy if exists "tracker months own rows" on public.tracker_months;
create policy "tracker months own rows"
on public.tracker_months
for all
to authenticated
using (user_id = auth.uid())
with check (user_id = auth.uid());

-- Data API access for the authenticated client.
grant select, insert, update, delete on public.tracker_activities to authenticated;
grant select, insert, update, delete on public.tracker_months to authenticated;
