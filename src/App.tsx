import { useState, useRef, useCallback, useEffect } from "react";
import { readReview, statusMessage, wasSaid } from "./lib/reviewError";
import type { Scenario, AnalysisResult, AppPhase } from "./types";
import { scenarios, getRandomScenario, categoryLabels, categoryColors, categoryIcons } from "./data/scenarios";

/* ═══════════════════════════════════════════════════════
   SYSTEM PROMPT — character-aware, checklist-ranked analysis
   ═══════════════════════════════════════════════════════ */
const buildSystemPrompt = (scenario: Scenario) => `You are a world-class influence coach who analyzes spoken persuasion attempts in realistic social scenarios.

THE SCENARIO:
"${scenario.title}" — ${scenario.situation}
Objective: ${scenario.objective}
Stakes: ${scenario.stakes}

THE PERSON THEY'RE PERSUADING:
Name: ${scenario.character.name} (${scenario.character.age}, ${scenario.character.role})
Personality: ${scenario.character.personality}
Values: ${scenario.character.values.join(", ")}
Fears: ${scenario.character.fears.join(", ")}
Decision style: ${scenario.character.decisionStyle}
Current mood: ${scenario.character.currentMood}

STRATEGIC CONTEXT:
${scenario.briefing.psychProfile}
Power dynamic: ${scenario.briefing.powerDynamic}

Analyze the transcript and return ONLY a JSON object (no markdown, no preamble):

{
  "overall_score": <0-100 integer. Be honest. Most first attempts: 25-50>,
  "character_reaction": "<2-3 sentences. How ${scenario.character.name} would actually react to this speech. Write in character. e.g. 'Priya looks up from her drink. There is a flicker of interest...' or '${scenario.character.name} crosses their arms tighter. You are losing them.'>",
  "persuasion_succeeded": <boolean — would ${scenario.character.name} actually be moved?>,
  "checklist": [
    {
      "label": "<specific technique or move relevant to THIS scenario>",
      "hit": <boolean>,
      "quote": "<exact quote if hit, null if missed>",
      "explanation": "<why this matters for ${scenario.character.name} specifically>",
      "rank": <1-10 integer, 1 = most critical for THIS scenario>,
      "effectOnCharacter": "<if hit: how ${scenario.character.name} reacts. if missed: what they would have responded to>"
    }
  ],
  "strongest_moment": {
    "quote": "<exact quote>",
    "explanation": "<why this worked on ${scenario.character.name}>",
    "alternativePhrase": null
  },
  "weakest_moment": {
    "quote": "<exact quote or description>",
    "explanation": "<why this failed with ${scenario.character.name}>",
    "alternativePhrase": "<what they should have said instead — specific phrase>"
  },
  "nlp_patterns": [
    {
      "pattern": "<one of: Presupposition, Anchoring, Pattern Interrupt, Reframing, Mirroring, Plain Request, Common Ground, Picturing the Result. Never credit hidden commands or yes-sets>",
      "found": <boolean>,
      "explanation": "<what they did or could have done>",
      "example": "<specific phrase example>"
    }
  ],
  "rapport_score": <0-100>,
  "rapport_notes": "<1-2 sentences on rapport quality>",
  "frame_control": "<who controlled the conversational frame and why>",
  "emotional_arc": "<how the speaker's energy/confidence moved through the speech>",
  "power_move": "<one advanced technique they should try next time — be specific>",
  "rewrite": "<rewrite their opening 2-3 sentences. Show them how a master would open this exact scenario>",
  "speaker_profile": {
    "label": "<one of: The Strategist, The Empath, The Closer, The Bulldozer, The Rambler, The Natural, The Professor, The Charmer>",
    "explanation": "<1 sentence>"
  }
}

Generate 8-12 checklist items ranked by importance to THIS specific scenario.
Checklist should include scenario-specific moves (not generic persuasion techniques).
For example, in a restaurant scenario: "Assumed belonging frame" or "Referenced food insider knowledge" — not just "Social Proof."

Be brutally honest. Score fairly. The speaker is here to learn real skills.`;

