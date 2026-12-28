/** What to tell someone when their review doesn't come back. Never the server's own JSON. */
export function statusMessage(status: number, body: string): string {
  if (status === 401 || status === 403) return "Anthropic didn't accept that key. Send it again and you'll be asked for a new one.";
  if (status === 402 || (status === 400 && /credit balance/i.test(body))) return "The Anthropic account for this key is out of credit.";
  if (status === 429) return "Too many requests for this key right now. Wait a minute, then send it again.";
  if (status >= 500) return "Anthropic is busy or down. Wait a minute, then send it again.";
  return `Anthropic refused the request (error ${status}).`;
}

/** The JSON object in a reply, without any words or fences around it. Throws a readable sentence if there isn't one. */
export function readReview(data: { stop_reason?: string; content?: { type: string; text?: string }[] }) {
  if (data.stop_reason === "refusal") throw new Error("The model declined to review this one.");
  if (data.stop_reason === "max_tokens") throw new Error("The review was cut off before it finished. Send it again.");
  const text = (data.content ?? []).filter((b) => b.type === "text").map((b) => b.text ?? "").join("");
  const a = text.indexOf("{"), z = text.lastIndexOf("}");
  try {
    if (a < 0 || z <= a) throw new Error();
    return JSON.parse(text.slice(a, z + 1));
  } catch {
    throw new Error("The review came back in a form this page can't read. Send it again.");
  }
}

const plain = (t: string) => t.toLowerCase().replace(/[^\p{L}\p{N}]+/gu, " ").trim();

/** Whether a quoted passage is in the transcript, ignoring case, punctuation and "..." between parts. */
export function wasSaid(quote: string, transcript: string): boolean {
  const said = ` ${plain(transcript)} `;
  const parts = quote.split(/\.{3}|\u2026/).map(plain).filter(Boolean);
  return parts.length > 0 && parts.every((p) => said.includes(` ${p} `));
}
