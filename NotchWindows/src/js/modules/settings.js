// Settings.
import { el, load, save } from '../store.js';
import * as DW from '../services/desktopwidgets.js';
import { invoke, openUrl } from '../native.js';
import { THEMES, applyTheme, currentThemeId, customTheme, saveCustom } from '../themes.js';
import { MODULES } from '../modules.js';
import { pref, setPref, SHORTCUT_NAMES, DEFAULTS } from '../prefs.js';
import { canUse, FEATURES, tierLabel } from '../features.js';
import { tier, TIERS, maskedCode, deactivate, hasSignedKey } from '../license.js';
import { isEnabled, setEnabled, tabOrder, setTabOrder, appInfo, registerShortcuts, show } from '../app.js';
import { setting, toggle, select, segmented, toast, confirm, button, prompt, markdown } from '../ui.js';
import { icon } from '../icons.js';
import { keyField, BUY_URL, badge } from './activation.js';
import { securityCard } from './security.js';
import { buildIndex, search, searchFeatures, fold } from './settingssearch.js';
import * as Report from './reportlogic.js';

export const PANES = { General, Updates, Appearance, Tabs, Shortcuts, AI, Calendar, Weather, Clipboard, Security, Rules, Automations, Access, Report: ReportPane, About };
const NAV = { General: ['settings', '#8e8e93'], Updates: ['share', '#30d158'], Appearance: ['appearance', '#bf5af2'], Tabs: ['home', '#5e5ce6'], Shortcuts: ['shortcuts', '#64d2ff'], AI: ['ai', '#ff9f0a'],
  Calendar: ['calendar', '#ff453a'], Weather: ['weather', '#32ade6'], Clipboard: ['clipboard', '#ffd60a'], Security: ['security', '#ff6b6b'], Rules: ['rules', '#30d158'],
  Automations: ['automations', '#bf5af2'], Access: ['access', '#0a84ff'], Report: ['about', '#ff453a'], About: ['about', '#5e5ce6'] };
const ICONS_UPDATES = 1;
const ICONS = { Report: '🐞', General: '⚙', Appearance: '🎨', Tabs: '🗂', Shortcuts: '⌨', AI: '✨', Calendar: '📅', Weather: '⛅', Clipboard: '📋', Security: '🔒', Rules: '🧭', Automations: '🤖', Access: '🔑', About: 'ℹ' };

/// Keys that hold a secret or an allowance (a licence, an AI key, a token, the clipboard-link code, the Humanizer word count): never in a backup, never restored from one.
const SECRET_KEY = /^(ai\.key\.|license\.|entitle\.|humanizer\.usage$|clipsync\.code$)|\.(token|pass|password|secret)$/;
/// Keys that decide where stored secrets are sent: a restored file may not change them.
const PROTECTED_KEY = /^(smarthome\.(url|token)|ai\.(base|url|endpoint)|bambu\.on$)/;
/// A stored value as a backup may carry it: the printers' access codes are left out.
function scrub(k, v) {
  if (k !== 'bambu.printers') return v;
  try { return JSON.stringify(JSON.parse(v).map(({ accessCode, ...rest }) => rest)); } catch { return null; }
}

/// Every setting row of every pane, read once off a pane drawn out of sight (a pane that can't draw just has no rows).
let rowIndex = null;
function settingsIndex() {
  if (rowIndex) return rowIndex;
  const rows = {};
  for (const n of Object.keys(PANES)) {
    try {
      const holder = el('div', {}, ...[].concat(PANES[n](() => {}, {})));
      rows[n] = [...holder.querySelectorAll('.setting')].map((r) => ({ name: r.querySelector('.name')?.textContent || '', desc: r.querySelector('.desc')?.textContent || '' }));
    } catch { rows[n] = []; }
  }
  return (rowIndex = buildIndex(rows));
}

