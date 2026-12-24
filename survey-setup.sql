-- Mary Miles: survey answers (paste into Supabase > SQL Editor > Run)
-- The public site can add answers but cannot read, change or remove them.
create table public.survey_answers (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text check (char_length(name) <= 60),
  favorite text check (char_length(favorite) <= 2000),
  favorite_notes text check (char_length(favorite_notes) <= 2000),
  kept_logging text check (char_length(kept_logging) <= 2000),
  kept_logging_notes text check (char_length(kept_logging_notes) <= 2000),
  confusing text check (char_length(confusing) <= 2000),
  confusing_notes text check (char_length(confusing_notes) <= 2000),
  scripture text check (char_length(scripture) <= 2000),
  scripture_more text check (char_length(scripture_more) <= 2000),
  seeing_miles text check (char_length(seeing_miles) <= 2000),
  add_one_thing text check (char_length(add_one_thing) <= 2000),
  never_change text check (char_length(never_change) <= 2000),
  another_journey text check (char_length(another_journey) <= 2000),
  who_to_invite text check (char_length(who_to_invite) <= 2000)
);
alter table public.survey_answers enable row level security;
revoke all on public.survey_answers from anon, authenticated;
grant insert (name, favorite, favorite_notes, kept_logging, kept_logging_notes, confusing, confusing_notes, scripture, scripture_more, seeing_miles, add_one_thing, never_change, another_journey, who_to_invite) on public.survey_answers to anon;
create policy "anyone adds survey answers" on public.survey_answers for insert to anon with check (true);