/* ═══════════════════════════════════════════════════════
   SLOT MACHINE COMPONENT
   ═══════════════════════════════════════════════════════ */
function SlotMachine({ onComplete }: { onComplete: (s: Scenario) => void }) {
  const [phase, setPhase] = useState<"idle" | "spinning" | "slowing" | "landed">("idle");
  const [displayIdx, setDisplayIdx] = useState(0);
  const [finalScenario, setFinalScenario] = useState<Scenario | null>(null);
  const intervalRef = useRef<ReturnType<typeof setInterval> | null>(null);
  const speedRef = useRef(50);

  const startSpin = () => {
    const target = getRandomScenario();
    setFinalScenario(target);
    setPhase("spinning");
    speedRef.current = 50;

    let count = 0;
    const totalTicks = 25 + Math.floor(Math.random() * 10);

    const tick = () => {
      setDisplayIdx(prev => (prev + 1) % scenarios.length);
      count++;

      if (count > totalTicks * 0.6) {
        speedRef.current = Math.min(400, speedRef.current * 1.12);
        setPhase("slowing");
      }

      if (count >= totalTicks) {
        if (intervalRef.current) clearInterval(intervalRef.current);
        setDisplayIdx(scenarios.indexOf(target));
        setPhase("landed");
        setTimeout(() => onComplete(target), 800);
        return;
      }

      if (intervalRef.current) clearInterval(intervalRef.current);
      intervalRef.current = setInterval(tick, speedRef.current);
    };

    intervalRef.current = setInterval(tick, speedRef.current);
  };

  useEffect(() => () => { if (intervalRef.current) clearInterval(intervalRef.current); }, []);

  const current = scenarios[displayIdx];
  const isLanded = phase === "landed" && finalScenario;
  const display = isLanded ? finalScenario! : current;

  return (
    <div className="slot-machine">
      <h2 className="slot-title">Your Mission</h2>
      <p className="slot-subtitle">Real scenarios. Named characters. Real stakes.</p>

      <div className={`slot-window ${phase}`}>
        <div className="slot-card">
          <span className="slot-icon">{categoryIcons[display.category]}</span>
          <span className="slot-cat" style={{ color: categoryColors[display.category] }}>
            {categoryLabels[display.category]}
          </span>
          <h3 className="slot-scenario-title">{display.title}</h3>
          <div className="slot-diff">
            {"●".repeat(display.difficulty)}{"○".repeat(3 - display.difficulty)}
          </div>
        </div>
      </div>

      {phase === "idle" && (
        <button className="btn-primary btn-glow" onClick={startSpin}>
          Deal me a scenario
        </button>
      )}
      {(phase === "spinning" || phase === "slowing") && (
        <div className="slot-spinner-label">Shuffling situations...</div>
      )}
    </div>
  );
}

/* ═══════════════════════════════════════════════════════
   SCORE RING WITH GLOW
   ═══════════════════════════════════════════════════════ */
function ScoreRing({ score, size = 160 }: { score: number; size?: number }) {
  const r = (size - 16) / 2;
  const c = 2 * Math.PI * r;
  const p = (score / 100) * c;
  const color = score >= 75 ? "#22D1EE" : score >= 50 ? "#A78BFA" : score >= 30 ? "#F7C948" : "#FF6B35";

  return (
    <div className="score-ring" style={{ width: size, height: size }}>
      <svg width={size} height={size}>
        <circle cx={size/2} cy={size/2} r={r} fill="none" stroke="rgba(255,255,255,0.06)" strokeWidth={7}/>
        <circle cx={size/2} cy={size/2} r={r} fill="none" stroke={color} strokeWidth={7}
          strokeDasharray={c} strokeDashoffset={c - p} strokeLinecap="round"
          transform={`rotate(-90 ${size/2} ${size/2})`}
          style={{ transition: "stroke-dashoffset 2s cubic-bezier(0.16, 1, 0.3, 1)", filter: `drop-shadow(0 0 8px ${color}60)` }}
        />
      </svg>
      <div className="score-ring-value" style={{ color }}>{score}</div>
    </div>
  );
}

