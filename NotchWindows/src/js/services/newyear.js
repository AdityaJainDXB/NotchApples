// The New Year pop-up (the Windows twin of the Mac's NewYearAnimation, same rules): live at midnight if Notch Apple is running,
// otherwise the first time it starts or the PC wakes from 1 to 7 January. Once a year. The drawing is js/newyear/scene.js, shared
// with the Mac app. Nothing is sent or loaded from anywhere.
import { load, save } from '../store.js';
import { invoke, hasTauri } from '../native.js';

export const BOOM = 5.4;   // seconds from the start of the animation to midnight
export const isOn = () => load('newyear.on', true) !== false;
export const setOn = (v) => save('newyear.on', !!v);

/// The year to celebrate now, or null: 1 to 7 January, unless that year was already celebrated.
export function due(now, celebrated) { const y = now.getFullYear(); return now.getMonth() === 0 && now.getDate() <= 7 && !(celebrated >= y) ? y : null; }
/// The next midnight of 1 January and the year it starts.
export function nextMidnight(now) { const year = now.getFullYear() + 1; return { at: new Date(year, 0, 1), year }; }

const name = () => String(load('hello.name', '') || '').trim().slice(0, 24);
let playing = 0;
async function play(year, boomAt = 0, remember = true) {
  playing = Date.now();
  if (remember) save('newyear.celebrated', year);
  await invoke('newyear_show', { year, name: name(), boomAt }).catch(() => {});
}

/// Plays it if this year has not been celebrated yet. True when it is playing, so the normal hello waits its turn.
export function playIfDue() {
  if (!hasTauri || !isOn()) return false;
  if (Date.now() - playing < 18000) return true;
  const year = due(new Date(), Number(load('newyear.celebrated', 0)) || 0);
  if (year) play(year);
  return !!year;
}
/// Settings → Play it now. In the last weeks of a year it shows the coming one.
export function playNow() { const d = new Date(); return play(d.getFullYear() + (d.getMonth() >= 10 ? 1 : 0), 0, false); }

/// Called every 5 seconds: opens the window a few seconds before midnight, and the page makes the burst land on it.
export function tick(now = new Date()) {
  const next = nextMidnight(now), left = next.at - now;
  if (hasTauri && isOn() && left > (BOOM + 0.5) * 1000 && left <= (BOOM + 6.5) * 1000 && Date.now() - playing > 18000) play(next.year, next.at.getTime());
}