export function render(root, opts = {}) {
  let current = opts.pane || load('settings.pane', 'General');
  if (!PANES[current]) current = 'General';
  let query = '';
  let found = [];
  let features = [];
  let flashFeature = null;
  const list = el('div', { class: 'col gap-4' });
  const body = el('div', { class: 'scroll', style: 'flex:1;padding-right:6px' });
  const box = el('input', { class: 'field settings-search', type: 'text', autocomplete: 'off', spellcheck: 'false', placeholder: 'Search settings', 'aria-label': 'Search settings' });
  const nav = el('div', { class: 'col gap-4 scroll', style: 'flex:0 0 172px;padding-right:8px;border-right:1px solid var(--border)' }, box, list);
  const open = (n) => { current = n; save('settings.pane', n); paint(); };
  /// A feature match opens Tabs with that feature's row highlighted, like the Mac opening Modules with it isolated.
  const openFeature = (m) => { flashFeature = m.id; open('Tabs'); };
  box.addEventListener('input', () => { query = box.value; found = search(settingsIndex(), query, Object.keys(PANES)); features = searchFeatures(MODULES, query); flashFeature = null; paint(); });
  box.addEventListener('keydown', (e) => {
    // As on the Mac, a feature match comes first: "games" opens the Games feature, then the first pane that matches.
    if (e.key === 'Enter') { if (features[0]) openFeature(features[0]); else if (found[0]) open(found[0].pane); }
    if (e.key === 'Escape' && query) { box.value = ''; query = ''; found = []; features = []; flashFeature = null; paint(); e.stopPropagation(); }
  });
  /// After a pane opens from a search, bring its first matching row into view and flash it.
  function markMatches() {
    const words = fold(query).split(/\s+/).filter(Boolean);
    if (!words.length) return;
    let first = null;
    for (const r of body.querySelectorAll('.setting')) {
      const t = fold(r.textContent);
      if (words.every((w) => t.includes(w))) { r.classList.add('search-hit'); first = first || r; }
    }
    first?.scrollIntoView({ block: 'center' });
  }
  function markFeature() {
    if (!flashFeature) return;
    const row = body.querySelector(`[data-module="${flashFeature}"]`);
    if (row) { row.classList.add('search-hit'); row.scrollIntoView({ block: 'center' }); }
    flashFeature = null;
  }
  function paint() {
    const shown = query ? found.map((f) => f.pane) : Object.keys(PANES);
    const rows = shown.map((n) => {
      const hit = query ? found.find((f) => f.pane === n) : null;
      const sub = hit && hit.rows[0] ? hit.rows[0].name + (hit.rows.length > 1 ? ` +${hit.rows.length - 1}` : '') : '';
      return el('div', { class: `navrow ${n === current ? 'selected' : ''}`, onclick: () => open(n) },
        el('span', { class: 'tile-ico', style: `background:${NAV[n][1]}` }, icon(NAV[n][0], 17)),
        el('span', { class: 'main' }, n, sub ? el('span', { class: 'tiny dim', style: 'display:block;font-weight:400' }, sub) : null));
    });
    const featureRows = query ? features.slice(0, 6).map((m) => el('div', { class: 'navrow', onclick: () => openFeature(m) },
      el('span', { class: 'tile-ico', style: 'background:#5e5ce6;font-size:13px' }, m.icon),
      el('span', { class: 'main' }, m.name, el('span', { class: 'tiny dim', style: 'display:block;font-weight:400' }, 'Feature')))) : [];
    list.replaceChildren(...(query && !rows.length && !featureRows.length ? [el('div', { class: 'tiny dim', style: 'padding:6px 8px' }, 'No settings match that.')] : [...featureRows, ...rows]));
    body.replaceChildren(el('div', { class: 'col' }, ...[].concat(PANES[current](paint, opts))));
    opts = {};
    markMatches();
    markFeature();
  }
  root.append(el('div', { class: 'row fill' }, nav, body));
  paint();
}
function claudeCard() {
  const C = () => import('../services/claudecode.js');
  return card('Claude Code',
    setting('Status dot', 'A green dot for 4 seconds when a Claude Code task finishes; yellow when it needs your input or approval. Shows on the pill and in the open notch.',
      toggle(load('claudecode.on', true), (v) => save('claudecode.on', v))),
    setting('Add to Claude Code', 'Copies two hooks. Paste them into %USERPROFILE%\\.claude\\settings.json (merge with any "hooks" already there).', el('div', { class: 'hstack' },
      button('Copy hooks', async () => { const c = await C(); await navigator.clipboard.writeText(c.hooksJSON()); toast('Hooks copied'); }, { kind: 'quiet', small: true }),
      button('Open file', async () => { const info = await appInfo; const home = (info.data_dir || '').replace(/\\AppData\\.*$/, ''); invoke('open_path', { path: `${home}\\.claude\\settings.json` }).catch(() => toast('Claude Code settings not found yet. Run Claude Code once first.', { error: true })); }, { kind: 'quiet', small: true }))),
    setting('Try it', 'See what each dot looks like.', el('div', { class: 'hstack' },
      button('Green', async () => (await C()).show('green'), { kind: 'quiet', small: true }),
      button('Yellow', async () => (await C()).show('yellow'), { kind: 'quiet', small: true }))));
}
const card = (title, ...rows) => el('div', { class: 'card col', style: 'gap:0' }, title ? el('div', { class: 'section-title', style: 'margin-bottom:4px' }, title) : null, ...rows);
// Brightness gauge: only offered a switch that works on this PC (laptop screens); says so when it can't.
function brightnessToggle() {
  const t = toggle(load('hud.brightness', false), async (on) => {
    const hud = await import('../services/hud.js');
    if (on && !(await hud.brightnessAvailable())) {
      hud.setBrightnessGauge(false); t.querySelector('input').checked = false;
      return toast('This screen’s brightness can’t be read here (it works on laptop screens).', { error: true });
    }
    hud.setBrightnessGauge(on);
  });
  return t;
}
// Notification peek: experimental; turns itself back off with a reason if this PC's notification list can't be read.
function notificationToggle() {
  const t = toggle(load('notif.peek', false), async (on) => {
    const N = await import('../services/winnotifs.js');
    const st = await N.setEnabled(on);
    if (on && st.available === false) { t.querySelector('input').checked = false; toast(st.reason || 'Notification peek can’t read notifications on this PC.', { error: true }); }
    else if (on) toast('Notification peek is on. New notifications will show beside the pill.');
  });
  return t;
}
const prefToggle = (key, gate) => toggle(pref(key), (v) => { if (gate && !canUse(gate)) { toast(`${FEATURES[gate].title} is part of ${tierLabel(FEATURES[gate].tier)}.`); return; } setPref(key, v); });

function helloCard() {
  const G = () => import('../services/greeting.js');
  const nameBox = el('input', { class: 'field', placeholder: 'Your name', maxlength: 24, style: 'width:160px' });
  const pick = el('div'), livery = el('div');
  G().then((g) => {
    nameBox.value = g.name();
    nameBox.addEventListener('change', () => g.setName(nameBox.value));
    pick.append(select(g.CHARACTERS.map((c) => ({ value: c.id, label: `${c.name}: ${c.how}` })), g.character(), (v) => g.setCharacter(v)));
    livery.append(select([{ value: '', label: 'Notch Apple purple' }, ...g.TEAMS.slice(1).map((t) => ({ value: t[0], label: t[1] }))], g.team(), (v) => g.setTeam(v)));
  });
  return card('Hello from the notch',
    setting('Say hello when I open my PC', 'When Notch Apple starts and when this PC wakes up, the notch opens and says hello with your name. Turn this off for no greetings at all. Nothing is sent anywhere.',
      toggle(load('hello.on', true) !== false, (v) => G().then((g) => g.setOn(v)))),
    setting('Your name', 'Shown under the hello. Stays on this PC.', nameBox),
    setting('Greeting', 'Written by hand like the Mac, or a character that moves across the notch.', pick),
    setting('F1 car livery', 'For the F1 greetings: paint the car in your favourite team\u2019s colours (Ferrari red, Mercedes teal and so on).', livery),
    el('div', { class: 'hstack', style: 'padding-top:6px' }, button('Play it now', () => G().then((g) => { g.setName(nameBox.value); g.show(true); }))));
}

function newYearCard() {
  const N = () => import('../services/newyear.js');
  return card('New Year',
    setting('Celebrate the New Year', 'Gold drips out of the notch, counts down 3, 2, 1, and bursts into fireworks and the new year, over the whole screen for 15 seconds. It plays at midnight if Notch Apple is open, otherwise the first time you open your PC in the first week of January, once a year. Your clicks go through it.',
      toggle(load('newyear.on', true) !== false, (v) => N().then((n) => n.setOn(v)))),
    el('div', { class: 'hstack', style: 'padding-top:6px' }, button('Play it now', () => N().then((n) => n.playNow()))));
}

