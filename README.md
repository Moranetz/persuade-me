# Persuade Me

AI-powered influence training app. Practice real persuasion scenarios with named characters, psychological profiles, and NLP coaching.

## Features

- **12 real-world scenarios** across 6 categories: Getting Access, Investor Relations, Negotiation, Networking, Managing Up, Damage Control
- **Named characters** with psychological profiles, values, fears, and decision styles
- **Strategic briefings** with NLP techniques, opening moves, and landmines to avoid
- **Slot machine topic generator** with anticipation buildup
- **Voice recording** with live transcription (Web Speech API)
- **AI analysis** via Claude API — character-aware scoring, ranked scenario checklist, influence pattern detection, rewrite coaching
- **Particle burst win moments** with staggered result reveal

## Stack

React 18 + TypeScript + Vite + Tailwind CSS

## Setup

```bash
pnpm install
pnpm dev
```

## Build (single HTML artifact)

```bash
bash /path/to/bundle-artifact.sh
```

## Note

The Claude API call is client-side. For production, proxy through a backend to protect your API key.
