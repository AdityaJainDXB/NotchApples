// Placeholders in snippets: {date}, {time}, {datetime}, {weekday}, {year}, {clipboard} and {uuid} become today's values
// when the snippet is pasted or expanded. Anything else in braces is left exactly as typed. The same rule as the Mac's
// SnippetVariables.swift, with the same test cases.

/// Replaces each {name} with values[name] (names are matched in lower case); unknown ones stay as they were.
export function expand(text, values) {
  return String(text).replace(/\{([A-Za-z]+)\}/g, (whole, name) => (Object.hasOwn(values, name.toLowerCase()) ? values[name.toLowerCase()] : whole));
}

/// The values for right now. {clipboard} is read only if the snippet uses it.
export async function valuesFor(text, now = new Date()) {
  const v = {
    date: now.toLocaleDateString([], { day: 'numeric', month: 'short', year: 'numeric' }),
    time: now.toLocaleTimeString([], { hour: 'numeric', minute: '2-digit' }),
    datetime: now.toLocaleString([], { day: 'numeric', month: 'short', year: 'numeric', hour: 'numeric', minute: '2-digit' }),
    weekday: now.toLocaleDateString([], { weekday: 'long' }),
    year: String(now.getFullYear()),
    uuid: crypto.randomUUID(),
  };
  if (/\{clipboard\}/i.test(text)) { try { v.clipboard = await navigator.clipboard.readText(); } catch { v.clipboard = ''; } }
  return v;
}

/// How well a snippet matches a search, lower is better, null for not at all. Skipped letters count in the name only.
/// The same rule as the Mac's SnippetMatch.rank.
export function rank(query, title, text) {
  const q = query.toLowerCase();
  if (!q || title.toLowerCase().includes(q)) return 0;
  if (text.toLowerCase().includes(q)) return 1;
  let from = 0;
  const name = title.toLowerCase();
  for (const c of q.replaceAll(' ', '')) {
    from = name.indexOf(c, from) + 1;
    if (!from) return null;
  }
  return 2;
}

/// Snippets under their folders, A to Z, with the ones in no folder first. The same order as the Mac.
export function byFolder(snippets) {
  const folders = Map.groupBy(snippets, (s) => s.folder || '');
  return [...folders].sort(([a], [b]) => a.localeCompare(b, undefined, { sensitivity: 'base' }));
}

// {cursor} marks where the typing cursor should end up after a paste.
export const stripCursor = (text) => String(text).replace(/\{cursor\}/gi, '');

/// The filled-in text without its {cursor} marks, and how many times to press Left to reach the first one. Each part is
/// filled in on its own, so a {cursor} that came from the clipboard is left as it is. The same rule as the Mac.
export function place(template, values) {
  const at = template.search(/\{cursor\}/i);
  if (at < 0) return { text: expand(template, values), back: 0 };
  const after = expand(stripCursor(template.slice(at)), values);
  return { text: expand(template.slice(0, at), values) + after, back: [...new Intl.Segmenter().segment(after)].length };
}

// Snippets are saved unencrypted, so warn before a secret becomes one. Same rule as the Mac app.
const luhn = (digits) => [...digits].reverse().reduce((sum, c, i) => sum + (i % 2 ? (c * 2) % 10 + (c > 4 ? 1 : 0) : +c), 0) % 10 === 0;

export function secretWarning(text) {
  const found = /-----BEGIN [A-Z ]*PRIVATE KEY-----|\b(sk[-_](?=[-_A-Za-z]*[0-9])|ghp_|github_pat_|AKIA)[-_A-Za-z0-9]{16,}/.test(text)
    || /\b(password|passwd|pin)\s*[:=]\s*\S+/i.test(text)
    || (String(text).match(/\d(?:[ -]?\d){12,18}/g) || []).some((run) => luhn(run.replace(/\D/g, '')));
  return found ? 'This looks like a password, key or card number. Snippets are saved unencrypted.' : null;
}
