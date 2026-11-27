-- ============================================================================
-- Migration: Add source_urls to public.company_questions
-- ============================================================================

alter table public.company_questions
  add column if not exists source_urls jsonb not null default '[]'::jsonb;
