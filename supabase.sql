-- Run once in a NEW Supabase project, in SQL Editor.
create table public.jpt_workspaces (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 revision bigint not null default 1 check (revision > 0),
 payload jsonb not null default '{"assets":[],"events":[]}'::jsonb check (jsonb_typeof(payload)='object')
);
create table public.jpt_members (
 workspace_id uuid not null references public.jpt_workspaces(id) on delete cascade,
 user_id uuid not null unique references auth.users(id) on delete cascade,
 primary key(workspace_id,user_id)
);
alter table public.jpt_workspaces enable row level security;
alter table public.jpt_members enable row level security;
revoke all on public.jpt_workspaces,public.jpt_members from anon,authenticated;
grant select on public.jpt_members to authenticated;
grant select,update on public.jpt_workspaces to authenticated;
create policy "See own membership" on public.jpt_members for select to authenticated using (user_id=(select auth.uid()));
create policy "Read team inventory" on public.jpt_workspaces for select to authenticated using (exists(select 1 from public.jpt_members m where m.workspace_id=id and m.user_id=(select auth.uid())));
create policy "Update team inventory" on public.jpt_workspaces for update to authenticated using (exists(select 1 from public.jpt_members m where m.workspace_id=id and m.user_id=(select auth.uid()))) with check (exists(select 1 from public.jpt_members m where m.workspace_id=id and m.user_id=(select auth.uid())));
-- Live updates: clients also poll every five seconds as a fallback.
alter publication supabase_realtime add table public.jpt_workspaces;
insert into public.jpt_workspaces(name) values('JPT Productions');
-- AFTER you create Auth users in the dashboard, add the owner and each invited crew member.
-- Replace emails in the next statement and run it separately (without the comment markers).
-- insert into public.jpt_members(workspace_id,user_id)
-- select w.id,u.id from public.jpt_workspaces w cross join auth.users u
-- where w.name='JPT Productions' and lower(u.email) in ('owner@example.com','crew@example.com');
-- To remove access: delete from public.jpt_members where user_id=(select id from auth.users where lower(email)='crew@example.com');
