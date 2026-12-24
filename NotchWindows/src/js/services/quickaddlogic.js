// Repeats for Quick Add: "every Monday", "every 2nd Tuesday", "every other week", "every 3 days".
// The same rules and test cases as the Mac's Core/QuickAddLogic.swift. Weekdays are 1 = Sunday, as on the Mac.

const NAMES = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
const WEEKDAY = '(sun(?:day)?|mon(?:day)?|tue(?:s|sday)?|wed(?:nesday)?|thu(?:rsday|rs|r)?|fri(?:day)?|sat(?:urday)?)s?';
const WHICH = '(1st|first|2nd|second|3rd|third|4th|fourth|last)';
const ORDINALS = { '1st': 1, first: 1, '2nd': 2, second: 2, '3rd': 3, third: 3, '4th': 4, fourth: 4, last: -1 };
const number = (day) => NAMES.findIndex((n) => n.toLowerCase().startsWith(day.toLowerCase().slice(0, 3))) + 1;

/// The date a weekday name means (0 = Sunday, as Date.getDay). Plain, it is the coming one. "next friday" is the one
/// in next week, and a weekend day with "next" is the coming one: what the Mac's date detector does.
export function nextWeekday(target, today, next) {
  const day = (n) => new Date(today.getFullYear(), today.getMonth(), today.getDate() + n);
  if (next && target >= 1 && target <= 5) return day(((8 - today.getDay()) % 7 || 7) + target - 1);
  return day((target - today.getDay() + 7) % 7 || 7);
}

/// Finds a repeat phrase and returns { rule, rest }, or null. Only "every …" counts.
export function repetition(text) {
  const match = (pattern) => text.match(new RegExp(pattern, 'i'));
  const found = (rule, phrase) => ({ rule: { interval: 1, weekdays: [], nth: null, ...rule }, rest: text.replace(phrase, ' ').replace(/\s{2,}/g, ' ').trim() });
  let m = match(`\\bevery\\s+${WHICH}\\s+${WEEKDAY}\\b(?:\\s+of\\s+(?:the|each|every)\\s+month)?`);
  if (m) return found({ unit: 'month', weekdays: [number(m[2])], nth: ORDINALS[m[1].toLowerCase()] }, m[0]);
  if ((m = match('\\bevery\\s+weekday\\b'))) return found({ unit: 'week', weekdays: [2, 3, 4, 5, 6] }, m[0]);
  if ((m = match('\\bevery\\s+(?:(other)\\s+|(\\d{1,2})\\s+)?(day|week|month|year)s?\\b'))) {
    return found({ unit: m[3].toLowerCase(), interval: Math.max(1, m[1] ? 2 : Number(m[2] || 1)) }, m[0]);
  }
  // One day or a list of them: "every monday", "every mon, wed and fri".
  if ((m = match(`\\bevery\\s+(other\\s+)?${WEEKDAY}\\b(?:\\s*(?:,\\s*and\\b|,|&|\\band\\b)\\s*${WEEKDAY}\\b)*`))) {
    const days = [...new Set(m[0].match(new RegExp(`\\b${WEEKDAY}\\b`, 'gi')).map(number))];
    // Monday first, so the summary reads in week order.
    return found({ unit: 'week', interval: m[1] ? 2 : 1, weekdays: days.sort((a, b) => ((a + 5) % 7) - ((b + 5) % 7)) }, m[0]);
  }
  return null;
}

/// When a repeating to-do with no time is first due: 9:00, and not one that has already gone by.
export function reminderDue(rule, date, now = new Date()) {
  const day = date || now;
  return firstOf(rule, new Date(day.getFullYear(), day.getMonth(), day.getDate(), 9, 0), true, now);
}

/// The first time the repeat happens, never before today. `date` is what the rest of the text said, or null.
export function firstOf(rule, date, hasTime, now = new Date()) {
  const from = date && date > now ? date : now;
  for (let offset = 0; offset < 400; offset += 1) {
    const day = new Date(from.getFullYear(), from.getMonth(), from.getDate() + offset);
    if (rule.weekdays.length && !rule.weekdays.includes(day.getDay() + 1)) continue;
    if (rule.nth !== null) {
      const d = day.getDate();
      const length = new Date(day.getFullYear(), day.getMonth() + 1, 0).getDate();
      if (rule.nth === -1 ? d + 7 <= length : Math.floor((d - 1) / 7) + 1 !== rule.nth) continue;
    }
    if (!hasTime || !date) return day;
    const at = new Date(day.getFullYear(), day.getMonth(), day.getDate(), date.getHours(), date.getMinutes());
    if (at >= now) return at;
  }
  return date || now;
}