/* ═══════════════════════════════════════════════════════
   PARTICLE BURST (win moment)
   ═══════════════════════════════════════════════════════ */
function ParticleBurst({ active, success }: { active: boolean; success: boolean }) {
  const canvasRef = useRef<HTMLCanvasElement>(null);
  const particlesRef = useRef<Array<{x:number;y:number;vx:number;vy:number;life:number;col:string;sz:number}>>([]);

  useEffect(() => {
    if (!active || !canvasRef.current) return;
    const canvas = canvasRef.current;
    const ctx = canvas.getContext("2d")!;
    canvas.width = window.innerWidth;
    canvas.height = window.innerHeight;

    const colors = success
      ? ["#22D1EE", "#A78BFA", "#F7C948", "#34D399", "#ffffff", "#F472B6"]
      : ["#FF6B35", "#F7C948", "#A78BFA", "#ffffff"];

    const cx = canvas.width / 2, cy = canvas.height * 0.35;
    const count = success ? 60 : 30;
    for (let i = 0; i < count; i++) {
      const angle = (Math.PI * 2 * i) / count + Math.random() * 0.3;
      const speed = 2 + Math.random() * (success ? 6 : 3);
      particlesRef.current.push({
        x: cx, y: cy,
        vx: Math.cos(angle) * speed,
        vy: Math.sin(angle) * speed - (success ? 3 : 1),
        life: 1.0 + Math.random() * 0.8,
        col: colors[Math.floor(Math.random() * colors.length)],
        sz: 2 + Math.random() * (success ? 5 : 3),
      });
    }

    let raf: number;
    const animate = () => {
      ctx.clearRect(0, 0, canvas.width, canvas.height);
      particlesRef.current = particlesRef.current.filter(p => p.life > 0);
      for (const p of particlesRef.current) {
        p.x += p.vx;
        p.y += p.vy;
        p.vy += 0.06;
        p.life -= 0.012;
        ctx.globalAlpha = Math.max(0, p.life);
        ctx.fillStyle = p.col;
        ctx.beginPath();
        ctx.arc(p.x, p.y, p.sz * Math.max(0.2, p.life), 0, Math.PI * 2);
        ctx.fill();
      }
      ctx.globalAlpha = 1;
      if (particlesRef.current.length > 0) raf = requestAnimationFrame(animate);
    };
    raf = requestAnimationFrame(animate);
    return () => cancelAnimationFrame(raf);
  }, [active, success]);

  if (!active) return null;
  return <canvas ref={canvasRef} className="particle-canvas" />;
}

/* ═══════════════════════════════════════════════════════
   MAIN APP
   ═══════════════════════════════════════════════════════ */
const savedKey = () => {
  try { return (localStorage.getItem("pm_anthropic_key") || "").trim(); } catch { return ""; }
};

