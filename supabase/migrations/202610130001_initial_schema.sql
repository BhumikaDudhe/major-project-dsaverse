create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  display_name text not null default 'Apprentice' check (char_length(display_name) between 1 and 60),
  language text not null default 'EN' check (language in ('EN', 'HI')),
  avatar text not null default 'apprentice' check (avatar in ('apprentice', 'scholar', 'wayfinder', 'spark')),
  daily_goal_minutes integer check (daily_goal_minutes is null or daily_goal_minutes between 5 and 240),
  onboarding_complete boolean not null default false,
  assessment_score integer check (assessment_score is null or assessment_score between 0 and 3),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.game_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  world_id text not null default 'logic-forest',
  board_position integer not null default 1 check (board_position between 1 and 30),
  xp integer not null default 0 check (xp >= 0),
  level integer not null default 1 check (level >= 1),
  state jsonb not null default '{"worldId":"logic-forest","position":1,"checkpoint":1,"xp":0,"level":1,"rolls":0,"completedChallenges":[],"claimedRewards":[],"unlockedWorldIds":["logic-forest"],"won":false}'::jsonb check (jsonb_typeof(state) = 'object'),
  updated_at timestamptz not null default now()
);

create table if not exists public.learning_worlds (
  id text primary key,
  name text not null,
  summary text not null,
  order_index integer not null unique,
  prerequisite_world_id text references public.learning_worlds(id),
  preview_enabled boolean not null default true
);

insert into public.learning_worlds (id, name, summary, order_index, prerequisite_world_id) values
  ('logic-forest', 'Logic Forest', 'Variables, conditions, loops, functions, dry runs', 1, null),
  ('array-kingdom', 'Array Kingdom', 'Indexing, searching, two pointers, prefix sums', 2, 'logic-forest'),
  ('sorting-citadel', 'Sorting Citadel', 'Bubble, insertion, selection, merge, quicksort', 3, 'array-kingdom'),
  ('recursion-maze', 'Recursion Mirror Maze', 'Call stacks, base cases, backtracking', 4, 'sorting-citadel'),
  ('linked-caverns', 'Linked List Caverns', 'Nodes, references, insertion, deletion, reversal', 5, 'recursion-maze'),
  ('structure-tower', 'Stack and Queue Tower', 'Push, pop, enqueue, dequeue, applications', 6, 'linked-caverns'),
  ('wisdom-tree', 'Tree of Wisdom', 'Binary trees, BSTs, traversals, heaps', 7, 'structure-tower'),
  ('graph-portal', 'Graph Portal', 'Representation, BFS, DFS, shortest paths', 8, 'wisdom-tree'),
  ('dp-realm', 'Dynamic Programming Realm', 'Memoization, tabulation, progressive DP', 9, 'graph-portal')
on conflict (id) do update set name = excluded.name, summary = excluded.summary, order_index = excluded.order_index, prerequisite_world_id = excluded.prerequisite_world_id;

alter table public.profiles enable row level security;
alter table public.game_progress enable row level security;
alter table public.learning_worlds enable row level security;

drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own" on public.profiles for select to authenticated using ((select auth.uid()) = id);
drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own" on public.profiles for insert to authenticated with check ((select auth.uid()) = id);
drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own" on public.profiles for update to authenticated using ((select auth.uid()) = id) with check ((select auth.uid()) = id);

drop policy if exists "game_progress_select_own" on public.game_progress;
create policy "game_progress_select_own" on public.game_progress for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists "game_progress_insert_own" on public.game_progress;
create policy "game_progress_insert_own" on public.game_progress for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists "game_progress_update_own" on public.game_progress;
create policy "game_progress_update_own" on public.game_progress for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

drop policy if exists "learning_worlds_read" on public.learning_worlds;
create policy "learning_worlds_read" on public.learning_worlds for select to anon, authenticated using (true);