function General(repaint, opts) {
  const auto = toggle(false, (v) => invoke('set_autostart', { on: v }).catch((e) => toast(e.message, { error: true })));
  invoke('get_autostart').then((on) => { auto.querySelector('input').checked = on; });
  const sizeSel = segmented([{ value: 'compact', label: 'Small' }, { value: 'standard', label: 'Standard' }, { value: 'large', label: 'Large' }], pref('ui.size'), (v) => { if (v !== 'standard' && !canUse('notchResize')) { toast('Notch size is part of Pro.'); sizeSel.setValue('standard'); return; } setPref('ui.size', v); });
  return [
    card('Startup',
      setting('Start with Windows', 'Notch Apple opens quietly when you sign in.', auto),
      el('div', { class: 'tiny dim', style: 'padding-top:6px' }, 'Updates now have their own section.')),
    helloCard(),
    newYearCard(),
    card('The notch',
      setting('Position', 'Where the pill sits on the top edge.', segmented([{ value: 'left', label: 'Left' }, { value: 'center', label: 'Centre' }, { value: 'right', label: 'Right' }], pref('ui.position'), (v) => setPref('ui.position', v))),
      setting('Size', canUse('notchResize') ? '' : 'Small and Large are part of Pro.', sizeSel),
      setting('Open when the mouse rests on the pill', '', prefToggle('ui.hoverOpen')),
      setting('Open by pushing the mouse to the top edge', 'Pro', prefToggle('ui.edgeTrigger', 'edgeTrigger')),
      setting('Close when I click somewhere else', '', prefToggle('ui.closeOnBlur')),
      setting('Hide over fullscreen videos and games', '', prefToggle('ui.hideFullscreen')),
      setting('Show the time on the pill', '', prefToggle('ui.showClock'))),
    card('On the pill',
      setting('Show how many to-dos are due', 'A small “3 due” on the pill for to-dos due today or overdue.', toggle(load('todo.pill', true), (v) => save('todo.pill', v))),
      setting('Low battery warning', 'A warning on the pill, and a notification, at 20% and 10% when you are not charging.', toggle(load('hud.battery', true), (v) => save('hud.battery', v))),
      setting('Remind me to unplug', 'At the charge level you choose, to be gentler on the battery.', el('div', { class: 'hstack' }, select([50, 60, 70, 75, 80, 85, 90, 95, 100].map((n) => ({ value: n, label: `at ${n}%` })), load('watch.batteryLimit', 80), (v) => save('watch.batteryLimit', Number(v)), { cls: 'auto' }), toggle(load('watch.batteryCare', false), (v) => save('watch.batteryCare', v)))),
      setting('Warn when disk space is low', 'A notice and a note on the pill.', el('div', { class: 'hstack' }, select([5, 10, 20, 50].map((n) => ({ value: n, label: `under ${n} GB` })), load('watch.diskGB', 10), (v) => save('watch.diskGB', Number(v)), { cls: 'auto' }), toggle(load('watch.diskLow', false), (v) => save('watch.diskLow', v)))),
      setting('Tell me when the internet drops', 'Fetches a tiny Cloudflare page every 20 seconds to check you’re online and how fast it answers. Nothing else is sent.', toggle(load('watch.internet', false), (v) => save('watch.internet', v))),
      setting('Brightness gauge', 'Shows the screen brightness on the pill for a moment when it changes (laptop screens). Off by default because Windows shows its own pop-up.', brightnessToggle()),
      setting('Show notifications on the pill (experimental)', 'Flashes the newest Windows notification beside the pill. It reads Windows’ own notification list on this PC, read-only; nothing is stored or sent. Windows has no official way to do this, so it may not work on every PC.', notificationToggle()),
      setting('Volume gauge', 'Shows the volume on the pill for a moment when it changes. Off by default because Windows shows its own volume pop-up.', toggle(load('hud.volume', false), (v) => save('hud.volume', v)))),
    claudeCard(),
    card('Feedback and numbers',
      setting('Tell the developers what you think', 'An idea, a problem or praise. It is sent only when you press Send.', button('Open…', () => import('../services/insights.js').then((m) => m.ask()), { kind: 'quiet', small: true })),
      setting('Count this PC in the user numbers (anonymous)', 'Sends a random id made on this PC, the app version, the Windows version and your plan, about once a day. No name, email, licence or address. Nothing is sent while this is off; the feedback card appears about every three to four weeks and Not now skips it.',
        toggle(load('insights.choice', '') === 'yes', (v) => import('../services/insights.js').then((m) => m.setSharing(v))))),
    card('Your data',
      setting('Back up your setup', 'Tabs, settings, notes, to-dos, snippets… (not keys).', button('Export…', async () => {
        const data = {}; for (let i = 0; i < localStorage.length; i++) { const k = localStorage.key(i); if (SECRET_KEY.test(k)) continue; const v = scrub(k, localStorage.getItem(k)); if (v != null) data[k] = v; }
        const p = await invoke('save_file_as', { name: `NotchApple-backup-${new Date().toISOString().slice(0, 10)}.json`, base64: btoa(unescape(encodeURIComponent(JSON.stringify(data)))) });
        if (p) toast('Backup saved');
      }, { kind: 'quiet', small: true })),
      setting('Restore a backup', '', button('Import…', async () => {
        const p = await invoke('pick_file'); if (!p) return;
        try { const f = await invoke('read_file_base64', { path: p }); const data = JSON.parse(decodeURIComponent(escape(atob(f.data))));
          if (!(await confirm('Restore this backup?', { ok: 'Restore', detail: 'Your current settings, notes and to-dos are replaced.' }))) return;
          // A backup file can come from anyone: keys that hold secrets or decide where they are sent are never taken from it.
          for (const [k, v] of Object.entries(data)) { if (typeof v !== 'string' || v.length > 2_000_000 || !/^[A-Za-z0-9._:-]{1,80}$/.test(k) || SECRET_KEY.test(k) || PROTECTED_KEY.test(k)) continue; const clean = scrub(k, v); if (clean != null) localStorage.setItem(k, clean); } location.reload(); } catch (e) { toast(`That isn't a Notch Apple backup (${e.message}).`, { error: true }); }
      }, { kind: 'quiet', small: true })),
      setting('Reset everything', 'Back to a fresh install (your key stays).', button('Reset…', async () => {
        if (!(await confirm('Reset Notch Apple?', { ok: 'Reset', danger: true, detail: 'Removes all settings, notes, to-dos, clipboard history and snippets on this PC.' }))) return;
        const keep = {}; for (let i = 0; i < localStorage.length; i++) { const k = localStorage.key(i); if (/^license\./.test(k)) keep[k] = localStorage.getItem(k); }
        localStorage.clear(); for (const [k, v] of Object.entries(keep)) localStorage.setItem(k, v); location.reload();
      }, { kind: 'danger', small: true }))),
  ];
}

