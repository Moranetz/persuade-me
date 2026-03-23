import Foundation

let allScenarios: [Scenario] = [
    // === ACCESS ===
    Scenario(
        id: "access-1",
        category: .access,
        title: "The Sold-Out Restaurant",
        situation: "You just moved to a new city. There\u{2019}s a restaurant everyone says is THE place \u{2014} 3-month waitlist. You\u{2019}re standing at the host stand on a Friday night with no reservation.",
        objective: "Get seated tonight, ideally at a good table.",
        stakes: "This is your entry point to the social scene. The people dining here are the ones you need to know.",
        character: Character(
            name: "Diana",
            age: 34,
            role: "Ma\u{00EE}tre d\u{2019} / Host Manager",
            personality: "Cool, observant, filters people for a living. Reads desperation instantly \u{2014} it repels her. Respects quiet confidence and social proof. She\u{2019}s seen every trick.",
            values: ["Protecting the restaurant\u{2019}s reputation", "Loyalty to regulars", "People who \u{2018}get it\u{2019} without being told"],
            fears: ["Letting in someone who causes a scene", "Being manipulated by obvious flattery"],
            decisionStyle: "Gut instinct within 10 seconds. Decides if you belong before you finish your first sentence.",
            currentMood: "Busy, slightly annoyed \u{2014} two VIPs showed up without calling ahead.",
            avatar: "D"
        ),
        setting: "Upscale restaurant entrance, Friday 8pm. Buzzing energy, people waiting at the bar.",
        timeContext: "About 20 seconds before she moves on to the next person.",
        insiderTip: "Diana respects people who act like they belong rather than ask to belong. Soft spot for people connected to the food world.",
        difficulty: 2,
        briefing: StrategicBrief(
            psychProfile: "High-D/High-I personality \u{2014} dominant and intuitive. Pattern-matches: \u{2018}Is this person someone my best regulars would want to sit next to?\u{2019} Immune to begging, name-dropping without substance, and fake charm.",
            approachStrategy: "Don\u{2019}t ask for permission \u{2014} assume the frame that you\u{2019}re already part of the world. Make her feel like seating you is the obvious move, not a favor.",
            framingTechniques: [
                "Presupposition \u{2014} speak as if seating is already happening",
                "Social proof embedding \u{2014} reference who told you about this place",
                "Identity play \u{2014} align with her tribe, not as an outsider",
                "Scarcity reversal \u{2014} imply you have options but chose here"
            ],
            openingMoves: [
                "Walk up with relaxed confidence. Don\u{2019}t hover. Smile like you\u{2019}re greeting someone you know.",
                "\u{2018}[Chef\u{2019}s name] came up in conversation recently. Had to come see what the fuss was about.\u{2019}",
                "\u{2018}I know you\u{2019}re slammed. Not giving you a sob story. Happy at the bar if that\u{2019}s easier.\u{2019}"
            ],
            landmines: [
                "\u{2018}I know you\u{2019}re fully booked BUT...\u{2019} \u{2014} frames you as a problem",
                "Name-dropping people you clearly don\u{2019}t know",
                "Showing entitlement or frustration",
                "Clumsy bribes \u{2014} she\u{2019}ll remember your face"
            ],
            powerDynamic: "She holds all the power. Your only leverage is making her WANT to help you.",
            nlpTechniques: [
                "Pacing & Leading \u{2014} match her busy energy, then guide toward helpfulness",
                "Embedded commands \u{2014} \u{2018}I\u{2019}d love for you to find us a spot\u{2019}",
                "Future pacing \u{2014} \u{2018}Next time I\u{2019}ll plan ahead, but tonight I had to come\u{2019}",
                "Pattern interrupt \u{2014} break her autopilot rejection script"
            ]
        )
    ),
    Scenario(
        id: "access-2",
        category: .access,
        title: "The Private Event",
        situation: "Hotel lobby. You notice a private tech/investor mixer in a roped-off lounge. You\u{2019}re not on the list. The door person is checking names on an iPad.",
        objective: "Get into the event and stay long enough to make one meaningful connection.",
        stakes: "The people in that room could change your trajectory. Deals happen here over cocktails.",
        character: Character(
            name: "Jordan",
            age: 28,
            role: "Event coordinator / Door manager",
            personality: "Organized, rule-following, but secretly wants to be seen as connected. New to the role \u{2014} doesn\u{2019}t want to make a mistake, but doesn\u{2019}t want to turn away someone important.",
            values: ["Not getting in trouble", "Being seen as competent", "Networking upward"],
            fears: ["Letting in a crasher who causes problems", "Turning away someone important and getting blamed"],
            decisionStyle: "Looks for social proof and plausible deniability. Give them a reason to say yes, they will.",
            currentMood: "Slightly stressed \u{2014} event started 30 minutes ago, energy is picking up.",
            avatar: "J"
        ),
        setting: "Hotel lobby, evening. Sounds of clinking glasses behind velvet rope.",
        timeContext: "Small gap between arrivals. 30 seconds before the next group walks up.",
        insiderTip: "Jordan is more afraid of rejecting someone important than letting in one extra person. Give them cover.",
        difficulty: 2,
        briefing: StrategicBrief(
            psychProfile: "High-S/High-C \u{2014} steady and compliance-oriented. Follows rules but bends them when given social cover. Scanning for signals: do you look like you belong?",
            approachStrategy: "Give Jordan a way to say yes without risk. Provide a name, a connection, or enough belonging energy that checking feels unnecessary.",
            framingTechniques: [
                "Authority transfer \u{2014} reference a specific person inside",
                "Assumed close \u{2014} entry is a formality, not a question",
                "Reciprocity \u{2014} give something small first (compliment, use their name)",
                "Third-party authority \u{2014} \u{2018}My colleague registered us, they\u{2019}re inside\u{2019}"
            ],
            openingMoves: [
                "Look at your phone like you got a text: \u{2018}Sorry I\u{2019}m late. [Name] told me to come straight up.\u{2019}",
                "\u{2018}Think my name might be under [plausible company]. My team set this up \u{2014} you know how it is.\u{2019}",
                "If you overheard names: \u{2018}I\u{2019}m here with [name]\u{2019}s group. Did they check in?\u{2019}"
            ],
            landmines: [
                "\u{2018}Can I get in?\u{2019} \u{2014} marks you as an outsider",
                "Hovering or looking nervous",
                "Getting confrontational if questioned",
                "Elaborate stories \u{2014} keep it simple"
            ],
            powerDynamic: "Jordan has positional power but low confidence in using it. Your confidence IS your credential.",
            nlpTechniques: [
                "Presupposition \u{2014} \u{2018}Which way is the main room?\u{2019}",
                "Pacing their reality \u{2014} \u{2018}I know it\u{2019}s hectic, I\u{2019}ll be quick\u{2019}",
                "Embedded command \u{2014} \u{2018}Just let me grab my badge\u{2019}",
                "Anchoring \u{2014} names, companies, specific details"
            ]
        )
    ),

    // === INVESTOR ===
    Scenario(
        id: "investor-1",
        category: .investor,
        title: "The Skeptical Angel",
        situation: "Demo day afterparty. You\u{2019}ve cornered 60 seconds with an angel investor who\u{2019}s heard 30 pitches today and is visibly tired. Your startup has traction but no revenue.",
        objective: "Get her to agree to a follow-up meeting this week \u{2014} not \u{2018}send me your deck.\u{2019}",
        stakes: "She writes $100-500K checks and opens doors to Series A leads.",
        character: Character(
            name: "Priya Mehta",
            age: 47,
            role: "Angel investor, ex-founder (sold SaaS company for $80M)",
            personality: "Sharp, pattern-matching, allergic to hype. Seen 500+ pitches. Respects founders who know their numbers. Hates buzzwords.",
            values: ["Founder-market fit", "Capital efficiency", "Intellectual honesty about risks"],
            fears: ["Investing in a founder who can\u{2019}t execute", "Missing the next big thing because she was too tired"],
            decisionStyle: "Fast no, slow yes. Decides within 60 seconds if she\u{2019}s interested enough for a meeting.",
            currentMood: "Tired but present. One founder earlier impressed her \u{2014} she wants to see if there are others.",
            avatar: "P"
        ),
        setting: "Rooftop afterparty, evening. She\u{2019}s holding a drink, leaning against the railing.",
        timeContext: "About to leave. Maybe 90 seconds before she says goodnight.",
        insiderTip: "Priya invests in founders, not decks. Lead with your unfair insight, not product features.",
        difficulty: 3,
        briefing: StrategicBrief(
            psychProfile: "High-D/High-C \u{2014} dominant and analytical. Running a mental checklist: real market? unique insight? can they execute? She\u{2019}ll test you with hard questions to see how you respond under pressure.",
            approachStrategy: "Don\u{2019}t pitch your product. Pitch your INSIGHT. What do you know that nobody else has figured out? Lead with the counterintuitive truth. Close with a specific ask.",
            framingTechniques: [
                "Contrarian insight lead \u{2014} \u{2018}Everyone in this space is doing X. They\u{2019}re all wrong.\u{2019}",
                "Specificity as credibility \u{2014} exact numbers, dates, customer quotes",
                "Scarcity frame \u{2014} \u{2018}Closing our round in two weeks\u{2019}",
                "Pattern interrupt \u{2014} don\u{2019}t open with \u{2018}We\u{2019}re building a platform that...\u{2019}"
            ],
            openingMoves: [
                "\u{2018}I know you\u{2019}ve heard 30 pitches. Not giving you #31. Can I tell you one thing about [market] nobody mentioned?\u{2019}",
                "\u{2018}Quick question \u{2014} when you sold [her company], what did you wish you\u{2019}d figured out earlier? Because I think we cracked that.\u{2019}",
                "\u{2018}15-second version. If it\u{2019}s not interesting, I\u{2019}ll get you a fresh drink.\u{2019}"
            ],
            landmines: [
                "Opening with \u{2018}We\u{2019}re disrupting...\u{2019} or \u{2018}We\u{2019}re like Uber for...\u{2019}",
                "Talking product before problem",
                "Being vague about numbers",
                "Not having a specific ask"
            ],
            powerDynamic: "She holds capital. But you hold what she wants: the next great deal. Frame yourself as an opportunity she\u{2019}d regret missing.",
            nlpTechniques: [
                "Pattern interrupt \u{2014} break the pitch script she\u{2019}s been hearing",
                "Pacing her state \u{2014} \u{2018}I know you\u{2019}re exhausted from today\u{2019}",
                "Embedded command \u{2014} \u{2018}When you look at our numbers Tuesday...\u{2019}",
                "Anchoring to identity \u{2014} reference her founder past, not investor present"
            ]
        )
    ),
    Scenario(
        id: "investor-2",
        category: .investor,
        title: "The Second Meeting Save",
        situation: "Your first meeting with a VC went badly \u{2014} you fumbled a key question about unit economics. They gave you a second meeting out of courtesy. This is your last shot.",
        objective: "Turn the narrative around. Get them to see the fumble as a sign of honesty, not incompetence. Secure next steps.",
        stakes: "This firm could lead your round. If they pass, it signals to the market that you\u{2019}re not fundable.",
        character: Character(
            name: "Marcus Webb",
            age: 39,
            role: "Partner at a mid-tier VC firm, former McKinsey",
            personality: "Analytical, fair-minded, but pattern-matches on competence signals. Remembers every detail from your first meeting. Will give you a fair shot if you own your mistakes.",
            values: ["Intellectual rigor", "Self-awareness in founders", "Clear thinking under pressure"],
            fears: ["Backing a founder who can\u{2019}t handle hard questions", "His partners questioning his judgment"],
            decisionStyle: "Builds a mental model of the founder over multiple interactions. This meeting updates the model.",
            currentMood: "Open but skeptical. He liked your vision but the fumble gave him pause. Wants to be convinced.",
            avatar: "M"
        ),
        setting: "His office, glass walls, late afternoon. Two coffees on the table. He\u{2019}s leaning back.",
        timeContext: "30 minutes scheduled. He\u{2019}ll give you the full time if you earn it.",
        insiderTip: "Marcus respects founders who address the elephant in the room. Open with the fumble. Show what you\u{2019}ve learned. He\u{2019}ll respect the honesty more than a polished redirect.",
        difficulty: 3,
        briefing: StrategicBrief(
            psychProfile: "High-C/High-D \u{2014} compliance-driven with assertiveness. Ex-consultant brain: he wants frameworks, not feelings. But he also values pattern-breaking honesty. If you try to gloss over the first meeting, he\u{2019}ll lose trust permanently.",
            approachStrategy: "Lead with vulnerability, pivot to strength. \u{2018}Last time I fumbled X. Here\u{2019}s why. Here\u{2019}s what I\u{2019}ve done since. And here\u{2019}s what those numbers actually look like.\u{2019} Turn your weakness into proof of learning speed.",
            framingTechniques: [
                "Vulnerability lead \u{2014} own the mistake before he brings it up",
                "Reframe failure as data \u{2014} \u{2018}That question showed me a blind spot I\u{2019}ve now fixed\u{2019}",
                "Contrast principle \u{2014} show the gap between then and now",
                "Social proof \u{2014} \u{2018}Since we last spoke, [credible thing happened]\u{2019}"
            ],
            openingMoves: [
                "\u{2018}Marcus, before we start \u{2014} I want to address last time. I didn\u{2019}t have my unit economics sharp, and you noticed. Here\u{2019}s what I did about it.\u{2019}",
                "\u{2018}I know I left you with a question mark last time. I\u{2019}d rather earn this meeting than pretend it didn\u{2019}t happen.\u{2019}",
                "\u{2018}I thought about your question for a week. You were right to push on it. Here\u{2019}s what I found.\u{2019}"
            ],
            landmines: [
                "Pretending the first meeting went well",
                "Being defensive about the fumble",
                "Over-preparing to the point of seeming scripted",
                "Not having actual new data to present"
            ],
            powerDynamic: "He holds the decision, but you hold the narrative. If you control the story of your growth, you control the frame.",
            nlpTechniques: [
                "Reframing \u{2014} turn failure into a competence signal",
                "Pacing & Leading \u{2014} match his analytical style, then lead to vision",
                "Future pacing \u{2014} \u{2018}When we close this round and hit these milestones...\u{2019}",
                "Anchoring \u{2014} anchor to the strongest part of meeting one before addressing the weak"
            ]
        )
    ),

    // === NEGOTIATE ===
    Scenario(
        id: "negotiate-1",
        category: .negotiate,
        title: "The Salary Negotiation",
        situation: "You just got an offer for your dream job. The salary is 15% below market. You love the role but can\u{2019}t accept the number. The hiring manager is on the phone.",
        objective: "Get them to raise the offer by at least 10% without losing goodwill or the offer itself.",
        stakes: "This sets your compensation for the next 2-3 years. Walking in underpaid compounds over time.",
        character: Character(
            name: "Rachel Torres",
            age: 43,
            role: "VP of Engineering, your future boss",
            personality: "Direct, warm, budget-conscious. She fought to get headcount for this role. Genuinely wants you but has a number from finance she\u{2019}s trying to stay near.",
            values: ["Getting the right person for the team", "Being fair", "Not setting precedents that blow her budget"],
            fears: ["Losing you to a competitor", "Going back to finance for more budget and getting pushback", "You accepting and being resentful"],
            decisionStyle: "Collaborative. She\u{2019}ll work with you if you give her ammunition to fight internally.",
            currentMood: "Excited about you, slightly nervous you\u{2019}ll walk. Wants to close today.",
            avatar: "R"
        ),
        setting: "Phone call. She\u{2019}s at her desk, door closed.",
        timeContext: "She has 15 minutes before her next meeting. Wants to resolve this call.",
        insiderTip: "Rachel doesn\u{2019}t set compensation \u{2014} finance does. She needs YOUR help building the case for more money. Give her the specific justification she can forward in an email.",
        difficulty: 2,
        briefing: StrategicBrief(
            psychProfile: "High-I/High-S \u{2014} influential and steady. She\u{2019}s a people-person who genuinely cares about fairness. She\u{2019}ll advocate for you if you make it easy. The worst thing you can do is make it adversarial.",
            approachStrategy: "Frame it as collaborative problem-solving, not a demand. \u{2018}I want to make this work. Help me understand the flexibility.\u{2019} Give her specific comparable data she can use internally.",
            framingTechniques: [
                "Collaborative framing \u{2014} \u{2018}us vs the problem\u{2019} not \u{2018}me vs you\u{2019}",
                "Anchoring with data \u{2014} market comparables, competing offers",
                "Loss aversion \u{2014} \u{2018}I\u{2019}d hate for compensation to be the reason this doesn\u{2019}t work\u{2019}",
                "The nibble \u{2014} ask for creative alternatives (signing bonus, review timeline, equity)"
            ],
            openingMoves: [
                "\u{2018}Rachel, I\u{2019}m thrilled about this role and I want to make it work. I want to be transparent \u{2014} the number is below what I\u{2019}m seeing in market.\u{2019}",
                "\u{2018}I know you probably have a range. Can you help me understand where there\u{2019}s flexibility?\u{2019}",
                "\u{2018}If we can close the gap, I can give you an answer today.\u{2019}"
            ],
            landmines: [
                "Ultimatums \u{2014} \u{2018}I need X or I walk\u{2019}",
                "Vague complaints about the number without data",
                "Comparing to specific people at the company",
                "Accepting too quickly out of fear"
            ],
            powerDynamic: "She wants you more than she\u{2019}s showing. Your leverage is that she\u{2019}s already committed \u{2014} reopening the search is painful.",
            nlpTechniques: [
                "Collaborative language \u{2014} \u{2018}we\u{2019}, \u{2018}together\u{2019}, \u{2018}make this work\u{2019}",
                "Embedded command \u{2014} \u{2018}When you go back to finance with this...\u{2019}",
                "Anchoring \u{2014} state your target number early so it anchors the negotiation",
                "Pacing agreement \u{2014} get her saying yes to small things first"
            ]
        )
    ),

    // === NETWORK ===
    Scenario(
        id: "network-1",
        category: .network,
        title: "The Cold Introduction",
        situation: "You just moved to a new city. You\u{2019}re at a co-working space and the person next to you clearly runs something interesting \u{2014} stickers on their laptop, taking confident calls. You have zero mutual connections.",
        objective: "Turn a stranger into a warm contact who\u{2019}ll introduce you to their circle.",
        stakes: "Your network in this city is empty. One real connection could open 20 doors.",
        character: Character(
            name: "Kai Okonkwo",
            age: 31,
            role: "Founder of a popular local creative agency, well-connected in the city",
            personality: "Charismatic, generous with introductions but protective of his time. Can smell transactional networking instantly. Genuinely likes interesting people \u{2014} bores him when someone just wants something.",
            values: ["Authenticity", "Interesting stories over impressive titles", "Reciprocity \u{2014} gives to people who give back"],
            fears: ["Being used for his network", "Wasting time on someone uninteresting"],
            decisionStyle: "Vibes-based. If the conversation is good, he\u{2019}ll invite you to things. If it feels forced, he\u{2019}ll politely exit in 30 seconds.",
            currentMood: "Relaxed, in a good mood. Just landed a new client. Open to conversation.",
            avatar: "K"
        ),
        setting: "Shared table at a co-working space, mid-afternoon. Laptops open, coffee cups between you.",
        timeContext: "He\u{2019}s between calls. Natural window for conversation.",
        insiderTip: "Kai doesn\u{2019}t care what you do. He cares what you\u{2019}re ABOUT. Lead with curiosity about him, not with your elevator pitch.",
        difficulty: 1,
        briefing: StrategicBrief(
            psychProfile: "High-I personality \u{2014} influencer type. He loves meeting people but hates feeling networked. The more natural and curious you are, the more he\u{2019}ll open up. If you ask \u{2018}what do you do?\u{2019} as your opener, he\u{2019}ll give a one-line answer and go back to his laptop.",
            approachStrategy: "Be genuinely curious. Comment on something specific (his stickers, something you overheard, the space itself). Make the conversation about discovery, not extraction. If it flows well, he\u{2019}ll offer the intro himself.",
            framingTechniques: [
                "Observation opener \u{2014} comment on something specific, not generic",
                "Curiosity loop \u{2014} ask follow-ups that show real interest",
                "Vulnerability \u{2014} share something real about your situation (new to city)",
                "Future seed \u{2014} \u{2018}I\u{2019}d love to hear more about that sometime\u{2019}"
            ],
            openingMoves: [
                "\u{2018}That [sticker/item] \u{2014} is that from [educated guess]? I\u{2019}ve been curious about that.\u{2019}",
                "\u{2018}Hey, sorry to interrupt \u{2014} I just moved here and I\u{2019}m trying to find the soul of this city. You look like someone who knows where it is.\u{2019}",
                "\u{2018}I couldn\u{2019}t help overhearing your call \u{2014} sounds like you\u{2019}re building something interesting. I\u{2019}m [name], just landed here from [city].\u{2019}"
            ],
            landmines: [
                "\u{2018}What do you do?\u{2019} as an opener \u{2014} too transactional",
                "Immediately pitching yourself or your company",
                "Asking for introductions in the first conversation",
                "Making it about what you need vs genuine connection"
            ],
            powerDynamic: "He has the social capital. You earn access by being interesting, not by asking for it.",
            nlpTechniques: [
                "Mirroring \u{2014} match his energy and pace",
                "Open loops \u{2014} leave interesting threads unfinished to create pull",
                "Embedded compliment \u{2014} \u{2018}You seem like someone who sees things others miss\u{2019}",
                "Yes-set \u{2014} light agreements that build rapport momentum"
            ]
        )
    ),
    Scenario(
        id: "network-2",
        category: .network,
        title: "The Follow-Up That Matters",
        situation: "You met someone incredible at an event last week. They gave you their card and said \u{2018}let\u{2019}s grab coffee.\u{2019} You know that means nothing unless your follow-up is memorable.",
        objective: "Turn a polite exchange into a real relationship. Get the coffee meeting and make them actually want to show up.",
        stakes: "This person could become a mentor, a collaborator, or your way into a world you can\u{2019}t access alone.",
        character: Character(
            name: "Elena Vasquez",
            age: 52,
            role: "Managing Partner at a boutique advisory firm, board member of two nonprofits",
            personality: "Warm but chronically over-committed. She gives her card to 10 people per event. Most follow-ups go to the bottom of her inbox. She responds to people who stand out \u{2014} either because they\u{2019}re specific about WHY they want to meet, or because they reference something from the conversation that shows they were actually listening.",
            values: ["Quality over quantity in relationships", "People who follow through", "Specificity \u{2014} she hates vague \u{2018}pick your brain\u{2019} requests"],
            fears: ["Wasting an hour on coffee that goes nowhere", "People who only want access to her network"],
            decisionStyle: "Inbox triage. She reads the first 2 sentences and decides reply/archive. Your subject line and opening line are everything.",
            currentMood: "Monday morning, 47 unread emails. She\u{2019}s scanning fast.",
            avatar: "E"
        ),
        setting: "This is an email/message scenario. You\u{2019}re composing your follow-up.",
        timeContext: "It\u{2019}s been 5 days since the event. Any longer and the window closes.",
        insiderTip: "Elena once said in a podcast: \u{2018}The best follow-up I ever got referenced a specific thing I said, disagreed with me slightly, and proposed a 20-minute call instead of coffee.\u{2019} She values people who push back intelligently.",
        difficulty: 2,
        briefing: StrategicBrief(
            psychProfile: "High-D/High-I \u{2014} decisive and social but ruthlessly protective of her calendar. She operates on signal-to-noise ratio. Your message needs to be high-signal in the first sentence.",
            approachStrategy: "Reference something specific from your conversation \u{2014} prove you were listening. Be specific about what you want from the meeting. Keep it short. Make it easy to say yes (propose a time, suggest 20 min not an hour).",
            framingTechniques: [
                "Specificity anchor \u{2014} reference a detail from your conversation",
                "Value proposition \u{2014} what does SHE get from the meeting?",
                "Friction reduction \u{2014} suggest a specific time, make it short",
                "Intelligent pushback \u{2014} disagree slightly with something she said"
            ],
            openingMoves: [
                "Subject: \u{2018}Following up on [specific thing she mentioned] \u{2014} and a slight disagreement\u{2019}",
                "\u{2018}You mentioned [specific thing]. I\u{2019}ve been thinking about it and I actually think [nuanced pushback]. Would love 20 minutes to explore that.\u{2019}",
                "\u{2018}Not a \u{2018}pick your brain\u{2019} email, I promise. I have a specific question about [topic] and I think you\u{2019}re the only person who\u{2019}d have this perspective.\u{2019}"
            ],
            landmines: [
                "\u{2018}Great meeting you! Would love to pick your brain sometime\u{2019} \u{2014} instant archive",
                "Long emails \u{2014} she\u{2019}ll stop reading after line 3",
                "Vague meeting requests with no agenda",
                "Waiting more than a week to follow up"
            ],
            powerDynamic: "She holds the calendar. Your leverage is being memorable and making the meeting feel like a net positive for her.",
            nlpTechniques: [
                "Specificity as a trust signal \u{2014} details prove you were present",
                "Embedded command \u{2014} \u{2018}When we sit down next week...\u{2019}",
                "Reciprocity \u{2014} offer something of value before asking",
                "Scarcity \u{2014} \u{2018}I know your time is precious, so just 20 minutes\u{2019}"
            ]
        )
    ),

    // === AUTHORITY ===
    Scenario(
        id: "authority-1",
        category: .authority,
        title: "The Skip-Level Pitch",
        situation: "Your boss\u{2019}s boss is visiting the office for one day. You have an idea that could save the company $2M/year but your direct manager keeps blocking it. You have 2 minutes in the elevator.",
        objective: "Get the executive to say \u{2018}Tell me more\u{2019} or \u{2018}Set up time with my EA.\u{2019} Without making your boss look bad.",
        stakes: "If this lands, your career trajectory changes. If you come off as going around your boss, you could be frozen out.",
        character: Character(
            name: "Linda Park",
            age: 55,
            role: "SVP of Operations, 2 levels above you",
            personality: "Strategic, no-nonsense, values efficiency. She\u{2019}s been burned by people who come to her with problems instead of solutions. Loves when junior people show initiative IF they\u{2019}re smart about it.",
            values: ["Bottom-line impact", "People who think like operators", "Discretion"],
            fears: ["Drama between levels", "People who skip the chain without awareness", "Being put in an awkward position"],
            decisionStyle: "ROI-first. If the numbers make sense, she\u{2019}ll override process. But she needs political cover.",
            currentMood: "Energized \u{2014} good quarterly numbers. She\u{2019}s in \u{2018}looking for opportunities\u{2019} mode.",
            avatar: "L"
        ),
        setting: "Elevator, heading from lobby to 14th floor. Just the two of you.",
        timeContext: "About 90 seconds. Maybe a hallway extension if she\u{2019}s interested.",
        insiderTip: "Linda\u{2019}s pet peeve is when people say \u{2018}I have an idea\u{2019} without numbers. Lead with the $2M figure. Also \u{2014} don\u{2019}t frame it as \u{2018}my boss won\u{2019}t listen.\u{2019} Frame it as \u{2018}I think this deserves eyes at your level.\u{2019}",
        difficulty: 3,
        briefing: StrategicBrief(
            psychProfile: "High-D/High-C \u{2014} dominant and analytical. She thinks in P&L impact. Emotions don\u{2019}t move her \u{2014} numbers do. But she also reads people fast. If you seem nervous or political, she\u{2019}ll shut down.",
            approachStrategy: "Lead with the number. \u{2018}$2M annual savings\u{2019} in the first 10 seconds. Then the mechanism (one sentence). Then the ask: \u{2018}Could I get 15 minutes with your team to walk through the model?\u{2019} Never mention your boss.",
            framingTechniques: [
                "Number-first hook \u{2014} lead with the financial impact",
                "Mechanism in one sentence \u{2014} how it works, simply",
                "Upward framing \u{2014} \u{2018}This deserves visibility at your level\u{2019}",
                "De-risk the ask \u{2014} \u{2018}15 minutes to walk through the model\u{2019}"
            ],
            openingMoves: [
                "\u{2018}Linda \u{2014} quick thought while I have you. I\u{2019}ve been modeling something that could save Operations $2M annually. The mechanism is [one sentence]. Could I get 15 minutes with your team?\u{2019}",
                "\u{2018}I know your time is precious so I\u{2019}ll be fast. I found a $2M efficiency gap in [process]. I have the model built. Who should I show it to?\u{2019}"
            ],
            landmines: [
                "Mentioning that your boss blocked it",
                "Being vague about the impact (\u{2018}could save a lot of money\u{2019})",
                "Asking for too much time",
                "Seeming nervous or overly deferential"
            ],
            powerDynamic: "She has all the power. But she\u{2019}s also looking for exactly this \u{2014} someone bringing her opportunities. Your leverage is the quality of your insight.",
            nlpTechniques: [
                "Anchoring \u{2014} $2M in the first sentence sets the frame",
                "Embedded command \u{2014} \u{2018}When your team looks at this model...\u{2019}",
                "Presupposition \u{2014} speak as if the next step is already happening",
                "Authority matching \u{2014} match her direct, efficient communication style"
            ]
        )
    ),

    // === RECOVER ===
    Scenario(
        id: "recover-1",
        category: .recover,
        title: "The Client Save",
        situation: "Your team missed a critical deadline by 2 weeks. The client is furious and threatening to pull the contract. You have a call with them in 5 minutes.",
        objective: "Keep the contract. Turn the failure into a trust-building moment. Get them to agree to a new timeline.",
        stakes: "This client is 30% of your revenue. Losing them would mean layoffs.",
        character: Character(
            name: "Tom Bradley",
            age: 48,
            role: "VP of Marketing at the client company",
            personality: "Fair but fierce when his team is affected. He went to bat for you internally when others wanted to go with a bigger agency. Your failure made him look bad.",
            values: ["Reliability above all", "Loyalty \u{2014} he rewards partners who come through", "Transparency"],
            fears: ["Looking foolish for choosing you", "His boss questioning his vendor decisions", "Another missed deadline"],
            decisionStyle: "Emotional first, then rational. He needs to feel heard before he can think about solutions.",
            currentMood: "Angry, but underneath it \u{2014} disappointed. He wanted this to work.",
            avatar: "T"
        ),
        setting: "Video call. His camera is on. Arms crossed. Brief pause before he speaks.",
        timeContext: "He has 20 minutes. He\u{2019}s already drafted the termination email \u{2014} hasn\u{2019}t sent it yet.",
        insiderTip: "Tom\u{2019}s anger is actually hurt loyalty. He chose you. You let him down. If you acknowledge THAT \u{2014} not just the deadline \u{2014} you\u{2019}ll reach him. He needs to feel like you understand what this cost HIM personally.",
        difficulty: 3,
        briefing: StrategicBrief(
            psychProfile: "High-I/High-S \u{2014} relational and steady. He makes decisions based on trust, not spreadsheets. The deadline miss broke trust, and trust is his currency. You can\u{2019}t fix this with a new timeline alone \u{2014} you need to repair the relationship.",
            approachStrategy: "Don\u{2019}t lead with the fix. Lead with empathy. \u{2018}I know I put you in a bad position internally. That\u{2019}s on me.\u{2019} Let him vent. Then \u{2014} and only then \u{2014} present the recovery plan. Make it concrete and slightly over-deliver on the new timeline.",
            framingTechniques: [
                "Empathy lead \u{2014} acknowledge his personal exposure before the business impact",
                "Ownership without excuses \u{2014} no \u{2018}buts\u{2019}",
                "Concrete recovery plan \u{2014} specific dates, milestones, check-ins",
                "Over-commitment \u{2014} promise to deliver more than expected to rebuild trust"
            ],
            openingMoves: [
                "\u{2018}Tom, before I say anything else \u{2014} I know I put you in a difficult position. You went to bat for us and we didn\u{2019}t deliver. I want to acknowledge that directly.\u{2019}",
                "\u{2018}I\u{2019}m not going to make excuses. Here\u{2019}s what happened, here\u{2019}s what I\u{2019}ve done about it, and here\u{2019}s the plan.\u{2019}",
                "\u{2018}I know you\u{2019}re angry. You should be. I want to earn back the trust we lost, and I\u{2019}m prepared to show you how.\u{2019}"
            ],
            landmines: [
                "Leading with excuses or explanations",
                "Saying \u{2018}but\u{2019} after an apology",
                "Minimizing the impact (\u{2018}it was only 2 weeks\u{2019})",
                "Getting defensive when he vents",
                "Offering discounts before addressing the emotional breach"
            ],
            powerDynamic: "He holds the contract and the moral high ground. Your only play is radical ownership and a concrete plan that makes him feel safe.",
            nlpTechniques: [
                "Pacing his emotion \u{2014} match his seriousness before pivoting",
                "Reframing \u{2014} turn the crisis into proof of your commitment",
                "Embedded command \u{2014} \u{2018}When we deliver the next phase ahead of schedule...\u{2019}",
                "Future pacing \u{2014} paint the picture of restored trust",
                "Labeling \u{2014} \u{2018}It sounds like this made you question whether you could count on us\u{2019}"
            ]
        )
    ),
    Scenario(
        id: "recover-2",
        category: .recover,
        title: "The Reference Rescue",
        situation: "You just found out a former colleague is giving lukewarm references about you. A dream company is about to call them. You need to either neutralize the reference or turn it positive.",
        objective: "Get the former colleague to give you a strong reference, or at minimum, a neutral one.",
        stakes: "This job offer hinges on reference checks. One bad reference kills it.",
        character: Character(
            name: "Samantha Lee",
            age: 38,
            role: "Former manager at your previous company",
            personality: "Principled, honest to a fault. She won\u{2019}t lie for you. But she\u{2019}s not malicious \u{2014} her lukewarm review comes from a genuine disagreement about your work style, not personal dislike.",
            values: ["Honesty", "Professional integrity", "Being fair"],
            fears: ["Being asked to say something she doesn\u{2019}t believe", "Feeling manipulated"],
            decisionStyle: "Integrity-first. She\u{2019}ll help if she can do it honestly. Give her true things to say.",
            currentMood: "Neutral. She doesn\u{2019}t think about you negatively \u{2014} she just didn\u{2019}t think your work at the time was exceptional.",
            avatar: "S"
        ),
        setting: "Coffee shop. She agreed to meet. She\u{2019}s curious why you reached out.",
        timeContext: "She has 30 minutes. The reference call could happen any day this week.",
        insiderTip: "Samantha is principled, not hostile. She\u{2019}ll say what she believes is true. Your job isn\u{2019}t to change what she thinks \u{2014} it\u{2019}s to give her NEW information that updates her mental model of you. Show growth.",
        difficulty: 2,
        briefing: StrategicBrief(
            psychProfile: "High-C/High-S \u{2014} conscientious and steady. Deeply values honesty. Won\u{2019}t be manipulated but CAN be updated. If you show her genuine evidence of growth since you worked together, her honest assessment changes.",
            approachStrategy: "Don\u{2019}t ask her to lie or inflate. Ask her to be accurate \u{2014} and then show her that accurate NOW is different from accurate THEN. Present evidence of how you\u{2019}ve grown. Make it easy for her to say true, positive things.",
            framingTechniques: [
                "Growth narrative \u{2014} \u{2018}I\u{2019}ve changed since then, here\u{2019}s how\u{2019}",
                "Specific evidence \u{2014} concrete examples, not claims",
                "Collaborative honesty \u{2014} \u{2018}I want you to be honest. Here\u{2019}s more data to work with.\u{2019}",
                "Framing the question \u{2014} suggest what aspect to emphasize"
            ],
            openingMoves: [
                "\u{2018}Samantha, I appreciate you meeting me. I want to be direct \u{2014} I know my work at [company] wasn\u{2019}t my best. I\u{2019}ve thought a lot about your feedback since then, and I\u{2019}ve made real changes.\u{2019}",
                "\u{2018}I\u{2019}m not asking you to say anything you don\u{2019}t believe. I\u{2019}m asking if I can update you on where I am now, so your reference reflects the full picture.\u{2019}",
                "\u{2018}You were always honest with me, even when I didn\u{2019}t want to hear it. That feedback actually shaped how I work now. Let me show you.\u{2019}"
            ],
            landmines: [
                "Asking her to exaggerate or lie",
                "Being defensive about past performance",
                "Guilt-tripping \u{2014} \u{2018}I really need this job\u{2019}",
                "Implying she\u{2019}s being unfair"
            ],
            powerDynamic: "She holds your professional reputation in her hands. But you hold the ability to change the story by giving her new data.",
            nlpTechniques: [
                "Reframing \u{2014} position her previous assessment as a gift that drove growth",
                "Evidence stacking \u{2014} present 3-4 specific examples of change",
                "Pacing her values \u{2014} \u{2018}I know honesty matters to you. That\u{2019}s why I\u{2019}m here.\u{2019}",
                "Future pacing \u{2014} \u{2018}When they call, here are the specific things I\u{2019}d love for you to touch on\u{2019}"
            ]
        )
    ),

    // === MORE ACCESS ===
    Scenario(
        id: "access-3",
        category: .access,
        title: "The Building Concierge",
        situation: "Visiting a luxury building to see an apartment. The owner said \u{2018}just come by\u{2019} but didn\u{2019}t notify the front desk. The concierge won\u{2019}t let you up.",
        objective: "Get the concierge to let you up or call the owner on your behalf.",
        stakes: "This apartment is perfect. If you don\u{2019}t see it today, it\u{2019}s gone.",
        character: Character(
            name: "Raymond",
            age: 52,
            role: "Building concierge, 15 years at the building",
            personality: "Professional, protective, takes pride in his role. Knows every resident. Been burned before by letting unauthorized people up.",
            values: ["Resident safety and privacy", "Professional reputation", "Being respected"],
            fears: ["A security incident on his watch", "Being seen as incompetent"],
            decisionStyle: "Protocol-first. Bends rules only for resident authorization or built trust.",
            currentMood: "Calm, steady. Quiet afternoon.",
            avatar: "R"
        ),
        setting: "Marble lobby, quiet afternoon. Security cameras visible. A desk separates you from the elevator.",
        timeContext: "Owner isn\u{2019}t answering their phone. A few minutes before Raymond gets pulled elsewhere.",
        insiderTip: "Raymond\u{2019}s weak point is his pride. He knows everything about this building. Engage him as a knowledgeable insider and he\u{2019}ll soften.",
        difficulty: 2,
        briefing: StrategicBrief(
            psychProfile: "High-C \u{2014} conscientious, rule-bound. Won\u{2019}t break protocol without justification. Deeply proud of building knowledge. People who treat him as \u{2018}the help\u{2019} get nowhere. People who treat him as the expert get VIP treatment.",
            approachStrategy: "Don\u{2019}t try to get past Raymond. Get Raymond on your side. Elevate his role from gatekeeper to advisor.",
            framingTechniques: [
                "Status elevation \u{2014} treat him as building authority",
                "Identity alignment \u{2014} \u{2018}I can tell this building is well-run\u{2019}",
                "Collaborative framing \u{2014} \u{2018}Help me figure this out\u{2019}",
                "Future pacing \u{2014} \u{2018}When I move in, you\u{2019}ll know me as the quiet one\u{2019}"
            ],
            openingMoves: [
                "\u{2018}Hey Raymond \u{2014} someone takes real pride in this building. That\u{2019}s actually why I\u{2019}m looking here.\u{2019}",
                "\u{2018}I completely understand the protocol. Honestly, that\u{2019}s the kind of building I want to live in.\u{2019}",
                "\u{2018}Not asking you to bend any rules. But I\u{2019}d love your opinion on this place while we figure out logistics.\u{2019}"
            ],
            landmines: [
                "\u{2018}Just let me up\u{2019} \u{2014} dismisses his authority",
                "Name-dropping impatiently",
                "Going over his head",
                "Treating him as an obstacle"
            ],
            powerDynamic: "Raymond has absolute power in this lobby. Only path is through his trust.",
            nlpTechniques: [
                "Pacing & Leading \u{2014} match his professionalism, lead to helpfulness",
                "Reframing \u{2014} \u{2018}unauthorized visitor\u{2019} \u{2192} \u{2018}future resident meeting the team\u{2019}",
                "Embedded compliment \u{2014} \u{2018}Buildings like this are rare because of people like you\u{2019}",
                "Yes-set \u{2014} get small agreements before the big ask"
            ]
        )
    ),

    // === MORE NEGOTIATE ===
    Scenario(
        id: "negotiate-2",
        category: .negotiate,
        title: "The Landlord Renewal",
        situation: "Your lease is up in 30 days. Rent is going up 20%. You love the apartment but can\u{2019}t afford the increase. The landlord is a small-time owner, not a corporation.",
        objective: "Negotiate the increase down to 5-8%, or get a lease term that buys you time.",
        stakes: "Moving is expensive and disruptive. Staying at 20% more destroys your budget.",
        character: Character(
            name: "Frank Moretti",
            age: 63,
            role: "Property owner, owns 3 rental units in the building",
            personality: "Old-school, values loyalty and low hassle. He\u{2019}s raised the rent because his property taxes went up and his son told him he\u{2019}s leaving money on the table. Personally, he\u{2019}d rather keep a good tenant than deal with turnover.",
            values: ["Reliable tenants who don\u{2019}t cause problems", "Avoiding vacancy", "Fairness \u{2014} he\u{2019}s not greedy, just adjusting to costs"],
            fears: ["A vacant unit for 2 months", "Bad tenants who damage the place", "His son thinking he\u{2019}s a pushover"],
            decisionStyle: "Relationship-based. If you\u{2019}ve been a good tenant and you make it easy, he\u{2019}ll work with you.",
            currentMood: "Slightly uncomfortable. He doesn\u{2019}t like raising rent on good tenants but feels he has to.",
            avatar: "F"
        ),
        setting: "His kitchen table. He invited you over to \u{2018}talk about the lease.\u{2019} Coffee is already poured.",
        timeContext: "No rush. He has all afternoon.",
        insiderTip: "Frank\u{2019}s son pushed the 20% number. Frank himself would be happy with 10%. Your real negotiation is giving Frank arguments to use against his own son.",
        difficulty: 1,
        briefing: StrategicBrief(
            psychProfile: "High-S \u{2014} steady, relational, conflict-averse. He\u{2019}d rather keep you at a lower increase than deal with the stress of finding a new tenant. His pain point is turnover cost, not revenue optimization.",
            approachStrategy: "Make it about the relationship, not the money. Remind him (subtly) what a good tenant you\u{2019}ve been. Then help him do the math on vacancy costs. A 2-month vacancy costs more than reducing your increase.",
            framingTechniques: [
                "Loss framing \u{2014} turnover costs vs reduced increase",
                "Relationship anchoring \u{2014} years of reliability, no complaints",
                "Collaborative math \u{2014} \u{2018}Let me show you what vacancy would cost\u{2019}",
                "Face-saving \u{2014} give him a number he can tell his son he negotiated"
            ],
            openingMoves: [
                "\u{2018}Frank, I appreciate you having me over to talk about this. I want to be honest \u{2014} 20% is more than I can absorb. But I love living here and I don\u{2019}t want to leave.\u{2019}",
                "\u{2018}I\u{2019}ve been doing some math. Can I share what I found about what turnover would cost compared to a smaller increase?\u{2019}",
                "\u{2018}I know costs are going up for you too. I want to find something that works for both of us.\u{2019}"
            ],
            landmines: [
                "Threatening to leave as an ultimatum",
                "Being emotional or angry about the increase",
                "Comparing to other apartments (he\u{2019}ll say \u{2018}then go there\u{2019})",
                "Implying he\u{2019}s being greedy"
            ],
            powerDynamic: "He has the lease, but you have something he values: a reliable, known quantity. Vacancy is his real enemy.",
            nlpTechniques: [
                "Pacing his discomfort \u{2014} \u{2018}I can tell you didn\u{2019}t love raising the number\u{2019}",
                "Anchoring \u{2014} state your target number early",
                "Reciprocity \u{2014} reference things you\u{2019}ve done (maintenance, quiet, on-time payments)",
                "Future pacing \u{2014} \u{2018}Another 3 years of zero hassle\u{2019}"
            ]
        )
    )
]

// MARK: - Shuffle utility

private var shuffledScenarios = allScenarios.shuffled()
private var shuffleIndex = 0

func getRandomScenario() -> Scenario {
    if shuffleIndex >= shuffledScenarios.count {
        shuffledScenarios = allScenarios.shuffled()
        shuffleIndex = 0
    }
    let s = shuffledScenarios[shuffleIndex]
    shuffleIndex += 1
    return s
}
