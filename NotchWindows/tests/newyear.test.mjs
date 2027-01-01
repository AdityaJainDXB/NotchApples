import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
const mem = new Map();
globalThis.window = globalThis;
globalThis.localStorage = { getItem: (k) => (mem.has(k) ? mem.get(k) : null), setItem: (k, v) => mem.set(k, String(v)), removeItem: (k) => mem.delete(k) };
globalThis.document = { addEventListener() {}, querySelector: () => null, documentElement: { style: {}, dataset: {} } };
const N = await import('../src/js/services/newyear.js');
const read = (p) => fs.readFileSync(new URL(p, import.meta.url), 'utf8');

test('plays once, in the first week of January', () => {
  assert.equal(N.due(new Date(2027, 0, 1, 0), 0), 2027);
  assert.equal(N.due(new Date(2027, 0, 7, 23), 2026), 2027);
  assert.equal(N.due(new Date(2027, 0, 1), 2027), null);
  assert.equal(N.due(new Date(2027, 0, 8, 0), 0), null);
  assert.equal(N.due(new Date(2026, 11, 31, 23), 0), null);
});

test('midnight is the next 1 January', () => {
  const n = N.nextMidnight(new Date(2026, 11, 31, 23)); assert.equal(n.year, 2027); assert.equal(n.at - new Date(2026, 11, 31, 23), 3600000);
  assert.equal(N.nextMidnight(new Date(2027, 0, 1)).year, 2028);
});

test('the scene, the Mac and Windows agree on when the burst is', () => {
  const scene = read('../src/js/newyear/scene.js'), swift = read('../../NotchApple/Core/NewYearLogic.swift');
  assert.equal(Number(scene.match(/BOOM = ([\d.]+)/)[1]), N.BOOM);
  assert.equal(Number(swift.match(/boom: TimeInterval = ([\d.]+)/)[1]), N.BOOM);
  assert.equal(Number(swift.match(/length: TimeInterval = ([\d.]+)/)[1]), Number(scene.match(/LENGTH = ([\d.]+)/)[1]));
});

test('the page loads nothing from the internet and has no inline script (the app forbids both)', () => {
  const html = read('../src/js/newyear/play.html');
  assert.ok(!/https?:/.test(html + read('../src/js/newyear/play.js') + read('../src/js/newyear/scene.js')));
  assert.ok(!/<script(?![^>]*src=)/.test(html));
});
