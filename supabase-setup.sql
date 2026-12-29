create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(btrim(name)) between 1 and 16),
  score integer not null check (score between 1 and 100000),
  created_at timestamptz not null default now()
);

alter table public.scores enable row level security;

drop policy if exists "Public can read scores" on public.scores;
create policy "Public can read scores"
  on public.scores for select
  to anon, authenticated
  using (true);

drop policy if exists "Anyone can submit a score" on public.scores;
create policy "Anyone can submit a score"
  on public.scores for insert
  to anon, authenticated
  with check (
    char_length(btrim(name)) between 1 and 16
    and score between 1 and 100000
  );

revoke all on public.scores from anon, authenticated;
grant select on public.scores to anon, authenticated;
grant insert (name, score) on public.scores to anon, authenticated;
