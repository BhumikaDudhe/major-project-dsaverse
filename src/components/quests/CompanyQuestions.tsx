import { useEffect, useMemo, useState } from 'react'
import {
  AlertCircle,
  ArrowLeft,
  Check,
  CheckCircle2,
  ChevronDown,
  ChevronRight,
  CirclePlay,
  ExternalLink,
  Flame,
  Lightbulb,
  RotateCcw,
  Sparkles,
  XCircle
} from 'lucide-react'
import {
  fetchProgress,
  fetchQuestions,
  markCodingPracticed,
  submitMcq,
  type CompanyQuestion,
  type McqSubmitResult,
  type UserProgressItem
} from '../../lib/companyQuestions'
import { useAuth } from '../../lib/auth'
import type { Language } from '../../data'

interface Props {
  company: string
  language: Language
  onBack: () => void
  onEarnXp?: (amount: number) => void
}

export function CompanyQuestions({ company, language, onBack, onEarnXp }: Props) {
  const auth = useAuth()
  const hi = language === 'HI'

  const [loading, setLoading] = useState(true)
  const [questions, setQuestions] = useState<CompanyQuestion[]>([])
  const [progress, setProgress] = useState<Record<string, UserProgressItem>>({})
  const [isDemo, setIsDemo] = useState(false)

  // Filters
  const [typeFilter, setTypeFilter] = useState<'All' | 'coding' | 'mcq'>('All')
  const [topicFilter, setTopicFilter] = useState('All')
  const [difficultyFilter, setDifficultyFilter] = useState<'All' | 'easy' | 'medium' | 'hard'>('All')
  const [statusFilter, setStatusFilter] = useState<'All' | 'solved' | 'unsolved'>('All')

  // Expanded question
  const [expandedId, setExpandedId] = useState<string | null>(null)

  // MCQ state: per question selected option, result, error
  const [selectedOptions, setSelectedOptions] = useState<Record<string, number | null>>({})
  const [mcqResults, setMcqResults] = useState<Record<string, McqSubmitResult>>({})
  const [mcqErrors, setMcqErrors] = useState<Record<string, string | null>>({})
  const [submittingMcq, setSubmittingMcq] = useState<Record<string, boolean>>({})

  // Coding state: reveal hints per question
  const [revealedHints, setRevealedHints] = useState<Record<string, number[]>>({})
  const [markingCoding, setMarkingCoding] = useState<Record<string, boolean>>({})

  useEffect(() => {
    let isMounted = true
    setLoading(true)

    const userId = auth?.user?.id || (auth?.profile?.id ?? null)

    Promise.all([
      fetchQuestions(company),
      fetchProgress(userId)
    ]).then(([qRes, pRes]) => {
      if (!isMounted) return
      setQuestions(qRes.questions)
      setIsDemo(qRes.isDemo)
      setProgress(pRes)
      setLoading(false)
    }).catch(() => {
      if (!isMounted) return
      setLoading(false)
    })

    return () => {
      isMounted = false
    }
  }, [company, auth?.user?.id])

  // Extract unique topics for dropdown
  const uniqueTopics = useMemo(() => {
    const set = new Set<string>()
    questions.forEach((q) => {
      if (q.topic) set.add(q.topic)
    })
    return Array.from(set).sort()
  }, [questions])

  // Filtered questions (filters work together)
  const filteredQuestions = useMemo(() => {
    return questions.filter((q) => {
      const matchType = typeFilter === 'All' || q.type === typeFilter
      const matchTopic = topicFilter === 'All' || q.topic === topicFilter
      const matchDifficulty = difficultyFilter === 'All' || q.difficulty === difficultyFilter
      const isSolved = !!progress[q.id]
      const matchStatus =
        statusFilter === 'All' ||
        (statusFilter === 'solved' && isSolved) ||
        (statusFilter === 'unsolved' && !isSolved)

      return matchType && matchTopic && matchDifficulty && matchStatus
    })
  }, [questions, typeFilter, topicFilter, difficultyFilter, statusFilter, progress])

  // Stats calculation
  const totalCount = questions.length
  const solvedCount = useMemo(() => {
    return questions.filter((q) => !!progress[q.id]).length
  }, [questions, progress])

  const totalXpEarned = useMemo(() => {
    return Object.values(progress).reduce((sum, item) => sum + (item.xp_awarded || 0), 0)
  }, [progress])

  // Weakest topic: topic with highest count of unsolved questions
  const weakestTopic = useMemo(() => {
    if (questions.length === 0) return 'None'
    const topicUnsolved: Record<string, number> = {}
    questions.forEach((q) => {
      if (!progress[q.id]) {
        topicUnsolved[q.topic] = (topicUnsolved[q.topic] || 0) + 1
      }
    })
    let maxTopic = 'None'
    let maxCount = 0
    for (const [topic, count] of Object.entries(topicUnsolved)) {
      if (count > maxCount) {
        maxCount = count
        maxTopic = topic
      }
    }
    return maxCount > 0 ? maxTopic : (hi ? 'Sab solved!' : 'Mastered!')
  }, [questions, progress, hi])

  const progressPercent = totalCount > 0 ? Math.round((solvedCount / totalCount) * 100) : 0

  // Handle MCQ selection
  const handleSelectOption = (questionId: string, optionIndex: number) => {
    setSelectedOptions((prev) => ({ ...prev, [questionId]: optionIndex }))
    setMcqErrors((prev) => ({ ...prev, [questionId]: null }))
  }

  // Handle MCQ submission
  const handleSubmitMcq = async (question: CompanyQuestion) => {
    const selected = selectedOptions[question.id]
    if (selected === null || selected === undefined) {
      setMcqErrors((prev) => ({
        ...prev,
        [question.id]: hi ? 'Kripya ek option select karein.' : 'Please select an option before submitting.'
      }))
      return
    }

    setSubmittingMcq((prev) => ({ ...prev, [question.id]: true }))
    try {
      const userId = auth?.user?.id || (auth?.profile?.id ?? null)
      const res = await submitMcq(question.id, selected, userId)
      setMcqResults((prev) => ({ ...prev, [question.id]: res }))

      if (res.correct) {
        setProgress((prev) => ({
          ...prev,
          [question.id]: {
            question_id: question.id,
            solved_at: new Date().toISOString(),
            xp_awarded: res.xp_awarded
          }
        }))
        if (res.xp_awarded > 0 && onEarnXp) {
          onEarnXp(res.xp_awarded)
        }
      }
    } catch {
      setMcqErrors((prev) => ({
        ...prev,
        [question.id]: hi ? 'Submission fail ho gaya. Dobara koshish karein.' : 'Submission failed. Please try again.'
      }))
    } finally {
      setSubmittingMcq((prev) => ({ ...prev, [question.id]: false }))
    }
  }

  // Handle MCQ retry on wrong answer
  const handleRetryMcq = (questionId: string) => {
    setMcqResults((prev) => {
      const next = { ...prev }
      delete next[questionId]
      return next
    })
    setSelectedOptions((prev) => ({ ...prev, [questionId]: null }))
    setMcqErrors((prev) => ({ ...prev, [questionId]: null }))
  }

  // Handle Coding Practice mark
  const handleMarkCoding = async (question: CompanyQuestion) => {
    setMarkingCoding((prev) => ({ ...prev, [question.id]: true }))
    try {
      const userId = auth?.user?.id || (auth?.profile?.id ?? null)
      const res = await markCodingPracticed(question.id, question.xp, userId)
      setProgress((prev) => ({
        ...prev,
        [question.id]: {
          question_id: question.id,
          solved_at: new Date().toISOString(),
          xp_awarded: res.xp_awarded
        }
      }))
      if (res.xp_awarded > 0 && onEarnXp) {
        onEarnXp(res.xp_awarded)
      }
    } catch (err: unknown) {
      console.warn('Mark coding error:', err)
    } finally {
      setMarkingCoding((prev) => ({ ...prev, [question.id]: false }))
    }
  }

  const toggleHint = (questionId: string, hintIndex: number) => {
    setRevealedHints((prev) => {
      const list = prev[questionId] || []
      const next = list.includes(hintIndex)
        ? list.filter((i) => i !== hintIndex)
        : [...list, hintIndex]
      return { ...prev, [questionId]: next }
    })
  }

  return (
    <div className="page-enter quests-page" style={{ paddingBottom: '40px' }}>
      {/* Breadcrumb */}
      <div style={{ display: 'flex', alignItems: 'center', gap: '8px', marginBottom: '14px', fontSize: '11px', color: 'var(--muted)' }}>
        <button
          type="button"
          onClick={onBack}
          style={{
            display: 'inline-flex',
            alignItems: 'center',
            gap: '6px',
            background: 'none',
            border: 'none',
            color: 'var(--cyan)',
            cursor: 'pointer',
            padding: 0,
            fontSize: '11px',
            fontFamily: 'Manrope, sans-serif'
          }}
        >
          <ArrowLeft size={13} /> {hi ? 'Quests par wapas' : 'Quests'}
        </button>
        <span style={{ color: 'var(--dim)' }}>/</span>
        <span style={{ color: 'var(--text-main)', fontWeight: 600 }}>{company}</span>
      </div>

      {/* Header */}
      <div className="page-heading-row" style={{ marginBottom: '18px' }}>
        <div>
          <div className="eyebrow">
            <span className="eyebrow-line" /> {hi ? 'COMPANY PRACTICE TRACK' : 'COMPANY PRACTICE TRACK'}
          </div>
          <h1 style={{ margin: '4px 0', fontSize: '26px' }}>{company} Interview Questions</h1>
          <p style={{ margin: 0, color: 'var(--muted)', fontSize: '12px' }}>
            {hi
              ? 'Past candidates dwara report kiye gaye interview questions.'
              : 'Questions reported by candidates in past interviews.'}
          </p>
        </div>
        <div className="quest-board-xp">
          <Flame size={16} fill="currentColor" />
          <span>7-day streak</span>
          <b>+20% XP</b>
        </div>
      </div>

      {/* Demo Mode Notice */}
      {isDemo && (
        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            gap: '8px',
            padding: '8px 12px',
            marginBottom: '16px',
            borderRadius: '6px',
            background: 'rgba(250, 204, 21, 0.08)',
            border: '1px solid rgba(250, 204, 21, 0.25)',
            color: '#fef08a',
            fontSize: '11px'
          }}
        >
          <Sparkles size={14} style={{ color: '#facc15', flexShrink: 0 }} />
          <span>
            {hi
              ? 'Demo mode: Progress is saved on this device only.'
              : 'Demo mode: Progress is saved on this device only.'}
          </span>
        </div>
      )}

      {/* 3 Stat Cards */}
      <div
        style={{
          display: 'grid',
          gridTemplateColumns: 'repeat(auto-fit, minmax(180px, 1fr))',
          gap: '12px',
          marginBottom: '16px'
        }}
      >
        <div
          style={{
            padding: '12px 14px',
            borderRadius: '7px',
            background: 'var(--surface)',
            border: '1px solid var(--line)',
            display: 'flex',
            flexDirection: 'column',
            gap: '4px'
          }}
        >
          <span style={{ fontSize: '9px', fontFamily: 'DM Mono, monospace', color: 'var(--muted)', letterSpacing: '0.6px' }}>
            {hi ? 'SOLVED QUESTIONS' : 'SOLVED'}
          </span>
          <div style={{ display: 'flex', alignItems: 'baseline', gap: '6px' }}>
            <strong style={{ fontSize: '18px', color: 'var(--text-main)', fontFamily: 'DM Mono, monospace' }}>
              {solvedCount}
            </strong>
            <span style={{ fontSize: '11px', color: 'var(--dim)' }}>/ {totalCount}</span>
          </div>
        </div>

        <div
          style={{
            padding: '12px 14px',
            borderRadius: '7px',
            background: 'var(--surface)',
            border: '1px solid var(--line)',
            display: 'flex',
            flexDirection: 'column',
            gap: '4px'
          }}
        >
          <span style={{ fontSize: '9px', fontFamily: 'DM Mono, monospace', color: 'var(--muted)', letterSpacing: '0.6px' }}>
            {hi ? 'XP EARNED' : 'XP EARNED'}
          </span>
          <div style={{ display: 'flex', alignItems: 'baseline', gap: '6px' }}>
            <strong style={{ fontSize: '18px', color: 'var(--amber)', fontFamily: 'DM Mono, monospace' }}>
              +{totalXpEarned}
            </strong>
            <span style={{ fontSize: '11px', color: 'var(--dim)' }}>XP</span>
          </div>
        </div>

        <div
          style={{
            padding: '12px 14px',
            borderRadius: '7px',
            background: 'var(--surface)',
            border: '1px solid var(--line)',
            display: 'flex',
            flexDirection: 'column',
            gap: '4px'
          }}
        >
          <span style={{ fontSize: '9px', fontFamily: 'DM Mono, monospace', color: 'var(--muted)', letterSpacing: '0.6px' }}>
            {hi ? 'WEAKEST TOPIC' : 'WEAKEST TOPIC'}
          </span>
          <strong style={{ fontSize: '13px', color: 'var(--cyan)', fontWeight: 600, overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>
            {weakestTopic}
          </strong>
        </div>
      </div>

      {/* Progress Bar */}
      <div style={{ marginBottom: '20px' }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: '10px', color: 'var(--muted)', marginBottom: '5px' }}>
          <span>{hi ? 'Overall Company Progress' : 'Overall Progress'}</span>
          <span style={{ fontFamily: 'DM Mono, monospace' }}>{progressPercent}%</span>
        </div>
        <div style={{ height: '6px', borderRadius: '4px', background: 'var(--line)', overflow: 'hidden' }}>
          <div
            style={{
              height: '100%',
              width: `${progressPercent}%`,
              background: 'linear-gradient(90deg, var(--cyan), var(--amber))',
              borderRadius: '4px',
              transition: 'width 0.3s ease'
            }}
          />
        </div>
      </div>

      {/* Filter Bar */}
      <div
        style={{
          display: 'flex',
          flexWrap: 'wrap',
          gap: '8px',
          alignItems: 'center',
          padding: '10px 12px',
          background: 'var(--surface)',
          border: '1px solid var(--line)',
          borderRadius: '7px',
          marginBottom: '16px'
        }}
      >
        {/* Type Filter */}
        <select
          value={typeFilter}
          onChange={(e) => setTypeFilter(e.target.value as any)}
          style={{
            height: '30px',
            background: 'var(--raised)',
            border: '1px solid var(--line2)',
            borderRadius: '5px',
            color: 'var(--text-main)',
            fontSize: '11px',
            padding: '0 8px',
            outline: 'none',
            cursor: 'pointer'
          }}
        >
          <option value="All">{hi ? 'All Types' : 'All Types'}</option>
          <option value="coding">Coding ({questions.filter((q) => q.type === 'coding').length})</option>
          <option value="mcq">MCQ ({questions.filter((q) => q.type === 'mcq').length})</option>
        </select>

        {/* Topic Filter */}
        <select
          value={topicFilter}
          onChange={(e) => setTopicFilter(e.target.value)}
          style={{
            height: '30px',
            background: 'var(--raised)',
            border: '1px solid var(--line2)',
            borderRadius: '5px',
            color: 'var(--text-main)',
            fontSize: '11px',
            padding: '0 8px',
            outline: 'none',
            cursor: 'pointer'
          }}
        >
          <option value="All">{hi ? 'All Topics' : 'All Topics'}</option>
          {uniqueTopics.map((t) => (
            <option key={t} value={t}>
              {t}
            </option>
          ))}
        </select>

        {/* Difficulty Filter */}
        <select
          value={difficultyFilter}
          onChange={(e) => setDifficultyFilter(e.target.value as any)}
          style={{
            height: '30px',
            background: 'var(--raised)',
            border: '1px solid var(--line2)',
            borderRadius: '5px',
            color: 'var(--text-main)',
            fontSize: '11px',
            padding: '0 8px',
            outline: 'none',
            cursor: 'pointer'
          }}
        >
          <option value="All">{hi ? 'All Difficulties' : 'All Difficulties'}</option>
          <option value="easy">Easy (10 XP)</option>
          <option value="medium">Medium (20 XP)</option>
          <option value="hard">Hard (30 XP)</option>
        </select>

        {/* Status Filter */}
        <select
          value={statusFilter}
          onChange={(e) => setStatusFilter(e.target.value as any)}
          style={{
            height: '30px',
            background: 'var(--raised)',
            border: '1px solid var(--line2)',
            borderRadius: '5px',
            color: 'var(--text-main)',
            fontSize: '11px',
            padding: '0 8px',
            outline: 'none',
            cursor: 'pointer'
          }}
        >
          <option value="All">{hi ? 'All Status' : 'All Status'}</option>
          <option value="solved">{hi ? 'Solved' : 'Solved'}</option>
          <option value="unsolved">{hi ? 'Unsolved' : 'Unsolved'}</option>
        </select>

        <span style={{ marginLeft: 'auto', fontSize: '11px', color: 'var(--muted)', fontFamily: 'DM Mono, monospace' }}>
          {filteredQuestions.length} {hi ? 'questions' : 'questions'}
        </span>
      </div>

      {/* Question List */}
      {loading ? (
        <div style={{ textAlign: 'center', padding: '30px 0', color: 'var(--muted)', fontSize: '12px' }}>
          Loading {company} practice questions...
        </div>
      ) : filteredQuestions.length === 0 ? (
        <div
          style={{
            textAlign: 'center',
            padding: '40px 16px',
            border: '1px dashed var(--line2)',
            borderRadius: '8px',
            color: 'var(--muted)',
            fontSize: '12px'
          }}
        >
          {questions.length === 0
            ? `${company} questions are coming soon! Google questions are available to practice right now.`
            : 'No questions match the selected filters. Try adjusting your filter options.'}
        </div>
      ) : (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
          {filteredQuestions.map((question) => {
            const isSolved = !!progress[question.id]
            const isExpanded = expandedId === question.id

            // Difficulty styling
            const diffColor =
              question.difficulty === 'easy'
                ? 'var(--mint, #86efac)'
                : question.difficulty === 'medium'
                ? 'var(--amber, #fde047)'
                : '#f87171'

            const diffBg =
              question.difficulty === 'easy'
                ? 'rgba(134, 239, 172, 0.12)'
                : question.difficulty === 'medium'
                ? 'rgba(253, 224, 71, 0.12)'
                : 'rgba(248, 113, 113, 0.12)'

            return (
              <div
                key={question.id}
                style={{
                  borderRadius: '7px',
                  background: 'var(--surface)',
                  border: `1px solid ${isExpanded ? 'var(--line2)' : 'var(--line)'}`,
                  overflow: 'hidden',
                  transition: 'border 0.2s ease'
                }}
              >
                {/* Question Row Header */}
                <button
                  type="button"
                  onClick={() => setExpandedId(isExpanded ? null : question.id)}
                  style={{
                    width: '100%',
                    minHeight: '52px',
                    display: 'flex',
                    alignItems: 'center',
                    gap: '12px',
                    padding: '10px 14px',
                    background: isExpanded ? 'var(--raised)' : 'transparent',
                    border: 'none',
                    color: 'var(--text-main)',
                    textAlign: 'left',
                    cursor: 'pointer'
                  }}
                >
                  {/* Status Icon */}
                  <span
                    style={{
                      color: isSolved ? 'var(--mint)' : 'var(--dim)',
                      flexShrink: 0,
                      display: 'grid',
                      placeItems: 'center'
                    }}
                  >
                    {isSolved ? <CheckCircle2 size={16} /> : <CirclePlay size={16} />}
                  </span>

                  {/* Title & Meta */}
                  <div style={{ flex: 1, minWidth: 0 }}>
                    <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flexWrap: 'wrap' }}>
                      <span style={{ fontSize: '13px', fontWeight: 600, color: '#f7f4e9' }}>
                        {question.title}
                      </span>
                    </div>
                    <div style={{ fontSize: '10px', color: 'var(--muted)', marginTop: '2px', display: 'flex', gap: '6px', alignItems: 'center' }}>
                      <span>{question.topic}</span>
                      {question.reported_year ? (
                        <>
                          <i>•</i>
                          <span>Reported {question.reported_year}</span>
                        </>
                      ) : !(question.source_urls && question.source_urls.length > 0) ? (
                        <>
                          <i>•</i>
                          <span>Source: GeeksforGeeks</span>
                        </>
                      ) : null}
                      <i>•</i>
                      <span style={{ color: 'var(--amber)', fontFamily: 'DM Mono, monospace' }}>+{question.xp} XP</span>
                    </div>
                  </div>

                  {/* Badges */}
                  <div style={{ display: 'flex', alignItems: 'center', gap: '6px', flexShrink: 0 }}>
                    {/* Type Badge */}
                    <span
                      style={{
                        padding: '2px 7px',
                        borderRadius: '4px',
                        fontSize: '9px',
                        fontFamily: 'DM Mono, monospace',
                        background: question.type === 'coding' ? 'rgba(56, 189, 248, 0.12)' : 'rgba(192, 132, 252, 0.12)',
                        border: `1px solid ${question.type === 'coding' ? 'rgba(56, 189, 248, 0.3)' : 'rgba(192, 132, 252, 0.3)'}`,
                        color: question.type === 'coding' ? 'var(--cyan)' : '#c084fc'
                      }}
                    >
                      {question.type.toUpperCase()}
                    </span>

                    {/* Difficulty Badge */}
                    <span
                      style={{
                        padding: '2px 7px',
                        borderRadius: '4px',
                        fontSize: '9px',
                        fontFamily: 'DM Mono, monospace',
                        background: diffBg,
                        border: `1px solid ${diffColor}`,
                        color: diffColor,
                        textTransform: 'capitalize'
                      }}
                    >
                      {question.difficulty}
                    </span>

                    {/* Source Link Chip */}
                    {question.source_urls && question.source_urls.length > 0 && (
                      <a
                        href={question.source_urls[0].url}
                        target="_blank"
                        rel="noopener noreferrer"
                        onClick={(e) => e.stopPropagation()}
                        style={{
                          padding: '2px 7px',
                          borderRadius: '4px',
                          fontSize: '9px',
                          fontFamily: 'DM Mono, monospace',
                          background: 'rgba(56, 189, 248, 0.08)',
                          border: '1px solid rgba(56, 189, 248, 0.3)',
                          color: 'var(--cyan)',
                          textDecoration: 'none',
                          display: 'inline-flex',
                          alignItems: 'center',
                          gap: '3px'
                        }}
                        title={question.source_urls[0].label}
                      >
                        {question.source_urls.length > 1
                          ? `Reported in ${question.source_urls.length} experiences`
                          : 'Source'}
                        <ExternalLink size={9} />
                      </a>
                    )}

                    {/* Unverified Tag */}
                    {!question.verified && (
                      <span
                        style={{
                          padding: '2px 6px',
                          borderRadius: '4px',
                          fontSize: '8px',
                          fontFamily: 'DM Mono, monospace',
                          background: 'rgba(255, 255, 255, 0.05)',
                          border: '1px solid var(--line2)',
                          color: 'var(--dim)'
                        }}
                        title="Candidate-reported, not officially confirmed by company"
                      >
                        Unverified
                      </span>
                    )}

                    {/* Chevron */}
                    <ChevronDown
                      size={15}
                      style={{
                        color: 'var(--dim)',
                        transform: isExpanded ? 'rotate(180deg)' : 'rotate(0deg)',
                        transition: 'transform 0.2s ease'
                      }}
                    />
                  </div>
                </button>

                {/* Expanded Detail Panel */}
                {isExpanded && (
                  <div
                    style={{
                      padding: '16px 18px',
                      borderTop: '1px solid var(--line)',
                      background: 'var(--bg-editor, #0c0b0e)',
                      animation: 'page-in 0.2s ease',
                      display: 'flex',
                      flexDirection: 'column',
                      gap: '14px'
                    }}
                  >
                    {/* Problem Statement */}
                    <div>
                      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '4px' }}>
                        <span style={{ fontSize: '9px', fontFamily: 'DM Mono, monospace', color: 'var(--cyan)', letterSpacing: '0.8px' }}>
                          PROBLEM STATEMENT
                        </span>
                        {question.reported_year ? (
                          <span style={{ fontSize: '10px', fontFamily: 'DM Mono, monospace', color: 'var(--dim)' }}>
                            Reported {question.reported_year}
                          </span>
                        ) : !(question.source_urls && question.source_urls.length > 0) ? (
                          <span style={{ fontSize: '10px', fontFamily: 'DM Mono, monospace', color: 'var(--dim)' }}>
                            Source: GeeksforGeeks
                          </span>
                        ) : null}
                      </div>
                      <p style={{ margin: 0, fontSize: '12px', lineHeight: '1.65', color: 'var(--text-main)', whiteSpace: 'pre-line' }}>
                        {question.statement}
                      </p>
                    </div>

                    {/* Sources in Detail View */}
                    {question.source_urls && question.source_urls.length > 0 && (
                      <div style={{ padding: '8px 12px', borderRadius: '5px', background: 'var(--surface)', border: '1px solid var(--line)' }}>
                        <span style={{ fontSize: '9px', fontFamily: 'DM Mono, monospace', color: 'var(--cyan)', letterSpacing: '0.8px', display: 'block', marginBottom: '6px' }}>
                          {question.source_urls.length > 1
                            ? `REPORTED IN ${question.source_urls.length} EXPERIENCES`
                            : 'INTERVIEW SOURCE'}
                        </span>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: '5px' }}>
                          {question.source_urls.map((src, sIdx) => (
                            <a
                              key={sIdx}
                              href={src.url}
                              target="_blank"
                              rel="noopener noreferrer"
                              style={{
                                fontSize: '11px',
                                color: 'var(--cyan)',
                                textDecoration: 'none',
                                display: 'inline-flex',
                                alignItems: 'center',
                                gap: '6px',
                                width: 'fit-content'
                              }}
                            >
                              <ExternalLink size={11} />
                              <span>{src.label}</span>
                            </a>
                          ))}
                        </div>
                      </div>
                    )}

                    {/* CODING SPECIFIC: Examples, Constraints, Hints, Mark Practiced */}
                    {question.type === 'coding' && (
                      <>
                        {/* Examples */}
                        {question.examples && question.examples.length > 0 && (
                          <div>
                            <span style={{ fontSize: '9px', fontFamily: 'DM Mono, monospace', color: 'var(--amber)', letterSpacing: '0.8px', display: 'block', marginBottom: '6px' }}>
                              EXAMPLES
                            </span>
                            <div style={{ display: 'flex', flexDirection: 'column', gap: '6px' }}>
                              {question.examples.map((ex, idx) => (
                                <div
                                  key={idx}
                                  style={{
                                    padding: '8px 12px',
                                    borderRadius: '5px',
                                    background: 'var(--surface)',
                                    border: '1px solid var(--line)',
                                    fontSize: '11px',
                                    fontFamily: 'DM Mono, monospace',
                                    lineHeight: '1.5'
                                  }}
                                >
                                  <div><strong style={{ color: 'var(--muted)' }}>Input:</strong> {ex.input}</div>
                                  <div><strong style={{ color: 'var(--muted)' }}>Output:</strong> {ex.output}</div>
                                  {ex.explanation && (
                                    <div style={{ color: 'var(--dim)', marginTop: '2px', fontStyle: 'italic' }}>
                                      Explanation: {ex.explanation}
                                    </div>
                                  )}
                                </div>
                              ))}
                            </div>
                          </div>
                        )}

                        {/* Constraints */}
                        {question.constraints && (
                          <div>
                            <span style={{ fontSize: '9px', fontFamily: 'DM Mono, monospace', color: 'var(--pale)', letterSpacing: '0.8px', display: 'block', marginBottom: '4px' }}>
                              CONSTRAINTS
                            </span>
                            <pre
                              style={{
                                margin: 0,
                                padding: '8px 12px',
                                borderRadius: '5px',
                                background: 'var(--surface)',
                                border: '1px solid var(--line)',
                                fontSize: '10px',
                                fontFamily: 'DM Mono, monospace',
                                color: 'var(--muted)',
                                whiteSpace: 'pre-line'
                              }}
                            >
                              {question.constraints}
                            </pre>
                          </div>
                        )}

                        {/* Hints Accordion */}
                        {question.hints && question.hints.length > 0 && (
                          <div>
                            <span style={{ fontSize: '9px', fontFamily: 'DM Mono, monospace', color: 'var(--muted)', letterSpacing: '0.8px', display: 'block', marginBottom: '6px' }}>
                              HINTS
                            </span>
                            <div style={{ display: 'flex', flexDirection: 'column', gap: '6px' }}>
                              {question.hints.map((hintText, hIdx) => {
                                const isRevealed = (revealedHints[question.id] || []).includes(hIdx)
                                return (
                                  <div
                                    key={hIdx}
                                    style={{
                                      borderRadius: '5px',
                                      border: '1px solid var(--line)',
                                      overflow: 'hidden'
                                    }}
                                  >
                                    <button
                                      type="button"
                                      onClick={() => toggleHint(question.id, hIdx)}
                                      style={{
                                        width: '100%',
                                        display: 'flex',
                                        alignItems: 'center',
                                        justifyContent: 'space-between',
                                        padding: '7px 12px',
                                        background: 'var(--surface)',
                                        border: 'none',
                                        color: isRevealed ? 'var(--amber)' : 'var(--muted)',
                                        fontSize: '11px',
                                        cursor: 'pointer',
                                        textAlign: 'left'
                                      }}
                                    >
                                      <span style={{ display: 'flex', alignItems: 'center', gap: '6px' }}>
                                        <Lightbulb size={12} />
                                        <span>Hint {hIdx + 1} {isRevealed ? '' : '(Click to reveal)'}</span>
                                      </span>
                                      <ChevronRight
                                        size={12}
                                        style={{
                                          transform: isRevealed ? 'rotate(90deg)' : 'rotate(0deg)',
                                          transition: 'transform 0.2s'
                                        }}
                                      />
                                    </button>
                                    {isRevealed && (
                                      <div
                                        style={{
                                          padding: '8px 12px',
                                          background: 'rgba(255, 255, 255, 0.02)',
                                          fontSize: '11px',
                                          lineHeight: '1.5',
                                          color: 'var(--text-main)',
                                          borderTop: '1px solid var(--line)'
                                        }}
                                      >
                                        {hintText}
                                      </div>
                                    )}
                                  </div>
                                )
                              })}
                            </div>
                          </div>
                        )}

                        {/* Action: Mark as practiced (No code editor / execution) */}
                        <div
                          style={{
                            display: 'flex',
                            alignItems: 'center',
                            justifyContent: 'space-between',
                            paddingTop: '10px',
                            borderTop: '1px solid var(--line)'
                          }}
                        >
                          <span style={{ fontSize: '10px', color: 'var(--dim)', fontStyle: 'italic' }}>
                            Read and design your solution, then mark as practiced.
                          </span>
                          <button
                            type="button"
                            disabled={markingCoding[question.id] || isSolved}
                            onClick={() => handleMarkCoding(question)}
                            style={{
                              display: 'inline-flex',
                              alignItems: 'center',
                              gap: '6px',
                              padding: '6px 14px',
                              borderRadius: '5px',
                              border: `1px solid ${isSolved ? 'var(--mint)' : 'var(--border-subtle)'}`,
                              background: isSolved ? 'rgba(74, 222, 128, 0.15)' : 'var(--accent-primary-dim, rgba(234, 88, 12, 0.2))',
                              color: isSolved ? 'var(--mint)' : 'var(--accent-primary, #f97316)',
                              fontSize: '11px',
                              fontWeight: 600,
                              cursor: isSolved ? 'default' : 'pointer'
                            }}
                          >
                            <Check size={13} />
                            {isSolved
                              ? (hi ? 'Practiced (+XP awarded)' : 'Practiced (+XP awarded)')
                              : markingCoding[question.id]
                              ? (hi ? 'Saving...' : 'Saving...')
                              : (hi ? `Mark as practiced (+${question.xp} XP)` : `Mark as practiced (+${question.xp} XP)`)}
                          </button>
                        </div>
                      </>
                    )}

                    {/* MCQ SPECIFIC: 4 Radio Options, Submission, Explanation & Retry */}
                    {question.type === 'mcq' && (
                      <div>
                        <span style={{ fontSize: '9px', fontFamily: 'DM Mono, monospace', color: 'var(--amber)', letterSpacing: '0.8px', display: 'block', marginBottom: '8px' }}>
                          SELECT THE BEST ANSWER
                        </span>

                        {/* 4 Radio Options */}
                        <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
                          {(question.options || []).map((opt, optIdx) => {
                            const isSelected = selectedOptions[question.id] === optIdx
                            const result = mcqResults[question.id]
                            const isSubmitted = !!result

                            let optBorder = 'var(--line)'
                            let optBg = 'var(--surface)'
                            let optColor = 'var(--text-main)'

                            if (isSubmitted) {
                              if (optIdx === result.correct_index) {
                                optBorder = 'var(--mint)'
                                optBg = 'rgba(74, 222, 128, 0.12)'
                                optColor = 'var(--mint)'
                              } else if (isSelected && !result.correct) {
                                optBorder = '#f87171'
                                optBg = 'rgba(248, 113, 113, 0.12)'
                                optColor = '#fca5a5'
                              }
                            } else if (isSelected) {
                              optBorder = 'var(--cyan)'
                              optBg = 'rgba(56, 189, 248, 0.08)'
                            }

                            return (
                              <label
                                key={optIdx}
                                onClick={() => {
                                  if (!isSubmitted) handleSelectOption(question.id, optIdx)
                                }}
                                style={{
                                  display: 'flex',
                                  alignItems: 'center',
                                  gap: '10px',
                                  padding: '9px 12px',
                                  borderRadius: '6px',
                                  border: `1px solid ${optBorder}`,
                                  background: optBg,
                                  color: optColor,
                                  fontSize: '11px',
                                  cursor: isSubmitted ? 'default' : 'pointer',
                                  transition: 'all 0.15s ease'
                                }}
                              >
                                <input
                                  type="radio"
                                  name={`mcq-${question.id}`}
                                  checked={isSelected}
                                  disabled={isSubmitted}
                                  onChange={() => handleSelectOption(question.id, optIdx)}
                                  style={{ accentColor: 'var(--cyan)', cursor: 'pointer' }}
                                />
                                <span style={{ flex: 1 }}>{opt}</span>
                                {isSubmitted && optIdx === result.correct_index && (
                                  <Check size={14} style={{ color: 'var(--mint)', flexShrink: 0 }} />
                                )}
                                {isSubmitted && isSelected && !result.correct && (
                                  <XCircle size={14} style={{ color: '#f87171', flexShrink: 0 }} />
                                )}
                              </label>
                            )
                          })}
                        </div>

                        {/* Inline Error if none selected */}
                        {mcqErrors[question.id] && (
                          <div style={{ marginTop: '8px', color: '#f87171', fontSize: '11px', display: 'flex', gap: '6px', alignItems: 'center' }}>
                            <AlertCircle size={13} /> {mcqErrors[question.id]}
                          </div>
                        )}

                        {/* Submission Result / Explanation */}
                        {mcqResults[question.id] && (
                          <div
                            style={{
                              marginTop: '12px',
                              padding: '12px',
                              borderRadius: '6px',
                              background: mcqResults[question.id].correct
                                ? 'rgba(74, 222, 128, 0.08)'
                                : 'rgba(248, 113, 113, 0.08)',
                              border: `1px solid ${
                                mcqResults[question.id].correct ? 'rgba(74, 222, 128, 0.25)' : 'rgba(248, 113, 113, 0.25)'
                              }`
                            }}
                          >
                            <div style={{ display: 'flex', alignItems: 'center', gap: '8px', marginBottom: '6px' }}>
                              {mcqResults[question.id].correct ? (
                                <span style={{ color: 'var(--mint)', fontWeight: 700, fontSize: '12px', display: 'flex', alignItems: 'center', gap: '5px' }}>
                                  <CheckCircle2 size={15} /> Correct! {mcqResults[question.id].xp_awarded > 0 ? `+${mcqResults[question.id].xp_awarded} XP awarded!` : '(XP already claimed)'}
                                </span>
                              ) : (
                                <span style={{ color: '#f87171', fontWeight: 700, fontSize: '12px', display: 'flex', alignItems: 'center', gap: '5px' }}>
                                  <XCircle size={15} /> Incorrect attempt.
                                </span>
                              )}
                            </div>
                            <p style={{ margin: 0, fontSize: '11px', color: 'var(--text-main)', lineHeight: '1.55' }}>
                              {mcqResults[question.id].explanation}
                            </p>
                          </div>
                        )}

                        {/* Submit / Retry Button */}
                        <div style={{ marginTop: '12px', display: 'flex', justifyContent: 'flex-end', gap: '8px' }}>
                          {!mcqResults[question.id] ? (
                            <button
                              type="button"
                              disabled={submittingMcq[question.id]}
                              onClick={() => handleSubmitMcq(question)}
                              className="button button-primary"
                              style={{ height: '32px', fontSize: '11px', padding: '0 14px' }}
                            >
                              {submittingMcq[question.id] ? (hi ? 'Verifying...' : 'Verifying...') : (hi ? 'Submit Answer' : 'Submit Answer')}
                            </button>
                          ) : (
                            !mcqResults[question.id].correct && (
                              <button
                                type="button"
                                onClick={() => handleRetryMcq(question.id)}
                                style={{
                                  display: 'inline-flex',
                                  alignItems: 'center',
                                  gap: '6px',
                                  height: '32px',
                                  padding: '0 14px',
                                  borderRadius: '5px',
                                  border: '1px solid var(--line2)',
                                  background: 'var(--surface)',
                                  color: 'var(--text-main)',
                                  fontSize: '11px',
                                  cursor: 'pointer'
                                }}
                              >
                                <RotateCcw size={12} /> {hi ? 'Try Again' : 'Try Again'}
                              </button>
                            )
                          )}
                        </div>
                      </div>
                    )}
                  </div>
                )}
              </div>
            )
          })}
        </div>
      )}

      {/* Footer Disclaimer */}
      <div
        style={{
          marginTop: '28px',
          padding: '12px 14px',
          borderRadius: '6px',
          background: 'var(--surface)',
          border: '1px solid var(--line)',
          fontSize: '10px',
          color: 'var(--dim)',
          textAlign: 'center'
        }}
      >
        Questions are collected from public candidate reports and may not match current interviews.
      </div>
    </div>
  )
}
