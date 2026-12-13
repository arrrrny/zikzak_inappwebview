'use strict';

// Dependency-free Node DOM harness for the file-drop delivery script that
// `InAppWebView.deliverDroppedFileURLs` injects (issue #507). The Dart test
// extracts the script template from the Swift source and hands it over as a
// file; every scenario below stubs the DOM it expects and asserts on what the
// page observes, so the JS semantics are exercised instead of text-matched.

const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');

class FakeEvent {
  constructor(type, options = {}) {
    this.type = type;
    this.bubbles = Boolean(options.bubbles);
    this.cancelable = Boolean(options.cancelable);
    this.dataTransfer = options.dataTransfer;
    this.detail = options.detail;
    this.defaultPrevented = false;
  }

  preventDefault() {
    this.defaultPrevented = true;
  }
}

class FakeDataTransfer {
  constructor() {
    this._files = [];
    this.items = {
      add: (file) => {
        this._files.push(file);
      },
    };
  }

  get files() {
    return this._files;
  }
}

class FakeFile {
  constructor(parts, name, options = {}) {
    this.parts = parts;
    this.name = name;
    this.type = options.type || '';
  }
}

class FakeElement {
  constructor(name) {
    this.nodeName = name.toUpperCase();
    this.listeners = new Map();
    this.children = [];
    this.parentElement = null;
    this.dispatched = [];
    this.changeCount = 0;
  }

  addEventListener(type, callback) {
    const listeners = this.listeners.get(type) || [];
    listeners.push(callback);
    this.listeners.set(type, listeners);
  }

  dispatchEvent(event) {
    this.dispatched.push(event.type);
    if (event.type === 'change') this.changeCount++;
    let prevented = false;
    for (const callback of this.listeners.get(event.type) || []) {
      callback.call(this, event);
      if (event.defaultPrevented) prevented = true;
    }
    return !prevented;
  }

  appendChild(child) {
    child.parentElement = this;
    this.children.push(child);
    return child;
  }

  querySelector(selector) {
    if (selector !== 'input[type="file"]') return null;
    for (const child of this.children) {
      if (child instanceof FakeInput) return child;
      const nested = child.querySelector ? child.querySelector(selector) : null;
      if (nested) return nested;
    }
    return null;
  }
}

class FakeInput extends FakeElement {
  constructor() {
    super('input');
    this.type = 'file';
    this._files = [];
  }

  get files() {
    return this._files;
  }

  set files(value) {
    this._files = Array.from(value);
  }
}

const PNG = { name: 'photo.png', type: 'image/png', base64: 'aGk=' };
const TXT = { name: 'notes.txt', type: 'text/plain', base64: 'aGVsbG8=' };

function render(template, values) {
  // The Swift side interpolates JavaScript string literals (jsonStringLiteral),
  // so the harness hands the script the same shape: JSON text, quoted as a
  // string. Function replacements keep `$` sequences in file names literal.
  const literal = (value) => JSON.stringify(JSON.stringify(value));
  return template
    .replaceAll('\\(jsonLiteral)', () => literal(values.items))
    .replaceAll('\\(rejectedLiteral)', () => literal(values.rejected || []))
    .replaceAll('\\(x)', () => String(values.x))
    .replaceAll('\\(y)', () => String(values.y));
}

function createDocument() {
  const document = new FakeElement('document');
  document.appendChild(document.body = new FakeElement('body'));
  document.activeElement = document.body;
  return document;
}

async function run(template, scenario) {
  const definition = scenarios[scenario];
  assert.ok(definition, `unknown scenario: ${scenario}`);

  const document = createDocument();
  const target = new FakeElement('div');
  document.body.appendChild(target);
  const points = [];
  document.elementFromPoint = (x, y) => {
    points.push([x, y]);
    return target;
  };

  const environment = { document, target, points, warns: [] };
  if (definition.prepare) definition.prepare(environment);

  const context = {
    console: {
      warn: (...args) => environment.warns.push(args),
      log: () => {},
      error: () => {},
    },
    document,
    atob: (value) => Buffer.from(value, 'base64').toString('binary'),
    File: FakeFile,
    DataTransfer: FakeDataTransfer,
    DragEvent: FakeEvent,
    Event: FakeEvent,
    HTMLInputElement: FakeInput,
  };
  context.window = context;

  await vm.runInNewContext(render(template, definition.values), context, {
    filename: 'file-drop.js',
  });

  definition.assert(environment);
}