export function summary(rule) {
  const { unit, interval, weekdays, nth } = rule;
  if (nth !== null) return `Repeats monthly on the ${{ 1: 'first', 2: 'second', 3: 'third', 4: 'fourth', '-1': 'last' }[nth]} ${NAMES[weekdays[0] - 1]}`;
  if (interval === 1 && weekdays.join() === '2,3,4,5,6') return 'Repeats every weekday';
  if (weekdays.length) {
    const names = weekdays.map((d) => NAMES[d - 1]);
    const list = names.length === 1 ? names[0] : `${names.slice(0, -1).join(', ')} and ${names.at(-1)}`;
    return `Repeats every ${interval === 1 ? '' : 'other '}${list}`;
  }
  if (interval === 1) return `Repeats every ${unit}`;
  return interval === 2 ? `Repeats every other ${unit}` : `Repeats every ${interval} ${unit}s`;
}

// Written in capitals straight after a time, so "3pm EST" counts and "me at 3pm" doesn't.
const ZONES = {
  EST: 'America/New_York', EDT: 'America/New_York', ET: 'America/New_York', CST: 'America/Chicago', CDT: 'America/Chicago', CT: 'America/Chicago',
  MST: 'America/Denver', MDT: 'America/Denver', MT: 'America/Denver', PST: 'America/Los_Angeles', PDT: 'America/Los_Angeles', PT: 'America/Los_Angeles',
  GMT: 'UTC', UTC: 'UTC', BST: 'Europe/London', CET: 'Europe/Paris', CEST: 'Europe/Paris', GST: 'Asia/Dubai', IST: 'Asia/Kolkata',
  SGT: 'Asia/Singapore', JST: 'Asia/Tokyo', AEST: 'Australia/Sydney', AEDT: 'Australia/Sydney',
};

/// Finds "3pm EST" and returns { zone, rest }, where rest has the zone's name taken out, or null.
export function timeZone(text) {
  const m = text.match(new RegExp(`(\\d\\s*[aApP]\\.?[mM]\\.?|\\d:\\d{2}|\\b[nN]oon|\\b[mM]idnight)\\s*\\(?(${Object.keys(ZONES).join('|')})\\b\\)?`));
  return m && { zone: ZONES[m[2]], rest: text.replace(m[0], m[1]) };
}

/// The zone's clock at `date`, as a Date whose ordinary hours and day read the same as a clock there.
export function clockIn(zone, date) {
  const p = Object.fromEntries(new Intl.DateTimeFormat('en-US', { timeZone: zone, hourCycle: 'h23', year: 'numeric', month: 'numeric', day: 'numeric', hour: 'numeric', minute: 'numeric', second: 'numeric' })
    .formatToParts(date).map((x) => [x.type, Number(x.value)]));
  return new Date(p.year, p.month - 1, p.day, p.hour, p.minute, p.second);
}

/// The moment a clock in the zone shows `wall`: the opposite of clockIn.
export function momentIn(zone, wall) {
  const utc = (d) => Date.UTC(d.getFullYear(), d.getMonth(), d.getDate(), d.getHours(), d.getMinutes());
  const offset = (t) => utc(clockIn(zone, new Date(t))) - t;
  const guess = utc(wall) - offset(utc(wall));
  return new Date(utc(wall) - offset(guess));      // again, in case the clocks changed in between
}

/// The rule on this PC's days: Monday 9pm in New York is Tuesday in Dubai. Null when that can't be written as a rule.
export function shiftRule(rule, wall, moment) {
  const day = (d) => Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()) / 864e5;
  const by = day(moment) - day(wall);
  if (!by || !rule.weekdays.length) return rule;
  if (rule.nth !== null) return null;
  return { ...rule, weekdays: rule.weekdays.map((d) => ((d - 1 + by + 7) % 7) + 1).sort((a, b) => ((a + 5) % 7) - ((b + 5) % 7)) };
}