function Updates() {
  const status = el('div', { class: 'small dim' }, '');
  const notes = el('div', { class: 'md small', style: 'max-height:150px;overflow:auto' });
  const actions = el('div', { class: 'hstack' });
  const version = el('b', {}, '…');
  appInfo.then((i) => { version.textContent = i.version; }).catch(() => {});
  const check = async () => {
    status.textContent = 'Checking…'; notes.replaceChildren(); actions.replaceChildren(checkBtn);
    const U = await import('../services/updates.js'); const s = await U.check();
    if (s.error) { status.textContent = `Couldn’t check: ${s.error}`; return; }
    if (!s.available) { status.textContent = 'You have the latest version.'; return; }
    status.textContent = `Version ${s.available.version} is ready.`;
    notes.replaceChildren(markdown(s.available.notes || '', { onLink: (u) => invoke('open_browser', { url: u }) }));
    actions.replaceChildren(button('Install and restart', async () => {
      status.textContent = 'Downloading and checking the update…';
      try { await U.install(); status.textContent = 'Installing… Notch Apple will restart.'; } catch (e) { status.textContent = e.message; }
    }), checkBtn);
  };
  const checkBtn = button('Check now', check, { kind: 'quiet' });
  actions.append(checkBtn);
  setTimeout(check, 50);
  // The last update did not install: say what happened and offer the two ways to finish it by hand.
  const failed = el('div', { class: 'col', style: 'gap:6px;margin-bottom:8px' });
  import('../services/updates.js').then((U) => U.checkAttempt()).then((a) => {
    if (!a || a.ok) return;
    failed.replaceChildren(
      el('div', { style: 'font-weight:700;color:#ffb347' }, `The update to ${a.to} didn’t install`),
      el('div', { class: 'small dim' }, 'The automatic update did not finish, so you are still on this version. You can run the installer yourself (it opens its own window), or download it again.'),
      el('div', { class: 'hstack', style: 'gap:8px' },
        a.installer_saved ? button('Run the installer', () => invoke('update_run_installer').catch((e) => toast(e.message || String(e), { error: true }))) : null,
        button('Open the download page', () => invoke('open_browser', { url: 'https://github.com/AdityaJainDXB/NotchApples/releases?q=win-v' }), { kind: 'quiet' })),
      a.log ? el('pre', { class: 'tiny faint', style: 'white-space:pre-wrap;margin:0;max-height:110px;overflow:auto', title: 'What the update helper wrote to %TEMP%\\NotchApple-Update.log' }, a.log) : null);
  }).catch(() => {});
  return [card('Software update',
    failed,
    el('div', { class: 'hstack' }, el('div', { class: 'grow' }, el('div', {}, 'Notch Apple for Windows ', version), status), actions),
    notes,
    setting('Check for updates automatically', 'Checked at startup and every six hours; you’re told once per version.', prefToggle('updates.auto')),
    setting('Show “Update” on the pill', 'A small badge when a new version is ready.', prefToggle('updates.pill')),
    setting('Update at most once a week', 'Off: you hear about every release. On: one update prompt a week for the newest version. Required security updates still appear straight away, and Check now always shows the latest.', prefToggle('updates.weekly')))];
}

