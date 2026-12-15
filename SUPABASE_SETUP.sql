-- Objectiu 947: taules, permisos i bucket per Supabase.
-- Executa aquest script una vegada al SQL Editor del projecte Supabase.

create table if not exists public.objectiu947_data (
  id integer primary key check (id = 1),
  state jsonb not null default 'null'::jsonb,
  version bigint not null default 0,
  updated_at timestamptz not null default now()
);
insert into public.objectiu947_data (id, state, version)
values (1, 'null'::jsonb, 0)
on conflict (id) do nothing;

create table if not exists public.objectiu947_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create or replace function public.is_o947_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.objectiu947_admins
    where user_id = (select auth.uid())
  );
$$;
revoke all on function public.is_o947_admin() from public;
grant execute on function public.is_o947_admin() to authenticated;

alter table public.objectiu947_data enable row level security;
alter table public.objectiu947_admins enable row level security;
grant select on public.objectiu947_data to anon, authenticated;
grant update (state, version, updated_at) on public.objectiu947_data to authenticated;
grant select on public.objectiu947_admins to authenticated;

drop policy if exists "o947 public read data" on public.objectiu947_data;
create policy "o947 public read data" on public.objectiu947_data
  for select to anon, authenticated using (true);
drop policy if exists "o947 admins update data" on public.objectiu947_data;
create policy "o947 admins update data" on public.objectiu947_data
  for update to authenticated
  using (public.is_o947_admin())
  with check (public.is_o947_admin());
drop policy if exists "o947 admins read own role" on public.objectiu947_admins;
create policy "o947 admins read own role" on public.objectiu947_admins
  for select to authenticated using (user_id = (select auth.uid()));

insert into storage.buckets (id, name, public, file_size_limit)
values ('o947-files', 'o947-files', true, 4194304)
on conflict (id) do update set public = true, file_size_limit = 4194304;

drop policy if exists "o947 public read attachments" on storage.objects;
create policy "o947 public read attachments" on storage.objects
  for select to anon, authenticated using (bucket_id = 'o947-files');
drop policy if exists "o947 admin upload attachments" on storage.objects;
create policy "o947 admin upload attachments" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'o947-files' and public.is_o947_admin());
drop policy if exists "o947 admin update attachments" on storage.objects;
create policy "o947 admin update attachments" on storage.objects
  for update to authenticated
  using (bucket_id = 'o947-files' and public.is_o947_admin())
  with check (bucket_id = 'o947-files' and public.is_o947_admin());
drop policy if exists "o947 admin delete attachments" on storage.objects;
create policy "o947 admin delete attachments" on storage.objects
  for delete to authenticated
  using (bucket_id = 'o947-files' and public.is_o947_admin());

-- Després de convidar Bernat a Auth > Users, substitueix el correu següent
-- i executa aquesta consulta per concedir-li el rol d'administrador:
-- insert into public.objectiu947_admins (user_id)
-- select id from auth.users where lower(email) = lower('BERNAT_EMAIL')
-- on conflict (user_id) do nothing;
