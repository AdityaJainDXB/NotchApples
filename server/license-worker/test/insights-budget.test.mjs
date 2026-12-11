// Run with: node test/insights-budget.test.mjs  (the audit's W-01: unauthenticated telemetry must not use up the daily KV writes)
import assert from 'node:assert/strict';
import { ping, glitch, feedback, DAILY_BUDGET, resetBudgetForTests } from '../src/insights.js';

function fakeEnv() {
  const store = new Map(); let puts = 0;
  return {
    get puts() { return puts; },
    KV: {
      async get(k) { return store.get(k) ?? null; },
      async getWithMetadata(k) { const v = store.get(k); return { value: v ?? null, metadata: v?.metadata ?? null }; },
      async put(k, v, o) { puts++; store.set(k, o?.metadata ? { metadata: o.metadata } : v); },
    },
  };
}
const id = (n) => n.toString(16).padStart(32, '0');
const now = Date.UTC(2026, 11, 11, 12);

resetBudgetForTests();
let env = fakeEnv();
for (let i = 0; i < 1000; i++) assert.deepEqual(await ping(env, { id: id(i + 1), v: '2.2.87', os: 'mac' }, now), { ok: true });
assert.equal(env.puts, DAILY_BUDGET.ping * 2, 'a flood of new ids writes at most the budget (2 writes each), not 2,000');

resetBudgetForTests();
env = fakeEnv();
let refused = 0;
for (let i = 0; i < DAILY_BUDGET.feedback + 5; i++) {
  try { await feedback(env, { id: id(i + 1), v: '2.2.87', os: 'mac', text: 'hello there' }, now); } catch (e) { if (e.status === 429) refused++; else throw e; }
}
assert.equal(refused, 5, 'feedback past the budget is refused');

resetBudgetForTests();
env = fakeEnv();
await glitch(env, { id: id(1), v: '2.2.87', os: 'mac', text: 'it broke' }, now);
assert.ok(env.puts > 0, 'a normal report still goes through');

resetBudgetForTests();
env = fakeEnv();
for (let i = 0; i < DAILY_BUDGET.ping; i++) await ping(env, { id: id(i + 1), v: '2.2.87', os: 'mac' }, now);
const before = env.puts;
await ping(env, { id: id(9999), v: '2.2.87', os: 'mac' }, now + 86_400_000);
assert.ok(env.puts > before, 'the budget starts again the next day');
console.log('insights budget: ok');
