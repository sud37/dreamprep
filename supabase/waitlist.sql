-- Run this in Supabase → SQL Editor

create table if not exists waitlist (
  id uuid primary key default gen_random_uuid(),
  email text unique not null,
  created_at timestamptz default now()
);

alter table waitlist enable row level security;

-- Only needed if you use the publishable key (not the service role key) on the server
create policy "Allow waitlist inserts"
  on waitlist for insert
  to anon, authenticated
  with check (true);
