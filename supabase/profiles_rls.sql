-- ============================================================================
-- Fix: PostgrestException 42501
--   "new row violates row-level security policy for table profiles"
--
-- Run this in the Supabase Dashboard -> SQL Editor.
--
-- Columns assumed: id (uuid, PK -> auth.users.id), name (text), email (text)
-- Taken from the insert in lib/SignUp.dart. Adjust if your table differs.
-- ============================================================================


-- ----------------------------------------------------------------------------
-- PART 1 — RLS policies (always run this)
-- ----------------------------------------------------------------------------

alter table public.profiles enable row level security;

drop policy if exists "Users can insert own profile" on public.profiles;
create policy "Users can insert own profile"
  on public.profiles for insert
  to authenticated
  with check (auth.uid() = id);

drop policy if exists "Users can view own profile" on public.profiles;
create policy "Users can view own profile"
  on public.profiles for select
  to authenticated
  using (auth.uid() = id);

drop policy if exists "Users can update own profile" on public.profiles;
create policy "Users can update own profile"
  on public.profiles for update
  to authenticated
  using (auth.uid() = id)
  with check (auth.uid() = id);


-- ----------------------------------------------------------------------------
-- PART 2 — Auto-create the profile via trigger (RECOMMENDED)
--
-- Why you likely need this: the error reported "details: Unauthorized", which
-- means the insert ran as the `anon` role, not `authenticated`. That happens
-- when "Confirm email" is ON (Auth -> Providers -> Email): signUp() returns a
-- user but NO session, so there is no JWT and auth.uid() is null when the app
-- immediately inserts. Part 1's policy cannot help in that case.
--
-- This trigger runs as `security definer`, so it bypasses RLS and creates the
-- profile at the moment the auth user is created -- confirmed or not.
--
-- If you use this, DELETE the `.from('profiles').insert({...})` block in
-- lib/SignUp.dart (around line 178) or you will get a duplicate-key error, and
-- pass the name through signUp instead:
--
--   await Supabase.instance.client.auth.signUp(
--     email: emailController.text.trim(),
--     password: passwordController.text.trim(),
--     data: {'name': nameController.text.trim()},
--   );
--
-- ALTERNATIVE to Part 2: turn OFF "Confirm email" in
-- Auth -> Providers -> Email. Then signUp() returns a session and Part 1's
-- insert policy is sufficient on its own.
-- ----------------------------------------------------------------------------

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = ''
as $$
begin
  insert into public.profiles (id, name, email)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'name', ''),
    new.email
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();


-- ----------------------------------------------------------------------------
-- PART 3 — Backfill profiles for users who already signed up
-- ----------------------------------------------------------------------------

insert into public.profiles (id, name, email)
select u.id, coalesce(u.raw_user_meta_data->>'name', ''), u.email
from auth.users u
left join public.profiles p on p.id = u.id
where p.id is null;
