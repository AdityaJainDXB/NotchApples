// Live flight status (Pro) for the flights you track in the Live tab, with a plane on the pill. The free adsb.lol feed
// gives height, speed and position while a plane is in the air. With your own FlightAware key it's gate, times and delay
// instead: FlightAware's personal licence doesn't allow mixing its data with another live feed, so it's one or the other.

import { load, save } from '../store.js';
import { getJSON, http } from '../native.js';
import { provide, refresh } from '../activity.js';
import { canUse } from '../features.js';
import { can } from '../license.js';
import * as L from './flightlogic.js';

const status = new Map(); // code -> { airborne, alt, speed, lat, lon, at, error }, or { info, at, error } with a FlightAware key
export const flightStatus = (code) => status.get(code.toUpperCase());

/// "BA117" (IATA) is mapped to the ICAO callsign when we know the airline ("BAW117").
const IATA_TO_ICAO = { BA: 'BAW', EK: 'UAE', QR: 'QTR', EY: 'ETD', LH: 'DLH', AF: 'AFR', KL: 'KLM', AA: 'AAL', DL: 'DAL', UA: 'UAL', WN: 'SWA',
  FR: 'RYR', U2: 'EZY', TK: 'THY', SQ: 'SIA', CX: 'CPA', QF: 'QFA', AI: 'AIC', '6E': 'IGO', FZ: 'FDB', SV: 'SVA', MS: 'MSR', LX: 'SWR', IB: 'IBE',
  VY: 'VLG', AZ: 'ITY', SK: 'SAS', AY: 'FIN', NH: 'ANA', JL: 'JAL', KE: 'KAL', AC: 'ACA', NZ: 'ANZ', VS: 'VIR', WY: 'OMA', GF: 'GFA', KU: 'KAC' };

export function callsign(code) {
  const c = code.toUpperCase().replace(/\s+/g, '');
  const m = c.match(/^([A-Z0-9]{2})(\d{1,4}[A-Z]?)$/);
  if (m && IATA_TO_ICAO[m[1]]) return IATA_TO_ICAO[m[1]] + m[2];
  return c;
}

export const flightKey = () => load('flights.token', '');       // ".token" keeps it out of backups
export function setFlightKey(v) { save('flights.token', v.trim()); status.clear(); poll(); }

/// Counts today's lookups (FlightAware's day is UTC). An admin key has no cap.
function lookupAllowed() {
  const day = new Date().toISOString().slice(0, 10), used = load('flights.lookups', {}), n = used.day === day ? used.n : 0;
  if (n >= L.DAILY_LOOKUPS && !can(3)) return false;
  save('flights.lookups', { day, n: n + 1 });
  return true;
}

async function checkFlightAware(code, force) {
  const id = code.toUpperCase(), old = status.get(id), now = Date.now();
  if (old && now < (force ? old.at + 60_000 : old.next)) return old;
  const keep = (s) => { status.set(id, { info: old?.info, seen: old?.seen, ...s, at: now }); refresh(); return status.get(id); };
  if (!lookupAllowed()) return keep({ error: `Checked ${L.DAILY_LOOKUPS} times today. More tomorrow`, next: now + 3600_000 });
  const range = `start=${new Date(now - 24 * 3600_000).toISOString().slice(0, 19)}Z&end=${new Date(now + 47 * 3600_000).toISOString().slice(0, 19)}Z`;
  const key = flightKey();
  status.set(id, { ...old, at: now, next: now + 60_000 });       // so a second caller doesn't pay for the same lookup
  try {
    const r = await http(`https://aeroapi.flightaware.com/aeroapi/flights/${encodeURIComponent(callsign(code))}?ident_type=designator&max_pages=1&${range}`,
      { headers: { 'x-apikey': key }, timeout: 15000 });
    if (key !== flightKey()) return null;         // the key changed while this was on its way
    // A refused key won't start working by itself; anything else is worth another go.
    if (!r.ok) return keep({ error: L.problem(r.status), next: now + (r.status === 401 || r.status === 403 ? 6 * 3600_000 : 15 * 60_000) });
    const f = L.pick(r.json().flights || [], now), info = f && L.info(f);
    return keep({ info, seen: now, next: now + L.wait(info, now) });
  } catch { if (key !== flightKey()) return null; return keep({ error: L.problem(0), next: now + 15 * 60_000 }); }
}

