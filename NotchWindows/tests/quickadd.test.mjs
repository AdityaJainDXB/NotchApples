// Quick Add repeats. The same cases as NotchAppleTests/QuickAddLogicTests.swift.
import assert from 'node:assert/strict';
import { repetition, firstOf, reminderDue, nextWeekday, summary, rrule, timeZone, clockIn, momentIn, shiftRule, parseQuick } from '../src/js/services/quickaddlogic.js';

const now = new Date(2026, 11, 22, 11, 0); // Tuesday 22 December 2026, 11:00
const at = (y, m, d, h = 0, min = 0) => new Date(y, m - 1, d, h, min);
const rule = (text) => repetition(text).rule;

assert.equal(repetition('Daily standup tomorrow'), null);
assert.equal(repetition('Lunch with everyone friday'), null);
assert.equal(repetition('Gym every monday 7am').rest, 'Gym 7am');
assert.equal(repetition('Call every 2nd tuesday 4pm').rest, 'Call 4pm');
assert.equal(summary(rule('Call every 2nd tuesday')), 'Repeats monthly on the second Tuesday');
assert.equal(summary(rule('Rent review every last friday of the month')), 'Repeats monthly on the last Friday');
assert.equal(summary(rule('Bins every other thursday')), 'Repeats every other Thursday');
assert.equal(summary(rule('Standup every weekday')), 'Repeats every weekday');
assert.equal(summary(rule('Water plants every 3 days')), 'Repeats every 3 days');
assert.equal(summary(rule('Review every other week')), 'Repeats every other week');
assert.equal(rrule(rule('x every 2nd tuesday')), 'FREQ=MONTHLY;BYDAY=2TU');
assert.equal(rrule(rule('x every other thu')), 'FREQ=WEEKLY;INTERVAL=2;BYDAY=TH');
assert.equal(rrule(rule('x every weekday')), 'FREQ=WEEKLY;BYDAY=MO,TU,WE,TH,FR');

assert.deepEqual(firstOf(rule('every monday'), at(2026, 12, 22, 7), true, now), at(2026, 12, 28, 7));
assert.deepEqual(firstOf(rule('every day'), at(2026, 12, 22, 9), true, now), at(2026, 12, 23, 9), '9am has passed today');
assert.deepEqual(firstOf(rule('every day'), at(2026, 12, 22, 16), true, now), at(2026, 12, 22, 16));
assert.deepEqual(firstOf(rule('every 2nd tuesday'), null, false, now), at(2027, 1, 12));
assert.deepEqual(firstOf(rule('every last friday'), null, false, now), at(2026, 12, 25));
assert.deepEqual(firstOf(rule('every month'), at(2027, 1, 1), false, now), at(2027, 1, 1));
assert.equal(repetition('Gym every monday and wednesday 7am').rest, 'Gym 7am');
assert.equal(summary(rule('Gym every wed, mon & fri')), 'Repeats every Monday, Wednesday and Friday');
assert.equal(rrule(rule('x every tue and thu')), 'FREQ=WEEKLY;BYDAY=TU,TH');
assert.equal(repetition('Roast every sunday, sunscreen after').rest, 'Roast , sunscreen after');

// A repeating to-do with no time is never due in the past.
assert.deepEqual(reminderDue(rule('every 3 days'), at(2026, 12, 22), now), at(2026, 12, 23, 9));
assert.deepEqual(reminderDue(rule('every thursday'), at(2026, 12, 24), now), at(2026, 12, 24, 9));

// "next friday" matches the Mac: next week's, but the coming Saturday or Sunday.
const tue = at(2026, 12, 22);
assert.deepEqual([1, 2, 3, 4, 5, 6, 0].map((d) => nextWeekday(d, tue, true).getDate()), [28, 29, 30, 31, 1, 26, 27]);
assert.deepEqual(nextWeekday(5, tue, false), at(2026, 12, 25));

// Times in a named zone. The checks are on the moment, so they hold wherever the test runs.
assert.equal(timeZone('Call Sam tomorrow 3pm EST').rest, 'Call Sam tomorrow 3pm');
assert.equal(timeZone('Standup 15:30 (CET)').zone, 'Europe/Paris');
for (const no of ['Call me at 3pm', '3pm et al', 'Meet Pat', 'EST meeting 3pm']) assert.equal(timeZone(no), null);
assert.equal(momentIn('America/New_York', at(2026, 12, 25, 15)).toISOString(), '2026-12-25T20:00:00.000Z');
assert.equal(momentIn('America/New_York', at(2026, 7, 1, 15)).toISOString(), '2026-07-01T19:00:00.000Z');
assert.equal(momentIn('Asia/Kolkata', at(2026, 12, 25, 9)).toISOString(), '2026-12-25T03:30:00.000Z');
assert.deepEqual(clockIn('Asia/Tokyo', new Date('2026-12-25T20:00:00Z')), at(2026, 12, 26, 5));
assert.deepEqual(shiftRule(rule('every monday'), at(2026, 12, 28, 21), at(2026, 12, 29, 6)).weekdays, [3]);
assert.deepEqual(shiftRule(rule('every sunday'), at(2026, 12, 27, 5), at(2026, 12, 26, 20)).weekdays, [7]);
assert.equal(shiftRule(rule('every 2nd tuesday'), at(2026, 12, 8, 21), at(2026, 12, 9, 6)), null);

// The whole line, typed at noon on Thursday 24 December 2026.
const noon = at(2026, 12, 24, 12);
const read = (text) => { const w = parseQuick(text, noon); return [w.text, w.date]; };
assert.deepEqual(read('Dentist tomorrow 3pm'), ['Dentist', at(2026, 12, 25, 15)]);
assert.deepEqual(read('Lunch friday 1pm'), ['Lunch', at(2026, 12, 25, 13)]);
assert.deepEqual(read('Room 12 tomorrow 4pm'), ['Room 12', at(2026, 12, 25, 16)]);
assert.deepEqual(read('Meet 5 people at 6pm'), ['Meet 5 people', at(2026, 12, 24, 18)]);
assert.deepEqual(read('Party 12 March'), ['Party', at(2027, 3, 12, 9)]);
assert.deepEqual(read('Trip March 3rd 2028'), ['Trip', at(2028, 3, 3, 9)]);
assert.equal(parseQuick('Call Sam tomorrow 3pm EST', noon).text, 'Call Sam');
console.log('quickadd: ok');
