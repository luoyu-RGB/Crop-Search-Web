const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

class Select {
  constructor(value, options = []) {
    this.current = value;
    this.options = options;
    this.listeners = {};
  }
  get value() { return this.current; }
  set value(value) { this.current = this.options.some(option => option.value === value) ? value : ''; }
  get selectedIndex() { return this.options.findIndex(option => option.value === this.current); }
  set selectedIndex(index) { this.current = this.options[index].value; }
  add(option) { this.options.push(option); }
  remove(index) { this.options.splice(index, 1); }
  addEventListener(event, listener) { this.listeners[event] = listener; }
  change(value) { this.current = value; this.listeners.change(); }
}

const sourceData = [
  ['family', '松科'], ['genus', '松属'], ['distribution', '广西'], ['uses', '食用']
].map(([field, value]) => ({ dataset: { field }, options: [{ text: value, value }] }));
const rows = [
  { field: new Select('family'), value: new Select('松科', [{ text: '不限', value: '' }, { text: '松科', value: '松科' }]) },
  { field: new Select(''), value: new Select('', [{ text: '不限', value: '' }]) },
  { field: new Select(''), value: new Select('', [{ text: '不限', value: '' }]) }
].map(row => ({ ...row, querySelector(selector) { return selector.includes('filterField') ? row.field : row.value; } }));
let onReady;
const document = {
  addEventListener(event, listener) { if (event === 'DOMContentLoaded') onReady = listener; },
  querySelectorAll(selector) { return selector === '.filter-option-source' ? sourceData : rows; },
  getElementById() { return null; }
};
const script = fs.readFileSync(path.resolve(__dirname, '../../main/webapp/assets/search.js'), 'utf8');
vm.runInNewContext(script, { document, Option: function (text, value) { this.text = text; this.value = value; } });
onReady();
rows[0].field.change('genus');
rows[1].field.change('distribution');
rows[2].field.change('uses');
assert.deepEqual(rows.map(row => row.value.options.map(option => option.value)), [
  ['', '松属'], ['', '广西'], ['', '食用']
]);
rows[0].field.change('family');
assert.deepEqual(rows[0].value.options.map(option => option.value), ['', '松科']);
console.log('All three condition rows update independently.');

const uiScript = fs.readFileSync(path.resolve(__dirname, '../../main/webapp/assets/ui.js'), 'utf8');
let onUiReady;
const submitListeners = [];
const submitter = {
  disabled: false,
  dataset: {},
  classList: { add(value) { this.value = value; } },
  attributes: {},
  setAttribute(name, value) { this.attributes[name] = value; }
};
const form = {
  dataset: {},
  addEventListener(event, listener) { if (event === 'submit') submitListeners.push(listener); },
  querySelector() { return submitter; }
};
const uiDocument = {
  addEventListener(event, listener) { if (event === 'DOMContentLoaded') onUiReady = listener; },
  querySelectorAll(selector) { return selector === 'form' ? [form] : []; }
};
const queued = [];
vm.runInNewContext(uiScript, {
  document: uiDocument,
  queueMicrotask: callback => queued.push(callback)
});
onUiReady();
const submitEvent = { submitter, defaultPrevented: false };
submitListeners[0](submitEvent);
assert.equal(submitter.disabled, false, 'show loading only after submit listeners finish');
queued.shift()();
assert.equal(submitter.disabled, false, 'retain the submitter value in form data');
assert.equal(submitter.dataset.uiLoading, 'true');
assert.equal(form.dataset.uiSubmitting, 'true');
assert.equal(submitter.attributes['aria-busy'], 'true');

const repeatedEvent = { submitter, defaultPrevented: false, preventDefault() { this.defaultPrevented = true; } };
submitListeners[0](repeatedEvent);
assert.equal(repeatedEvent.defaultPrevented, true, 'prevent a second submission while the first is in progress');

const invalidForm = { ...form, dataset: {}, addEventListener(event, listener) { submitListeners.push(listener); } };
uiDocument.querySelectorAll = () => [invalidForm];
onUiReady();
submitter.dataset.uiLoading = '';
submitListeners[1]({ submitter, defaultPrevented: true });
queued.shift()();
assert.equal(invalidForm.dataset.uiSubmitting, undefined, 'cancelled validation must stay interactive');
console.log('Submit buttons show loading after successful validation only.');