create or replace function public.create_profile_for_new_user()
returns trigger
language plpgsql
security definer set search_path = ''
as $$
begin
  insert into public.profiles (id, email, display_name, avatar)
  values (
    new.id,
    new.email,
    coalesce(
      nullif(new.raw_user_meta_data ->> 'display_name', ''),
      nullif(new.raw_user_meta_data ->> 'full_name', ''),
      nullif(new.raw_user_meta_data ->> 'name', ''),
      split_part(coalesce(new.email, ''), '@', 1),
      'Apprentice'
    ),
    coalesce(nullif(new.raw_user_meta_data ->> 'avatar', ''), 'scholar')
  )
  on conflict (id) do update set
    email = excluded.email,
    display_name = coalesce(nullif(excluded.display_name, 'Apprentice'), public.profiles.display_name),
    updated_at = now();

  insert into public.game_progress (user_id) values (new.id)
  on conflict (user_id) do nothing;

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.create_profile_for_new_user();

grant select on public.learning_worlds to anon, authenticated;
grant select, insert, update on public.profiles to authenticated;
grant select, insert, update on public.game_progress to authenticated;


-- ============================================================================
-- DSA LEARNING PATH (Universal curriculum across all houses)
-- ============================================================================

create table if not exists public.dsa_topics (
  id text primary key,
  title text not null,
  hindi_title text,
  unit text not null,
  level text not null check (level in ('Start here', 'Foundation', 'Core', 'Advanced')),
  estimated_time text not null,
  color text not null default 'cyan',
  order_index integer not null unique
);

create table if not exists public.dsa_subtopics (
  id text primary key,
  topic_id text not null references public.dsa_topics(id) on delete cascade,
  title text not null,
  hindi_title text,
  duration text not null default '10 min',
  summary_en text not null,
  summary_hi text,
  code_snippet text,
  time_complexity text,
  space_complexity text,
  interview_tip_en text,
  interview_tip_hi text,
  order_index integer not null
);

create table if not exists public.user_lesson_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  subtopic_id text not null references public.dsa_subtopics(id) on delete cascade,
  completed boolean not null default true,
  completed_at timestamptz not null default now(),
  unique (user_id, subtopic_id)
);

alter table public.dsa_topics enable row level security;
alter table public.dsa_subtopics enable row level security;
alter table public.user_lesson_progress enable row level security;

drop policy if exists "dsa_topics_read_all" on public.dsa_topics;
create policy "dsa_topics_read_all" on public.dsa_topics for select to anon, authenticated using (true);

drop policy if exists "dsa_subtopics_read_all" on public.dsa_subtopics;
create policy "dsa_subtopics_read_all" on public.dsa_subtopics for select to anon, authenticated using (true);

drop policy if exists "user_lesson_progress_own" on public.user_lesson_progress;
create policy "user_lesson_progress_own" on public.user_lesson_progress
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

grant select on public.dsa_topics to anon, authenticated;
grant select on public.dsa_subtopics to anon, authenticated;
grant select, insert, update, delete on public.user_lesson_progress to authenticated;

-- Seed DSA Topics (Same for all 4 houses)
insert into public.dsa_topics (id, title, hindi_title, unit, level, estimated_time, color, order_index) values
  ('basics', 'Programming basics', 'Programming ki basics', '01', 'Start here', '2.5 hrs', 'mint', 1),
  ('arrays', 'Arrays & strings', 'Arrays aur strings', '02', 'Foundation', '4.5 hrs', 'cyan', 2),
  ('search', 'Searching', 'Searching', '03', 'Foundation', '3 hrs', 'violet', 3),
  ('sorting', 'Sorting algorithms', 'Sorting algorithms', '04', 'Foundation', '3.5 hrs', 'amber', 4),
  ('linked_list', 'Linked lists', 'Linked lists', '05', 'Core', '4 hrs', 'mint', 5),
  ('stack_queue', 'Stacks & queues', 'Stacks aur queues', '06', 'Core', '3.5 hrs', 'cyan', 6),
  ('recursion', 'Recursion & backtracking', 'Recursion aur backtracking', '07', 'Core', '4 hrs', 'rose', 7),
  ('trees', 'Trees & binary search trees', 'Trees aur binary search trees', '08', 'Core', '5 hrs', 'amber', 8),
  ('heaps', 'Heaps & priority queues', 'Heaps aur priority queues', '09', 'Advanced', '3.5 hrs', 'violet', 9),
  ('graphs', 'Graphs & traversals', 'Graphs aur traversals', '10', 'Advanced', '5.5 hrs', 'mint', 10),
  ('dp', 'Dynamic programming', 'Dynamic programming', '11', 'Advanced', '6 hrs', 'rose', 11)