export default function App() {
  const [phase, setPhase] = useState<AppPhase>("landing");
  const [scenario, setScenario] = useState<Scenario | null>(null);
  const [transcript, setTranscript] = useState("");
  const [analysis, setAnalysis] = useState<AnalysisResult | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [processingStep, setProcessingStep] = useState("");
  const [waveformBars, setWaveformBars] = useState<number[]>(Array(32).fill(0.05));
  const [recordingTime, setRecordingTime] = useState(0);
  const [showBurst, setShowBurst] = useState(false);
  const [revealStep, setRevealStep] = useState(0);
  const [briefingTab, setBriefingTab] = useState<"profile"|"approach"|"nlp">("profile");

  const mediaRecorderRef = useRef<MediaRecorder | null>(null);
  const streamRef = useRef<MediaStream | null>(null);
  const recognitionRef = useRef<any>(null);
  const timerRef = useRef<ReturnType<typeof setInterval> | null>(null);
  const animFrameRef = useRef<number | null>(null);
  const transcriptRef = useRef("");

  const cleanup = useCallback(() => {
    if (timerRef.current) clearInterval(timerRef.current);
    if (animFrameRef.current) cancelAnimationFrame(animFrameRef.current);
    try { recognitionRef.current?.stop(); } catch {}
    try { if (mediaRecorderRef.current?.state !== "inactive") mediaRecorderRef.current?.stop(); } catch {}
    streamRef.current?.getTracks().forEach(t => t.stop());
  }, []);

  useEffect(() => cleanup, [cleanup]);

  const startWaveform = useCallback((stream: MediaStream) => {
    const ctx = new AudioContext();
    const src = ctx.createMediaStreamSource(stream);
    const analyser = ctx.createAnalyser();
    analyser.fftSize = 64;
    src.connect(analyser);
    const data = new Uint8Array(analyser.frequencyBinCount);
    const anim = () => {
      analyser.getByteFrequencyData(data);
      setWaveformBars(Array.from(data).map(v => Math.max(0.05, v / 255)));
      animFrameRef.current = requestAnimationFrame(anim);
    };
    anim();
  }, []);

  const handleScenarioSelected = (s: Scenario) => {
    setScenario(s);
    setError(null);
    setAnalysis(null);
    setTranscript("");
    setShowBurst(false);
    setRevealStep(0);
    transcriptRef.current = "";
    setPhase("scenario");
  };

  const startRecording = async () => {
    // Start clean: a retry that hears nothing must not send the last speech again.
    setTranscript("");
    transcriptRef.current = "";
    setAnalysis(null);
    setShowBurst(false);
    setRevealStep(0);
    setError(null);
    if (!((window as any).SpeechRecognition || (window as any).webkitSpeechRecognition)) {
      setError("This browser can't turn speech into text, so there would be nothing to review. Try Chrome or Safari.");
      setPhase("scenario");
      return;
    }
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      streamRef.current = stream;
      const mr = new MediaRecorder(stream);
      mediaRecorderRef.current = mr;
      mr.start(250);
      startWaveform(stream);

      const SR = (window as any).SpeechRecognition || (window as any).webkitSpeechRecognition;
      if (SR) {
        const rec = new SR();
        rec.continuous = true;
        rec.interimResults = true;
        rec.lang = "en-US";
        let final = "";
        rec.onresult = (e: any) => {
          let interim = "";
          for (let i = e.resultIndex; i < e.results.length; i++) {
            const t = e.results[i][0].transcript;
            if (e.results[i].isFinal) final += t + " ";
            else interim += t;
          }
          const combined = final + interim;
          setTranscript(combined);
          transcriptRef.current = combined;
        };
        rec.onerror = (e: any) => {
          // Without permission it would stop and start for ever.
          if (e.error === "not-allowed" || e.error === "service-not-allowed") rec.onend = null;
        };
        rec.onend = () => { if (mediaRecorderRef.current?.state === "recording") try { rec.start(); } catch {} };
        rec.start();
        recognitionRef.current = rec;
      }

      setPhase("recording");
      setRecordingTime(0);
      const start = Date.now();
      timerRef.current = setInterval(() => {
        setRecordingTime(Math.floor((Date.now() - start) / 1000));
      }, 200);
    } catch {
      setError("Microphone access denied.");
      setPhase("scenario");
    }
  };

  const stopRecording = useCallback(() => {
    if (timerRef.current) clearInterval(timerRef.current);
    if (animFrameRef.current) cancelAnimationFrame(animFrameRef.current);
    try { recognitionRef.current?.stop(); } catch {}
    try { if (mediaRecorderRef.current?.state !== "inactive") mediaRecorderRef.current?.stop(); } catch {}
    streamRef.current?.getTracks().forEach(t => t.stop());
    setWaveformBars(Array(32).fill(0.05));
    setPhase("processing");
    setProcessingStep("Capturing your words...");

    setTimeout(() => {
      const t = transcriptRef.current.trim();
      if (!t || t.length < 10) {
        setError("Couldn't capture speech. Speak clearly and try again.");
        setPhase("scenario");
        return;
      }
      analyzeTranscript(t);
    }, 1500);
  }, [scenario]);

  const analyzeTranscript = async (text: string) => {
    if (!scenario) return;
    setError(null);
    setPhase("processing");
    setProcessingStep(`Reading ${scenario.character.name}'s reaction...`);

    try {
      // BYOK: key stays in the browser, sent only to Anthropic.
      let key = "";
      key = savedKey();
      if (!key && typeof window !== "undefined") {
        key = (window.prompt("Paste your Anthropic API key to run the analysis. It stays in your browser and is sent only to Anthropic.") || "").trim();
        if (key) { try { localStorage.setItem("pm_anthropic_key", key); } catch {} }
      }
      if (!key) throw new Error("Add your Anthropic API key to run the analysis.");
      const res = await fetch("https://api.anthropic.com/v1/messages", {
        method: "POST",
        headers: { "Content-Type": "application/json", "x-api-key": key, "anthropic-version": "2023-06-01", "anthropic-dangerous-direct-browser-access": "true" },
        body: JSON.stringify({
          model: "claude-sonnet-5-5",
          thinking: { type: "between_tools" },
          max_tokens: 8000,  // 8-12 checklist items with quotes; 3000 could cut the review off
          system: buildSystemPrompt(scenario),
          messages: [{ role: "user", content: `Transcript:\n${text}` }],
        }),
      });

      if (!res.ok) {
        // A key that was refused is forgotten, so the next try asks for a new one.
        if (res.status === 401 || res.status === 403) { try { localStorage.removeItem("pm_anthropic_key"); } catch {} }
        throw new Error(statusMessage(res.status, await res.text()));
      }
      const result: AnalysisResult = readReview(await res.json());
      result.checklist.sort((a, b) => a.rank - b.rank);

      setAnalysis(result);
      setShowBurst(true);

      setTimeout(() => setPhase("results"), 600);
      setTimeout(() => setRevealStep(1), 1200);
      setTimeout(() => setRevealStep(2), 2000);
      setTimeout(() => setRevealStep(3), 2800);
      setTimeout(() => setRevealStep(4), 3400);
    } catch (err) {
      console.error(err);
      setError(err instanceof TypeError ? "Couldn't reach Anthropic. Check your connection, then send it again." : (err as Error).message);
      setPhase("scenario");
    }
  };

  // Only words that were really spoken get quotation marks.
  const quoted = (q: string) => wasSaid(q, transcript) ? `"${q}"` : `${q} (the reviewer's wording, not in your transcript)`;

  const handleNewScenario = () => { cleanup(); setPhase("generating"); };
  const fmtTime = (s: number) => `${Math.floor(s/60)}:${String(s%60).padStart(2,"0")}`;

  return (
    <div className="app-container">
      <div className="ambient-bg" />
      <ParticleBurst active={showBurst} success={analysis?.persuasion_succeeded ?? false} />

      {/* LANDING */}
      {phase === "landing" && (
        <div className="phase-container fade-in">
          <div className="landing-content">
            <div className="logo-mark">
              <svg width="56" height="56" viewBox="0 0 56 56" fill="none">
                <path d="M28 4L52 16V40L28 52L4 40V16L28 4Z" stroke="#22D1EE" strokeWidth="1.5" fill="rgba(34,209,238,0.04)"/>
                <path d="M20 24L28 18L36 24V34L28 40L20 34V24Z" stroke="#22D1EE" strokeWidth="1.5" fill="rgba(34,209,238,0.08)"/>
                <circle cx="28" cy="29" r="3" fill="#22D1EE"/>
              </svg>
            </div>
            <h1 className="app-title">Persuade Me</h1>
            <p className="app-subtitle">
              Real scenarios. Named characters. Psychological profiles.<br/>
              Practice the influence skills that actually matter.
            </p>
            <button className="btn-primary btn-glow" onClick={() => setPhase("generating")}>
              Start Training
            </button>
            <p className="app-hint">No signup · No login · Real skills</p>
          </div>
        </div>
      )}

      {/* SLOT MACHINE */}
      {phase === "generating" && (
        <div className="phase-container fade-in">
          <SlotMachine onComplete={handleScenarioSelected} />
        </div>
      )}

      {/* SCENARIO */}
      {phase === "scenario" && scenario && (
        <div className="phase-container fade-in scenario-phase">
          <div className="scenario-header">
            <span className="scenario-cat-badge" style={{ background: `${categoryColors[scenario.category]}18`, color: categoryColors[scenario.category], borderColor: `${categoryColors[scenario.category]}40` }}>
              {categoryIcons[scenario.category]} {categoryLabels[scenario.category]}
            </span>
            <div className="scenario-diff">
              {"●".repeat(scenario.difficulty)}{"○".repeat(3 - scenario.difficulty)}
              <span className="diff-label">{scenario.difficulty === 1 ? "Approachable" : scenario.difficulty === 2 ? "Guarded" : "Hostile"}</span>
            </div>
          </div>

          <h2 className="scenario-title">{scenario.title}</h2>
          <p className="scenario-situation">{scenario.situation}</p>

          <div className="scenario-cards">
            <div className="info-card"><div className="info-card-label">🎯 Your Objective</div><p>{scenario.objective}</p></div>
            <div className="info-card"><div className="info-card-label">⚡ Stakes</div><p>{scenario.stakes}</p></div>
            <div className="info-card character-card">
              <div className="character-header">
                <span className="character-avatar">{scenario.character.avatar}</span>
                <div>
                  <div className="character-name">{scenario.character.name}</div>
                  <div className="character-role">{scenario.character.role}, {scenario.character.age}</div>
                </div>
              </div>
              <p className="character-personality">{scenario.character.personality}</p>
              <div className="character-details">
                <div><strong>Mood:</strong> {scenario.character.currentMood}</div>
                <div><strong>Values:</strong> {scenario.character.values.join(" · ")}</div>
                <div><strong>Fears:</strong> {scenario.character.fears.join(" · ")}</div>
              </div>
            </div>
            <div className="info-card"><div className="info-card-label">📍 Setting</div><p>{scenario.setting}</p><p className="time-context">{scenario.timeContext}</p></div>
            <div className="info-card tip-card"><div className="info-card-label">🔑 Insider Tip</div><p>{scenario.insiderTip}</p></div>
          </div>

          {error && <p className="error-text">{error}</p>}
          <div className="scenario-actions">
            {error && transcript.trim().length >= 10 && (
              <button className="btn-ghost" onClick={() => analyzeTranscript(transcript.trim())}>Send the same speech again</button>
            )}
            {error && transcript.trim().length >= 10 && savedKey() && (
              <button className="btn-ghost" onClick={() => { try { localStorage.removeItem("pm_anthropic_key"); } catch {} setError("Your saved key is gone. Send your speech again and you'll be asked for a new one."); }}>Use a different key</button>
            )}
            <button className="btn-primary btn-glow" onClick={() => { setBriefingTab("profile"); setPhase("briefing"); }}>Read the Strategic Brief →</button>
            <button className="btn-ghost" onClick={handleNewScenario}>Different scenario</button>
          </div>
        </div>
      )}

      {/* BRIEFING */}
      {phase === "briefing" && scenario && (
        <div className="phase-container fade-in briefing-phase">
          <div className="briefing-header">
            <span className="briefing-label">STRATEGIC BRIEF</span>
            <h2 className="briefing-title">{scenario.title}</h2>
            <p className="briefing-target">Target: {scenario.character.name} ({scenario.character.role})</p>
          </div>
          <div className="briefing-tabs">
            {(["profile","approach","nlp"] as const).map(t => (
              <button key={t} className={`tab ${briefingTab === t ? "active" : ""}`} onClick={() => setBriefingTab(t)}>
                {t === "profile" ? "Psych Profile" : t === "approach" ? "Approach" : "Influence"}
              </button>
            ))}
          </div>
          <div className="briefing-content">
            {briefingTab === "profile" && (
              <div className="fade-in">
                <div className="brief-section"><h3>Psychological Profile</h3><p>{scenario.briefing.psychProfile}</p></div>
                <div className="brief-section"><h3>Power Dynamic</h3><p>{scenario.briefing.powerDynamic}</p></div>
                <div className="brief-section danger-section"><h3>🚫 Landmines</h3>
                  {scenario.briefing.landmines.map((l, i) => <div key={i} className="landmine-item">× {l}</div>)}
                </div>
              </div>
            )}
            {briefingTab === "approach" && (
              <div className="fade-in">
                <div className="brief-section"><h3>Strategy</h3><p>{scenario.briefing.approachStrategy}</p></div>
                <div className="brief-section"><h3>Opening Moves</h3>
                  {scenario.briefing.openingMoves.map((m, i) => <div key={i} className="opener-item"><span className="opener-num">{i+1}</span><p>{m}</p></div>)}
                </div>
                <div className="brief-section"><h3>Framing Techniques</h3>
                  {scenario.briefing.framingTechniques.map((t, i) => <div key={i} className="technique-brief-item">→ {t}</div>)}
                </div>
              </div>
            )}
            {briefingTab === "nlp" && (
              <div className="fade-in">
                <div className="brief-section"><h3>Influence Patterns</h3>
                  <p className="nlp-intro">People often notice these. Use the ones you'd be fine being caught using.</p>
                  {scenario.briefing.nlpTechniques.map((t, i) => <div key={i} className="nlp-brief-item"><span className="nlp-icon">◈</span><p>{t}</p></div>)}
                </div>
              </div>
            )}
          </div>
          <div className="briefing-actions">
            <button className="btn-primary btn-glow" onClick={startRecording}>I'm ready — start recording</button>
            <button className="btn-ghost" onClick={() => setPhase("scenario")}>Back to scenario</button>
          </div>
        </div>
      )}

      {/* RECORDING */}
      {phase === "recording" && scenario && (
        <div className="phase-container fade-in">
          <div className="recording-display">
            <div className="rec-indicator"><span className="rec-dot" /><span className="rec-label">RECORDING</span></div>
            <div className="recording-target">Speaking to <strong>{scenario.character.name}</strong> — {scenario.title}</div>
            <div className="timer-display"><span className="timer-elapsed">{fmtTime(recordingTime)}</span></div>
            <div className="waveform">
              {waveformBars.map((h, i) => (
                <div key={i} className="waveform-bar" style={{
                  height: `${Math.max(4, h * 80)}px`,
                  background: h > 0.4 ? "#22D1EE" : h > 0.15 ? "rgba(34,209,238,0.5)" : "rgba(34,209,238,0.2)",
                }}/>
              ))}
            </div>
            <div className="live-transcript"><p>{transcript || "Listening..."}</p></div>
            <p className="recording-hint">Take your time. Speak naturally. Stop when you're done.</p>
            <button className="btn-stop" onClick={stopRecording} disabled={recordingTime < 10}>
              {recordingTime < 10 ? `Keep going... ${10 - recordingTime}s` : "I'm done"}
            </button>
          </div>
        </div>
      )}

      {/* PROCESSING */}
      {phase === "processing" && (
        <div className="phase-container fade-in">
          <div className="processing-display">
            <div className="spinner" />
            <p className="processing-text">{processingStep}</p>
          </div>
        </div>
      )}

      {/* RESULTS */}
      {phase === "results" && analysis && scenario && (
        <div className="results-container fade-in">
          {revealStep >= 1 && (
            <section className="result-section character-reaction-section reveal">
              <div className="character-reaction-card">
                <span className="reaction-avatar">{scenario.character.avatar}</span>
                <div>
                  <div className="reaction-name">{scenario.character.name}</div>
                  <p className="reaction-text">{analysis.character_reaction}</p>
                </div>
              </div>
              <div className={`verdict ${analysis.persuasion_succeeded ? "verdict-success" : "verdict-fail"}`}>
                {analysis.persuasion_succeeded ? "✓ They'd be moved" : "✗ Not quite — they'd resist"}
              </div>
            </section>
          )}

          {revealStep >= 2 && (
            <section className="result-section score-section reveal">
              <div className="score-row">
                <ScoreRing score={analysis.overall_score} />
                <div className="score-meta">
                  <div className="profile-badge"><span className="profile-label">{analysis.speaker_profile.label}</span></div>
                  <p className="profile-explanation">{analysis.speaker_profile.explanation}</p>
                  <div className="rapport-bar-container">
                    <div className="rapport-label">Rapport: {analysis.rapport_score}/100</div>
                    <div className="rapport-bar"><div className="rapport-fill" style={{ width: `${analysis.rapport_score}%` }} /></div>
                    <p className="rapport-notes">{analysis.rapport_notes}</p>
                  </div>
                </div>
              </div>
            </section>
          )}

          {revealStep >= 3 && (
            <section className="result-section checklist-section reveal">
              <h3 className="section-title">Scenario Checklist<span className="section-count">{analysis.checklist.filter(c => c.hit).length}/{analysis.checklist.length}</span></h3>
              <p className="checklist-subtitle">Ranked by importance to this specific scenario</p>
              <div className="checklist">
                {analysis.checklist.map((item, i) => (
                  <div key={i} className={`checklist-item ${item.hit ? "item-hit" : "item-miss"}`} style={{ animationDelay: `${i * 0.08}s` }}>
                    <div className="checklist-rank">#{item.rank}</div>
                    <div className="checklist-check">{item.hit ? "✓" : "○"}</div>
                    <div className="checklist-body">
                      <div className="checklist-label">{item.label}</div>
                      {item.hit && item.quote && <div className="checklist-quote">{quoted(item.quote)}</div>}
                      <div className="checklist-explanation">{item.explanation}</div>
                      {item.effectOnCharacter && (
                        <div className="checklist-effect"><span className="effect-avatar">{scenario.character.avatar}</span>{item.effectOnCharacter}</div>
                      )}
                    </div>
                  </div>
                ))}
              </div>
            </section>
          )}

          {revealStep >= 4 && (
            <>
              <section className="result-section reveal"><h3 className="section-title">🔥 Strongest Moment</h3>
                <div className="moment-card moment-strong"><blockquote>{quoted(analysis.strongest_moment.quote)}</blockquote><p>{analysis.strongest_moment.explanation}</p></div>
              </section>
              <section className="result-section reveal"><h3 className="section-title">⚠️ Weakest Moment</h3>
                <div className="moment-card moment-weak"><blockquote>{quoted(analysis.weakest_moment.quote)}</blockquote><p>{analysis.weakest_moment.explanation}</p>
                  {analysis.weakest_moment.alternativePhrase && <div className="alt-phrase"><span className="alt-label">Try instead:</span> "{analysis.weakest_moment.alternativePhrase}"</div>}
                </div>
              </section>
              <section className="result-section reveal"><h3 className="section-title">◈ Influence Patterns</h3>
                <div className="nlp-grid">
                  {analysis.nlp_patterns.map((p, i) => (
                    <div key={i} className={`nlp-card ${p.found ? "nlp-found" : "nlp-missed"}`}>
                      <div className="nlp-header"><span className={`nlp-dot ${p.found ? "dot-found" : "dot-missed"}`} />{p.pattern}</div>
                      <p>{p.explanation}</p>
                      {p.example && <div className="nlp-example">{quoted(p.example)}</div>}
                    </div>
                  ))}
                </div>
              </section>
              <section className="result-section reveal"><h3 className="section-title">🎯 Your Rewrite</h3>
                <div className="rewrite-card"><p className="rewrite-intro">How a master would open this scenario:</p><blockquote className="rewrite-text">{analysis.rewrite}</blockquote></div>
              </section>
              <section className="result-section reveal"><h3 className="section-title">⚡ Power Move</h3>
                <div className="power-move-card"><p>{analysis.power_move}</p></div>
              </section>
              <section className="result-section reveal">
                <div className="insight-row">
                  <div className="insight-card"><div className="insight-label">Frame Control</div><p>{analysis.frame_control}</p></div>
                  <div className="insight-card"><div className="insight-label">Emotional Arc</div><p>{analysis.emotional_arc}</p></div>
                </div>
              </section>
              <section className="result-section reveal"><h3 className="section-title">Your Transcript</h3><div className="transcript-card"><p>{transcript}</p></div></section>
              <div className="results-actions">
                <button className="btn-primary btn-glow" onClick={handleNewScenario}>New Scenario</button>
                <button className="btn-ghost" onClick={() => { setBriefingTab("profile"); setPhase("briefing"); }}>Retry This One</button>
              </div>
            </>
          )}
        </div>
      )}
    </div>
  );
}