/// The calendar (.ics) form of the rule.
export function rrule(rule) {
  const parts = [`FREQ=${{ day: 'DAILY', week: 'WEEKLY', month: 'MONTHLY', year: 'YEARLY' }[rule.unit]}`];
  if (rule.interval > 1) parts.push(`INTERVAL=${rule.interval}`);
  if (rule.weekdays.length) parts.push(`BYDAY=${rule.weekdays.map((d) => `${rule.nth ?? ''}${NAMES[d - 1].slice(0, 2).toUpperCase()}`).join(',')}`);
  return parts.join(';');
}

const DAYS = ['sunday', 'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday'];
const MONTHS = ['january', 'february', 'march', 'april', 'may', 'june', 'july', 'august', 'september', 'october', 'november', 'december'];
const monthIndex = (w) => MONTHS.findIndex((m) => m.startsWith(w.toLowerCase().slice(0, 3)) && w.length >= 3);

/// Finds a date/time in text. Returns { date, hasTime, text } where text has the
/// date words removed, or { date: null, text } when there is none.
export function parseWhen(input, now = new Date()) {
  let text = ` ${input} `;
  let day = null;              // a Date at midnight
  let hour = null, minute = 0;
  const eat = (re) => { const m = text.match(re); if (m) text = text.replace(m[0], ' '); return m; };
  const at0 = (d) => new Date(d.getFullYear(), d.getMonth(), d.getDate());
  const today = at0(now);

  // Relative: "in 20 minutes", "in 2 hours", "in 3 days", "in a week".
  let m = eat(/\bin\s+(an?|\d+(?:\.\d+)?)\s*(min(?:ute)?s?|h(?:ou)?rs?|hours?|days?|weeks?)\b/i);
  if (m) {
    const n = /^an?$/i.test(m[1]) ? 1 : Number(m[1]);
    const unit = m[2].toLowerCase();
    const ms = unit.startsWith('min') ? 60e3 : unit.startsWith('h') ? 3600e3 : unit.startsWith('d') ? 864e5 : 7 * 864e5;
    const date = new Date(now.getTime() + n * ms);
    return { date, hasTime: !/^(d|w)/.test(unit), text: clean(text) };
  }

  if ((m = eat(/\b(day after tomorrow)\b/i))) day = new Date(today.getTime() + 2 * 864e5);
  else if ((m = eat(/\b(tomorrow|tmrw|tmr)\b/i))) day = new Date(today.getTime() + 864e5);
  else if ((m = eat(/\b(today)\b/i))) day = today;
  else if ((m = eat(/\b(tonight)\b/i))) { day = today; hour = 20; }
  else if ((m = eat(/\bnext week\b/i))) { day = new Date(today.getTime() + ((8 - today.getDay()) % 7 || 7) * 864e5); }
  else if ((m = eat(/\bnext month\b/i))) { day = new Date(today.getFullYear(), today.getMonth() + 1, 1); }

  // Weekdays: "friday", "next monday", "this sat".
  if (!day && (m = eat(new RegExp(`\\b(?:(next|this|on)\\s+)?(${DAYS.map((d) => `${d.slice(0, 3)}(?:${d.slice(3)})?`).join('|')})\\b`, 'i')))) {
    const target = DAYS.findIndex((d) => d.startsWith(m[2].toLowerCase().slice(0, 3)));
    day = nextWeekday(target, today, (m[1] || '').toLowerCase() === 'next');
  }

  // "12 March", "March 12th", "12th of march" (with an optional year). "Room 12" and "5 people" are not dates.
  const monthDay = (re, dayAt, monthAt) => {
    const found = day ? null : text.match(re);
    if (!found || monthIndex(found[monthAt]) < 0) return;
    text = text.replace(found[0], ' ');
    const on = (year) => new Date(year, monthIndex(found[monthAt]), Number(found[dayAt]));
    day = on(Number(found[3] || now.getFullYear()));
    if (!found[3] && day < today) day = on(now.getFullYear() + 1);
  };
  monthDay(/\b(\d{1,2})(?:st|nd|rd|th)?\s+(?:of\s+)?([a-z]{3,9})\.?(?:\s+(\d{4}))?\b/i, 1, 2);
  monthDay(/\b([a-z]{3,9})\.?\s+(\d{1,2})(?:st|nd|rd|th)?(?:,?\s+(\d{4}))?\b/i, 2, 1);

  // "on the 1st", "the 15th".
  if (!day && (m = eat(/\b(?:on\s+)?the\s+(\d{1,2})(?:st|nd|rd|th)\b/i))) {
    const d = Number(m[1]);
    day = new Date(today.getFullYear(), today.getMonth(), d);
    if (day < today) day = new Date(today.getFullYear(), today.getMonth() + 1, d);
  }

  // "12/3" or "3/12": day/month, except in the US.
  if (!day && (m = eat(/\b(\d{1,2})\/(\d{1,2})(?:\/(\d{2,4}))?\b/))) {
    const us = /^en-US/.test(navigator.language || '');
    const [a, b] = [Number(m[1]), Number(m[2])];
    const [dd, mm] = us ? [b, a] : [a, b];
    const y = m[3] ? (m[3].length === 2 ? 2000 + Number(m[3]) : Number(m[3])) : now.getFullYear();
    if (mm >= 1 && mm <= 12 && dd >= 1 && dd <= 31) day = new Date(y, mm - 1, dd);
  }

  // Times: "3pm", "3:30 pm", "at 15:30", "noon", "midnight", "morning".
  if ((m = eat(/\b(?:at\s+)?(\d{1,2})(?::(\d{2}))?\s*(am|pm|a\.m\.|p\.m\.)\b/i))) {
    hour = Number(m[1]) % 12 + (/p/i.test(m[3]) ? 12 : 0); minute = Number(m[2] || 0);
  } else if ((m = eat(/\b(?:at\s+)?([01]?\d|2[0-3]):([0-5]\d)\b/))) {
    hour = Number(m[1]); minute = Number(m[2]);
  } else if ((m = eat(/\bat\s+(\d{1,2})\b/i)) && Number(m[1]) <= 23) {
    hour = Number(m[1]);
    if (hour < 8) hour += 12; // "at 3" means the afternoon
  } else if ((m = eat(/\b(noon|midday)\b/i))) hour = 12;
  else if ((m = eat(/\bmidnight\b/i))) hour = 0;
  else if ((m = eat(/\b(in the\s+)?morning\b/i))) hour = 9;
  else if ((m = eat(/\b(in the\s+)?afternoon\b/i))) hour = 15;
  else if ((m = eat(/\b(in the\s+)?evening\b/i))) hour = 18;

  if (!day && hour === null) return { date: null, hasTime: false, text: input.trim() };
  if (!day) {
    day = today;
    // A time that has already passed today means tomorrow.
    if (hour < now.getHours() || (hour === now.getHours() && minute <= now.getMinutes())) day = new Date(today.getTime() + 864e5);
  }
  const hasTime = hour !== null;
  const date = new Date(day.getFullYear(), day.getMonth(), day.getDate(), hasTime ? hour : 9, hasTime ? minute : 0);
  return { date, hasTime, text: clean(text) };
}

