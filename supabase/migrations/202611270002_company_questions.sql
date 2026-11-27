-- ============================================================================
-- Company Questions & Interview Practice
-- Migration: 202611270002_company_questions.sql
-- ============================================================================

-- 1. Company Questions Table (Display questions for Coding & MCQ)
create table if not exists public.company_questions (
  id text primary key,
  company text not null check (company in ('tcs', 'infosys', 'cognizant', 'accenture', 'google', 'amazon', 'microsoft')),
  type text not null check (type in ('coding', 'mcq')),
  title text not null,
  topic text not null,
  difficulty text not null check (difficulty in ('easy', 'medium', 'hard')),
  reported_year int,
  source text,
  verified boolean not null default false,
  xp int not null,
  statement text,
  examples jsonb,
  constraints text,
  hints jsonb,
  options jsonb,
  explanation text,
  sort_order int default 0
);

-- 2. Secret Answers Table (Never directly accessible by browser clients)
create table if not exists public.company_question_answers (
  question_id text primary key references public.company_questions(id) on delete cascade,
  correct_index int not null check (correct_index between 0 and 3)
);

-- 3. User Company Question Progress (Self-practice and MCQ completions)
create table if not exists public.user_company_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  question_id text not null references public.company_questions(id) on delete cascade,
  solved_at timestamptz not null default now(),
  xp_awarded int not null default 0,
  primary key (user_id, question_id)
);

-- Enable Row Level Security (RLS)
alter table public.company_questions enable row level security;
alter table public.company_question_answers enable row level security;
alter table public.user_company_progress enable row level security;

-- RLS Policies:
-- company_questions: everyone can read questions
drop policy if exists "company_questions_read_all" on public.company_questions;
create policy "company_questions_read_all" on public.company_questions
  for select to anon, authenticated using (true);

-- company_question_answers: NO select policy for anon/authenticated (protected server-side secret)
-- Clients cannot select directly from company_question_answers.

-- user_company_progress: users can only view and insert their own progress
drop policy if exists "user_company_progress_select_own" on public.user_company_progress;
create policy "user_company_progress_select_own" on public.user_company_progress
  for select to authenticated using ((select auth.uid()) = user_id);

drop policy if exists "user_company_progress_insert_own" on public.user_company_progress;
create policy "user_company_progress_insert_own" on public.user_company_progress
  for insert to authenticated with check ((select auth.uid()) = user_id);

-- Grants
grant select on public.company_questions to anon, authenticated;
grant select, insert on public.user_company_progress to authenticated;

-- 4. RPC: Submit MCQ Answer
create or replace function public.submit_mcq_answer(
  p_question_id text,
  p_selected int
)
returns json
language plpgsql
security definer
set search_path = public
as $$
declare
  v_uid uuid;
  v_xp int;
  v_explanation text;
  v_correct_index int;
  v_is_correct boolean;
  v_xp_awarded int := 0;
begin
  v_uid := auth.uid();
  if v_uid is null then
    raise exception 'Unauthorized: authentication required';
  end if;

  if p_selected is null or p_selected < 0 or p_selected > 3 then
    raise exception 'Invalid option index: must be between 0 and 3';
  end if;

  -- Validate question existence and type
  select q.xp, q.explanation
    into v_xp, v_explanation
    from public.company_questions q
   where q.id = p_question_id and q.type = 'mcq';

  if not found then
    raise exception 'MCQ Question not found: %', p_question_id;
  end if;

  -- Fetch correct answer from protected answers table
  select a.correct_index
    into v_correct_index
    from public.company_question_answers a
   where a.question_id = p_question_id;

  if not found then
    raise exception 'Answer key not found for question: %', p_question_id;
  end if;

  v_is_correct := (v_correct_index = p_selected);

  -- Award XP only once on correct answer
  if v_is_correct then
    insert into public.user_company_progress (user_id, question_id, xp_awarded, solved_at)
    values (v_uid, p_question_id, v_xp, now())
    on conflict (user_id, question_id) do nothing;

    if found then
      v_xp_awarded := v_xp;
    else
      v_xp_awarded := 0;
    end if;
  else
    v_xp_awarded := 0;
  end if;

  return json_build_object(
    'correct', v_is_correct,
    'correct_index', v_correct_index,
    'explanation', coalesce(v_explanation, ''),
    'xp_awarded', v_xp_awarded
  );
end;
$$;

-- 5. RPC: Mark Coding Question Practiced
create or replace function public.mark_coding_practiced(
  p_question_id text
)
returns json
language plpgsql
security definer
set search_path = public
as $$
declare
  v_uid uuid;
  v_xp int;
  v_xp_awarded int := 0;
begin
  v_uid := auth.uid();
  if v_uid is null then
    raise exception 'Unauthorized: authentication required';
  end if;

  select q.xp
    into v_xp
    from public.company_questions q
   where q.id = p_question_id and q.type = 'coding';

  if not found then
    raise exception 'Coding question not found: %', p_question_id;
  end if;

  insert into public.user_company_progress (user_id, question_id, xp_awarded, solved_at)
  values (v_uid, p_question_id, v_xp, now())
  on conflict (user_id, question_id) do nothing;

  if found then
    v_xp_awarded := v_xp;
  else
    v_xp_awarded := 0;
  end if;

  return json_build_object(
    'xp_awarded', v_xp_awarded
  );
end;
$$;

grant execute on function public.submit_mcq_answer(text, int) to authenticated;
grant execute on function public.mark_coding_practiced(text) to authenticated;