const scenarios = {
  // The exact #507 Gmail case: the page preventDefault()s the drop to suppress
  // the browser's default open/navigate but ignores the untrusted file list.
  // Gating the fallback on the drop's return value skips it entirely.
  'prevent-default-no-consume': {
    values: { items: [PNG], x: 10, y: 20 },
    prepare(env) {
      env.input = new FakeInput();
      env.target.appendChild(env.input);
      env.target.addEventListener('drop', (event) => event.preventDefault());
    },
    assert(env) {
      assert.equal(env.input.files.length, 1);
      assert.equal(env.input.files[0].name, 'photo.png');
      assert.equal(env.input.changeCount, 1);
      assert.equal(env.warns.length, 0);
    },
  },

  // A page that consumes the drop and fills its own input must keep its files:
  // the fallback may not overwrite a non-empty input or refire change.
  'consumed-drop-keeps-input': {
    values: { items: [PNG], x: 10, y: 20 },
    prepare(env) {
      env.input = new FakeInput();
      env.target.appendChild(env.input);
      env.consumed = 0;
      env.target.addEventListener('drop', (event) => {
        env.consumed = event.dataTransfer.files.length;
        env.input.files = Array.from(event.dataTransfer.files);
      });
    },
    assert(env) {
      assert.equal(env.consumed, 1);
      assert.equal(env.input.files.length, 1);
      assert.equal(env.input.changeCount, 0);
    },
  },

  'unhandled-drop-falls-back': {
    values: { items: [PNG], x: 0, y: 0 },
    prepare(env) {
      env.input = new FakeInput();
      env.target.appendChild(env.input);
    },
    assert(env) {
      assert.equal(env.input.files.length, 1);
      assert.equal(env.input.changeCount, 1);
    },
  },

  // No input anywhere: the script must finish quietly, not throw.
  'no-input-no-crash': {
    values: { items: [PNG], x: 0, y: 0 },
    assert(env) {
      assert.equal(env.warns.length, 0);
      assert.deepEqual(env.target.dispatched, ['dragenter', 'dragover', 'drop']);
    },
  },

  'multi-file-drop': {
    values: { items: [PNG, TXT], x: 0, y: 0 },
    prepare(env) {
      env.seen = [];
      env.target.addEventListener('drop', (event) => {
        env.seen = Array.from(event.dataTransfer.files).map((f) => f.name);
      });
    },
    assert(env) {
      assert.deepEqual(env.seen, ['photo.png', 'notes.txt']);
    },
  },

  // The size budget: a rejected file is surfaced to the page, and a partly
  // rejected drop still delivers the files that fit.
  'rejected-files-warn': {
    values: { items: [], rejected: ['huge.mov'], x: 0, y: 0 },
    assert(env) {
      assert.equal(env.warns.length, 1);
      assert.match(String(env.warns[0][0]), /drop size limit/);
      assert.deepEqual(Array.from(env.warns[0][1]), ['huge.mov']);
      assert.deepEqual(env.target.dispatched, []);
    },
  },

  'partial-rejection-still-delivers': {
    values: { items: [PNG], rejected: ['huge.mov'], x: 0, y: 0 },
    prepare(env) {
      env.input = new FakeInput();
      env.target.appendChild(env.input);
    },
    assert(env) {
      assert.equal(env.warns.length, 1);
      assert.equal(env.input.files.length, 1);
      assert.equal(env.input.changeCount, 1);
    },
  },

  'targets-element-at-point': {
    values: { items: [PNG], x: 33, y: 44 },
    assert(env) {
      assert.deepEqual(env.points, [[33, 44]]);
      assert.ok(env.target.dispatched.includes('drop'));
    },
  },

  // The fallback also resolves an input that is the active element.
  'active-element-fallback': {
    values: { items: [PNG], x: 0, y: 0 },
    prepare(env) {
      env.input = new FakeInput();
      env.document.body.appendChild(env.input);
      env.document.activeElement = env.input;
    },
    assert(env) {
      assert.equal(env.input.files.length, 1);
      assert.equal(env.input.changeCount, 1);
    },
  },

  // ... and one found only by the document-wide query.
  'document-input-fallback': {
    values: { items: [PNG], x: 0, y: 0 },
    prepare(env) {
      env.input = new FakeInput();
      env.document.body.appendChild(env.input);
    },
    assert(env) {
      assert.equal(env.input.files.length, 1);
      assert.equal(env.input.changeCount, 1);
    },
  },
};

async function main() {
  const [templatePath, scenario] = process.argv.slice(2);
  assert.ok(templatePath, 'drop script template path is required');
  const template = fs.readFileSync(templatePath, 'utf8');
  await run(template, scenario);
  console.log(`OK ${scenario}`);
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
