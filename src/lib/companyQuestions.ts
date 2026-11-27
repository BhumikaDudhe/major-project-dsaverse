import { supabase, supabaseConfigured } from './supabase'
import demoData from '../data/companyQuestionsDemo.json'

export interface CompanyQuestion {
  id: string
  company: string
  type: 'coding' | 'mcq'
  title: string
  topic: string
  difficulty: 'easy' | 'medium' | 'hard'
  reported_year: number | null
  source: string | null
  source_urls?: { label: string; url: string }[]
  verified: boolean
  xp: number
  statement: string
  examples?: { input: string; output: string; explanation?: string }[]
  constraints?: string
  hints?: string[]
  options?: string[]
  explanation?: string
  sort_order: number
}

export interface UserProgressItem {
  question_id: string
  solved_at: string
  xp_awarded: number
}

export interface McqSubmitResult {
  correct: boolean
  correct_index: number
  explanation: string
  xp_awarded: number
}

const LOCAL_STORAGE_PREFIX = 'dsaverse_company_progress_'

function getLocalProgress(userId?: string | null): Record<string, UserProgressItem> {
  try {
    const key = `${LOCAL_STORAGE_PREFIX}${userId || 'guest'}`
    const raw = localStorage.getItem(key)
    return raw ? JSON.parse(raw) : {}
  } catch {
    return {}
  }
}

function saveLocalProgress(userId: string | null | undefined, data: Record<string, UserProgressItem>) {
  try {
    const key = `${LOCAL_STORAGE_PREFIX}${userId || 'guest'}`
    localStorage.setItem(key, JSON.stringify(data))
  } catch {}
}

/**
 * Fetch list of questions for a company from Supabase, or fall back to bundled demo data.
 */
export async function fetchQuestions(company: string): Promise<{
  questions: CompanyQuestion[]
  isDemo: boolean
  error?: string
}> {
  const normalizedCompany = company.trim().toLowerCase()

  if (supabase && supabaseConfigured) {
    try {
      const { data, error } = await supabase
        .from('company_questions')
        .select('*')
        .eq('company', normalizedCompany)
        .order('sort_order', { ascending: true })

      if (!error && data && data.length > 0) {
        return {
          questions: data as CompanyQuestion[],
          isDemo: false
        }
      }
    } catch (err: unknown) {
      console.warn('Supabase fetchQuestions failed, falling back to demo data:', err)
    }
  }

  // Fallback to bundled demo dataset
  const demoList = (demoData.questions as CompanyQuestion[]).filter(
    (q) => q.company.toLowerCase() === normalizedCompany
  )

  return {
    questions: demoList,
    isDemo: true
  }
}

/**
 * Fetch progress records for questions solved by user.
 */
export async function fetchProgress(userId?: string | null): Promise<Record<string, UserProgressItem>> {
  const localMap = getLocalProgress(userId)

  if (supabase && supabaseConfigured && userId && userId !== 'demo-wizard' && userId !== 'preview-apprentice') {
    try {
      const { data, error } = await supabase
        .from('user_company_progress')
        .select('*')
        .eq('user_id', userId)

      if (!error && data) {
        const remoteMap: Record<string, UserProgressItem> = { ...localMap }
        for (const item of data) {
          remoteMap[item.question_id] = {
            question_id: item.question_id,
            solved_at: item.solved_at,
            xp_awarded: item.xp_awarded
          }
        }
        return remoteMap
      }
    } catch (err: unknown) {
      console.warn('Supabase fetchProgress failed:', err)
    }
  }

  return localMap
}

/**
 * Submit an answer for an MCQ question.
 * Calls RPC submit_mcq_answer on Supabase, or checks locally in demo mode.
 */
export async function submitMcq(
  questionId: string,
  selected: number,
  userId?: string | null
): Promise<McqSubmitResult> {
  const localProgress = getLocalProgress(userId)
  const isAlreadySolved = !!localProgress[questionId]

  if (supabase && supabaseConfigured && userId && userId !== 'demo-wizard' && userId !== 'preview-apprentice') {
    try {
      const { data, error } = await supabase.rpc('submit_mcq_answer', {
        p_question_id: questionId,
        p_selected: selected
      })

      if (!error && data) {
        const result = data as McqSubmitResult
        if (result.correct) {
          localProgress[questionId] = {
            question_id: questionId,
            solved_at: new Date().toISOString(),
            xp_awarded: result.xp_awarded
          }
          saveLocalProgress(userId, localProgress)
        }
        return result
      }
    } catch (err: unknown) {
      console.warn('RPC submit_mcq_answer failed, checking demo data:', err)
    }
  }

  // Local demo fallback
  const demoAnswers = (demoData.demoAnswers as Record<string, number>) || {}
  const correctIdx = demoAnswers[questionId] ?? 0
  const isCorrect = selected === correctIdx
  const targetQ = (demoData.questions as CompanyQuestion[]).find((q) => q.id === questionId)
  const xpAmount = targetQ?.xp || 10
  const xpAwarded = isCorrect && !isAlreadySolved ? xpAmount : 0

  if (isCorrect) {
    localProgress[questionId] = {
      question_id: questionId,
      solved_at: new Date().toISOString(),
      xp_awarded: isAlreadySolved ? 0 : xpAmount
    }
    saveLocalProgress(userId, localProgress)
  }

  return {
    correct: isCorrect,
    correct_index: correctIdx,
    explanation:
      targetQ?.explanation ||
      'This question tests core systems intuition and algorithmic reasoning under real-world scale.',
    xp_awarded: xpAwarded
  }
}

/**
 * Mark a coding question as practiced.
 * Calls RPC mark_coding_practiced on Supabase, or records locally in demo mode.
 */
export async function markCodingPracticed(
  questionId: string,
  xp: number,
  userId?: string | null
): Promise<{ xp_awarded: number }> {
  const localProgress = getLocalProgress(userId)
  const isAlreadySolved = !!localProgress[questionId]

  if (supabase && supabaseConfigured && userId && userId !== 'demo-wizard' && userId !== 'preview-apprentice') {
    try {
      const { data, error } = await supabase.rpc('mark_coding_practiced', {
        p_question_id: questionId
      })

      if (!error && data) {
        const xpAwarded = (data as { xp_awarded: number }).xp_awarded ?? 0
        localProgress[questionId] = {
          question_id: questionId,
          solved_at: new Date().toISOString(),
          xp_awarded: xpAwarded
        }
        saveLocalProgress(userId, localProgress)
        return { xp_awarded: xpAwarded }
      }
    } catch (err: unknown) {
      console.warn('RPC mark_coding_practiced failed, recording locally:', err)
    }
  }

  // Local demo mode
  const xpAwarded = isAlreadySolved ? 0 : xp
  localProgress[questionId] = {
    question_id: questionId,
    solved_at: new Date().toISOString(),
    xp_awarded: isAlreadySolved ? 0 : xp
  }
  saveLocalProgress(userId, localProgress)

  return { xp_awarded: xpAwarded }
}

/**
 * Get count of practice questions available for a company.
 */
export function getDemoQuestionCount(company: string): number {
  const normalized = company.trim().toLowerCase()
  const matching = (demoData.questions as CompanyQuestion[]).filter(
    (q) => q.company.toLowerCase() === normalized
  )
  return matching.length
}
