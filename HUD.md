---
source: "[[SYSTEM MANIFEST]]"
tags:
  - jacked-in
  - hud
created: 2026-11-19
cssclasses:
  - hud
---
 
# ⌬ HUD

> [!quote] Another tale for the next dreamer

## Fast Travel

> [!abstract] ⟁ Jump points
> | Sector | Destinations |
> |---|---|
> | 🩺 [[Ripperdoc]] | [[Cuda Dev]] · [[Driver Dev]] · [[Mikoshi/Ripperdoc/Git/Git\|Git]] · [[Mikoshi/Ripperdoc/K3s/K3s\|K3s]] · [[Mikoshi/Ripperdoc/Linux/Linux\|Linux]] · [[Mikoshi/Ripperdoc/Regex/Regex\|Regex]] · [[Scanner]] · [[Kiroshi Optics]] |
> | 📋 Debriefs | [[Git Debrief\|Git]] · [[K3s Debrief\|K3s]] · [[Linux Debrief\|Linux]] · [[Regex Debrief\|Regex]] · [[Scanner Debrief\|Scanner]] |
> | 🧊 [[ICEbreaker]] | [[Leetcode]] |
> | 💻 [[Netrunner]] | [[Reading Hex]] |

---

## Today

```dataviewjs
// Today's Memory Shard (created by the DailySetup template): link + checkable TODOs.
const day = moment().format("YYYY-MM-DD");
const path = `Mikoshi/Memory Shards/${moment().format("YYYY/MM")}/${day}/encoded_${day}_notes.md`;
const page = dv.page(path);
if (page) {
  dv.paragraph(`📓 ${dv.fileLink(path, false, `Memory Shard — ${moment().format("ddd, MMM D")}`)}`);
  dv.taskList(page.file.tasks, false);
} else {
  dv.paragraph(`No shard for ${day} yet. Run the DailySetup template to create it.`);
}

// Today's Mental Math quiz: link if it exists, otherwise a button that creates it from the template.
const QUIZ_DIR = "Mikoshi/Data Shards/Math Protocol/Daily Quiz";
const quizPath = `${QUIZ_DIR}/${day}.md`;
const quiz = dv.page(quizPath);
if (quiz) {
  const status = quiz.quizCompleted ? `✓ ${quiz.quizScore} in ${quiz.quizTimeSec}s` : "not taken yet";
  dv.paragraph(`🧮 ${dv.fileLink(quizPath, false, "Mental Math Quiz")} · ${status}`);
} else {
  const btn = dv.container.createEl("button", { text: "🧮 Start today's Mental Math Quiz" });
  btn.onclick = async () => {
    const tp = app.plugins.plugins["templater-obsidian"]?.templater;
    const tpl = app.vault.getAbstractFileByPath("Mikoshi/Templates/Template-Daily-Math.md");
    if (!tp || !tpl) return new Notice("Templater or the Daily Math template is missing");
    await tp.create_new_note_from_template(tpl, QUIZ_DIR, day, true);
  };
}

// Today's Hex Drill: link plus today's latest result from the Optics Log.
const OPTICS = "Mikoshi/Ripperdoc/Kiroshi Optics";
const opticsLog = app.vault.getAbstractFileByPath(`${OPTICS}/Optics Log.md`);
if (opticsLog) {
  const row = (await app.vault.cachedRead(opticsLog)).split("\n").filter(l => l.startsWith(`| ${day} |`)).pop();
  const c = row?.split("|").map(x => x.trim());
  const drillStatus = c ? `✓ ${c[3]}, median ${c[5]}s (level ${c[2]})` : "not done yet";
  dv.paragraph(`👁️ ${dv.fileLink(`${OPTICS}/Hex Drill.md`, false, "Hex Drill")} · ${drillStatus}`);
}

// Today's Regex Drill: latest result note from today, otherwise a nudge to read the lesson and jack in.
const REGEX = "Mikoshi/Ripperdoc/Regex";
const regexRun = dv.pages(`"${REGEX}/Results"`).where(p => p.file.name.startsWith(`${day} Regex Quiz`)).sort(p => p.file.name, "desc").first();
const regexStatus = regexRun ? `✓ ${regexRun.score} (level ${regexRun.level})` : `not done yet · say "jack in regex"`;
dv.paragraph(`🔣 ${dv.fileLink(`${REGEX}/Quiz.md`, false, "Regex Drill")} · ${regexStatus} · ${dv.fileLink(`${REGEX}/Regex Debrief.md`, false, "Debrief")}`);

// Today's Pattern Scan: latest Scanner result note from today, otherwise a nudge to jack in.
const SCANNER = "Mikoshi/Ripperdoc/Scanner";
const scanRun = dv.pages(`"${SCANNER}/Results"`).where(p => p.file.name.startsWith(`${day} Scanner Quiz`)).sort(p => p.file.name, "desc").first();
const scanStatus = scanRun ? `✓ ${scanRun.score} (level ${scanRun.level})` : `not done yet · say "jack in scanner"`;
dv.paragraph(`🎯 ${dv.fileLink(`${SCANNER}/Quiz.md`, false, "Pattern Scan")} · ${scanStatus} · ${dv.fileLink(`${SCANNER}/Pattern Codex.md`, false, "Codex")}`);

// Today's K3s Drill: latest result note from today, otherwise a nudge to read the lesson and jack in.
const K3S = "Mikoshi/Ripperdoc/K3s";
const k3sRun = dv.pages(`"${K3S}/Results"`).where(p => p.file.name.startsWith(`${day} K3s Quiz`)).sort(p => p.file.name, "desc").first();
const k3sStatus = k3sRun ? `✓ ${k3sRun.score} (level ${k3sRun.level})` : `not done yet · say "jack in k3s"`;
dv.paragraph(`☸️ ${dv.fileLink(`${K3S}/Quiz.md`, false, "K3s Drill")} · ${k3sStatus} · ${dv.fileLink(`${K3S}/K3s Debrief.md`, false, "Debrief")}`);
```

---

## Live Contracts

```dataview
TABLE WITHOUT ID file.link AS "Contract", status AS "Status", dateformat(file.mtime, "MMM dd") AS "Last Touched"
FROM "Mikoshi/Contracts"
WHERE file.name = regexreplace(file.folder, "^.*/", "") AND file.name != "Contracts"
  AND (status = "active" OR status = "on-contract" OR contains(file.tags, "#on-contract") OR contains(file.tags, "#jacked-in"))
SORT file.mtime DESC
```

---

## Inbox

> [!inbox]- Raw capture (click to expand)
> ![[Inbox]]

---

## Directive Heatmap

![[Directive Heatmap]]