/// The line under a tracked flight: { text, tone }.
export function describe(code) {
  const s = flightStatus(code);
  if (!s) return null;
  if (s.error && !s.info) return { text: s.error, tone: 'warn' };
  if (flightKey()) {
    if (!s.seen) return null;
    if (!s.info) return { text: 'FlightAware has no flight with this number in the next two days', tone: 'dim' };
    const w = L.words(s.info, Date.now()), bad = ['cancelled', 'diverted'].includes(s.info.state);
    const old = s.error ? ` · as of ${L.clock(s.seen, null, Date.now())}` : '';
    return { text: `${w.head} · ${w.detail}${old}`, title: s.error, tone: bad ? 'bad' : L.isLate(s.info) || s.info.state === 'untracked' ? 'warn' : 'ok' };
  }
  if (s.notFound) return { text: 'No signal: not flying, or out of range', tone: 'dim' };
  return s.airborne ? { text: `In the air · ${s.alt.toLocaleString()} ft · ${s.speed} kt`, tone: 'ok' } : { text: 'On the ground', tone: 'warn' };
}

export async function check(code, force = false) {
  if (flightKey()) return checkFlightAware(code, force);
  const cs = callsign(code);
  try {
    const j = await getJSON(`https://api.adsb.lol/v2/callsign/${encodeURIComponent(cs)}`, { timeout: 12000 });
    if (flightKey()) return flightStatus(code);     // a key was added while this was on its way: never mix the feeds
    const ac = (j.ac || [])[0];
    status.set(code.toUpperCase(), ac
      ? { airborne: ac.alt_baro !== 'ground', alt: typeof ac.alt_baro === 'number' ? ac.alt_baro : 0, speed: Math.round(ac.gs || 0), lat: ac.lat, lon: ac.lon, type: ac.t, at: Date.now() }
      : { airborne: false, notFound: true, at: Date.now() });
  } catch { if (flightKey()) return flightStatus(code); status.set(code.toUpperCase(), { error: "Couldn't check", at: Date.now() }); }
  refresh();
  return status.get(code.toUpperCase());
}

export const tracked = () => load('live.items', []).filter((i) => i.kind === 'Flight');
export const pinnedFlight = () => load('flights.pin', '');
export const pinFlight = (code) => { save('flights.pin', code); poll(); };

async function poll() {
  clearTimeout(poll.t);
  const pin = pinnedFlight();
  if (pin && canUse('flightStatus')) await check(pin);
  poll.t = setTimeout(poll, 120_000);
}

export function start() {
  poll();
  provide('flight', 48, () => {
    const pin = pinnedFlight();
    const s = pin && flightStatus(pin);
    if (!s || !canUse('flightStatus')) return null;
    if (s.info) {
      const i = s.info, now = Date.now(), today = Math.abs(i.departs - now) < 6 * 3600_000;
      if (i.state !== 'inAir' && !(today && ['scheduled', 'cancelled', 'diverted'].includes(i.state))) return null;
      const w = L.words(i, now);
      return { icon: '✈', leftText: pin, label: L.short(i), tab: 'live', title: `${pin}: ${w.head}. ${w.detail} (FlightAware)` };
    }
    if (!s.airborne) return null;
    return { icon: '✈', leftText: pin, label: s.alt ? `FL${Math.round(s.alt / 100)}` : 'In the air', tab: 'live', title: `${pin}: ${s.alt} ft, ${s.speed} kt` };
  });
}