on conflict (id) do update set
  title = excluded.title,
  hindi_title = excluded.hindi_title,
  unit = excluded.unit,
  level = excluded.level,
  estimated_time = excluded.estimated_time,
  color = excluded.color,
  order_index = excluded.order_index;


-- ============================================================================
-- DSA LEARNING PATH (Universal curriculum across all houses)
-- ============================================================================

create table if not exists public.dsa_topics (
  id text primary key,
  title text not null,
  hindi_title text,
  unit text not null,
  level text not null check (level in ('Start here', 'Foundation', 'Core', 'Advanced')),
  estimated_time text not null,
  color text not null default 'cyan',
  order_index integer not null unique
);

create table if not exists public.dsa_subtopics (
  id text primary key,
  topic_id text not null references public.dsa_topics(id) on delete cascade,
  title text not null,
  hindi_title text,
  duration text not null default '10 min',
  summary_en text not null,
  summary_hi text,
  code_snippet text,
  time_complexity text,
  space_complexity text,
  interview_tip_en text,
  interview_tip_hi text,
  order_index integer not null
);

create table if not exists public.user_lesson_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  subtopic_id text not null references public.dsa_subtopics(id) on delete cascade,
  completed boolean not null default true,
  completed_at timestamptz not null default now(),
  unique (user_id, subtopic_id)
);

alter table public.dsa_topics enable row level security;
alter table public.dsa_subtopics enable row level security;
alter table public.user_lesson_progress enable row level security;

drop policy if exists "dsa_topics_read_all" on public.dsa_topics;
create policy "dsa_topics_read_all" on public.dsa_topics for select to anon, authenticated using (true);

drop policy if exists "dsa_subtopics_read_all" on public.dsa_subtopics;
create policy "dsa_subtopics_read_all" on public.dsa_subtopics for select to anon, authenticated using (true);

drop policy if exists "user_lesson_progress_own" on public.user_lesson_progress;
create policy "user_lesson_progress_own" on public.user_lesson_progress
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

grant select on public.dsa_topics to anon, authenticated;
grant select on public.dsa_subtopics to anon, authenticated;
grant select, insert, update, delete on public.user_lesson_progress to authenticated;

-- Seed DSA Topics (Same for all 4 houses)
insert into public.dsa_topics (id, title, hindi_title, unit, level, estimated_time, color, order_index) values
  ('basics', 'Programming basics', 'Programming ki basics', '01', 'Start here', '2.5 hrs', 'mint', 1),
  ('arrays', 'Arrays & strings', 'Arrays aur strings', '02', 'Foundation', '4.5 hrs', 'cyan', 2),
  ('search', 'Searching', 'Searching', '03', 'Foundation', '3 hrs', 'violet', 3),
  ('sorting', 'Sorting algorithms', 'Sorting algorithms', '04', 'Foundation', '3.5 hrs', 'amber', 4),
  ('linked_list', 'Linked lists', 'Linked lists', '05', 'Core', '4 hrs', 'mint', 5),
  ('stack_queue', 'Stacks & queues', 'Stacks aur queues', '06', 'Core', '3.5 hrs', 'cyan', 6),
  ('recursion', 'Recursion & backtracking', 'Recursion aur backtracking', '07', 'Core', '4 hrs', 'rose', 7),
  ('trees', 'Trees & binary search trees', 'Trees aur binary search trees', '08', 'Core', '5 hrs', 'amber', 8),
  ('heaps', 'Heaps & priority queues', 'Heaps aur priority queues', '09', 'Advanced', '3.5 hrs', 'violet', 9),
  ('graphs', 'Graphs & traversals', 'Graphs aur traversals', '10', 'Advanced', '5.5 hrs', 'mint', 10),
  ('dp', 'Dynamic programming', 'Dynamic programming', '11', 'Advanced', '6 hrs', 'rose', 11)
on conflict (id) do update set
  title = excluded.title,
  hindi_title = excluded.hindi_title,
  unit = excluded.unit,
  level = excluded.level,
  estimated_time = excluded.estimated_time,
  color = excluded.color,
  order_index = excluded.order_index;
