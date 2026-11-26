import { useEffect, useState } from 'react'
import {
  ArrowRight,
  BookOpen,
  Check,
  ChevronDown,
  CirclePlay,
  Clock3,
  Code2,
  LockKeyhole,
  Play,
  Search,
  Sparkles,
  Zap
} from 'lucide-react'
import { topics, type Language, type LessonContent } from '../data'
import { useAuth } from '../lib/auth'
import { supabase } from '../lib/supabase'

export function LearningPath({
  language,
  onOpenVisualizer
}: {
  language: Language
  onOpenVisualizer: () => void
}) {
  const auth = useAuth()
  const [expanded, setExpanded] = useState<string | null>('arrays')
  const [activeLessonId, setActiveLessonId] = useState<string | null>('arrays:fundamentals')
  const [filter, setFilter] = useState('All topics')
  const [query, setQuery] = useState('')
  const [completedLessons, setCompletedLessons] = useState<string[]>(() => {
    try {
      const saved = localStorage.getItem('dsaverse_completed_lessons')
      if (saved) return JSON.parse(saved)
    } catch {}
    return [
      'basics:variables-memory',
      'basics:conditions-loops',
      'basics:functions-complexity'
    ]
  })

  // Sync completions with Supabase if logged in
  useEffect(() => {
    try {
      localStorage.setItem('dsaverse_completed_lessons', JSON.stringify(completedLessons))
    } catch {}

    const userId = auth?.user?.id
    if (!userId || !supabase) return

    // Attempt to persist completed lessons into game_progress state
    supabase
      .from('game_progress')
      .select('state')
      .eq('user_id', userId)
      .maybeSingle()
      .then(({ data }) => {
        if (data?.state) {
          const nextState = {
            ...data.state,
            completedLessons
          }
          supabase!
            .from('game_progress')
            .update({ state: nextState, updated_at: new Date().toISOString() })
            .eq('user_id', userId)
            .then(() => {})
        }
      })
  }, [completedLessons, auth?.user?.id])

  const filtered = topics.filter((topic) => {
    const matchesFilter = filter === 'All topics' || topic.level === filter
    const searchString = `${topic.title} ${topic.hindi} ${topic.lessons
      .map((l) => (typeof l === 'string' ? l : `${l.title} ${l.hindiTitle || ''}`))
      .join(' ')}`.toLowerCase()
    return matchesFilter && searchString.includes(query.toLowerCase())
  })

  const hi = language === 'HI'

  const toggleLesson = (lessonId: string) => {
    setCompletedLessons((current) =>
      current.includes(lessonId)
        ? current.filter((item) => item !== lessonId)
        : [...current, lessonId]
    )
  }

  // Calculate dynamic progress across all modules
  const totalLessonsCount = topics.reduce((acc, t) => acc + t.lessons.length, 0)
  const totalCompletedCount = completedLessons.length
  const globalProgress = Math.min(
    100,
    Math.round((totalCompletedCount / Math.max(1, totalLessonsCount)) * 100)
  )

  return (
    <div className="page-enter learning-page">
      <div className="page-heading-row">
        <div>
          <div className="eyebrow">
            <span className="eyebrow-line" /> THE LEARNING PATH
          </div>
          <h1>{hi ? 'Zero se confident tak.' : 'Your path to DSA fluency.'}</h1>
          <p>
            {hi
              ? 'Har concept ko bite-size lessons mein samjho, code dekho, phir practice karo.'
              : 'A beginner-first roadmap. Learn a concept, inspect the code pattern, and build interview intuition.'}
          </p>
        </div>
        <div className="roadmap-summary">
          <span>
            <BookOpen size={15} /> {topics.length} modules
          </span>
          <span>
            <Clock3 size={15} /> ~42 hours
          </span>
        </div>
      </div>

      <div className="learning-overview">
        <div className="learning-overview-copy">
          <div className="section-kicker">
            {hi ? 'ABHI SEEKH RAHE HO' : 'CURRENTLY LEARNING'}
          </div>
          <h2>{hi ? 'Arrays aur strings' : 'Arrays & strings'}</h2>
          <p>
            {hi
              ? 'Interview problems ke common patterns yahin se shuru hote hain.'
              : "You're building the patterns that power 80% of interview problems."}
          </p>
          <div className="overview-progress">
            <div className="progress-track">
              <span style={{ width: `${Math.max(12, globalProgress)}%` }} />
            </div>
            <b>{globalProgress}%</b>
          </div>
          <button
            className="button button-primary"
            onClick={() => {
              setExpanded('arrays')
              setActiveLessonId('arrays:two-pointers')
            }}
          >
            <Play size={14} fill="currentColor" /> {hi ? 'Module continue karo' : 'Continue module'}{' '}
            <ArrowRight size={14} />
          </button>
        </div>
        <div className="overview-visual">
          <div className="array-tiles">
            <span>07</span>
            <span>12</span>
            <span className="tile-active">04</span>
            <span>19</span>
            <span>03</span>
          </div>
          <div className="overview-visual-caption">
            <Sparkles size={14} /> {hi ? 'ek concept har baar' : 'one concept at a time'}
          </div>
        </div>
      </div>

      <div className="roadmap-toolbar">
        <div>
          <h2>Core curriculum</h2>
          <span>
            {hi
              ? 'Concepts ko ek-ek karke samjho aur practice karo.'
              : 'Start anywhere, but the order is designed to make concepts click.'}
          </span>
        </div>
        <div className="roadmap-filters">
          <label className="roadmap-search">
            <Search size={14} />
            <input
              value={query}
              onChange={(event) => setQuery(event.target.value)}
              placeholder={hi ? 'Topic ya subtopic dhoondo' : 'Find a topic or subtopic'}
            />
          </label>
          <select value={filter} onChange={(event) => setFilter(event.target.value)}>
            <option>All topics</option>
            <option>Start here</option>
            <option>Foundation</option>
            <option>Core</option>
            <option>Advanced</option>
          </select>
        </div>
      </div>

      <div className="roadmap-list">
        {filtered.map((topic, index) => {
          const isExpanded = expanded === topic.id
          const topicLessons = topic.lessons
          const topicLessonIds = topicLessons.map((l) => (typeof l === 'string' ? l : l.id))
          const completedInTopic = topicLessonIds.filter((id) => completedLessons.includes(id)).length
          const topicPercent = Math.round(
            (completedInTopic / Math.max(1, topicLessons.length)) * 100
          )
          const isDone = topicPercent === 100
          const isLocked = !isDone && topicPercent === 0 && index > 7

          return (
            <article
              className={`roadmap-module ${isExpanded ? 'module-expanded' : ''}`}
              key={topic.id}
            >
              <button
                className="module-head"
                onClick={() => setExpanded(isExpanded ? null : topic.id)}
              >
                <span className={`module-number unit-${topic.color}`}>
                  {isDone ? <Check size={17} /> : topic.unit}
                </span>
                <span className="module-title">
                  <span className="module-meta">
                    <span>{topic.level}</span>
                    <i />
                    {topic.time}
                  </span>
                  <strong>{hi ? topic.hindi : topic.title}</strong>
                </span>
                <span className="module-progress-area">
                  <span className="module-progress-track">
                    <i style={{ width: `${topicPercent}%` }} />
                  </span>
                  <small>{topicPercent ? `${topicPercent}%` : isLocked ? 'LOCKED' : 'START'}</small>
                </span>
                <span className="module-status">
                  {isLocked ? (
                    <LockKeyhole size={16} />
                  ) : isDone ? (
                    <span className="done-pill">DONE</span>
                  ) : (
                    <ChevronDown
                      size={17}
                      className={isExpanded ? 'rotate-chevron' : ''}
                    />
                  )}
                </span>
              </button>

              {isExpanded && (
                <div className="module-lessons">
                  {topic.lessons.map((lesson, lessonIndex) => {
                    const isObj = typeof lesson !== 'string'
                    const lessonObj = isObj ? (lesson as LessonContent) : null
                    const lessonId = isObj ? lessonObj!.id : `${topic.id}:${lesson}`
                    const lessonTitle = isObj
                      ? hi && lessonObj!.hindiTitle
                        ? lessonObj!.hindiTitle
                        : lessonObj!.title
                      : lesson
                    const lessonDuration = isObj
                      ? lessonObj!.duration
                      : lessonIndex === 0
                      ? '8 min'
                      : lessonIndex === 1
                      ? '12 min'
                      : '10 min'
                    const done = completedLessons.includes(lessonId)
                    const isActive = activeLessonId === lessonId

                    return (
                      <div key={lessonId} style={{ display: 'flex', flexDirection: 'column' }}>
                        <button
                          className="lesson-row"
                          aria-pressed={done}
                          onClick={() => setActiveLessonId(isActive ? null : lessonId)}
                          style={{
                            cursor: 'pointer',
                            background: isActive
                              ? 'var(--line, rgba(255, 255, 255, 0.04))'
                              : undefined,
                            borderRadius: isActive ? '5px 5px 0 0' : undefined
                          }}
                        >
                          <span
                            className={`lesson-state ${done ? 'lesson-done' : ''}`}
                            onClick={(e) => {
                              e.stopPropagation()
                              toggleLesson(lessonId)
                            }}
                            title={done ? 'Mark incomplete' : 'Mark complete'}
                          >
                            {done ? <Check size={12} /> : <CirclePlay size={14} />}
                          </span>
                          <span style={{ fontWeight: isActive ? 600 : 400 }}>
                            {lessonTitle}
                          </span>
                          <span className="lesson-duration">{lessonDuration}</span>
                          <ChevronDown
                            size={14}
                            style={{
                              transform: isActive ? 'rotate(180deg)' : 'rotate(0deg)',
                              transition: 'transform 0.2s ease',
                              color: isActive ? 'var(--cyan, #67e8f9)' : 'var(--dim, #64748b)'
                            }}
                          />
                        </button>

                        {/* Rich Subtopic Content View */}
                        {isActive && lessonObj && (
                          <div
                            style={{
                              padding: '16px 18px',
                              marginBottom: '10px',
                              borderRadius: '0 0 6px 6px',
                              background: 'var(--raised, #151419)',
                              border: '1px solid var(--line2, rgba(255, 255, 255, 0.12))',
                              borderTop: 'none',
                              display: 'flex',
                              flexDirection: 'column',
                              gap: '14px',
                              animation: 'page-in 0.2s ease'
                            }}
                          >
                            {/* Concept Summary */}
                            <div>
                              <div
                                style={{
                                  fontSize: '9px',
                                  fontFamily: 'DM Mono, monospace',
                                  color: 'var(--cyan, #38bdf8)',
                                  letterSpacing: '0.8px',
                                  marginBottom: '5px',
                                  display: 'flex',
                                  alignItems: 'center',
                                  gap: '6px'
                                }}
                              >
                                <Zap size={11} /> {hi ? 'CONCEPT OVERVIEW' : 'CORE CONCEPT BREAKDOWN'}
                              </div>
                              <p
                                style={{
                                  margin: 0,
                                  fontSize: '12px',
                                  lineHeight: '1.65',
                                  color: 'var(--text-main, #f8fafc)'
                                }}
                              >
                                {hi ? lessonObj.summary.hi : lessonObj.summary.en}
                              </p>
                            </div>

                            {/* Key Takeaways */}
                            {lessonObj.keyPoints && (
                              <div>
                                <div
                                  style={{
                                    fontSize: '9px',
                                    fontFamily: 'DM Mono, monospace',
                                    color: 'var(--mint, #86efac)',
                                    letterSpacing: '0.8px',
                                    marginBottom: '6px'
                                  }}
                                >
                                  {hi ? 'MUKHYA POINTS (KEY TAKEAWAYS)' : 'KEY PRINCIPLES'}
                                </div>
                                <ul
                                  style={{
                                    margin: 0,
                                    paddingLeft: '18px',
                                    fontSize: '11px',
                                    lineHeight: '1.6',
                                    color: 'var(--muted, #cbd5e1)'
                                  }}
                                >
                                  {(hi ? lessonObj.keyPoints.hi : lessonObj.keyPoints.en).map(
                                    (pt, idx) => (
                                      <li key={idx} style={{ marginBottom: '4px' }}>
                                        {pt}
                                      </li>
                                    )
                                  )}
                                </ul>
                              </div>
                            )}

                            {/* Code Implementation */}
                            {lessonObj.codeSnippet && (
                              <div>
                                <div
                                  style={{
                                    display: 'flex',
                                    justifyContent: 'space-between',
                                    alignItems: 'center',
                                    marginBottom: '6px'
                                  }}
                                >
                                  <span
                                    style={{
                                      fontSize: '9px',
                                      fontFamily: 'DM Mono, monospace',
                                      color: 'var(--amber, #facc15)',
                                      letterSpacing: '0.8px',
                                      display: 'flex',
                                      alignItems: 'center',
                                      gap: '5px'
                                    }}
                                  >
                                    <Code2 size={12} /> {hi ? 'CODE PATTERN' : 'ALGORITHMIC IMPLEMENTATION'}
                                  </span>
                                  <span
                                    style={{
                                      fontSize: '8px',
                                      color: 'var(--dim, #64748b)',
                                      fontFamily: 'DM Mono, monospace'
                                    }}
                                  >
                                    JavaScript / TypeScript
                                  </span>
                                </div>
                                <pre
                                  style={{
                                    margin: 0,
                                    padding: '12px 14px',
                                    borderRadius: '6px',
                                    background: 'var(--bg-editor, #09080a)',
                                    border: '1px solid rgba(255, 255, 255, 0.08)',
                                    color: '#e2e8f0',
                                    fontFamily: 'DM Mono, monospace',
                                    fontSize: '11px',
                                    lineHeight: '1.55',
                                    overflowX: 'auto'
                                  }}
                                >
                                  <code>{lessonObj.codeSnippet}</code>
                                </pre>
                              </div>
                            )}

                            {/* Complexity Badges & Completion Toggle */}
                            <div
                              style={{
                                display: 'flex',
                                flexWrap: 'wrap',
                                gap: '8px',
                                alignItems: 'center',
                                justifyContent: 'space-between',
                                paddingTop: '10px',
                                borderTop: '1px solid var(--line, rgba(255, 255, 255, 0.07))'
                              }}
                            >
                              <div style={{ display: 'flex', gap: '8px' }}>
                                <span
                                  style={{
                                    padding: '3px 8px',
                                    borderRadius: '4px',
                                    background: 'rgba(56, 189, 248, 0.12)',
                                    border: '1px solid rgba(56, 189, 248, 0.25)',
                                    color: '#38bdf8',
                                    fontSize: '10px',
                                    fontFamily: 'DM Mono, monospace'
                                  }}
                                >
                                  Time: {lessonObj.complexity.time}
                                </span>
                                <span
                                  style={{
                                    padding: '3px 8px',
                                    borderRadius: '4px',
                                    background: 'rgba(192, 132, 252, 0.12)',
                                    border: '1px solid rgba(192, 132, 252, 0.25)',
                                    color: '#c084fc',
                                    fontSize: '10px',
                                    fontFamily: 'DM Mono, monospace'
                                  }}
                                >
                                  Space: {lessonObj.complexity.space}
                                </span>
                              </div>

                              <button
                                type="button"
                                onClick={() => toggleLesson(lessonId)}
                                style={{
                                  display: 'flex',
                                  alignItems: 'center',
                                  gap: '6px',
                                  padding: '5px 12px',
                                  borderRadius: '5px',
                                  border: `1px solid ${
                                    done ? 'var(--mint, #86efac)' : 'var(--line2, rgba(255, 255, 255, 0.18))'
                                  }`,
                                  background: done
                                    ? 'rgba(74, 222, 128, 0.15)'
                                    : 'var(--raised, rgba(255, 255, 255, 0.05))',
                                  color: done ? 'var(--mint, #86efac)' : 'var(--text-main, #ffffff)',
                                  fontSize: '11px',
                                  fontWeight: 600,
                                  cursor: 'pointer'
                                }}
                              >
                                <Check size={13} />
                                {done
                                  ? hi
                                    ? 'Completed'
                                    : 'Completed'
                                  : hi
                                  ? 'Mark as completed'
                                  : 'Mark as completed'}
                              </button>
                            </div>

                            {/* Interview Pro Tip */}
                            {lessonObj.interviewTip && (
                              <div
                                style={{
                                  padding: '8px 12px',
                                  borderRadius: '5px',
                                  background: 'rgba(250, 204, 21, 0.08)',
                                  border: '1px solid rgba(250, 204, 21, 0.22)',
                                  color: '#fef08a',
                                  fontSize: '11px',
                                  display: 'flex',
                                  gap: '8px',
                                  alignItems: 'flex-start'
                                }}
                              >
                                <Sparkles
                                  size={14}
                                  style={{
                                    flexShrink: 0,
                                    marginTop: '2px',
                                    color: '#facc15'
                                  }}
                                />
                                <span>
                                  <strong style={{ color: '#facc15', marginRight: '5px' }}>
                                    {hi ? 'Interview Pro-Tip:' : 'Interview Pro-Tip:'}
                                  </strong>
                                  {hi ? lessonObj.interviewTip.hi : lessonObj.interviewTip.en}
                                </span>
                              </div>
                            )}
                          </div>
                        )}
                      </div>
                    )
                  })}

                  {topic.id === 'search' && (
                    <button
                      className="lesson-visualizer-link"
                      onClick={onOpenVisualizer}
                      style={{ marginTop: '6px' }}
                    >
                      <span>
                        <Sparkles size={14} /> Make it click: try the visual lab
                      </span>
                      <ArrowRight size={14} />
                    </button>
                  )}
                </div>
              )}
            </article>
          )
        })}

        {filtered.length === 0 && (
          <div className="empty-state">
            <Search size={22} />
            <strong>No topics match that search</strong>
            <span>Try another keyword or choose a different level.</span>
          </div>
        )}
      </div>

      <div className="learning-footnote">
        <span className="mentor-spark">
          <Sparkles size={15} />
        </span>
        <span>
          <strong>{hi ? 'Concept mein atke?' : 'Stuck on a concept?'}</strong>{' '}
          {hi
            ? 'AI mentor se simple explanation maango.'
            : 'Your AI mentor can break it down in plain language.'}
        </span>
        <button onClick={() => window.dispatchEvent(new CustomEvent('open-mentor'))}>
          {hi ? 'Hint maango' : 'Ask a hint'} <ArrowRight size={13} />
        </button>
      </div>
    </div>
  )
}