function Appearance(repaint) {
  const groups = {};
  for (const t of [...THEMES, customTheme()]) (groups[t.category] ||= []).push(t);
  const out = [];
  for (const [cat, list] of Object.entries(groups)) {
    out.push(el('div', { class: 'section-title hstack' }, cat, cat === 'Pro' && !canUse('proThemes') ? badge('proThemes') : null));
    out.push(el('div', { class: 'grid', style: 'grid-template-columns:repeat(auto-fill,minmax(110px,1fr))' }, ...list.map((t) => el('div', {
      class: `tile ${t.id === currentThemeId() ? 'selected' : ''}`, onclick: (ev) => {
        if (t.pro && !canUse(t.custom ? 'customColors' : 'proThemes')) return toast(`${t.name} is a Pro theme.`);
        applyTheme(t.id);
        document.querySelectorAll('.tile.selected').forEach((n) => n.classList.remove('selected'));
        ev.currentTarget.classList.add('selected');
      } }, el('div', { style: `width:32px;height:32px;border-radius:50%;background:${t.bg};border:3px solid ${t.primary};box-shadow:inset 0 0 0 4px ${t.secondary}` }), el('div', { class: 'name' }, t.name)))));
  }
  if (canUse('customColors')) {
    const c = { ...customTheme(), ...JSON.parse(localStorage.getItem('theme.custom') || '{}') };
    const col = (k, label) => el('label', { class: 'hstack small' }, el('input', { type: 'color', value: c[k], oninput: (e) => { c[k] = e.target.value; saveCustom({ name: c.name, bg: c.bg, primary: c.primary, secondary: c.secondary, glow: c.glow ?? 0.4 }); } }), label);
    out.push(card('Your theme (pick it above)', el('div', { class: 'hstack wrap', style: 'gap:14px;padding:6px 0' }, col('bg', 'Background'), col('primary', 'Accent'), col('secondary', 'Second accent'))));
  }
  out.push(card('Style',
    setting('Font', canUse('fontsAndIcons') ? '' : 'Pro', select([{ value: 'system', label: 'Segoe UI' }, { value: 'rounded', label: 'Rounded' }, { value: 'mono', label: 'Monospace' }], pref('ui.font'), (v) => (canUse('fontsAndIcons') ? setPref('ui.font', v) : toast('Fonts are part of Pro.')), { cls: 'auto' })),
    setting('Animations', canUse('animationStyles') ? '' : 'Pro', select([{ value: 'smooth', label: 'Smooth' }, { value: 'fast', label: 'Fast' }, { value: 'off', label: 'Off' }], pref('ui.animation'), (v) => (canUse('animationStyles') ? setPref('ui.animation', v) : toast('Animation styles are part of Pro.')), { cls: 'auto' })),
    setting('Text size', 'Makes the text in the open notch larger; it scrolls if it no longer fits.', select([{ value: 0.9, label: 'Smaller' }, { value: 1, label: 'Normal' }, { value: 1.15, label: 'Large' }, { value: 1.3, label: 'Extra large' }], pref('ui.textScale'), (v) => setPref('ui.textScale', Number(v)), { cls: 'auto' })),
    setting('Skin', 'How the open notch looks: solid, a thin outline, or a glowing edge.', select([{ value: 'solid', label: 'Solid' }, { value: 'outline', label: 'Outline' }, { value: 'neon', label: 'Neon edge' }], pref('ui.skin'), (v) => setPref('ui.skin', v), { cls: 'auto' })),
    setting('Glass (experimental)', 'Lets your desktop show through behind the open notch. Only looks right on PCs where Windows blurs it; on others it is clear, not blurred, so it is off by default.', select([{ value: true, label: 'On' }, { value: false, label: 'Off' }], pref('ui.glass'), (v) => setPref('ui.glass', v === true || v === 'true'), { cls: 'auto' })),
    setting('Performance', 'Auto switches to Lite on slow graphics (no glows or looping animations).', select([{ value: 'auto', label: 'Auto' }, { value: 'full', label: 'Full' }, { value: 'lite', label: 'Lite' }], pref('ui.performance'), (v) => setPref('ui.performance', v), { cls: 'auto' })),
    setting('Liquid metal (recommended)', 'Recommended. A liquid-metal highlight behind the open tab, and a metal rim around the notch while the pointer is on it. Uses the graphics chip a little, and never runs in Lite performance mode or with Reduce Motion.', prefToggle('ui.liquidMetal')),
    ...['clock', 'todo', 'nowplaying'].map((k) => setting(`Desktop widget: ${({ clock: 'Clock', todo: 'To-do', nowplaying: 'Now Playing' })[k]}`, canUse('desktopWidgets') ? 'A small window on your desktop you can drag; it stays under your other windows.' : 'Ultimate', toggle(DW.isOn(k), (v) => { if (!canUse('desktopWidgets')) { toast('Desktop widgets are part of Ultimate.'); return; } DW.setOn(k, v); }))),
    setting('Sounds', 'When the notch opens and timers finish (Pro).', prefToggle('ui.sounds', 'customSounds')),
    setting('Tab names', '', select([{ value: 'auto', label: 'Icons, name on the open tab' }, { value: 'names', label: 'Always show names' }], pref('ui.compactTabs'), (v) => setPref('ui.compactTabs', v), { cls: 'auto' }))));
  return out;
}

function Tabs(repaint) {
  const order = tabOrder();
  return [el('div', { class: 'hstack' }, el('div', { class: 'small dim grow' }, 'Turn tabs on or off. Drag tabs in the bar to reorder them.'), button('Choose with pictures…', () => show('welcome'), { kind: 'quiet' })),
    ...order.filter((id) => id !== 'settings' && id !== 'worldclock').map((id) => MODULES.find((m) => m.id === id)).map((m, i, arr) => el('div', { class: 'item', 'data-module': m.id, style: 'border:1px solid var(--border)' },
      el('span', { style: 'font-size:18px;width:24px' }, m.icon),
      el('div', { class: 'main' }, el('div', { class: 'hstack', style: 'gap:6px' }, el('b', {}, m.name), m.feature ? badge(m.feature) : null), el('div', { class: 'tiny dim' }, m.blurb), m.note ? el('div', { class: 'tiny warn', style: 'font-weight:600' }, `(${m.note})`) : null),
      el('button', { class: 'icon-btn', title: 'Move up', onclick: () => { if (i) { const o = tabOrder(); const a = o.indexOf(m.id), b = o.indexOf(arr[i - 1].id); [o[a], o[b]] = [o[b], o[a]]; setTabOrder(o); repaint(); } } }, '↑'),
      toggle(isEnabled(m.id), (v) => setEnabled(m.id, v))))];
}

function Shortcuts(repaint) {
  const s = pref('shortcuts');
  const gate = { palette: 'commandPalette', 'ai:screen': 'aiCapture', 'tab:quickadd': 'quickAdd', 'focus:toggle': 'focus' };
  return [card('Global shortcuts (work in any app)', ...Object.keys(SHORTCUT_NAMES).map((k) => {
    const f = el('input', { class: 'field mono auto', style: 'width:170px', value: s[k] || '', placeholder: 'Click, then press keys', readonly: true });
    f.addEventListener('keydown', (e) => {
      e.preventDefault();
      if (e.key === 'Escape') return f.blur();
      if (e.key === 'Backspace' || e.key === 'Delete') { f.value = ''; } else {
        if (['Control', 'Alt', 'Shift', 'Meta'].includes(e.key)) return;
        const keyName = e.code.startsWith('Key') ? e.code.slice(3) : e.code.startsWith('Digit') ? e.code.slice(5) : e.code.replace('Arrow', '');
        f.value = [e.ctrlKey && 'Ctrl', e.altKey && 'Alt', e.shiftKey && 'Shift', e.metaKey && 'Super', keyName].filter(Boolean).join('+');
        if (!e.ctrlKey && !e.altKey && !e.metaKey) { toast('Use Ctrl or Alt with the key.', { error: true }); f.value = s[k] || ''; return; }
      }
      setPref('shortcuts', { ...pref('shortcuts'), [k]: f.value });
    });
    return setting(SHORTCUT_NAMES[k], gate[k] && !canUse(gate[k]) ? 'Pro' : '', f);
  }), el('div', { class: 'hstack', style: 'padding-top:8px' }, button('Restore defaults', () => { setPref('shortcuts', DEFAULTS.shortcuts); repaint(); }, { kind: 'quiet', small: true }))),
  card('Inside the notch', setting('Command palette', '', el('kbd', {}, 'Ctrl+K')), setting('Switch tab', '', el('kbd', {}, 'Ctrl+1…9')), setting('Close', '', el('kbd', {}, 'Esc')))];
}

