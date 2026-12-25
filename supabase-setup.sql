-- Chelsea's Coachella: run this once in Supabase → SQL Editor → New query → paste → Run.

-- Guest list: name, coming or not, party size (one row per guest, guests can update their own)
create table if not exists public.rsvps (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  name text not null check (char_length(name) between 1 and 80),
  att text not null check (att in ('yes','no')),
  count int not null check (count between 1 and 6),
  updated_at timestamptz not null default now()
);
-- Dietary notes: private (guests see only their own; you see all in the Table Editor)
create table if not exists public.rsvp_private (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  name text check (char_length(name) <= 80),
  diet text check (char_length(diet) <= 120),
  updated_at timestamptz not null default now()
);
create table if not exists public.tracks (
  id bigint generated always as identity primary key,
  user_id uuid default auth.uid() references auth.users on delete set null,
  song text not null check (char_length(song) between 1 and 100),
  artist text not null check (char_length(artist) between 1 and 100),
  name text check (char_length(name) <= 60),
  created_at timestamptz not null default now()
);
create table if not exists public.messages (
  id bigint generated always as identity primary key,
  user_id uuid default auth.uid() references auth.users on delete set null,
  text text not null check (char_length(text) between 1 and 1500),
  name text not null check (char_length(name) between 1 and 60),
  created_at timestamptz not null default now()
);

alter table public.rsvps enable row level security;
alter table public.rsvp_private enable row level security;
alter table public.tracks enable row level security;
alter table public.messages enable row level security;

-- Everyone can read the guest list, lineup and messages
create policy "read rsvps" on public.rsvps for select to anon, authenticated using (true);
create policy "read tracks" on public.tracks for select to anon, authenticated using (true);
create policy "read messages" on public.messages for select to anon, authenticated using (true);

-- Guests add/update only their own RSVP
create policy "add own rsvp" on public.rsvps for insert to authenticated with check (user_id = auth.uid());
create policy "update own rsvp" on public.rsvps for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "read own diet" on public.rsvp_private for select to authenticated using (user_id = auth.uid());
create policy "add own diet" on public.rsvp_private for insert to authenticated with check (user_id = auth.uid());
create policy "update own diet" on public.rsvp_private for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Guests can add songs and messages, but not edit or delete anyone's
create policy "add track" on public.tracks for insert to authenticated with check (user_id = auth.uid());
create policy "add message" on public.messages for insert to authenticated with check (user_id = auth.uid());
