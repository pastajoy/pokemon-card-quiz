create table if not exists public.site_stats (
  id boolean primary key default true check (id),
  visits bigint not null default 0 check (visits >= 0)
);

insert into public.site_stats (id, visits)
values (true, 0)
on conflict (id) do nothing;

alter table public.site_stats enable row level security;
revoke all on public.site_stats from anon, authenticated;

create or replace function public.register_visit()
returns bigint
language sql
security definer
set search_path = ''
as $$
  insert into public.site_stats as stats (id, visits)
  values (true, 1)
  on conflict (id) do update
  set visits = stats.visits + 1
  returning visits;
$$;

create or replace function public.get_visit_count()
returns bigint
language sql
security definer
set search_path = ''
as $$
  select coalesce((select visits from public.site_stats where id = true), 0);
$$;

revoke all on function public.register_visit() from public;
revoke all on function public.get_visit_count() from public;
grant execute on function public.register_visit() to anon, authenticated;
grant execute on function public.get_visit_count() to anon, authenticated;
