import { useState } from 'react'
import { ArrowRight, Award, Check, ChevronRight, Flame, LockKeyhole, MapPin, Shield, Sparkles, Star, Swords, Trophy, Zap } from 'lucide-react'
import { companies, type Language } from '../data'
import { CompanyQuestions } from './quests/CompanyQuestions'
import { getDemoQuestionCount } from '../lib/companyQuestions'

const companyTopics: Record<string, string[]> = { TCS: ['Arrays & strings', 'Basic math', 'Sorting'], Infosys: ['Problem solving', 'Searching', 'Dynamic programming'], Cognizant: ['Arrays', 'SQL basics', 'Stacks'], Accenture: ['Pseudocode', 'Strings', 'Recursion'], Amazon: ['Trees & graphs', 'Dynamic programming', 'Arrays'], Microsoft: ['Algorithms', 'Linked lists', 'Trees'], Google: ['Graphs', 'Dynamic programming', 'Arrays & strings'] }

export function Quests({ language, onEarnXp }: { language: Language; onEarnXp?: (amount: number) => void }) {
  const [company, setCompany] = useState('Google')
  const [activeCompany, setActiveCompany] = useState<string | null>(null)
  const [revealed, setRevealed] = useState(false)
  const [bossDone, setBossDone] = useState(false)
  const [challengeDone, setChallengeDone] = useState(false)
  const hi = language === 'HI'

  if (activeCompany) {
    return (
      <CompanyQuestions
        company={activeCompany}
        language={language}
        onBack={() => setActiveCompany(null)}
        onEarnXp={onEarnXp}
      />
    )
  }

  const getTrackCount = (compName: string, trackIdx: number) => {
    if (compName.toLowerCase() === 'google') {
      const totalGoogle = getDemoQuestionCount('google') || 12
      return trackIdx === 0 ? '4' : trackIdx === 1 ? '4' : `${totalGoogle - 8}`
    }
    return trackIdx === 0 ? '4' : trackIdx === 1 ? '6' : '3'
  }
  return <div className="page-enter quests-page"><div className="page-heading-row"><div><div className="eyebrow"><span className="eyebrow-line" /> QUEST BOARD</div><h1>{hi ? 'Apna next level choose karo.' : 'Your next level awaits.'}</h1><p>Daily runs, boss battles, and real interview prep. Pick your quest.</p></div><div className="quest-board-xp"><Flame size={16} fill="currentColor" /><span>7-day streak</span><b>+20% XP</b></div></div>
    <div className="quest-feature-grid"><section className="daily-challenge-card"><div className="feature-topline"><span><Sparkles size={14} /> DAILY CHALLENGE</span><span className="challenge-timer">RESET IN 08:42:16</span></div><div className="challenge-art"><div className="challenge-ring ring-outer" /><div className="challenge-ring ring-inner" /><div className="challenge-center"><Zap size={24} fill="currentColor" /></div><span className="challenge-spark spark-a">✦</span><span className="challenge-spark spark-b">✧</span></div><div className="challenge-details"><span className="level-tag">ARRAYS • 10 MIN</span><h2>Find the missing number</h2><p>One integer from 1 to n is missing. Find it in O(n) time.</p><button className={`button ${challengeDone ? 'button-completed' : 'button-primary'}`} onClick={() => setChallengeDone(true)}>{challengeDone ? <><Check size={14} /> Completed • +75 XP</> : <>Accept challenge <ArrowRight size={14} /></>}</button></div></section>
      <section className="boss-card"><div className="feature-topline"><span><Swords size={14} /> BOSS BATTLE</span><span className="boss-badge">WEEKLY</span></div><div className="boss-art"><div className="boss-sun" /><div className="boss-sword"><Swords size={34} /></div><span className="boss-level">LV. 01</span></div><div className="boss-details"><div><span className="boss-name-label">THE ARRAY GUARDIAN</span><h2>Can you beat the clock?</h2><p>3 questions • 20 minutes • no hints</p></div><button className={`button ${bossDone ? 'button-completed' : 'button-boss'}`} onClick={() => setBossDone(true)}>{bossDone ? <><Check size={14} /> Battle complete</> : <>Enter battle <ArrowRight size={14} /></>}</button></div></section></div>
    <section className="company-section"><div className="panel-heading"><div><span className="section-kicker">CAREER QUEST</span><h2>Company quest map</h2></div><span className="company-caption"><MapPin size={14} /> Practice by destination</span></div><div className="company-layout"><div className="company-map"><div className="map-grid" />{companies.map((name, index) => <button key={name} onClick={() => { setCompany(name); setRevealed(false) }} className={`company-node company-${index} ${company === name ? 'company-active' : ''}`}><span className="company-node-dot"><span /></span><span className="company-node-label">{name}</span></button>)}<div className="map-route route-a" /><div className="map-route route-b" /><div className="map-route route-c" /><div className="map-you"><span /><small>YOU ARE HERE</small></div></div><div className="company-details"><div className="company-detail-head"><div><span className="section-kicker">SELECTED DESTINATION</span><h3>{company} <span>Quest</span></h3></div><span className="company-rank"><Star size={13} fill="currentColor" /> {company === 'Amazon' ? 'POPULAR' : 'NEW PATH'}</span></div><p className="company-desc">Prepare for {company}'s interview style with focused topic tracks and clearly labeled practice.</p><span className="topic-track-label">TOPIC TRACKS</span><div className="company-topic-list">{companyTopics[company].map((topic, index) => <button key={topic} onClick={() => setRevealed(index === 0 ? !revealed : true)}><span className={`company-topic-index ${index === 0 ? 'track-current' : ''}`}>0{index + 1}</span><span>{topic}</span><span className="practice-count">{getTrackCount(company, index)} practice Qs</span><ChevronRight size={14} /></button>)}</div>{revealed && <div className="company-practice"><span>PRACTICE QUESTION • SAMPLE</span><p>{company === 'Amazon' ? 'Given an array, find the maximum sum of any contiguous subarray.' : `Practice a ${company} ${companyTopics[company][0].toLowerCase()} question using the patterns from your roadmap.`}</p><span className="practice-label">Practice prompt only • Not an official company question</span></div>}<button className="company-start" onClick={() => setActiveCompany(company)}>Explore {company} practice <ArrowRight size={14} /></button></div></div></section>
    <section className="achievement-section"><div className="panel-heading"><div><span className="section-kicker">MILESTONES</span><h2>Achievements & revision</h2></div><span className="achievement-total"><Trophy size={14} /> 4 / 12 unlocked</span></div><div className="achievement-grid"><button className="achievement-card" onClick={() => setChallengeDone(true)}><div className="achievement-icon ach-gold"><Award size={20} /></div><div><strong>First Steps</strong><span>Complete your first lesson</span></div><Check size={15} className="achievement-check" /></button><button className="achievement-card" onClick={() => setChallengeDone(true)}><div className="achievement-icon ach-cyan"><Flame size={20} /></div><div><strong>Streak Keeper</strong><span>Learn 7 days in a row</span></div><Check size={15} className="achievement-check" /></button><button className="achievement-card" onClick={() => setBossDone(true)}><div className="achievement-icon ach-violet"><Shield size={20} /></div><div><strong>Boss Slayer</strong><span>Win your first boss battle</span></div>{bossDone ? <Check size={15} className="achievement-check" /> : <LockKeyhole size={14} className="achievement-lock" />}</button><button className="revision-card" onClick={() => setRevealed(!revealed)}><div className="revision-icon"><Star size={17} /></div><div><span>REVISION ZONE</span><strong>{revealed ? 'Review: Binary search' : '3 topics ready for review'}</strong><small>Spaced repetition keeps it fresh.</small></div><ArrowRight size={15} /></button></div></section>
  </div>
}