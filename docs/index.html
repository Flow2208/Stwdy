/* Stwdy web — core. Sections: storage, settings/theme, stats, tasks, timer, audio, views, boot. */
(() => {
"use strict";
const $ = (s, r = document) => r.querySelector(s);
const $$ = (s, r = document) => [...r.querySelectorAll(s)];

/* ---------- storage (every access guarded; Safari private mode can throw) ---------- */
const store = {
  get(k, d) { try { const v = localStorage.getItem("stwdy." + k); return v == null ? d : JSON.parse(v); } catch { return d; } },
  set(k, v) { try { localStorage.setItem("stwdy." + k, JSON.stringify(v)); } catch {} }
};

/* ---------- data ---------- */
const PRESETS = [
  { id: "pomodoro", name: "Pomodoro (25/5)", focus: 25, short: 5, long: 15, rounds: 4 },
  { id: "rule5117", name: "Ultradian (51/17)", focus: 51, short: 17, long: 30, rounds: 3 },
  { id: "deepwork", name: "Deep Work (90/20)", focus: 90, short: 20, long: 30, rounds: 2 },
  { id: "custom", name: "Custom" }
];
const QUOTES = [
  ["We are what we repeatedly do. Excellence, then, is not an act, but a habit.", "Will Durant"],
  ["It does not matter how slowly you go as long as you do not stop.", "Confucius"],
  ["Well begun is half done.", "Aristotle"],
  ["Nothing will work unless you do.", "Maya Angelou"],
  ["Do what you can, with what you have, where you are.", "Theodore Roosevelt"],
  ["Wherever you are, be all there.", "Jim Elliot"],
  ["Focus on being productive instead of busy.", "Tim Ferriss"],
  ["Simplicity is the ultimate sophistication.", "Leonardo da Vinci"],
  ["It always seems impossible until it's done.", "Nelson Mandela"],
  ["Clarity about what matters provides clarity about what does not.", "Cal Newport"],
  ["The secret of getting ahead is getting started.", "Mark Twain"],
  ["Either you run the day or the day runs you.", "Jim Rohn"],
  ["Efficiency is doing things right; effectiveness is doing the right things.", "Peter Drucker"],
  ["If you fell down yesterday, stand up today.", "H. G. Wells"],
  ["The mind is everything. What you think you become.", "Buddha"]
];
const BREAKS = ["Stand up and stretch your back.", "Look at something 20 feet away for 20 seconds.", "Drink a glass of water.",
  "Take five slow breaths.", "Walk to a window.", "Roll your shoulders and shake out your hands."];
const TINT = { focus: [10, 75, 60], short: [150, 70, 48], long: [215, 75, 58] };
const PALETTE = { neutral: [35, 75, 45], pastel: [60, 80, 60], vibrant: [90, 62, 50] }; // sat, darkL, lightL

const DEF = { focus: 25, short: 5, long: 15, rounds: 4, goal: 4, preset: "pomodoro", autoStart: false, sound: true,
  theme: "auto", palette: "vibrant", hue: 265, bg: "mesh", blur: 28, glass: 10, dim: 15, name: "", h24: false, quoteMin: 5, zen: false };
const S = Object.assign({}, DEF, store.get("settings", {}));
const saveS = () => store.set("settings", S);

/* ---------- theme ---------- */
const mq = matchMedia("(prefers-color-scheme: light)");
function applyTheme() {
  const b = document.body, r = document.documentElement.style;
  const theme = S.theme === "auto" ? (mq.matches ? "light" : "dark") : S.theme;
  b.dataset.theme = document.documentElement.dataset.theme = theme;
  b.dataset.bg = S.bg;
  const [sat, dl, ll] = PALETTE[S.palette] || PALETTE.vibrant;
  r.setProperty("--hue", S.hue); r.setProperty("--sat", sat + "%");
  r.setProperty("--blur", S.blur + "px"); r.setProperty("--glass", S.glass / 100); r.setProperty("--dim", S.dim / 100);
  r.setProperty("--accentL", (theme === "dark" ? dl : ll) + "%");
  document.body.style.setProperty("--accent", `hsl(${S.hue} ${sat}% ${theme === "dark" ? dl + 10 : ll}%)`);
}
mq.addEventListener?.("change", applyTheme);

/* ---------- stats (day-keyed, same model as the Mac app) ---------- */
const dayKey = d => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
let days = store.get("stats", {});
const blank = () => ({ focusSeconds: 0, breakSeconds: 0, tasksCompleted: 0, focusRounds: 0 });
const dayStats = d => days[dayKey(d)] || blank();
const today = () => dayStats(new Date());
function bump(field, n = 1) {
  const k = dayKey(new Date()); days[k] = days[k] || blank();
  days[k][field] = Math.max(0, days[k][field] + n);
  store.set("stats", days);
}
const active = s => s.focusSeconds >= 60 || s.focusRounds > 0;
function streak() {
  const c = new Date(); c.setHours(12);
  if (!active(dayStats(c))) { c.setDate(c.getDate() - 1); if (!active(dayStats(c))) return 0; }
  let n = 0; while (active(dayStats(c))) { n++; c.setDate(c.getDate() - 1); } return n;
}
function score() {
  const t = today();
  return Math.round((Math.min(1, t.focusRounds / (S.goal || 4)) * 0.7 + Math.min(1, t.tasksCompleted / 5) * 0.3) * 100);
}
const fmtDur = s => { const h = Math.floor(s / 3600), m = Math.floor(s % 3600 / 60); return h ? `${h}h ${m}m` : m ? `${m}m` : `${s}s`; };

/* ---------- tasks ---------- */
let tasks = store.get("todos", []);
const saveT = () => store.set("todos", tasks);
const uid = () => Date.now().toString(36) + Math.random().toString(36).slice(2, 6);
const mit = () => tasks.find(t => t.mit && !t.done);
function addTask(title) { title = title.trim(); if (title) tasks.unshift({ id: uid(), title, done: false, mit: false }); }
function renderTasks() {
  const ul = $("#taskList"); ul.textContent = "";
  tasks.forEach(t => {
    const li = document.createElement("li"); if (t.done) li.className = "done";
    const chk = Object.assign(document.createElement("button"), { className: "chk", textContent: t.done ? "✓" : "", title: "Toggle" });
    chk.onclick = () => { t.done = !t.done; bump("tasksCompleted", t.done ? 1 : -1); saveT(); renderAll(); };
    const sp = Object.assign(document.createElement("span"), { textContent: t.title });
    const star = Object.assign(document.createElement("button"), { textContent: t.mit ? "★" : "☆", title: "Make MIT" });
    if (t.mit) star.className = "mit";
    star.onclick = () => { const was = t.mit; tasks.forEach(x => x.mit = false); t.mit = !was; saveT(); renderAll(); };
    const del = Object.assign(document.createElement("button"), { textContent: "×", title: "Delete" });
    del.onclick = () => { tasks = tasks.filter(x => x !== t); saveT(); renderAll(); };
    li.append(chk, sp, star, del); ul.append(li);
  });
  const open = tasks.filter(t => !t.done).length;
  $("#taskCount").textContent = `${open} open · ${tasks.length - open} done`;
}

/* ---------- audio (needs a user gesture to unlock on iOS) ---------- */
let ac;
function unlockAudio() { try { ac = ac || new (window.AudioContext || window.webkitAudioContext)(); if (ac.state === "suspended") ac.resume(); } catch {} }
function chime(notes) {
  if (!S.sound || !ac) return;
  notes.forEach((f, i) => {
    const o = ac.createOscillator(), g = ac.createGain(), t = ac.currentTime + i * 0.22;
    o.type = "sine"; o.frequency.value = f;
    g.gain.setValueAtTime(0.0001, t); g.gain.exponentialRampToValueAtTime(0.25, t + 0.02); g.gain.exponentialRampToValueAtTime(0.0001, t + 0.9);
    o.connect(g).connect(ac.destination); o.start(t); o.stop(t + 1);
  });
}

/* ---------- timer (timestamp-based, so it stays correct if Safari throttles tabs) ---------- */
const T = { mode: "focus", total: 0, remaining: 0, running: false, endAt: 0, round: 0, timer: null, wake: null };
const MODE_NAME = { focus: "Focus", short: "Short Break", long: "Long Break" };
const dur = m => Math.max(1, S[m]) * 60;
function setMode(m, keepRunning) {
  stop(); T.mode = m; T.total = T.remaining = dur(m);
  document.documentElement.style.setProperty("--tint", `hsl(${TINT[m][0]} ${TINT[m][1]}% ${TINT[m][2]}%)`);
  document.body.style.setProperty("--tint", `hsl(${TINT[m][0]} ${TINT[m][1]}% ${TINT[m][2]}%)`);
  $("#suggest").textContent = m === "focus" ? "" : BREAKS[Math.floor(Math.random() * BREAKS.length)];
  if (keepRunning) start(); else renderTimer();
}
function start() {
  unlockAudio(); if (T.running) return;
  T.endAt = Date.now() + T.remaining * 1000; T.running = true;
  T.timer = setInterval(tick, 250);
  navigator.wakeLock?.request("screen").then(l => T.wake = l).catch(() => {});
  renderTimer();
}
function stop() {
  clearInterval(T.timer); T.running = false;
  try { T.wake?.release(); } catch {} T.wake = null;
}
function tick() {
  const rem = Math.max(0, Math.ceil((T.endAt - Date.now()) / 1000)), d = T.remaining - rem;
  if (d > 0) { bump(T.mode === "focus" ? "focusSeconds" : "breakSeconds", d); T.remaining = rem; }
  if (rem === 0) return complete();
  renderTimer();
}
function complete() {
  const wasFocus = T.mode === "focus";
  if (wasFocus) { bump("focusRounds"); T.round++; chime([660, 880, 1100]); } else chime([880, 660]);
  advance(wasFocus);
  if (S.autoStart) start();
  renderAll();
}
function advance() {
  const next = T.mode === "focus" ? (T.round % S.rounds === 0 ? "long" : "short") : "focus";
  setMode(next);
}
function adjust(mins) {
  const d = mins * 60;
  if (T.remaining + d < 60) return;
  T.remaining += d; T.total += d; if (T.running) T.endAt += d * 1000; renderTimer();
}
const fmtClock = s => `${String(Math.floor(s / 60)).padStart(2, "0")}:${String(s % 60).padStart(2, "0")}`;
const CIRC = 2 * Math.PI * 46, CIRC_S = 2 * Math.PI * 44;
function renderTimer() {
  const t = fmtClock(T.remaining), frac = T.total ? 1 - T.remaining / T.total : 0;
  $$("[data-time]").forEach(e => e.textContent = t);
  $$("[data-modeLabel]").forEach(e => e.textContent = MODE_NAME[T.mode]);
  $$("[data-toggle]").forEach(b => b.textContent = T.running ? "Pause" : "Start");
  $$(".arc").forEach(a => { const c = a.getAttribute("r") == 46 ? CIRC : CIRC_S; a.style.strokeDasharray = c; a.style.strokeDashoffset = c * frac; });
  $$("#modeSeg button").forEach(b => b.classList.toggle("on", b.dataset.mode === T.mode));
  $("#dots").innerHTML = Array.from({ length: S.rounds }, (_, i) => `<i class="${i < T.round % S.rounds || (T.round && T.round % S.rounds === 0 && T.mode === "long") ? "on" : ""}"></i>`).join("");
  document.title = T.running ? `${t} · ${MODE_NAME[T.mode]} — Stwdy` : "Stwdy";
}

/* ---------- views ---------- */
function show(v) {
  $$(".view").forEach(e => e.classList.toggle("on", e.id === v));
  $$(".tabs button").forEach(b => b.classList.toggle("on", b.dataset.view === v));
  store.set("view", v); renderAll(); scrollTo(0, 0);
}
function setZen(on) { S.zen = on; document.body.classList.toggle("zen", on); $("#zenExit").hidden = !on; saveS(); }
let quoteIdx = Math.floor(Math.random() * QUOTES.length);
function renderQuote() { const [q, a] = QUOTES[quoteIdx]; $$("[data-quote]").forEach(e => e.textContent = `“${q}” — ${a}`); }
function renderClock() {
  const n = new Date(), o = { hour: "2-digit", minute: "2-digit", hour12: !S.h24 };
  const txt = n.toLocaleTimeString([], o).replace(/^0(?=\d:)/, "");
  $("#homeClock").textContent = txt; $("#ambClock").textContent = txt;
  $("#ambDate").textContent = n.toLocaleDateString([], { weekday: "long", month: "long", day: "numeric" });
  const h = n.getHours(), g = h < 5 ? "Still up" : h < 12 ? "Good morning" : h < 18 ? "Good afternoon" : "Good evening";
  $("#greeting").textContent = S.name ? `${g}, ${S.name}` : g;
}
function renderStats() {
  const t = today();
  $("#stFocus").textContent = fmtDur(t.focusSeconds); $("#stBreak").textContent = fmtDur(t.breakSeconds);
  $("#stTasks").textContent = t.tasksCompleted; $("#stRounds").textContent = t.focusRounds;
  $("#stScore").textContent = score(); $("#stStreak").textContent = streak() + (streak() === 1 ? " day" : " days");
  const bars = [...Array(7)].map((_, i) => { const d = new Date(); d.setDate(d.getDate() - (6 - i)); return { d, s: dayStats(d), i }; });
  const max = Math.max(60, ...bars.map(b => b.s.focusSeconds));
  $("#chart").innerHTML = bars.map(b => `<div class="${b.i === 6 ? "today" : ""}"><i style="height:${b.s.focusSeconds / max * 100}%" title="${fmtDur(b.s.focusSeconds)}"></i>${b.d.toLocaleDateString([], { weekday: "narrow" })}</div>`).join("");
}
function renderAll() {
  renderTimer(); renderTasks(); renderStats(); renderClock();
  const m = mit();
  $("#homeMit").textContent = m ? m.title : "None set";
  $("#homeScore").textContent = `Focus score ${score()} · streak ${streak()}d`;
  $("#mitPill").textContent = m ? `★ ${m.title}` : "";
  $("#ambFocus").textContent = T.running ? `${MODE_NAME[T.mode]} · ${fmtClock(T.remaining)}` : "";
  const nw = $("#notepad").value.trim().split(/\s+/).filter(Boolean).length;
  $("#noteCount").textContent = `${nw} words · ${$("#notepad").value.length} characters`;
}
function fillPresets() {
  $("#presetSel").innerHTML = PRESETS.map(p => `<option value="${p.id}">${p.name}</option>`).join("");
  $("#presetSel").value = S.preset;
}
function syncSettingsForm() {
  $$("[data-set]").forEach(el => { const v = S[el.dataset.set]; el.type === "checkbox" ? el.checked = !!v : el.value = v; });
}

/* ---------- boot ---------- */
function bind() {
  $$(".tabs button").forEach(b => b.onclick = () => show(b.dataset.view));
  $$("[data-go]").forEach(b => b.onclick = () => show(b.dataset.go));
  $$("[data-toggle]").forEach(b => b.onclick = () => { T.running ? (stop(), renderTimer()) : start(); });
  $$("#modeSeg button").forEach(b => b.onclick = () => setMode(b.dataset.mode));
  $$("[data-adj]").forEach(b => b.onclick = () => adjust(+b.dataset.adj));
  $("#resetBtn").onclick = () => setMode(T.mode);
  $("#skipBtn").onclick = () => { const r = T.running; advance(); if (r) start(); renderAll(); };
  $("#presetSel").onchange = e => {
    const p = PRESETS.find(x => x.id === e.target.value); S.preset = p.id;
    if (p.focus) Object.assign(S, { focus: p.focus, short: p.short, long: p.long, rounds: p.rounds });
    saveS(); syncSettingsForm(); T.round = 0; setMode("focus");
  };
  $("#intention").value = store.get("intention", "");
  $("#intention").oninput = e => store.set("intention", e.target.value);
  $("#taskAdd").onclick = () => { addTask($("#taskIn").value); $("#taskIn").value = ""; saveT(); renderAll(); };
  $("#taskIn").onkeydown = e => { if (e.key === "Enter") $("#taskAdd").click(); };
  $("#bulkAdd").onclick = () => { $("#bulkIn").value.split(/\r?\n/).reverse().forEach(addTask); $("#bulkIn").value = ""; saveT(); renderAll(); };
  $("#clearDone").onclick = () => { tasks = tasks.filter(t => !t.done); saveT(); renderAll(); };
  $("#notepad").value = store.get("notes", "");
  $("#notepad").oninput = e => { store.set("notes", e.target.value); renderAll(); };
  $("#zenBtn").onclick = () => setZen(true); $("#zenExit").onclick = () => setZen(false);
  $("#csvBtn").onclick = () => {
    const rows = ["Date,FocusSeconds,BreakSeconds,TasksCompleted,Rounds", ...Object.keys(days).sort().map(k => `${k},${days[k].focusSeconds},${days[k].breakSeconds},${days[k].tasksCompleted},${days[k].focusRounds}`)];
    const a = Object.assign(document.createElement("a"), { href: URL.createObjectURL(new Blob([rows.join("\n")], { type: "text/csv" })), download: "stwdy-stats.csv" });
    a.click();
  };
  $("#resetStats").onclick = () => { if (confirm("Reset all stats?")) { days = {}; store.set("stats", days); renderAll(); } };
  $$("[data-set]").forEach(el => el.oninput = () => {
    const k = el.dataset.set; S[k] = el.type === "checkbox" ? el.checked : el.type === "number" || el.type === "range" ? +el.value : el.value;
    if (["focus", "short", "long", "rounds"].includes(k)) { S.preset = "custom"; $("#presetSel").value = "custom"; if (!T.running) setMode(T.mode); }
    if (k === "quoteMin") startQuotes();
    saveS(); applyTheme(); renderAll();
  });
  document.addEventListener("visibilitychange", () => { if (!document.hidden && T.running) tick(); });
}
let qTimer;
function startQuotes() {
  clearInterval(qTimer);
  qTimer = setInterval(() => { quoteIdx = (quoteIdx + 1) % QUOTES.length; renderQuote(); }, Math.max(1, S.quoteMin) * 60000);
}
applyTheme(); fillPresets(); syncSettingsForm(); bind(); setMode("focus"); renderQuote(); startQuotes();
setInterval(renderClock, 1000);
setZen(S.zen && false); show(store.get("view", "home"));
})();
