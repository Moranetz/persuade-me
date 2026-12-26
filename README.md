# Persuade Me

![Persuade Me](preview.png)

Practise persuading someone out loud. You get a situation and a person with their own fears and priorities, you record your pitch, and an AI scores the transcript against that person.

## The twelve situations

| Type | Situations |
|---|---|
| Getting in | The Sold-Out Restaurant, The Private Event, The Building Concierge |
| Investors | The Skeptical Angel, The Second Meeting Save |
| Negotiating | The Salary Negotiation, The Landlord Renewal |
| Networking | The Cold Introduction, The Follow-Up That Matters |
| Talking to a boss | The Skip-Level Pitch |
| Fixing a mistake | The Client Save, The Reference Rescue |

You read a short briefing first. Afterwards you get a checklist of what you did and missed, and suggested rewrites.

They don't interrupt or answer while you talk. You read their reaction at the end. Both the reaction and the score are an AI's guess, and nobody has compared them with how real people react.

## Run it

```bash
pnpm install
pnpm dev
```

You need your own Anthropic API key. The page asks for it, keeps it in your browser and sends it only to Anthropic. Recording uses the browser's speech recognition, which not every browser has.

`src/` is the web version. `PersuadeMe/` is the iPhone version.

## License

All rights reserved. See [LICENSE](LICENSE).
