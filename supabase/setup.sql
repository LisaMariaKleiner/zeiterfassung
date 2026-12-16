-- Zeiterfassung: Tabelle für den Cloud-Sync mit Row-Level-Security.
-- Jede angemeldete Person kann ausschließlich ihre eigene Zeile lesen und schreiben.

create table if not exists public.zeit_state (
  user_id    uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.zeit_state enable row level security;

drop policy if exists "eigene Daten lesen" on public.zeit_state;
drop policy if exists "eigene Daten anlegen" on public.zeit_state;
drop policy if exists "eigene Daten ändern" on public.zeit_state;

create policy "eigene Daten lesen" on public.zeit_state
  for select to authenticated using ((select auth.uid()) = user_id);

create policy "eigene Daten anlegen" on public.zeit_state
  for insert to authenticated with check ((select auth.uid()) = user_id);

create policy "eigene Daten ändern" on public.zeit_state
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

-- Kein Zugriff für nicht angemeldete Besucher.
revoke all on public.zeit_state from anon;
grant select, insert, update on public.zeit_state to authenticated;