function AI() {
  return import('../services/ai.js').then(() => []), aiPane();
}
function aiPane() {
  const box = el('div', { class: 'col' }, el('div', { class: 'small dim' }, 'Keys stay on this PC and go only to that provider. Gemini and OpenRouter have free tiers.'));
  import('../services/ai.js').then((AIs) => {
    box.append(...Object.entries(AIs.PROVIDERS).map(([id, p]) => {
      const f = el('input', { class: 'field', type: 'password', placeholder: p.noKey ? 'No key needed' : 'Paste key…', value: AIs.keyOf(id), disabled: !!p.noKey });
      f.onchange = () => { AIs.setKey(id, f.value); toast(`${p.name} key saved`); };
      return el('div', { class: 'card col gap-6' }, el('div', { class: 'hstack' }, el('b', { class: 'grow' }, p.name), el('span', { class: 'tiny dim' }, p.free), el('a', { onclick: () => openUrl(p.keyUrl) }, p.noKey ? 'Get Ollama →' : 'Get a key →')), f);
    }));
  });
  return box;
}

function Calendar(repaint) {
  const url = el('input', { class: 'field', placeholder: 'https://… .ics (or webcal://…)' }), name = el('input', { class: 'field', placeholder: 'Name (e.g. Work)', style: 'width:140px' });
  const status = el('div', { class: 'small dim' });
  return [card('Calendars', el('div', { class: 'small dim', style: 'padding-bottom:6px' }, 'Paste the private iCal address of your calendar. Outlook: Settings → Calendar → Shared calendars → Publish. Google: Calendar settings → “Secret address in iCal format”. iCloud: share as Public Calendar.'),
    ...load('calendar.urls', []).map((c) => setting(c.name, c.url.replace(/^(https?:\/\/[^/]+).*/, '$1/…'), button('Remove', async () => { (await import('../services/calendar.js')).removeCalendar(c.url); repaint(); }, { kind: 'quiet', small: true }))),
    el('div', { class: 'hstack', style: 'padding-top:8px' }, name, url, button('Add', async () => {
      if (!/^(https|webcal):\/\//i.test(url.value.trim())) return toast('Paste an https:// or webcal:// address.', { error: true });
      status.textContent = 'Loading…'; const C = await import('../services/calendar.js'); await C.addCalendar(url.value, name.value || 'Calendar');
      status.textContent = C.error() || `Added: ${C.upcoming(7).length} events in the next week.`; repaint();
    })), status),
  card('Alerts', setting('Meeting alerts', 'A countdown on the pill and a notification 5 minutes before, with a Join button for Teams, Zoom and Meet (Pro).', toggle(load('calendar.alerts', true), (v) => (canUse('meetingAlert') ? save('calendar.alerts', v) : toast('Meeting alerts are part of Pro.')))))];
}

function Weather(repaint) {
  const q = el('input', { class: 'field', placeholder: 'Search a city' }), results = el('div', { class: 'col gap-4' });
  q.onkeydown = async (e) => { if (e.key !== 'Enter') return; const W = await import('../services/weather.js'); const r = await W.searchCity(q.value).catch(() => []);
    results.replaceChildren(...r.map((c) => el('div', { class: 'item clickable', onclick: () => { save('weather.city', c); toast(`Weather for ${c.name}`); repaint(); } }, el('span', { class: 'main' }, `${c.name}, ${c.region}`)))); };
  const city = load('weather.city', null);
  return [card('Location', setting('Your city', city ? city.name : 'Worked out from your internet connection', city ? button('Use my connection', () => { save('weather.city', null); repaint(); }, { kind: 'quiet', small: true }) : el('span')), el('div', { style: 'padding-top:6px' }, q), results),
    card('Units and alerts', setting('Temperature', '', segmented([{ value: 'auto', label: 'Auto' }, { value: 'c', label: '°C' }, { value: 'f', label: '°F' }], load('weather.units', 'auto'), (v) => save('weather.units', v))),
      setting('Rain alerts', 'A nudge before it starts raining (Pro).', toggle(load('weather.rainAlert', true), (v) => (canUse('rainAlert') ? save('weather.rainAlert', v) : toast('Rain alerts are part of Pro.')))))];
}

function Clipboard(repaint) {
  const limits = [50, 100, 200, 500, 1000, 2500, 5000];
  return [card('History', setting('Keep up to', '2,500 and 5,000 are Pro.', select(limits.map((n) => ({ value: n, label: `${n.toLocaleString()} items${n > 1000 && !canUse('clipboardUnlimited') ? ' (Pro)' : ''}` })), load('clipboard.limit', 200), (v) => {
    if (Number(v) > 1000 && !canUse('clipboardUnlimited')) { toast('Longer history is part of Pro.'); return repaint(); } save('clipboard.limit', Number(v)); }, { cls: 'auto' })),
    setting('Record what I copy', 'Password managers are always skipped.', toggle(!load('clipboard.paused', false), async (on) => (await import('../services/clipboard.js')).setPaused(!on)))),
  card('Secrets',
    setting('Protect secrets', 'API keys, tokens, one-time codes and card numbers are left out of the history and cleared from the clipboard a little later. A best guess from what the text looks like, not a promise.', toggle(load('clipboard.protectSecrets', false), (v) => { save('clipboard.protectSecrets', v); repaint(); })),
    ...(load('clipboard.protectSecrets', false) ? [setting('Clear the clipboard after', '', select([15, 30, 60, 120].map((n) => ({ value: n, label: `${n} seconds` })), load('clipboard.secretSeconds', 30), (v) => save('clipboard.secretSeconds', Number(v)), { cls: 'auto' })) ] : [])),
  clipLinkCard(repaint),
  card('Never save copies from (Pro)', el('div', { class: 'small dim' }, (load('clipboard.ignoreApps', []).join(', ') || 'No apps.')),
    el('div', { class: 'hstack', style: 'padding-top:6px' }, button('Add an app…', async () => { if (!canUse('clipboardUnlimited')) return toast('This is part of Pro.'); const a = await prompt('App name, as Windows shows it', { placeholder: 'e.g. Microsoft Teams' }); if (a) { save('clipboard.ignoreApps', [...load('clipboard.ignoreApps', []), a]); repaint(); } }, { kind: 'quiet', small: true }),
      button('Clear list', () => { save('clipboard.ignoreApps', []); repaint(); }, { kind: 'ghost', small: true })))];
}

function clipLinkCard(repaint) {
  const allowed = canUse('clipboardLink');
  const S = () => import('../services/clipsync.js');
  const rows = [setting('Share my clipboard with my other devices', 'Text you copy here appears on your other PCs and Macs, and the other way round. It is scrambled with your code before it leaves, so only your devices can read it.',
    toggle(load('clipsync.on', false), async (v) => { if (!allowed) { toast('Clipboard Link is part of Ultimate.'); return repaint(); } (await S()).setEnabled(v); repaint(); }))];
  if (allowed && load('clipsync.on', false)) {
    const c = load('clipsync.code', '');
    if (!c) {
      const typed = el('input', { class: 'field', placeholder: '…or type the code from another device' }), msg = el('div', { class: 'small warn' });
      rows.push(el('div', { class: 'hstack', style: 'padding-top:8px' }, button('Make a link code for my devices', async () => { (await S()).setCode(null); repaint(); }, { small: true })),
        el('div', { class: 'hstack', style: 'padding-top:6px' }, typed, button('Use it', async () => { if (!(await S()).setCode(typed.value)) msg.textContent = 'That isn’t a valid code. It has 20 letters and numbers.'; else repaint(); }, { small: true, kind: 'quiet' })), msg);
    } else {
      const status = el('span', { class: 'small dim' }, '…');
      const paintState = async () => { const m = await S(); status.textContent = { off: 'Off', connecting: 'Connecting…', live: 'Linked', reconnecting: 'Reconnecting…', failed: 'Needs your Ultimate key and a connection to check it' }[m.state] || ''; };
      paintState(); addEventListener('clipsync-state', paintState);
      rows.push(setting('Your link code', 'Enter this same code on each device.', el('div', { class: 'hstack' }, el('code', { class: 'mono selectable' }, c), button('Copy', () => { navigator.clipboard.writeText(c); toast('Code copied'); }, { small: true, kind: 'quiet' }))),
        setting('Status', '', status),
        el('div', { class: 'hstack', style: 'padding-top:6px' }, button('Make a new code (the old one stops working)', async () => { (await S()).setCode(null); repaint(); }, { small: true, kind: 'quiet' })));
    }
  }
  return card(allowed ? 'Clipboard Link' : 'Clipboard Link (Ultimate)', ...rows,
    el('div', { class: 'tiny dim', style: 'padding-top:6px' }, 'Anything a password manager marks as secret is never sent. Text only, up to 100,000 characters.'));
}

function panicCard() {
  const P = () => import('../services/panic.js');
  return card('Panic hide',
    setting('Panic hide shortcut', 'Ctrl+Alt+Shift+P closes the notch, hides it completely and empties the clipboard. Bring it back with Ctrl+Alt+O. Change the keys in Settings → Shortcuts.', button('Panic hide now', async () => (await P()).panic(), { kind: 'danger', small: true })),
    setting('Also wipe the clipboard history', 'Pinned items stay.', toggle(load('panic.wipeHistory', true), (v) => save('panic.wipeHistory', v))));
}

const chatLockOn = () => load('chatlock.on', false) === true;
const chatCodeSet = () => localStorage.getItem('lock.code.hash') !== null;

function Security(repaint) {
  const avail = el('span', { class: 'tiny dim' }, 'Checking Windows Hello…');
  invoke('hello_available').then((ok) => { avail.textContent = ok ? 'Windows Hello is set up on this PC.' : 'Windows Hello isn’t set up. Set it up in Windows Settings → Accounts → Sign-in options.'; });
  return [panicCard(), card('Lock', setting('Require Windows Hello to open the notch', 'Face, fingerprint or PIN.', toggle(pref('lock.enabled'), async (v) => {
    if (v && !(await invoke('hello_available').catch(() => false))) { toast('Set up Windows Hello first.', { error: true }); return repaint(); }
    if (v && !(await invoke('hello_verify', { message: 'Turn on the Notch Apple lock' }).catch(() => false))) return repaint();
    setPref('lock.enabled', v);
  })), setting('Lock Messenger', 'Ask for Windows Hello or a code before Messenger opens. Only Messenger: every other tab stays as it is.', toggle(chatLockOn(), async (v) => {
    const C = await import('./chatlock.js');
    if (!v) { C.setLocked(false); return; }
    if (!C.hasCode() && !(await invoke('hello_available').catch(() => false))) { toast('Set up Windows Hello or an unlock code first.', { error: true }); return repaint(); }
    C.setLocked(true);
  })), setting('Unlock code', 'A 4 to 8 digit code for Messenger, as well as Windows Hello. Kept on this PC as a scrambled value.', el('span', { class: 'hstack' },
    button(chatCodeSet() ? 'Change code' : 'Set a code', async () => (await import('./chatlock.js')).codeDialog(() => repaint()), { small: true, kind: 'quiet' }),
    ...(chatCodeSet() ? [button('Remove', async () => { (await import('./chatlock.js')).removeCode(); repaint(); }, { small: true, kind: 'quiet' })] : []))),
    setting('Ask again after', '', select([{ value: 0, label: 'Every time' }, { value: 60, label: '1 minute' }, { value: 300, label: '5 minutes' }, { value: 3600, label: '1 hour' }], pref('lock.grace'), (v) => setPref('lock.grace', Number(v)), { cls: 'auto' })), avail)];
}

function Rules(repaint) {
  if (!canUse('appRules')) return [card('Per-app rules', el('div', { class: 'small dim' }, FEATURES.appRules.detail), el('div', { class: 'hstack', style: 'padding-top:6px' }, badge('appRules')))];
  const list = load('rules.list', []);
  const app = el('input', { class: 'field', placeholder: 'App name, e.g. PowerPoint' });
  let action = 'hide';
  return [card('When an app comes to the front', ...list.map((r, i) => setting(r.app, r.action === 'hide' ? 'Hide the pill' : `Switch to ${r.action.slice(4)}`, button('Remove', () => { list.splice(i, 1); save('rules.list', list); repaint(); }, { kind: 'quiet', small: true }))),
    el('div', { class: 'hstack', style: 'padding-top:8px' }, app, select([{ value: 'hide', label: 'Hide the pill' }, ...MODULES.map((m) => ({ value: `tab:${m.id}`, label: `Switch to ${m.name}` }))], action, (v) => { action = v; }, { cls: 'auto' }),
      button('Add', () => { if (!app.value.trim()) return; save('rules.list', [...list, { app: app.value.trim(), action }]); repaint(); })))];
}

function Automations(repaint) {
  if (!canUse('automations')) return [card('AI automations', el('div', { class: 'small dim' }, FEATURES.automations.detail), el('div', { style: 'padding-top:6px' }, badge('automations')))];
  const box = el('div', { class: 'col' });
  import('../services/automations.js').then((A) => {
    const name = el('input', { class: 'field', placeholder: 'Name, e.g. Morning briefing' }), p = el('textarea', { class: 'field', placeholder: 'What to ask, e.g. Give me one motivating quote and a tip for focus.', style: 'min-height:60px' }), time = el('input', { class: 'field auto', type: 'time', value: '08:00' });
    box.append(...A.list().map((a) => card(a.name, el('div', { class: 'tiny dim' }, `${a.time} · ${a.prompt}`), a.lastAnswer ? el('div', { class: 'small', style: 'padding:6px 0' }, a.lastAnswer.slice(0, 300)) : null,
      el('div', { class: 'hstack' }, button('Run now', async () => { toast('Running…'); try { await A.runNow(a); repaint(); } catch (e) { toast(e.message, { error: true }); } }, { kind: 'quiet', small: true }), button('Delete', () => { A.remove(a.id); repaint(); }, { kind: 'ghost', small: true })))),
      card('New automation (weekdays)', name, p, el('div', { class: 'hstack', style: 'padding-top:6px' }, time, button('Add', () => { if (!p.value.trim()) return; A.add({ name: name.value || 'Automation', prompt: p.value.trim(), time: time.value }); repaint(); }))));
  });
  return box;
}

function Access(repaint) {
  const t = tier();
  const feats = Object.entries(FEATURES);
  return [card('Your plan', el('div', { class: 'hstack', style: 'padding:4px 0' }, el('div', { class: 'big grow' }, TIERS[t]), t ? el('span', { class: 'mono small dim' }, maskedCode()) : null),
    el('div', { class: 'small dim' }, 'Pro is a one-time $5 and Ultimate $15, every future update included. One key works on up to 3 devices, Mac or Windows.')),
  t < 2 ? card(t ? 'Enter a different key' : 'Enter a key', el('div', { style: 'padding:6px 0' }, keyField(() => repaint())), el('div', { class: 'hstack' }, button('Get Pro or Ultimate →', () => openUrl(BUY_URL), { kind: 'quiet' }))) : null,
  hasSignedKey() ? securityCard(repaint) : null,
  t ? card('', setting('Remove the key from this PC', 'Back to Free here; frees one of your 3 devices.', button('Remove…', async () => { if (await confirm('Remove the key from this PC?', { ok: 'Remove', danger: true })) { await deactivate(); repaint(); } }, { kind: 'danger', small: true }))) : null,
  card('What’s included', ...feats.map(([id, f]) => el('div', { class: 'hstack small', style: 'padding:3px 0' },
    el('span', { style: 'width:16px' }, canUse(id) ? '✓' : ''), el('span', { class: 'grow' }, f.title, el('span', { class: 'tiny faint' }, ` — ${f.mac ? `Mac only: ${f.mac}` : f.detail}`)), badge(id)))),
  el('div', { class: 'small dim' }, 'Lost your key? notchapples.support@gmail.com')].filter(Boolean);
}

function ReportPane() {
  let kind = 'bug';
  const info = { platform: 'Windows', version: '…', tier: tierLabel(tier()), system: (navigator.userAgent.match(/Windows NT [\d.]+/) || ['Windows'])[0] };
  appInfo.then((i) => { info.version = i.version; fill(); }).catch(() => {});
  const text = el('textarea', { class: 'field', style: 'min-height:130px', placeholder: Report.KINDS[kind].prompt, maxlength: Report.MAX_DESCRIPTION });
  const count = el('span', { class: 'tiny dim' }, `0/${Report.MAX_DESCRIPTION}`);
  const send = button('Open on GitHub…', () => openUrl(Report.issueUrl(kind, info, text.value)));
  const facts = el('div', { class: 'small dim' });
  function fill() { facts.replaceChildren(...Report.environment(info).map((l) => el('div', {}, l))); }
  const refresh = () => { count.textContent = `${text.value.length}/${Report.MAX_DESCRIPTION}`; send.disabled = !Report.isReady(text.value); };
  text.addEventListener('input', refresh);
  const kinds = segmented(Object.entries(Report.KINDS).map(([value, k]) => ({ value, label: k.title })), kind, (v) => { kind = v; text.placeholder = Report.KINDS[v].prompt; });
  fill(); refresh();
  return [card('Report a problem or an idea', kinds, text, el('div', { class: 'hstack' }, count, el('div', { class: 'grow' }), send),
      el('div', { class: 'tiny dim' }, 'This opens a GitHub issue in your browser, filled in for you. You read it and press Submit yourself; Notch Apple sends nothing. You need a free GitHub account.')),
    card('What the report says about you', facts, el('div', { class: 'tiny dim', style: 'padding-top:6px' }, 'Only these four lines are added. No keys, notes, history, file names or personal details.'))];
}

function About() {
  const v = el('span', {});
  appInfo.then((i) => { v.textContent = i.version; });
  return [card('', el('div', { class: 'big' }, 'Notch Apple for Windows'), el('div', { class: 'small dim' }, 'Version ', v, '. Open source. Your notes, to-dos, clipboard and keys stay on this PC.'),
    el('div', { class: 'hstack', style: 'padding-top:8px' }, button('GitHub', () => openUrl('https://github.com/AdityaJainDXB/NotchApples'), { kind: 'quiet', small: true }), button('Website', () => openUrl('https://adityajaindxb.github.io/NotchApples/'), { kind: 'quiet', small: true }), button('Ask a question', () => openUrl('https://adityajaindxb.github.io/NotchApples/?ask=1'), { kind: 'quiet', small: true }), button('Get help or report a problem', () => openUrl('https://adityajaindxb.github.io/NotchApples/support.html?kind=windows'), { kind: 'quiet', small: true }), button('Quit Notch Apple', () => invoke('quit_app'), { kind: 'danger', small: true }))),
  card('Privacy', el('div', { class: 'small dim' }, 'No accounts and no tracking. Web requests go only to the services a feature needs (weather, sports, the AI provider you pick…). Entering a key sends only the key and a random ID for this PC to the license server.'))];
}
