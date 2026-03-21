export interface Character {
  name: string;
  age: number;
  role: string;
  personality: string;
  values: string[];
  fears: string[];
  decisionStyle: string;
  currentMood: string;
  avatar: string;
}

export interface StrategicBrief {
  psychProfile: string;
  approachStrategy: string;
  framingTechniques: string[];
  openingMoves: string[];
  landmines: string[];
  powerDynamic: string;
  nlpTechniques: string[];
}

export interface Scenario {
  id: string;
  category: ScenarioCategory;
  title: string;
  situation: string;
  objective: string;
  stakes: string;
  character: Character;
  setting: string;
  timeContext: string;
  insiderTip: string;
  difficulty: 1 | 2 | 3;
  briefing: StrategicBrief;
}

export type ScenarioCategory =
  | "access"
  | "investor"
  | "negotiate"
  | "network"
  | "authority"
  | "recover";

/* ─── ANALYSIS ─── */
export interface ChecklistItem {
  label: string;
  hit: boolean;
  quote?: string;
  explanation: string;
  rank: number;          // 1 = most critical for THIS scenario
  effectOnCharacter?: string;
}

export interface NLPInsight {
  pattern: string;
  found: boolean;
  explanation: string;
  example?: string;
}

export interface MomentAnalysis {
  quote: string;
  explanation: string;
  alternativePhrase?: string;
}

export interface AnalysisResult {
  overall_score: number;
  character_reaction: string;
  persuasion_succeeded: boolean;
  checklist: ChecklistItem[];      // ranked by relevance to scenario
  strongest_moment: MomentAnalysis;
  weakest_moment: MomentAnalysis;
  nlp_patterns: NLPInsight[];
  rapport_score: number;
  rapport_notes: string;
  frame_control: string;
  emotional_arc: string;
  power_move: string;
  rewrite: string;
  speaker_profile: {
    label: string;
    explanation: string;
  };
}

export type AppPhase =
  | "landing"
  | "generating"    // slot machine / anticipation
  | "scenario"      // full briefing
  | "briefing"      // strategic intel
  | "recording"     // no countdown, no time limit
  | "processing"
  | "results";
