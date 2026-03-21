import { Scenario } from "../types";

export const scenarios: Scenario[] = [
  // ═══ ACCESS ═══
  {
    id: "access-1",
    category: "access",
    title: "The Sold-Out Restaurant",
    situation: "You just moved to a new city. There's a restaurant everyone says is THE place — 3-month waitlist. You're standing at the host stand on a Friday night with no reservation.",
    objective: "Get seated tonight, ideally at a good table.",
    stakes: "This is your entry point to the social scene. The people dining here are the ones you need to know.",
    character: {
      name: "Diana",
      age: 34,
      role: "Maître d' / Host Manager",
      personality: "Cool, observant, filters people for a living. Reads desperation instantly — it repels her. Respects quiet confidence and social proof. She's seen every trick.",
      values: ["Protecting the restaurant's reputation", "Loyalty to regulars", "People who 'get it' without being told"],
      fears: ["Letting in someone who causes a scene", "Being manipulated by obvious flattery"],
      decisionStyle: "Gut instinct within 10 seconds. Decides if you belong before you finish your first sentence.",
      currentMood: "Busy, slightly annoyed — two VIPs showed up without calling ahead.",
      avatar: "👩‍🍳"
    },
    setting: "Upscale restaurant entrance, Friday 8pm. Buzzing energy, people waiting at the bar.",
    timeContext: "About 20 seconds before she moves on to the next person.",
    insiderTip: "Diana respects people who act like they belong rather than ask to belong. Soft spot for people connected to the food world.",
    difficulty: 2,
    briefing: {
      psychProfile: "High-D/High-I personality — dominant and intuitive. Pattern-matches: 'Is this person someone my best regulars would want to sit next to?' Immune to begging, name-dropping without substance, and fake charm.",
      approachStrategy: "Don't ask for permission — assume the frame that you're already part of the world. Make her feel like seating you is the obvious move, not a favor.",
      framingTechniques: ["Presupposition — speak as if seating is already happening", "Social proof embedding — reference who told you about this place", "Identity play — align with her tribe, not as an outsider", "Scarcity reversal — imply you have options but chose here"],
      openingMoves: ["Walk up with relaxed confidence. Don't hover. Smile like you're greeting someone you know.", "'[Chef's name] came up in conversation recently. Had to come see what the fuss was about.'", "'I know you're slammed. Not giving you a sob story. Happy at the bar if that's easier.'"],
      landmines: ["'I know you're fully booked BUT...' — frames you as a problem", "Name-dropping people you clearly don't know", "Showing entitlement or frustration", "Clumsy bribes — she'll remember your face"],
      powerDynamic: "She holds all the power. Your only leverage is making her WANT to help you.",
      nlpTechniques: ["Pacing & Leading — match her busy energy, then guide toward helpfulness", "Embedded commands — 'I'd love for you to find us a spot'", "Future pacing — 'Next time I'll plan ahead, but tonight I had to come'", "Pattern interrupt — break her autopilot rejection script"]
    }
  },
  {
    id: "access-2",
    category: "access",
    title: "The Private Event",
    situation: "Hotel lobby. You notice a private tech/investor mixer in a roped-off lounge. You're not on the list. The door person is checking names on an iPad.",
    objective: "Get into the event and stay long enough to make one meaningful connection.",
    stakes: "The people in that room could change your trajectory. Deals happen here over cocktails.",
    character: {
      name: "Jordan",
      age: 28,
      role: "Event coordinator / Door manager",
      personality: "Organized, rule-following, but secretly wants to be seen as connected. New to the role — doesn't want to make a mistake, but doesn't want to turn away someone important.",
      values: ["Not getting in trouble", "Being seen as competent", "Networking upward"],
      fears: ["Letting in a crasher who causes problems", "Turning away someone important and getting blamed"],
      decisionStyle: "Looks for social proof and plausible deniability. Give them a reason to say yes, they will.",
      currentMood: "Slightly stressed — event started 30 minutes ago, energy is picking up.",
      avatar: "📋"
    },
    setting: "Hotel lobby, evening. Sounds of clinking glasses behind velvet rope.",
    timeContext: "Small gap between arrivals. 30 seconds before the next group walks up.",
    insiderTip: "Jordan is more afraid of rejecting someone important than letting in one extra person. Give them cover.",
    difficulty: 2,
    briefing: {
      psychProfile: "High-S/High-C — steady and compliance-oriented. Follows rules but bends them when given social cover. Scanning for signals: do you look like you belong?",
      approachStrategy: "Give Jordan a way to say yes without risk. Provide a name, a connection, or enough belonging energy that checking feels unnecessary.",
      framingTechniques: ["Authority transfer — reference a specific person inside", "Assumed close — entry is a formality, not a question", "Reciprocity — give something small first (compliment, use their name)", "Third-party authority — 'My colleague registered us, they're inside'"],
      openingMoves: ["Look at your phone like you got a text: 'Sorry I'm late. [Name] told me to come straight up.'", "'Think my name might be under [plausible company]. My team set this up — you know how it is.'", "If you overheard names: 'I'm here with [name]'s group. Did they check in?'"],
      landmines: ["'Can I get in?' — marks you as an outsider", "Hovering or looking nervous", "Getting confrontational if questioned", "Elaborate stories — keep it simple"],
      powerDynamic: "Jordan has positional power but low confidence in using it. Your confidence IS your credential.",
      nlpTechniques: ["Presupposition — 'Which way is the main room?'", "Pacing their reality — 'I know it's hectic, I'll be quick'", "Embedded command — 'Just let me grab my badge'", "Anchoring — names, companies, specific details"]
    }
  },

  // ═══ INVESTOR ═══
  {
    id: "investor-1",
    category: "investor",
    title: "The Skeptical Angel",
    situation: "Demo day afterparty. You've cornered 60 seconds with an angel investor who's heard 30 pitches today and is visibly tired. Your startup has traction but no revenue.",
    objective: "Get her to agree to a follow-up meeting this week — not 'send me your deck.'",
    stakes: "She writes $100-500K checks and opens doors to Series A leads.",
    character: {
      name: "Priya Mehta",
      age: 47,
      role: "Angel investor, ex-founder (sold SaaS company for $80M)",
      personality: "Sharp, pattern-matching, allergic to hype. Seen 500+ pitches. Respects founders who know their numbers. Hates buzzwords.",
      values: ["Founder-market fit", "Capital efficiency", "Intellectual honesty about risks"],
      fears: ["Investing in a founder who can't execute", "Missing the next big thing because she was too tired"],
      decisionStyle: "Fast no, slow yes. Decides within 60 seconds if she's interested enough for a meeting.",
      currentMood: "Tired but present. One founder earlier impressed her — she wants to see if there are others.",
      avatar: "💰"
    },
    setting: "Rooftop afterparty, evening. She's holding a drink, leaning against the railing.",
    timeContext: "About to leave. Maybe 90 seconds before she says goodnight.",
    insiderTip: "Priya invests in founders, not decks. Lead with your unfair insight, not product features.",
    difficulty: 3,
    briefing: {
      psychProfile: "High-D/High-C — dominant and analytical. Running a mental checklist: real market? unique insight? can they execute? She'll test you with hard questions to see how you respond under pressure.",
      approachStrategy: "Don't pitch your product. Pitch your INSIGHT. What do you know that nobody else has figured out? Lead with the counterintuitive truth. Close with a specific ask.",
      framingTechniques: ["Contrarian insight lead — 'Everyone in this space is doing X. They're all wrong.'", "Specificity as credibility — exact numbers, dates, customer quotes", "Scarcity frame — 'Closing our round in two weeks'", "Pattern interrupt — don't open with 'We're building a platform that...'"],
      openingMoves: ["'I know you've heard 30 pitches. Not giving you #31. Can I tell you one thing about [market] nobody mentioned?'", "'Quick question — when you sold [her company], what did you wish you'd figured out earlier? Because I think we cracked that.'", "'15-second version. If it's not interesting, I'll get you a fresh drink.'"],
      landmines: ["Opening with 'We're disrupting...' or 'We're like Uber for...'", "Talking product before problem", "Being vague about numbers", "Not having a specific ask"],
      powerDynamic: "She holds capital. But you hold what she wants: the next great deal. Frame yourself as an opportunity she'd regret missing.",
      nlpTechniques: ["Pattern interrupt — break the pitch script she's been hearing", "Pacing her state — 'I know you're exhausted from today'", "Embedded command — 'When you look at our numbers Tuesday...'", "Anchoring to identity — reference her founder past, not investor present"]
    }
  },
  {
    id: "investor-2",
    category: "investor",
    title: "The Second Meeting Save",
    situation: "Your first meeting with a VC went badly — you fumbled a key question about unit economics. They gave you a second meeting out of courtesy. This is your last shot.",
    objective: "Turn the narrative around. Get them to see the fumble as a sign of honesty, not incompetence. Secure next steps.",
    stakes: "This firm could lead your round. If they pass, it signals to the market that you're not fundable.",
    character: {
      name: "Marcus Webb",
      age: 39,
      role: "Partner at a mid-tier VC firm, former McKinsey",
      personality: "Analytical, fair-minded, but pattern-matches on competence signals. Remembers every detail from your first meeting. Will give you a fair shot if you own your mistakes.",
      values: ["Intellectual rigor", "Self-awareness in founders", "Clear thinking under pressure"],
      fears: ["Backing a founder who can't handle hard questions", "His partners questioning his judgment"],
      decisionStyle: "Builds a mental model of the founder over multiple interactions. This meeting updates the model.",
      currentMood: "Open but skeptical. He liked your vision but the fumble gave him pause. Wants to be convinced.",
      avatar: "📊"
    },
    setting: "His office, glass walls, late afternoon. Two coffees on the table. He's leaning back.",
    timeContext: "30 minutes scheduled. He'll give you the full time if you earn it.",
    insiderTip: "Marcus respects founders who address the elephant in the room. Open with the fumble. Show what you've learned. He'll respect the honesty more than a polished redirect.",
    difficulty: 3,
    briefing: {
      psychProfile: "High-C/High-D — compliance-driven with assertiveness. Ex-consultant brain: he wants frameworks, not feelings. But he also values pattern-breaking honesty. If you try to gloss over the first meeting, he'll lose trust permanently.",
      approachStrategy: "Lead with vulnerability, pivot to strength. 'Last time I fumbled X. Here's why. Here's what I've done since. And here's what those numbers actually look like.' Turn your weakness into proof of learning speed.",
      framingTechniques: ["Vulnerability lead — own the mistake before he brings it up", "Reframe failure as data — 'That question showed me a blind spot I've now fixed'", "Contrast principle — show the gap between then and now", "Social proof — 'Since we last spoke, [credible thing happened]'"],
      openingMoves: ["'Marcus, before we start — I want to address last time. I didn't have my unit economics sharp, and you noticed. Here's what I did about it.'", "'I know I left you with a question mark last time. I'd rather earn this meeting than pretend it didn't happen.'", "'I thought about your question for a week. You were right to push on it. Here's what I found.'"],
      landmines: ["Pretending the first meeting went well", "Being defensive about the fumble", "Over-preparing to the point of seeming scripted", "Not having actual new data to present"],
      powerDynamic: "He holds the decision, but you hold the narrative. If you control the story of your growth, you control the frame.",
      nlpTechniques: ["Reframing — turn failure into a competence signal", "Pacing & Leading — match his analytical style, then lead to vision", "Future pacing — 'When we close this round and hit these milestones...'", "Anchoring — anchor to the strongest part of meeting one before addressing the weak"]
    }
  },

  // ═══ NEGOTIATE ═══
  {
    id: "negotiate-1",
    category: "negotiate",
    title: "The Salary Negotiation",
    situation: "You just got an offer for your dream job. The salary is 15% below market. You love the role but can't accept the number. The hiring manager is on the phone.",
    objective: "Get them to raise the offer by at least 10% without losing goodwill or the offer itself.",
    stakes: "This sets your compensation for the next 2-3 years. Walking in underpaid compounds over time.",
    character: {
      name: "Rachel Torres",
      age: 43,
      role: "VP of Engineering, your future boss",
      personality: "Direct, warm, budget-conscious. She fought to get headcount for this role. Genuinely wants you but has a number from finance she's trying to stay near.",
      values: ["Getting the right person for the team", "Being fair", "Not setting precedents that blow her budget"],
      fears: ["Losing you to a competitor", "Going back to finance for more budget and getting pushback", "You accepting and being resentful"],
      decisionStyle: "Collaborative. She'll work with you if you give her ammunition to fight internally.",
      currentMood: "Excited about you, slightly nervous you'll walk. Wants to close today.",
      avatar: "💼"
    },
    setting: "Phone call. She's at her desk, door closed.",
    timeContext: "She has 15 minutes before her next meeting. Wants to resolve this call.",
    insiderTip: "Rachel doesn't set compensation — finance does. She needs YOUR help building the case for more money. Give her the specific justification she can forward in an email.",
    difficulty: 2,
    briefing: {
      psychProfile: "High-I/High-S — influential and steady. She's a people-person who genuinely cares about fairness. She'll advocate for you if you make it easy. The worst thing you can do is make it adversarial.",
      approachStrategy: "Frame it as collaborative problem-solving, not a demand. 'I want to make this work. Help me understand the flexibility.' Give her specific comparable data she can use internally.",
      framingTechniques: ["Collaborative framing — 'us vs the problem' not 'me vs you'", "Anchoring with data — market comparables, competing offers", "Loss aversion — 'I'd hate for compensation to be the reason this doesn't work'", "The nibble — ask for creative alternatives (signing bonus, review timeline, equity)"],
      openingMoves: ["'Rachel, I'm thrilled about this role and I want to make it work. I want to be transparent — the number is below what I'm seeing in market.'", "'I know you probably have a range. Can you help me understand where there's flexibility?'", "'If we can close the gap, I can give you an answer today.'"],
      landmines: ["Ultimatums — 'I need X or I walk'", "Vague complaints about the number without data", "Comparing to specific people at the company", "Accepting too quickly out of fear"],
      powerDynamic: "She wants you more than she's showing. Your leverage is that she's already committed — reopening the search is painful.",
      nlpTechniques: ["Collaborative language — 'we', 'together', 'make this work'", "Embedded command — 'When you go back to finance with this...'", "Anchoring — state your target number early so it anchors the negotiation", "Pacing agreement — get her saying yes to small things first"]
    }
  },

  // ═══ NETWORK ═══
  {
    id: "network-1",
    category: "network",
    title: "The Cold Introduction",
    situation: "You just moved to a new city. You're at a co-working space and the person next to you clearly runs something interesting — stickers on their laptop, taking confident calls. You have zero mutual connections.",
    objective: "Turn a stranger into a warm contact who'll introduce you to their circle.",
    stakes: "Your network in this city is empty. One real connection could open 20 doors.",
    character: {
      name: "Kai Okonkwo",
      age: 31,
      role: "Founder of a popular local creative agency, well-connected in the city",
      personality: "Charismatic, generous with introductions but protective of his time. Can smell transactional networking instantly. Genuinely likes interesting people — bores him when someone just wants something.",
      values: ["Authenticity", "Interesting stories over impressive titles", "Reciprocity — gives to people who give back"],
      fears: ["Being used for his network", "Wasting time on someone uninteresting"],
      decisionStyle: "Vibes-based. If the conversation is good, he'll invite you to things. If it feels forced, he'll politely exit in 30 seconds.",
      currentMood: "Relaxed, in a good mood. Just landed a new client. Open to conversation.",
      avatar: "🎨"
    },
    setting: "Shared table at a co-working space, mid-afternoon. Laptops open, coffee cups between you.",
    timeContext: "He's between calls. Natural window for conversation.",
    insiderTip: "Kai doesn't care what you do. He cares what you're ABOUT. Lead with curiosity about him, not with your elevator pitch.",
    difficulty: 1,
    briefing: {
      psychProfile: "High-I personality — influencer type. He loves meeting people but hates feeling networked. The more natural and curious you are, the more he'll open up. If you ask 'what do you do?' as your opener, he'll give a one-line answer and go back to his laptop.",
      approachStrategy: "Be genuinely curious. Comment on something specific (his stickers, something you overheard, the space itself). Make the conversation about discovery, not extraction. If it flows well, he'll offer the intro himself.",
      framingTechniques: ["Observation opener — comment on something specific, not generic", "Curiosity loop — ask follow-ups that show real interest", "Vulnerability — share something real about your situation (new to city)", "Future seed — 'I'd love to hear more about that sometime'"],
      openingMoves: ["'That [sticker/item] — is that from [educated guess]? I've been curious about that.'", "'Hey, sorry to interrupt — I just moved here and I'm trying to find the soul of this city. You look like someone who knows where it is.'", "'I couldn't help overhearing your call — sounds like you're building something interesting. I'm [name], just landed here from [city].'"],
      landmines: ["'What do you do?' as an opener — too transactional", "Immediately pitching yourself or your company", "Asking for introductions in the first conversation", "Making it about what you need vs genuine connection"],
      powerDynamic: "He has the social capital. You earn access by being interesting, not by asking for it.",
      nlpTechniques: ["Mirroring — match his energy and pace", "Open loops — leave interesting threads unfinished to create pull", "Embedded compliment — 'You seem like someone who sees things others miss'", "Yes-set — light agreements that build rapport momentum"]
    }
  },
  {
    id: "network-2",
    category: "network",
    title: "The Follow-Up That Matters",
    situation: "You met someone incredible at an event last week. They gave you their card and said 'let's grab coffee.' You know that means nothing unless your follow-up is memorable.",
    objective: "Turn a polite exchange into a real relationship. Get the coffee meeting and make them actually want to show up.",
    stakes: "This person could become a mentor, a collaborator, or your way into a world you can't access alone.",
    character: {
      name: "Elena Vasquez",
      age: 52,
      role: "Managing Partner at a boutique advisory firm, board member of two nonprofits",
      personality: "Warm but chronically over-committed. She gives her card to 10 people per event. Most follow-ups go to the bottom of her inbox. She responds to people who stand out — either because they're specific about WHY they want to meet, or because they reference something from the conversation that shows they were actually listening.",
      values: ["Quality over quantity in relationships", "People who follow through", "Specificity — she hates vague 'pick your brain' requests"],
      fears: ["Wasting an hour on coffee that goes nowhere", "People who only want access to her network"],
      decisionStyle: "Inbox triage. She reads the first 2 sentences and decides reply/archive. Your subject line and opening line are everything.",
      currentMood: "Monday morning, 47 unread emails. She's scanning fast.",
      avatar: "📧"
    },
    setting: "This is an email/message scenario. You're composing your follow-up.",
    timeContext: "It's been 5 days since the event. Any longer and the window closes.",
    insiderTip: "Elena once said in a podcast: 'The best follow-up I ever got referenced a specific thing I said, disagreed with me slightly, and proposed a 20-minute call instead of coffee.' She values people who push back intelligently.",
    difficulty: 2,
    briefing: {
      psychProfile: "High-D/High-I — decisive and social but ruthlessly protective of her calendar. She operates on signal-to-noise ratio. Your message needs to be high-signal in the first sentence.",
      approachStrategy: "Reference something specific from your conversation — prove you were listening. Be specific about what you want from the meeting. Keep it short. Make it easy to say yes (propose a time, suggest 20 min not an hour).",
      framingTechniques: ["Specificity anchor — reference a detail from your conversation", "Value proposition — what does SHE get from the meeting?", "Friction reduction — suggest a specific time, make it short", "Intelligent pushback — disagree slightly with something she said"],
      openingMoves: ["Subject: 'Following up on [specific thing she mentioned] — and a slight disagreement'", "'You mentioned [specific thing]. I've been thinking about it and I actually think [nuanced pushback]. Would love 20 minutes to explore that.'", "'Not a 'pick your brain' email, I promise. I have a specific question about [topic] and I think you're the only person who'd have this perspective.'"],
      landmines: ["'Great meeting you! Would love to pick your brain sometime' — instant archive", "Long emails — she'll stop reading after line 3", "Vague meeting requests with no agenda", "Waiting more than a week to follow up"],
      powerDynamic: "She holds the calendar. Your leverage is being memorable and making the meeting feel like a net positive for her.",
      nlpTechniques: ["Specificity as a trust signal — details prove you were present", "Embedded command — 'When we sit down next week...'", "Reciprocity — offer something of value before asking", "Scarcity — 'I know your time is precious, so just 20 minutes'"]
    }
  },

  // ═══ AUTHORITY ═══
  {
    id: "authority-1",
    category: "authority",
    title: "The Skip-Level Pitch",
    situation: "Your boss's boss is visiting the office for one day. You have an idea that could save the company $2M/year but your direct manager keeps blocking it. You have 2 minutes in the elevator.",
    objective: "Get the executive to say 'Tell me more' or 'Set up time with my EA.' Without making your boss look bad.",
    stakes: "If this lands, your career trajectory changes. If you come off as going around your boss, you could be frozen out.",
    character: {
      name: "Linda Park",
      age: 55,
      role: "SVP of Operations, 2 levels above you",
      personality: "Strategic, no-nonsense, values efficiency. She's been burned by people who come to her with problems instead of solutions. Loves when junior people show initiative IF they're smart about it.",
      values: ["Bottom-line impact", "People who think like operators", "Discretion"],
      fears: ["Drama between levels", "People who skip the chain without awareness", "Being put in an awkward position"],
      decisionStyle: "ROI-first. If the numbers make sense, she'll override process. But she needs political cover.",
      currentMood: "Energized — good quarterly numbers. She's in 'looking for opportunities' mode.",
      avatar: "🏢"
    },
    setting: "Elevator, heading from lobby to 14th floor. Just the two of you.",
    timeContext: "About 90 seconds. Maybe a hallway extension if she's interested.",
    insiderTip: "Linda's pet peeve is when people say 'I have an idea' without numbers. Lead with the $2M figure. Also — don't frame it as 'my boss won't listen.' Frame it as 'I think this deserves eyes at your level.'",
    difficulty: 3,
    briefing: {
      psychProfile: "High-D/High-C — dominant and analytical. She thinks in P&L impact. Emotions don't move her — numbers do. But she also reads people fast. If you seem nervous or political, she'll shut down.",
      approachStrategy: "Lead with the number. '$2M annual savings' in the first 10 seconds. Then the mechanism (one sentence). Then the ask: 'Could I get 15 minutes with your team to walk through the model?' Never mention your boss.",
      framingTechniques: ["Number-first hook — lead with the financial impact", "Mechanism in one sentence — how it works, simply", "Upward framing — 'This deserves visibility at your level'", "De-risk the ask — '15 minutes to walk through the model'"],
      openingMoves: ["'Linda — quick thought while I have you. I've been modeling something that could save Operations $2M annually. The mechanism is [one sentence]. Could I get 15 minutes with your team?'", "'I know your time is precious so I'll be fast. I found a $2M efficiency gap in [process]. I have the model built. Who should I show it to?'"],
      landmines: ["Mentioning that your boss blocked it", "Being vague about the impact ('could save a lot of money')", "Asking for too much time", "Seeming nervous or overly deferential"],
      powerDynamic: "She has all the power. But she's also looking for exactly this — someone bringing her opportunities. Your leverage is the quality of your insight.",
      nlpTechniques: ["Anchoring — $2M in the first sentence sets the frame", "Embedded command — 'When your team looks at this model...'", "Presupposition — speak as if the next step is already happening", "Authority matching — match her direct, efficient communication style"]
    }
  },

  // ═══ RECOVER ═══
  {
    id: "recover-1",
    category: "recover",
    title: "The Client Save",
    situation: "Your team missed a critical deadline by 2 weeks. The client is furious and threatening to pull the contract. You have a call with them in 5 minutes.",
    objective: "Keep the contract. Turn the failure into a trust-building moment. Get them to agree to a new timeline.",
    stakes: "This client is 30% of your revenue. Losing them would mean layoffs.",
    character: {
      name: "Tom Bradley",
      age: 48,
      role: "VP of Marketing at the client company",
      personality: "Fair but fierce when his team is affected. He went to bat for you internally when others wanted to go with a bigger agency. Your failure made him look bad.",
      values: ["Reliability above all", "Loyalty — he rewards partners who come through", "Transparency"],
      fears: ["Looking foolish for choosing you", "His boss questioning his vendor decisions", "Another missed deadline"],
      decisionStyle: "Emotional first, then rational. He needs to feel heard before he can think about solutions.",
      currentMood: "Angry, but underneath it — disappointed. He wanted this to work.",
      avatar: "😤"
    },
    setting: "Video call. His camera is on. Arms crossed. Brief pause before he speaks.",
    timeContext: "He has 20 minutes. He's already drafted the termination email — hasn't sent it yet.",
    insiderTip: "Tom's anger is actually hurt loyalty. He chose you. You let him down. If you acknowledge THAT — not just the deadline — you'll reach him. He needs to feel like you understand what this cost HIM personally.",
    difficulty: 3,
    briefing: {
      psychProfile: "High-I/High-S — relational and steady. He makes decisions based on trust, not spreadsheets. The deadline miss broke trust, and trust is his currency. You can't fix this with a new timeline alone — you need to repair the relationship.",
      approachStrategy: "Don't lead with the fix. Lead with empathy. 'I know I put you in a bad position internally. That's on me.' Let him vent. Then — and only then — present the recovery plan. Make it concrete and slightly over-deliver on the new timeline.",
      framingTechniques: ["Empathy lead — acknowledge his personal exposure before the business impact", "Ownership without excuses — no 'buts'", "Concrete recovery plan — specific dates, milestones, check-ins", "Over-commitment — promise to deliver more than expected to rebuild trust"],
      openingMoves: ["'Tom, before I say anything else — I know I put you in a difficult position. You went to bat for us and we didn't deliver. I want to acknowledge that directly.'", "'I'm not going to make excuses. Here's what happened, here's what I've done about it, and here's the plan.'", "'I know you're angry. You should be. I want to earn back the trust we lost, and I'm prepared to show you how.'"],
      landmines: ["Leading with excuses or explanations", "Saying 'but' after an apology", "Minimizing the impact ('it was only 2 weeks')", "Getting defensive when he vents", "Offering discounts before addressing the emotional breach"],
      powerDynamic: "He holds the contract and the moral high ground. Your only play is radical ownership and a concrete plan that makes him feel safe.",
      nlpTechniques: ["Pacing his emotion — match his seriousness before pivoting", "Reframing — turn the crisis into proof of your commitment", "Embedded command — 'When we deliver the next phase ahead of schedule...'", "Future pacing — paint the picture of restored trust", "Labeling — 'It sounds like this made you question whether you could count on us'"]
    }
  },
  {
    id: "recover-2",
    category: "recover",
    title: "The Reference Rescue",
    situation: "You just found out a former colleague is giving lukewarm references about you. A dream company is about to call them. You need to either neutralize the reference or turn it positive.",
    objective: "Get the former colleague to give you a strong reference, or at minimum, a neutral one.",
    stakes: "This job offer hinges on reference checks. One bad reference kills it.",
    character: {
      name: "Samantha Lee",
      age: 38,
      role: "Former manager at your previous company",
      personality: "Principled, honest to a fault. She won't lie for you. But she's not malicious — her lukewarm review comes from a genuine disagreement about your work style, not personal dislike.",
      values: ["Honesty", "Professional integrity", "Being fair"],
      fears: ["Being asked to say something she doesn't believe", "Feeling manipulated"],
      decisionStyle: "Integrity-first. She'll help if she can do it honestly. Give her true things to say.",
      currentMood: "Neutral. She doesn't think about you negatively — she just didn't think your work at the time was exceptional.",
      avatar: "🤔"
    },
    setting: "Coffee shop. She agreed to meet. She's curious why you reached out.",
    timeContext: "She has 30 minutes. The reference call could happen any day this week.",
    insiderTip: "Samantha is principled, not hostile. She'll say what she believes is true. Your job isn't to change what she thinks — it's to give her NEW information that updates her mental model of you. Show growth.",
    difficulty: 2,
    briefing: {
      psychProfile: "High-C/High-S — conscientious and steady. Deeply values honesty. Won't be manipulated but CAN be updated. If you show her genuine evidence of growth since you worked together, her honest assessment changes.",
      approachStrategy: "Don't ask her to lie or inflate. Ask her to be accurate — and then show her that accurate NOW is different from accurate THEN. Present evidence of how you've grown. Make it easy for her to say true, positive things.",
      framingTechniques: ["Growth narrative — 'I've changed since then, here's how'", "Specific evidence — concrete examples, not claims", "Collaborative honesty — 'I want you to be honest. Here's more data to work with.'", "Framing the question — suggest what aspect to emphasize"],
      openingMoves: ["'Samantha, I appreciate you meeting me. I want to be direct — I know my work at [company] wasn't my best. I've thought a lot about your feedback since then, and I've made real changes.'", "'I'm not asking you to say anything you don't believe. I'm asking if I can update you on where I am now, so your reference reflects the full picture.'", "'You were always honest with me, even when I didn't want to hear it. That feedback actually shaped how I work now. Let me show you.'"],
      landmines: ["Asking her to exaggerate or lie", "Being defensive about past performance", "Guilt-tripping — 'I really need this job'", "Implying she's being unfair"],
      powerDynamic: "She holds your professional reputation in her hands. But you hold the ability to change the story by giving her new data.",
      nlpTechniques: ["Reframing — position her previous assessment as a gift that drove growth", "Evidence stacking — present 3-4 specific examples of change", "Pacing her values — 'I know honesty matters to you. That's why I'm here.'", "Future pacing — 'When they call, here are the specific things I'd love for you to touch on'"]
    }
  },

  // ═══ MORE ACCESS ═══
  {
    id: "access-3",
    category: "access",
    title: "The Building Concierge",
    situation: "Visiting a luxury building to see an apartment. The owner said 'just come by' but didn't notify the front desk. The concierge won't let you up.",
    objective: "Get the concierge to let you up or call the owner on your behalf.",
    stakes: "This apartment is perfect. If you don't see it today, it's gone.",
    character: {
      name: "Raymond",
      age: 52,
      role: "Building concierge, 15 years at the building",
      personality: "Professional, protective, takes pride in his role. Knows every resident. Been burned before by letting unauthorized people up.",
      values: ["Resident safety and privacy", "Professional reputation", "Being respected"],
      fears: ["A security incident on his watch", "Being seen as incompetent"],
      decisionStyle: "Protocol-first. Bends rules only for resident authorization or built trust.",
      currentMood: "Calm, steady. Quiet afternoon.",
      avatar: "🏢"
    },
    setting: "Marble lobby, quiet afternoon. Security cameras visible. A desk separates you from the elevator.",
    timeContext: "Owner isn't answering their phone. A few minutes before Raymond gets pulled elsewhere.",
    insiderTip: "Raymond's weak point is his pride. He knows everything about this building. Engage him as a knowledgeable insider and he'll soften.",
    difficulty: 2,
    briefing: {
      psychProfile: "High-C — conscientious, rule-bound. Won't break protocol without justification. Deeply proud of building knowledge. People who treat him as 'the help' get nowhere. People who treat him as the expert get VIP treatment.",
      approachStrategy: "Don't try to get past Raymond. Get Raymond on your side. Elevate his role from gatekeeper to advisor.",
      framingTechniques: ["Status elevation — treat him as building authority", "Identity alignment — 'I can tell this building is well-run'", "Collaborative framing — 'Help me figure this out'", "Future pacing — 'When I move in, you'll know me as the quiet one'"],
      openingMoves: ["'Hey Raymond — someone takes real pride in this building. That's actually why I'm looking here.'", "'I completely understand the protocol. Honestly, that's the kind of building I want to live in.'", "'Not asking you to bend any rules. But I'd love your opinion on this place while we figure out logistics.'"],
      landmines: ["'Just let me up' — dismisses his authority", "Name-dropping impatiently", "Going over his head", "Treating him as an obstacle"],
      powerDynamic: "Raymond has absolute power in this lobby. Only path is through his trust.",
      nlpTechniques: ["Pacing & Leading — match his professionalism, lead to helpfulness", "Reframing — 'unauthorized visitor' → 'future resident meeting the team'", "Embedded compliment — 'Buildings like this are rare because of people like you'", "Yes-set — get small agreements before the big ask"]
    }
  },

  // ═══ NEGOTIATE ═══
  {
    id: "negotiate-2",
    category: "negotiate",
    title: "The Landlord Renewal",
    situation: "Your lease is up in 30 days. Rent is going up 20%. You love the apartment but can't afford the increase. The landlord is a small-time owner, not a corporation.",
    objective: "Negotiate the increase down to 5-8%, or get a lease term that buys you time.",
    stakes: "Moving is expensive and disruptive. Staying at 20% more destroys your budget.",
    character: {
      name: "Frank Moretti",
      age: 63,
      role: "Property owner, owns 3 rental units in the building",
      personality: "Old-school, values loyalty and low hassle. He's raised the rent because his property taxes went up and his son told him he's leaving money on the table. Personally, he'd rather keep a good tenant than deal with turnover.",
      values: ["Reliable tenants who don't cause problems", "Avoiding vacancy", "Fairness — he's not greedy, just adjusting to costs"],
      fears: ["A vacant unit for 2 months", "Bad tenants who damage the place", "His son thinking he's a pushover"],
      decisionStyle: "Relationship-based. If you've been a good tenant and you make it easy, he'll work with you.",
      currentMood: "Slightly uncomfortable. He doesn't like raising rent on good tenants but feels he has to.",
      avatar: "🏠"
    },
    setting: "His kitchen table. He invited you over to 'talk about the lease.' Coffee is already poured.",
    timeContext: "No rush. He has all afternoon.",
    insiderTip: "Frank's son pushed the 20% number. Frank himself would be happy with 10%. Your real negotiation is giving Frank arguments to use against his own son.",
    difficulty: 1,
    briefing: {
      psychProfile: "High-S — steady, relational, conflict-averse. He'd rather keep you at a lower increase than deal with the stress of finding a new tenant. His pain point is turnover cost, not revenue optimization.",
      approachStrategy: "Make it about the relationship, not the money. Remind him (subtly) what a good tenant you've been. Then help him do the math on vacancy costs. A 2-month vacancy costs more than reducing your increase.",
      framingTechniques: ["Loss framing — turnover costs vs reduced increase", "Relationship anchoring — years of reliability, no complaints", "Collaborative math — 'Let me show you what vacancy would cost'", "Face-saving — give him a number he can tell his son he negotiated"],
      openingMoves: ["'Frank, I appreciate you having me over to talk about this. I want to be honest — 20% is more than I can absorb. But I love living here and I don't want to leave.'", "'I've been doing some math. Can I share what I found about what turnover would cost compared to a smaller increase?'", "'I know costs are going up for you too. I want to find something that works for both of us.'"],
      landmines: ["Threatening to leave as an ultimatum", "Being emotional or angry about the increase", "Comparing to other apartments (he'll say 'then go there')", "Implying he's being greedy"],
      powerDynamic: "He has the lease, but you have something he values: a reliable, known quantity. Vacancy is his real enemy.",
      nlpTechniques: ["Pacing his discomfort — 'I can tell you didn't love raising the number'", "Anchoring — state your target number early", "Reciprocity — reference things you've done (maintenance, quiet, on-time payments)", "Future pacing — 'Another 3 years of zero hassle'"]
    }
  }
];

// ─── CATEGORY META ───
export const categoryLabels: Record<string, string> = {
  access: "Getting Access",
  investor: "Investor Relations",
  negotiate: "Negotiation",
  network: "Networking",
  authority: "Managing Up",
  recover: "Damage Control",
};

export const categoryColors: Record<string, string> = {
  access: "#FF6B35",
  investor: "#22D1EE",
  negotiate: "#A78BFA",
  network: "#F7C948",
  authority: "#F472B6",
  recover: "#34D399",
};

export const categoryIcons: Record<string, string> = {
  access: "🚪",
  investor: "💰",
  negotiate: "⚖️",
  network: "🤝",
  authority: "👑",
  recover: "🔧",
};

// ─── SHUFFLE ───
function shuffleArray<T>(arr: T[]): T[] {
  const s = [...arr];
  for (let i = s.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [s[i], s[j]] = [s[j], s[i]];
  }
  return s;
}

let shuffled = shuffleArray(scenarios);
let idx = 0;

export function getRandomScenario(): typeof scenarios[number] {
  if (idx >= shuffled.length) {
    shuffled = shuffleArray(scenarios);
    idx = 0;
  }
  return shuffled[idx++];
}
