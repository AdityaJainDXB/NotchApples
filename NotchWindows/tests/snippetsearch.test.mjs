// Snippet search. The same cases as NotchAppleTests/SnippetMatchTests.swift.
import assert from 'node:assert/strict';
import { rank, byFolder, stripCursor, place, secretWarning } from '../src/js/services/snippetvars.js';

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

// {cursor} says how far to step back after the paste.
assert.deepEqual(place('Hi {cursor}, thanks', {}), { text: 'Hi , thanks', back: 8 });
assert.deepEqual(place('No mark', {}), { text: 'No mark', back: 0 });
assert.deepEqual(place('{cursor}{date}{CURSOR}', { date: '1 May' }), { text: '1 May', back: 5 });
assert.equal(place('{cursor}👩‍👩‍👧é\r\n', {}).back, 3, 'an emoji, an accented letter and a line break are one step each');
assert.deepEqual(place('{clipboard}', { clipboard: 'a {cursor} b' }), { text: 'a {cursor} b', back: 0 }, 'copied text is left alone');
