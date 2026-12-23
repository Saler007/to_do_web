  -- create table public.todo_data to store todo data for each user
create table if not exists public.todo_data (
  user_id uuid primary key references auth.users (id) on delete cascade,
  tasks jsonb not null default '[]'::jsonb
    check (jsonb_typeof(tasks) = 'array'),
  lists jsonb not null default '[]'::jsonb
    check (jsonb_typeof(lists) = 'array'),
  updated_at timestamptz not null default now()
);

-- alter table public.todo_data enable row level security;
alter table public.todo_data enable row level security;

-- drop existing policies if they exist and create new ones for authenticated users
drop policy if exists "Users can read their own todo data"
  on public.todo_data;
create policy "Users can read their own todo data"
  on public.todo_data
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

-- drop policy if exists "Users can insert their own todo data"
drop policy if exists "Users can insert their own todo data"
  on public.todo_data;
create policy "Users can insert their own todo data"
  on public.todo_data
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

-- drop policy if exists "Users can update their own todo data"
drop policy if exists "Users can update their own todo data"
  on public.todo_data;
create policy "Users can update their own todo data"
  on public.todo_data
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

-- grant select, insert, update on public.todo_data to authenticated;
grant select, insert, update on public.todo_data to authenticated;
