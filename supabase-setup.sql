-- Mary Miles: shared database tables (paste into Supabase > SQL Editor > Run)
create table walkers (
  id text primary key,
  name text not null check (char_length(name) between 1 and 24),
  color text,
  created_at timestamptz default now()
);
create table entries (
  id text primary key,
  walker_id text not null references walkers(id) on delete cascade,
  miles numeric not null check (miles > 0 and miles <= 60),
  activity text default 'walk',
  day date not null,
  created_at timestamptz default now()
);
alter table walkers enable row level security;
alter table entries enable row level security;
create policy "anyone reads walkers" on walkers for select using (true);
create policy "anyone adds walkers" on walkers for insert with check (true);
create policy "anyone reads entries" on entries for select using (true);
create policy "anyone adds entries" on entries for insert with check (true);
create policy "anyone removes entries" on entries for delete using (true);

-- Added Nov 29: let walkers change their name or leave the journey
grant update, delete on public.walkers to anon;
create policy "anyone renames walkers" on walkers for update using (true) with check (true);
create policy "anyone removes walkers" on walkers for delete using (true);
