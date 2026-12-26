# Persuade Me

![Persuade Me](preview.png)

**Practice influence on characters who fight back.**

---

## What It Is

Persuade Me is an AI-powered influence training app that drops you into 12 high-stakes persuasion scenarios. You speak your pitch, the AI transcribes and analyzes every word, then scores you against what would actually work on that specific character. It is the closest thing to a flight simulator for real-world persuasion.

## The 6 Scenario Categories

| Category | Scenarios | You're Trying To... |
|----------|-----------|---------------------|
| **Getting Access** | The Sold-Out Restaurant, The Private Event, The Building Concierge | Talk your way past gatekeepers |
| **Investor Relations** | The Skeptical Angel, The Second Meeting Save | Secure funding from people who've heard it all |
| **Negotiation** | The Salary Negotiation, The Landlord Renewal | Win terms when the other side holds leverage |
| **Networking** | The Cold Introduction, The Follow-Up That Matters | Build connections that actually stick |
| **Managing Up** | The Skip-Level Pitch | Influence decision-makers above your paygrade |
| **Damage Control** | The Client Save, The Reference Rescue | Recover trust after something went wrong |

## How It Works

1. **Spin** -- The slot machine topic generator picks your scenario with anticipation buildup
2. **Brief** -- Read the strategic briefing: influence techniques, opening moves, landmines to avoid
3. **Record** -- Speak your pitch with live transcription via Web Speech API
4. **Analyze** -- Claude AI scores your attempt against the character's psychology
5. **Coach** -- Get checklist rankings, influence pattern detection, and rewrite suggestions

## The Character System

Every scenario features a named NPC with a full psychological profile:

- **Name, age, role** -- Diana the maitre d', Priya the angel investor, Jordan the event coordinator
- **Personality** -- How they filter information and make snap judgments
- **Values** -- What they actually care about (not what they say they care about)
- **Fears** -- What makes them say no before you finish your sentence
- **Decision style** -- Gut instinct vs. analytical vs. consensus-seeking
- **Current mood** -- The emotional context you're walking into
- **Power dynamic** -- Who holds leverage and how to shift it

## AI Analysis Features

The Claude-powered analysis engine delivers:

- **Character-aware scoring** -- Your pitch rated against what would actually move THIS person, not generic persuasion metrics
- **Ranked scenario checklist** -- Every technique from the briefing scored as hit, partial, or missed
- **Influence pattern detection** -- Identifies which persuasion frameworks you naturally gravitate toward
- **Rewrite coaching** -- Specific before/after rewrites that show you exactly what to say differently
- **Particle burst win moments** -- Visual celebration with staggered result reveal when you nail it

## Tech Stack

- **React 18** + **TypeScript** -- Type-safe component architecture
- **Vite** -- Fast dev server and optimized builds
- **Tailwind CSS** -- Utility-first styling with custom dark theme
- **Claude API** -- AI-powered analysis and coaching (client-side, proxy recommended for production)
- **Web Speech API** -- Browser-native voice recording and live transcription

## Setup

```bash
pnpm install
pnpm dev
```

To build a single HTML artifact:

```bash
bash bundle-artifact.sh
```

> **Note:** The Claude API call is client-side. For production, proxy through a backend to protect your API key.
