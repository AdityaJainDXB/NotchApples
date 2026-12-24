// Snippet search. The same cases as NotchAppleTests/SnippetMatchTests.swift.
import assert from 'node:assert/strict';
import { rank, byFolder, stripCursor, secretWarning } from '../src/js/services/snippetvars.js';

assert.equal(rank('sig', 'Signature', 'Kind regards'), 0);
assert.equal(rank('regards', 'Signature', 'Kind regards'), 1);
assert.equal(rank('sgn', 'Signature', 'Kind regards'), 2);
assert.equal(rank('zzz', 'Signature', 'Kind regards'), null);
assert.equal(rank('kgs', 'Signature', 'Kind regards'), null);
assert.equal(stripCursor('Hi {cursor},\nThanks {Cursor}'), 'Hi ,\nThanks ');
assert.ok(secretWarning('password: hunter2'));
assert.ok(secretWarning('card 4111 1111 1111 1111'));
assert.equal(secretWarning('order 4111 1111 1111 1112'), null);
assert.ok(secretWarning('sk-proj4abcdefghijklmnop'));
assert.equal(secretWarning('see skills-for-the-new-year'), null);
assert.equal(secretWarning('Call me on +971 50 123 4567'), null);
assert.deepEqual(byFolder([{ title: 'a', folder: 'work' }, { title: 'b' }, { title: 'c', folder: 'Home' }, { title: 'd', folder: 'work' }]).map(([name, inside]) => [name, inside.map((s) => s.title).join('')]),
  [['', 'b'], ['Home', 'c'], ['work', 'ad']]);
console.log('snippet search: ok');
