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
