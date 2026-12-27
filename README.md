# Persuade Me

![Persuade Me](preview.png)

The person deciding about you is often worrying about how they'll look.

Tom hired you, a deadline was missed, and his boss could start questioning the choice. He's afraid of looking foolish for choosing you. Frank owns three flats in your building, and he's afraid his son will think he's a pushover. Neither is about you, and both will decide how it goes.

You get twelve situations like these, from a sold-out restaurant to a sceptical investor. You read a short briefing, record what you'd say out loud, and an AI scores the transcript against that person's fears and priorities. Speaking matters here. A sentence that looks fine typed can fall apart when you have to say it.

The person can't interrupt, so you never have to deal with the look on their face. And the briefing hands you their fears, which is the part real life leaves out. The score is an AI's guess, and nobody has compared it with how people react.

## The twelve situations

| Type | Situations |
|---|---|
| Getting in | The Sold-Out Restaurant, The Private Event, The Building Concierge |
| Investors | The Skeptical Angel, The Second Meeting Save |
| Negotiating | The Salary Negotiation, The Landlord Renewal |
| Networking | The Cold Introduction, The Follow-Up That Matters |
| Talking to a boss | The Skip-Level Pitch |
| Fixing a mistake | The Client Save, The Reference Rescue |

Afterwards you read the person's reaction, a checklist of what you did and missed, and suggested rewrites.

## Run it

```bash
pnpm install
pnpm dev
```

You need your own Anthropic API key. The page asks for it, keeps it in your browser and sends it only to Anthropic. Recording uses the browser's speech recognition, which not every browser has.

`src/` is the web version. `PersuadeMe/` is the iPhone version.

## License

All rights reserved. See [LICENSE](LICENSE).
