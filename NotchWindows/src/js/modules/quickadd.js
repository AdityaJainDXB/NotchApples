// Quick Add (Pro), from the Mac's QuickAddView: type "Dentist tomorrow 3pm" or
// "remind me to pay rent on the 1st". Reminders become to-dos with a reminder;
// events open in your calendar app (Outlook, Calendar…) as an .ics invitation.
// The parsing is in services/quickaddlogic.js, shared with the To-do tab.

import { el, load, save, dayLabel, fmtTime } from '../store.js';
import { invoke } from '../native.js';
import { toast, segmented } from '../ui.js';
import * as R from '../services/reminders.js';
import { parseQuick, reminderDue, summary, rrule } from '../services/quickaddlogic.js';

/// An .ics invitation the calendar app opens.
function ics({ title, start, minutes = 60, allDay = false, rule = null }) {
  const pad = (n) => String(n).padStart(2, '0');
  const utc = (d) => `${d.getUTCFullYear()}${pad(d.getUTCMonth() + 1)}${pad(d.getUTCDate())}T${pad(d.getUTCHours())}${pad(d.getUTCMinutes())}00Z`;
  const date = (d) => `${d.getFullYear()}${pad(d.getMonth() + 1)}${pad(d.getDate())}`;
  // A repeat is written in local time: in UTC, "every Monday" just after midnight would name Sunday.
  const stamp = rule ? (d) => `${date(d)}T${pad(d.getHours())}${pad(d.getMinutes())}00` : utc;
  const end = new Date(start.getTime() + (allDay ? 864e5 : minutes * 60e3));
  const esc = (s) => s.replace(/([,;\\])/g, '\\$1');
  return ['BEGIN:VCALENDAR', 'VERSION:2.0', 'PRODID:-//Notch apple//Quick Add//EN', 'BEGIN:VEVENT',
    `UID:${Date.now()}-${Math.random().toString(36).slice(2)}@notchapple`, `DTSTAMP:${utc(new Date())}`,
    allDay ? `DTSTART;VALUE=DATE:${date(start)}` : `DTSTART:${stamp(start)}`, allDay ? `DTEND;VALUE=DATE:${date(end)}` : `DTEND:${stamp(end)}`,
    ...(rule ? [`RRULE:${rrule(rule)}`] : []),
    `SUMMARY:${esc(title)}`, 'BEGIN:VALARM', 'TRIGGER:-PT10M', 'ACTION:DISPLAY', `DESCRIPTION:${esc(title)}`, 'END:VALARM', 'END:VEVENT', 'END:VCALENDAR'].join('\r\n');
}

export function render(root) {
  let mode = load('quickadd.mode', 'auto'); // auto | reminder | event
  const input = el('input', { class: 'field', style: 'font-size:15px;min-height:42px', placeholder: 'Dentist tomorrow 3pm · Remind me to pay rent on the 1st' });
  const preview = el('div', { class: 'card col gap-6', style: 'min-height:90px' });
  const recent = el('div', { class: 'col gap-4' });

  const kindOf = (text) => (mode !== 'auto' ? mode : /^\s*(remind|reminder|todo|to-do|to do|buy|call|pay|email|send)\b/i.test(text) ? 'reminder' : 'event');

  function paintPreview() {
    const text = input.value.trim();
    if (!text) { preview.replaceChildren(el('div', { class: 'small dim' }, 'Type what and when. Press Enter to add it.'),
      el('div', { class: 'tiny faint' }, 'Starts with “remind me”, “buy”, “call” or “pay”? It becomes a reminder. Anything else becomes a calendar event.')); return; }
    const w = parseQuick(text);
    // A to-do can't repeat here, so "Auto" sends a repeating one to the calendar.
    const kind = w.rule && mode === 'auto' ? 'event' : kindOf(text);
    if (kind === 'reminder' && w.rule && !w.hasTime) w.date = reminderDue(w.rule, w.date);
    preview.replaceChildren(
      el('div', { class: 'hstack' }, el('span', { style: 'font-size:22px' }, kind === 'reminder' ? '🔔' : '📅'),
        el('div', { class: 'grow' }, el('div', { class: 'title' }, w.text || text),
          el('div', { class: 'small dim' }, w.date ? `${dayLabel(w.date)}${w.hasTime ? ` at ${fmtTime(w.date)}` : kind === 'event' ? ' · all day' : ' at 9:00'}${w.rule ? ` · ${summary(w.rule)}` : ''}` : 'No date: added without one'))),
      el('div', { class: 'tiny faint' }, kind === 'reminder' ? (w.rule ? 'To-do items don’t repeat: only the first is set. Choose Event to repeat it.' : 'Goes to To-do with a reminder.') : 'Opens in your calendar app (Outlook, Calendar…) to save.'));
  }

  async function add() {
    const text = input.value.trim();
    if (!text) return;
    const w = parseQuick(text);
    const title = w.text || text;
    if ((w.rule && mode === 'auto' ? 'event' : kindOf(text)) === 'reminder') {
      if (w.rule && !w.hasTime) w.date = reminderDue(w.rule, w.date);
      R.addTodo(title, { due: w.date ? w.date.getTime() : null, remind: !!w.date });
      toast(w.date ? `Reminder set for ${dayLabel(w.date)} ${fmtTime(w.date)}` : 'Added to To-do');
    } else {
      if (!w.date) return toast('Add a day or time, e.g. “tomorrow 3pm”.', { error: true });
      const file = ics({ title, start: w.date, allDay: !w.hasTime, rule: w.rule });
      try {
        const path = await invoke('save_temp_file', { name: `event-${Date.now()}.ics`, base64: btoa(unescape(encodeURIComponent(file))) });
        await invoke('open_path', { path });
        toast('Opened in your calendar app');
      } catch (e) { toast(`Couldn't open the calendar: ${e.message}`, { error: true }); return; }
    }
    save('quickadd.recent', [{ text, at: Date.now() }, ...load('quickadd.recent', [])].slice(0, 8));
    input.value = ''; paintPreview(); paintRecent();
  }

  function paintRecent() {
    const items = load('quickadd.recent', []);
    recent.replaceChildren(...(items.length ? [el('div', { class: 'section-title' }, 'Recently added')] : []),
      ...items.map((i) => el('div', { class: 'small dim ellipsis' }, `• ${i.text}`)));
  }

  input.addEventListener('input', paintPreview);
  input.addEventListener('keydown', (e) => { if (e.key === 'Enter') add(); });
  root.append(el('div', { class: 'col fill', style: 'max-width:640px;margin:0 auto;width:100%;justify-content:center' },
    el('div', { class: 'hstack' }, el('div', { class: 'title grow' }, '⚡ Quick Add'),
      segmented([{ value: 'auto', label: 'Auto' }, { value: 'reminder', label: 'Reminder' }, { value: 'event', label: 'Event' }], mode, (v) => { mode = v; save('quickadd.mode', v); paintPreview(); })),
    input, preview, recent));
  paintPreview(); paintRecent();
  setTimeout(() => input.focus(), 40);
}
