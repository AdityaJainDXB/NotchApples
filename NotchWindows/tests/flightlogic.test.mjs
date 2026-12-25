// Flight status from a FlightAware key. Same cases as the Mac's FlightLogicTests.swift.
import test from 'node:test';
import assert from 'node:assert/strict';
import { loadModule } from './load.mjs';

const F = await loadModule('services/flightlogic.js');
const now = Date.parse('2026-12-25T10:00:00Z');
const dubai = { code_iata: 'DXB', timezone: 'Asia/Dubai' }, london = { code_iata: 'LHR', timezone: 'Europe/London' };
const flight = (day, more = {}) => ({
  scheduled_out: `2026-12-${day}T10:30:00Z`, scheduled_in: `2026-12-${day}T17:45:00Z`, cancelled: false, diverted: false,
  status: 'Scheduled', departure_delay: 0, arrival_delay: 0, origin: dubai, destination: london, ...more,
});
const flown = (day, out, back) => flight(day, { actual_out: `2026-12-${day}T${out}:00Z`, actual_in: back && `2026-12-${day}T${back}:00Z` });
const say = (f) => { const w = F.words(F.info(f), now); return `${w.head} | ${w.detail}`; };

test('picks the flight that matters today', () => {
  const today = flight(25), tomorrow = flight(26), yesterday = flown(24, '10:30', '17:40');
  assert.equal(F.pick([tomorrow, today, yesterday], now), today);
  const flying = flown(25, '07:00');
  assert.equal(F.pick([tomorrow, flying, yesterday], now), flying);
  const justLanded = flown(25, '02:00', '09:10');
  assert.equal(F.pick([tomorrow, justLanded, yesterday], now), justLanded);
  assert.equal(F.pick([tomorrow, flown(25, '01:00', '07:00')], now), tomorrow);
  assert.equal(F.pick([yesterday], now), yesterday);
  assert.equal(F.pick([], now), null);
});

test('a flight that never reported landing is not still in the air days later', () => {
  const lost = flown(22, '10:30'), next = flight(26);
  assert.equal(F.pick([next, lost], now), next);
});

test('says on time or late, the gate and the airport\'s own time', () => {
  assert.equal(say(flight(25, { gate_origin: 'B12', terminal_origin: '3' })), 'On time | Terminal 3, Gate B12 · leaves 14:30');
  assert.equal(say(flight(25, { departure_delay: 2100, estimated_out: '2026-12-25T11:05:00Z', gate_origin: 'B12' })), 'Late 35 min | Gate B12 · leaves 15:05');
  assert.equal(say(flight(25, { departure_delay: 840 })), 'On time | Gate not announced · leaves 14:30');
  assert.equal(say(flight(27)), 'On time | Gate not announced · leaves Sun 14:30');
});

test('in the air and landed show the arrival end', () => {
  const up = { ...flown(25, '07:00'), arrival_delay: 1200, estimated_in: '2026-12-25T18:05:00Z', gate_origin: 'B12', gate_destination: 'C61' };
  assert.equal(say(up), 'In the air, late 20 min | lands 18:05 · Gate C61');
  assert.equal(say({ ...flown(25, '02:00', '09:10'), terminal_destination: '5' }), 'Landed | at 09:10 · Terminal 5');
});

test('cancelled only when the status says so', () => {
  assert.equal(say(flight(25, { cancelled: true, status: 'Cancelled' })), 'Cancelled | DXB to LHR · was due to leave 14:30');
  assert.equal(F.info(flight(25, { cancelled: true, status: 'Result Unknown' })).state, 'untracked');
  assert.equal(F.info(flight(25, { diverted: true })).state, 'diverted');
});

test('missing fields do not break it', () => {
  assert.equal(say({ scheduled_off: '2026-12-25T12:00:00Z', origin: { timezone: 'UTC' }, destination: null, departure_delay: null }), 'On time | Gate not announced · leaves 12:00');
});

test('looks often near departure and rarely otherwise', () => {
  const minutes = (f) => F.wait(f && F.info(f), now) / 60000;
  assert.equal(minutes(flight(25)), 15);
  assert.equal(minutes(flight(26)), 360);
  assert.equal(minutes(flight(25, { scheduled_out: '2026-12-25T18:00:00Z' })), 60);
  assert.equal(minutes(flown(25, '07:00')), 30);
  assert.equal(minutes(flown(25, '02:00', '09:10')), 360);
  assert.equal(minutes(null), 360);
  assert.ok(F.DAILY_LOOKUPS * 31 * 0.005 < 5);
});

test('the pill says what is wrong, otherwise the gate', () => {
  const short = (f) => F.short(F.info(f));
  assert.equal(short(flight(25, { gate_origin: 'B12' })), 'Gate B12');
  assert.equal(short(flight(25, { gate_origin: 'B12', departure_delay: 1800 })), 'Late 30 min');
  assert.equal(short(flight(25, { cancelled: true, status: 'Cancelled' })), 'Cancelled');
  assert.equal(short(flight(25)), 'On time');
});

test('says what went wrong', () => {
  assert.match(F.problem(401), /key/);
  assert.match(F.problem(429), /limit/);
  assert.match(F.problem(500), /Couldn't check/);
});
