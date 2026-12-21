-- Run once in your own Supabase SQL Editor. No real inventory is stored in GitHub.
create table if not exists public.inventory_workspaces (
 owner uuid primary key references auth.users(id) on delete cascade,
 revision bigint not null default 1 check (revision > 0),
 payload jsonb not null check (jsonb_typeof(payload) = 'object')
);
alter table public.inventory_workspaces enable row level security;
revoke all on public.inventory_workspaces from anon;
grant select, insert, update on public.inventory_workspaces to authenticated;
create policy "Read own inventory" on public.inventory_workspaces for select to authenticated using ((select auth.uid()) = owner);
create policy "Insert own inventory" on public.inventory_workspaces for insert to authenticated with check ((select auth.uid()) = owner);
create policy "Update own inventory" on public.inventory_workspaces for update to authenticated using ((select auth.uid()) = owner) with check ((select auth.uid()) = owner);
