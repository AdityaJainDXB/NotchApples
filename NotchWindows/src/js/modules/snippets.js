// Snippets (Pro): saved text you paste into any app with one click.
import { valuesFor, place, rank, byFolder, stripCursor, secretWarning } from '../services/snippetvars.js';
import { el, load, save, uid } from '../store.js';
import { invoke } from '../native.js';
import { collapse } from '../app.js';
import { iconBtn, modal, button, empty, toast } from '../ui.js';

// The fields the editor offers as buttons, put in where the cursor is.
const FIELDS = ['date', 'time', 'weekday', 'clipboard', 'cursor'];
const HELP = { cursor: 'Where you carry on typing after the paste', clipboard: 'What you last copied' };

export function render(root) {
  const list = el('div', { class: 'col gap-4 scroll', style: 'flex:1' }), search = el('input', { class: 'field', placeholder: 'Search snippets' });
  const items = () => load('snippets.items', []);
  const edit = (s = { id: uid(), title: '', text: '' }) => {
    const t = el('input', { class: 'field', placeholder: 'Title', value: s.title }), x = el('textarea', { class: 'field', placeholder: 'Text to paste', value: s.text, style: 'min-height:120px' });
    const names = byFolder(items()).map(([name]) => name).filter(Boolean);
    const f = el('input', { class: 'field', placeholder: 'Folder (optional)', value: s.folder || '', list: 'snippet-folders' });
    const known = el('datalist', { id: 'snippet-folders' }, ...names.map((name) => el('option', { value: name })));
    const warn = el('div', { class: 'tiny', style: 'color:orange' }), check = () => { warn.textContent = secretWarning(x.value) || ''; };
    x.oninput = check; check();
    const insert = (name) => { x.setRangeText(`{${name}}`, x.selectionStart, x.selectionEnd, 'end'); x.focus(); check(); };
    const fields = el('div', { class: 'hstack', style: 'flex-wrap:wrap;gap:4px' }, ...FIELDS.map((name) => el('button', { class: 'chip clickable', title: HELP[name] || 'Filled in when you paste', onclick: () => insert(name) }, name)));
    const m = modal(s.title ? 'Edit snippet' : 'New snippet', [el('div', { class: 'hstack' }, t, f), known, x, fields, warn], { actions: [button('Save', () => { if (!x.value) return; save('snippets.items', [...items().filter((i) => i.id !== s.id), { ...s, title: t.value || x.value.slice(0, 30), text: x.value, folder: f.value.trim() || undefined }]); m.close(); paint(); })] });
  };
  const paste = async (s) => { const placed = place(s.text, await valuesFor(s.text)); await collapse(); invoke('paste_text', placed); };
  function paint() {
    // Best matches first; ties keep the list's own order.
    const l = items().map((s) => [rank(search.value, s.title, s.text), s]).filter(([r]) => r !== null).sort((a, b) => a[0] - b[0]).map(([, s]) => s);
    const row = (s) => el('div', { class: 'item clickable', onclick: () => paste(s), title: 'Click to paste into the app you were using' },
      el('div', { class: 'main' }, el('div', { style: 'font-weight:600' }, s.title), el('div', { class: 'tiny faint ellipsis' }, s.text)),
      el('div', { class: 'actions' }, iconBtn('⧉', 'Copy', (e) => { e.stopPropagation(); invoke('clipboard_copy_text', { text: stripCursor(s.text) }).then(() => toast('Copied')); }),
        iconBtn('✎', 'Edit', (e) => { e.stopPropagation(); edit(s); }), iconBtn('🗑', 'Delete', (e) => { e.stopPropagation(); save('snippets.items', items().filter((i) => i.id !== s.id)); paint(); })));
    // Search results stay in order of match; the full list is by folder.
    list.replaceChildren(...(search.value ? l.map(row) : byFolder(l).flatMap(([name, inside]) => [...(name ? [el('div', { class: 'section-title' }, name)] : []), ...inside.map(row)])));
    if (!l.length) list.append(empty('✂️', 'No snippets yet', 'Save your email signature, address or replies you type often. {date} and {time} are filled in for you.'));
  }
  search.oninput = paint;
  root.append(el('div', { class: 'col fill' }, el('div', { class: 'hstack' }, search, button('+ New', () => edit())), list));
  paint();
}
