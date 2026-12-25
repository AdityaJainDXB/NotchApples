// Reads a flight from FlightAware's AeroAPI (gate, times, delay) for people who add their own key. No screens and no
// network in here, so it can be tested. The Mac's FlightLogic.swift is the same, with the same test cases.

/// A lookup costs half a cent and FlightAware gives $5 a month, so 30 a day can never go past it.
export const DAILY_LOOKUPS = 30;
const MIN = 60_000, HOUR = 60 * MIN;

const first = (f, ...keys) => { for (const k of keys) { const t = Date.parse(f[k] ?? ''); if (t) return t; } return null; };
const departure = (f) => first(f, 'actual_out', 'actual_off', 'estimated_out', 'estimated_off', 'scheduled_out', 'scheduled_off');
const arrival = (f) => first(f, 'actual_in', 'actual_on', 'estimated_in', 'estimated_on', 'scheduled_in', 'scheduled_on');
const left = (f) => first(f, 'actual_out', 'actual_off') !== null;
const landed = (f) => first(f, 'actual_in', 'actual_on') !== null;

/// One flight number covers a flight every day. The one that matters is the one flying now, then one that landed in
/// the last two hours, then the next to leave, then the last to land.
export function pick(flights, now) {
  const dated = flights.filter((f) => departure(f)).sort((a, b) => departure(a) - departure(b)), latest = [...dated].reverse();
  return latest.find((f) => left(f) && !landed(f) && !f.cancelled && now - departure(f) < 24 * HOUR)
    || latest.find((f) => landed(f) && now - arrival(f) < 2 * HOUR)
    || dated.find((f) => !left(f) && now - departure(f) < 3 * HOUR)
    || latest.find(landed) || null;
}

export function info(f) {
  // FlightAware's "cancelled" flag can also mean it stopped following the flight, so its status has to agree.
  const state = f.cancelled ? (/cancel/i.test(f.status || '') ? 'cancelled' : 'untracked')
    : f.diverted ? 'diverted' : landed(f) ? 'landed' : left(f) ? 'inAir' : 'scheduled';
  const end = state === 'inAir' || state === 'landed' ? 'destination' : 'origin';
  const late = Math.round((f[end === 'origin' ? 'departure_delay' : 'arrival_delay'] || 0) / 60);
  return {
    state, late, from: f.origin?.code_iata || '', to: f.destination?.code_iata || '',
    gate: f[`gate_${end}`] || null, terminal: f[`terminal_${end}`] || null,      // where it matters now: departure, then arrival
    departs: departure(f), arrives: arrival(f), departZone: f.origin?.timezone, arriveZone: f.destination?.timezone,
  };
}

/// Airlines count a flight as on time until it is 15 minutes late.
export const isLate = (i) => i.late >= 15;

/// How long a result stays good (ms): often near departure, less in the air, rarely otherwise.
export function wait(i, now) {
  if (i?.state === 'inAir' || i?.state === 'diverted') return 30 * MIN;
  if (i?.state !== 'scheduled') return 6 * HOUR;
  const away = i.departs - now;
  return away < 3 * HOUR ? 15 * MIN : away < 12 * HOUR ? HOUR : 6 * HOUR;
}

/// "14:55", or "Sat 14:55" when it's most of a day away.
export function clock(t, zone, now) {
  if (!t) return null;
  const show = (timeZone) => {
    const time = new Date(t).toLocaleTimeString('en-GB', { hour: '2-digit', minute: '2-digit', timeZone });
    return Math.abs(t - now) > 20 * HOUR ? `${new Date(t).toLocaleDateString('en-GB', { weekday: 'short', timeZone })} ${time}` : time;
  };
  try { return show(zone || undefined); } catch { return show(undefined); }      // a zone this PC doesn't know
}

export const place = (i) => [i.terminal && `Terminal ${i.terminal}`, i.gate && `Gate ${i.gate}`].filter(Boolean).join(', ') || null;

/// The headline ("Late 35 min") and what goes under it ("Gate B12 · leaves 14:55"). Times are the airport's own.
export function words(i, now) {
  const line = (...parts) => parts.filter(Boolean).join(' · ');
  const out = clock(i.departs, i.departZone, now), back = clock(i.arrives, i.arriveZone, now);
  const punctual = isLate(i) ? `Late ${i.late} min` : 'On time', route = i.from && i.to && `${i.from} to ${i.to}`;
  switch (i.state) {
    case 'scheduled': return { head: punctual, detail: line(place(i) || 'Gate not announced', out && `leaves ${out}`) };
    case 'inAir': return { head: `In the air, ${punctual.toLowerCase()}`, detail: line(back && `lands ${back}`, place(i)) };
    case 'landed': return { head: 'Landed', detail: line(back && `at ${back}`, place(i)) };
    case 'cancelled': return { head: 'Cancelled', detail: line(route, out && `was due to leave ${out}`) };
    case 'diverted': return { head: 'Diverted', detail: line(route, 'check with the airline') };
    default: return { head: 'Not tracked', detail: 'FlightAware has stopped following it. Check with the airline' };
  }
}

/// The few words that fit on the pill: what's wrong if something is, otherwise the gate.
export const short = (i) => ({ cancelled: 'Cancelled', diverted: 'Diverted' }[i.state] || (isLate(i) ? `Late ${i.late} min` : i.gate ? `Gate ${i.gate}` : 'On time'));

export const problem = (status) => (status === 401 || status === 403 ? "FlightAware didn't accept the key"
  : status === 429 ? "FlightAware's limit is reached. It will try again later" : "Couldn't check with FlightAware");