function clean(text) {
  return text.replace(/\b(remind me to|remind me|reminder to|reminder|on|at|by|due)\s*$/i, ' ')
    .replace(/^\s*(remind me to|remind me|reminder to|reminder:?)\s+/i, '')
    .replace(/\s+(on|at|by|due)\s*$/i, '')
    .replace(/\s{2,}/g, ' ').trim().replace(/^[,;:-]\s*/, '').replace(/[,;:-]\s*$/, '');
}

/// parseWhen plus repeats. Only Quick Add uses it: the To-do tab's items don't repeat.
function parseLocal(input, now) {
  const found = repetition(input);
  if (!found) return { ...parseWhen(input, now), rule: null };
  const w = parseWhen(found.rest, now);
  return { date: firstOf(found.rule, w.date, w.hasTime, now), hasTime: w.hasTime, text: clean(w.text), rule: found.rule };
}

/// The same, with "3pm EST" read on New York's clock and shown on yours.
export function parseQuick(input, now = new Date()) {
  const found = timeZone(input);
  if (!found) return parseLocal(input, now);
  const w = parseLocal(found.rest, clockIn(found.zone, now));
  if (!w.hasTime) return parseLocal(input, now);
  const date = momentIn(found.zone, w.date);
  const rule = w.rule && shiftRule(w.rule, w.date, date);
  if (w.rule && !rule) return parseLocal(input, now);
  return { ...w, date, rule };
}
