---
title: Hex Drill
source: "[[Kiroshi Optics]]"
tags: [ripperdoc, jacked-in]
created: 2026-11-30
status: active
---

## Description

Type the answer and press Enter. `?` gives up on a question. Prefixes and leading zeros are optional. Tricks: [[Reading Hex]].

## Drill

```dataviewjs
const DIR = "Mikoshi/Ripperdoc/Kiroshi Optics";
const fileAt = p => app.vault.getAbstractFileByPath(p);
const configFile = fileAt(`${DIR}/Optics Config.md`);
const logFile = fileAt(`${DIR}/Optics Log.md`);
const config = new Function((await app.vault.read(configFile)).match(/```js\s*([\s\S]*?)```/)[1] + "; return config;")();

// ====== QUESTIONS ======
// An item is "mode:HEX", e.g. "h2b:D". The same value is asked in either direction.
const BASE = { h: 16, b: 2, d: 10 };
const LABEL = { h: "hex", b: "binary", d: "decimal" };
const VALID = { h: /^[0-9a-f]+$/i, b: /^[01]+$/, d: /^[0-9]+$/ };
const show = (v, kind, bits) => {
  if (kind === "d") return String(v);
  if (kind === "h") return v.toString(16).toUpperCase().padStart(bits / 4, "0");
  return v.toString(2).padStart(bits, "0").replace(/(.{4})(?=.)/g, "$1 ");
};
const parse = (text, kind) => {
  let t = text.replace(/\s+/g, "");
  if (kind === "h") t = t.replace(/^0x/i, "");
  if (kind === "b") t = t.replace(/^0b/i, "");
  return VALID[kind].test(t) ? parseInt(t, BASE[kind]) : NaN;
};
const toItem = (key, bits) => {
  const [mode, hex] = key.split(":");
  const [from, to] = mode.split("2");
  const value = parseInt(hex, 16);
  return { key, value, to, prompt: show(value, from, bits), answer: show(value, to, bits), label: `${LABEL[from]} → ${LABEL[to]}` };
};
const shuffle = a => {
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
};
const buildDeck = (lv, weakKeys) => {
  const pool = [];
  for (const mode of lv.modes) for (let v = 0; v < 2 ** lv.bits; v++) pool.push(`${mode}:${show(v, "h", lv.bits)}`);
  const weak = weakKeys.filter(k => pool.includes(k));
  const deck = [];
  const weakCount = Math.min(config.weak, weak.length * 2, config.count);
  for (let i = 0; i < weakCount; i++) deck.push(weak[i % weak.length]);
  while (deck.length < config.count) deck.push(...shuffle([...pool]).slice(0, config.count - deck.length));
  shuffle(deck);
  // Avoid asking the same item twice in a row.
  for (let i = 1; i < deck.length; i++) {
    if (deck[i] !== deck[i - 1]) continue;
    const j = deck.findIndex((k, n) => n > i && k !== deck[i]);
    if (j > 0) [deck[i], deck[j]] = [deck[j], deck[i]];
  }
  return deck.map(k => toItem(k, lv.bits));
};

// ====== LOG ======
const readLog = async () => (await app.vault.read(logFile)).split("\n")
  .filter(l => /^\|\s*\d{4}-/.test(l))
  .map(l => l.split("|").slice(1, -1).map(c => c.trim()))
  .map(c => ({ level: Number(c[1]), pass: c[5] === "✓", weak: (c[6] ?? "").split(/,\s*/).filter(Boolean) }));
const median = a => {
  if (!a.length) return Infinity;
  const s = [...a].sort((x, y) => x - y), m = s.length >> 1;
  return s.length % 2 ? s[m] : (s[m - 1] + s[m]) / 2;
};

// ====== SESSION ======
// Dataview redraws this block whenever the vault changes, so the session lives on window.
const S = (window.kiroshiOptics ??= { phase: "idle" });
const root = dv.container.createDiv();
const button = (text, onclick) => { const b = root.createEl("button", { text }); b.style.marginRight = "8px"; b.onclick = onclick; return b; };

const start = async () => {
  const lv = config.levels[config.level];
  const recent = (await readLog()).filter(r => r.level === config.level).slice(-5);
  const weak = [...new Set(recent.reverse().flatMap(r => r.weak))];
  Object.assign(S, { phase: "ask", level: config.level, lv, deck: buildDeck(lv, weak), i: 0, results: [], text: "", shownAt: Date.now() });
  draw();
};

const submit = async text => {
  if (S.phase !== "ask" || !text.trim()) return;
  const item = S.deck[S.i];
  const sec = (Date.now() - S.shownAt) / 1000;
  const ok = parse(text, item.to) === item.value;
  S.results.push({ key: item.key, ok, sec });
  S.text = "";
  if (ok) await next();
  else { S.phase = "miss"; S.given = text.trim(); draw(); }
};

const next = async () => {
  S.i++;
  if (S.i >= S.deck.length) return finish();
  S.phase = "ask";
  S.shownAt = Date.now();
  draw();
};

const finish = async () => {
  S.phase = "saving";
  const good = S.results.filter(r => r.ok);
  const total = S.results.length;
  const accuracy = good.length / total * 100;
  const med = median(good.map(r => r.sec));
  const pass = accuracy >= config.accuracy && med <= S.lv.target;
  const slow = S.results.filter(r => !r.ok || r.sec > S.lv.target * 1.5).sort((a, b) => a.ok - b.ok || b.sec - a.sec);
  const weak = [...new Set(slow.map(r => r.key))].slice(0, 8);
  const medText = Number.isFinite(med) ? med.toFixed(2) : "-";
  const row = `| ${moment().format("YYYY-MM-DD")} | ${S.level} | ${good.length}/${total} | ${Math.floor(accuracy)}% | ${medText} | ${pass ? "✓" : "✗"} | ${weak.join(", ")} |\n`;
  await app.vault.process(logFile, t => t.trimEnd() + "\n" + row);
  const last2 = (await readLog()).slice(-2);
  const ready = last2.length === 2 && last2.every(r => r.level === S.level && r.pass);
  Object.assign(S, { phase: "done", summary: { score: `${good.length}/${total}`, accuracy: Math.floor(accuracy), medText, pass, weak, ready } });
  draw();
};

const levelUp = async () => {
  await app.vault.process(configFile, t => t.replace(/level:\s*\d+/, `level: ${S.level + 1}`));
  config.level = S.level + 1;
  S.phase = "idle";
  draw();
};

function draw() {
  root.empty();
  const lv = S.phase === "idle" ? config.levels[config.level] : S.lv;
  const level = S.phase === "idle" ? config.level : S.level;
  root.createEl("h3", { text: `Level ${level}: ${lv.name}` });

  if (S.phase === "idle") {
    root.createEl("p", { text: `${config.count} questions. Pass: ${config.accuracy}% with a median under ${lv.target}s.` });
    button("Start Drill", start);
    return;
  }

  if (S.phase === "ask" || S.phase === "miss") {
    const item = S.deck[S.i];
    root.createEl("p", { text: `${S.i + 1} / ${S.deck.length} · ${item.label}` });
    const big = root.createEl("div", { text: item.prompt });
    big.style.cssText = "font: 600 2.6em var(--font-monospace); margin: 0.2em 0;";
    const input = root.createEl("input", { type: "text" });
    input.style.cssText = "width: 220px; font-family: var(--font-monospace); font-size: 1.2em; margin-right: 8px;";
    input.value = S.phase === "miss" ? "" : S.text;
    input.oninput = () => { if (S.phase === "ask") S.text = input.value; };
    input.onkeydown = e => {
      if (e.key !== "Enter" || e.repeat) return;
      e.preventDefault();
      S.phase === "miss" ? next() : submit(input.value);
    };
    button("Quit", () => { S.phase = "idle"; draw(); });
    if (S.phase === "miss") {
      const p = root.createEl("p", { text: `✗ ${S.given} → correct: ${item.answer}. Enter to continue.` });
      p.style.color = "#d9534f";
    }
    // Take focus only when nothing else has it, so a redraw can't steal typing from another note.
    const doc = root.ownerDocument;
    if (!doc.activeElement || doc.activeElement === doc.body || root.contains(doc.activeElement)) input.focus();
    return;
  }

  if (S.phase === "done") {
    const s = S.summary;
    root.createEl("p", { text: `${s.pass ? "✓ Passed" : "✗ Not yet"}: ${s.score} (${s.accuracy}%), median ${s.medText}s, target ${lv.target}s` });
    if (s.weak.length) root.createEl("p", { text: `Weak: ${s.weak.map(k => { const i = toItem(k, lv.bits); return `${i.prompt} = ${i.answer}`; }).join(" · ")}` });
    if (s.ready && config.level === S.level && config.levels[S.level + 1]) button("⬆ Level up", levelUp);
    button("Drill again", () => { S.phase = "idle"; draw(); });
  }
}
draw();
```

## Links

- ⬆ [[Kiroshi Optics]]
