/* Stwdy web. Sections: storage · settings · theme · stats · tasks · audio · timer · views · settings UI · boot.
   localStorage keys (all prefixed "stwdy."): settings, todos, stats, notes, intention, view, timer, log, customPresets, wallpaper, setsec */
(() => {
"use strict";
const $ = (s, r = document) => r.querySelector(s);
const $$ = (s, r = document) => [...r.querySelectorAll(s)];
const reduced = () => matchMedia("(prefers-reduced-motion: reduce)").matches;

/* ---------- storage ---------- */
const store = {
  get(k, d) { try { const v = localStorage.getItem("stwdy." + k); return v == null ? d : JSON.parse(v); } catch { return d; } },
  set(k, v) { try { localStorage.setItem("stwdy." + k, JSON.stringify(v)); return true; } catch { return false; } }
};
let toastT;
function toast(msg) { const t = $("#toast"); t.textContent = msg; t.classList.add("on"); clearTimeout(toastT); toastT = setTimeout(() => t.classList.remove("on"), 2200); }

/* ---------- data ---------- */
const BUILTIN = [
  { id: "pomodoro", name: "Pomodoro (25/5)", focus: 25, short: 5, long: 15, rounds: 4 },
  { id: "rule5117", name: "Ultradian (51/17)", focus: 51, short: 17, long: 30, rounds: 3 },
  { id: "deepwork", name: "Deep Work (90/20)", focus: 90, short: 20, long: 30, rounds: 2 }
];
let custom = store.get("customPresets", []);
const QUOTES = [
  ["We are what we repeatedly do. Excellence, then, is not an act, but a habit.", "Will Durant"],
  ["It does not matter how slowly you go as long as you do not stop.", "Confucius"],
  ["Well begun is half done.", "Aristotle"], ["Nothing will work unless you do.", "Maya Angelou"],
  ["Do what you can, with what you have, where you are.", "Theodore Roosevelt"],
  ["Concentrate all your thoughts upon the work at hand.", "Alexander Graham Bell"],
  ["Wherever you are, be all there.", "Jim Elliot"], ["Focus on being productive instead of busy.", "Tim Ferriss"],
  ["Simplicity is the ultimate sophistication.", "Leonardo da Vinci"], ["It always seems impossible until it's done.", "Nelson Mandela"],
  ["You do not rise to the level of your goals. You fall to the level of your systems.", "James Clear"],
  ["Clarity about what matters provides clarity about what does not.", "Cal Newport"],
  ["The secret of getting ahead is getting started.", "Mark Twain"], ["Either you run the day or the day runs you.", "Jim Rohn"],
  ["Great things are done by a series of small things brought together.", "Vincent Van Gogh"],
  ["The only way to do great work is to love what you do.", "Steve Jobs"],
  ["The mind is everything. What you think you become.", "Buddha"], ["Quality is not an act, it is a habit.", "Aristotle"],
  ["Efficiency is doing things right; effectiveness is doing the right things.", "Peter Drucker"],
  ["If you fell down yesterday, stand up today.", "H. G. Wells"], ["Amateurs sit and wait for inspiration, the rest of us just get up and go to work.", "Stephen King"]
];
const BREAKS = ["Stretch your legs", "Drink some water", "Look out the window", "Take 5 deep breaths", "Rest your eyes", "Roll your shoulders"];
const FONTS = {
  rounded: 'ui-rounded,"SF Pro Rounded","Nunito","Segoe UI Variable Display","Segoe UI",system-ui,sans-serif',
  system: '-apple-system,"SF Pro Display","Segoe UI Variable Display","Segoe UI",system-ui,sans-serif',
  serif: 'ui-serif,"New York",Georgia,"Times New Roman",serif',
  mono: 'ui-monospace,"SF Mono",Menlo,Consolas,monospace'
};
const PALETTE = { neutral: [35, 75, 45], pastel: [60, 80, 62], vibrant: [90, 68, 50] }; // sat, dark L, light L
const GLASS = { glassmorphism: { bm: 1, bw: 1, sh: 10, ga: 0, hl: 0 }, frosted: { bm: 1.5, bw: 1.5, sh: 5, ga: .08, hl: 0 },
  liquid: { bm: .9, bw: 1, sh: 20, ga: .02, hl: .3 }, crystal: { bm: .7, bw: 2, sh: 2, ga: -.02, hl: .15 } };
const CHIMES = { bell: { type: "sine", n: [660, 880, 1100], step: .22, dur: .9 }, soft: { type: "triangle", n: [523, 659, 784], step: .3, dur: 1.2 },
  digital: { type: "square", n: [880, 880, 880], step: .18, dur: .12 }, wood: { type: "triangle", n: [440, 330], step: .15, dur: .25 } };

const DEF = { focus: 25, short: 5, long: 15, rounds: 4, goal: 4, goalMin: 120, preset: "pomodoro", autoStart: false,
  sound: true, volume: 70, chime: "bell", notify: false,
  theme: "auto", palette: "vibrant", hue: 265, glassStyle: "liquid", blur: 28, glass: 10, dim: 15, vignette: false, drift: true,
  bg: "mesh", bgHome: null, bgFocus: null, bgAmbient: null, wallBlur: 0, wallBright: 100,
  name: "", greeting: "", h24: false, quoteMin: 5, homeClock: true, homeQuote: true, homeRing: true, ringScale: 100,
  boxMargin: 12, focusStyle: "digits", font: "rounded", weight: "200", tscale: 100,
  showModes: true, showPresets: true, showCaption: true, showElapsed: false, showProgress: true, showDots: true, showIntention: true,
  showTask: true, showBreakIdea: true, showAdjust: true, showReset: true, showSkip: true,
  focusHue: 10, shortHue: 150, longHue: 215, tintL: 62,
  cornerTL: "clock", cornerTR: "off", cornerBL: "quote", cornerBR: "off", cornerStyle: "glass", cornerSize: 100,
  panelStyle: "glass", focusAlign: "center", panelScale: 100, panelOpacity: 100, panelRadius: 44, barThick: 8,
  ambSeconds: false, ambDate: true, ambGreeting: true, ambQuote: true, ambLabel: false, ambTimer: true,
  ambStyle: "glass", ambAlign: "center", ambDateStyle: "full", ambSize: 100, ambOpacity: 100 };
const S = Object.assign({}, DEF, store.get("settings", {}));
["bgHome", "bgFocus", "bgAmbient"].forEach(k => { if (!S[k]) S[k] = S.bg || "mesh"; });
const saveS = () => store.set("settings", S);

/* ---------- theme / appearance ---------- */
const mq = matchMedia("(prefers-color-scheme: light)");
const T = { mode: "focus", total: 0, remaining: 0, running: false, endAt: 0, round: 0, timer: null, wake: null };
let cur = "home", wall = null;
try { wall = JSON.parse(localStorage.getItem("stwdy.wallpaper")); } catch {}
function applyAll() {
  const b = document.body, st = b.style;
  const theme = S.theme === "auto" ? (mq.matches ? "light" : "dark") : S.theme;
  b.dataset.theme = document.documentElement.dataset.theme = theme;
  const [sat, dl, ll] = PALETTE[S.palette] || PALETTE.vibrant;
  st.setProperty("--hue", S.hue); st.setProperty("--accent", `hsl(${S.hue} ${sat}% ${theme === "dark" ? dl + 12 : ll}%)`);
  const g = GLASS[S.glassStyle] || GLASS.liquid;
  [["blur", S.blur + "px"], ["glass", S.glass / 100], ["dim", S.dim / 100], ["bm", g.bm], ["bw", g.bw], ["sh", g.sh], ["ga", g.ga], ["hl", g.hl],
   ["fw", S.weight], ["tff", FONTS[S.font] || FONTS.rounded], ["tscale", S.tscale / 100], ["rs", S.ringScale / 100], ["ascale", S.ambSize / 100], ["aop", S.ambOpacity / 100]]
    .forEach(([k, v]) => st.setProperty("--" + k, v));
  const th = { focus: S.focusHue, short: S.shortHue, long: S.longHue }[T.mode], ts = T.mode === "short" ? 70 : 75;
  st.setProperty("--th", `${th} ${ts}% ${S.tintL - (theme === "light" ? 14 : 0)}%`);
  b.dataset.bg = S[{ home: "bgHome", focus: "bgFocus", ambient: "bgAmbient" }[cur] || "bgHome"];
  if (S.drift && (cur === "ambient" || b.classList.contains("zen"))) b.dataset.drift = ""; else delete b.dataset.drift;
  if (S.vignette) b.dataset.vig = ""; else delete b.dataset.vig;
  $("#stage").dataset.style = S.focusStyle;
  [["fscale", S.panelScale / 100], ["fop", S.panelOpacity / 100], ["pr", S.panelRadius], ["bt", S.barThick], ["cws", S.cornerSize / 100]].forEach(([k, v]) => st.setProperty("--" + k, v));
  $("#panel").classList.toggle("minimal", S.panelStyle === "minimal"); $("#panelWrap").dataset.align = S.focusAlign; b.dataset.cw = S.cornerStyle;
  placeWidgets();
  $("#ambBox").dataset.align = S.ambAlign; $("#ambBox").classList.toggle("glass", S.ambStyle === "glass");
  st.setProperty("--om", S.boxMargin + "px");
  $$("[data-flag]").forEach(e => e.hidden = !S[e.dataset.flag]);
  const w = $("#wall"); w.style.backgroundImage = wall ? `url(${wall})` : "none";
  w.style.filter = `blur(${S.wallBlur}px) brightness(${S.wallBright / 100})`; w.style.transform = S.wallBlur ? "scale(1.08)" : "none";
  fitAll();
}
/* Shrinks a clock/timer's text only when it would overflow its box (--fit 0.2–1). Boxes themselves are
   width:fit-content with a max-width, so they grow/shrink with the text and keep their padding. Uses layout
   offsets (not bounding rects) so the running pulse's scale() doesn't skew the measurement. */
function fit(el) {
  const f = el.firstElementChild, l = el.lastElementChild; if (!f) return;
  el.style.setProperty("--fit", 1);
  let box = el.closest("[data-fbox]") || el, ratio = 1;
  const ring = el.closest(".ringWrap"), svg = ring && ring.querySelector("svg");
  if (svg && svg.getClientRects().length) { box = ring; ratio = .8; }
  const nat = l.offsetLeft + l.offsetWidth - f.offsetLeft; if (!(nat > 0)) return;
  const cs = getComputedStyle(box), pad = box === ring ? 0 : parseFloat(cs.paddingLeft) + parseFloat(cs.paddingRight);
  const avail = (box.clientWidth - pad) * ratio;
  if (avail > 0 && nat > avail) el.style.setProperty("--fit", Math.max(.2, avail / nat).toFixed(3));
}
const fitAll = () => $$(".clock,.tdigits").forEach(fit);
let rz; const refit = () => { cancelAnimationFrame(rz); rz = requestAnimationFrame(fitAll); };
addEventListener("resize", refit); addEventListener("orientationchange", () => setTimeout(refit, 250)); document.fonts?.ready.then(refit);
mq.addEventListener?.("change", applyAll);
function placeWidgets() {
  const hold = $("#cwHold"), used = new Set();
  $$(".slot").forEach(s => { const t = S["corner" + s.dataset.slot], w = t && t !== "off" ? $(`.cw[data-w="${t}"]`) : null;
    if (w && !used.has(t)) { used.add(t); if (w.parentNode !== s) s.append(w); } });
  $$(".cw").forEach(w => { if (!used.has(w.dataset.w) && w.parentNode !== hold) hold.append(w); });
}

/* ---------- stats ---------- */
const dayKey = d => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
let days = store.get("stats", {}), log = store.get("log", []);
const blank = () => ({ focusSeconds: 0, breakSeconds: 0, tasksCompleted: 0, focusRounds: 0 });
const dayStats = d => days[dayKey(d)] || blank();
const today = () => dayStats(new Date());
function bump(f, n = 1) { const k = dayKey(new Date()); days[k] = days[k] || blank(); days[k][f] = Math.max(0, days[k][f] + n); store.set("stats", days); }
const active = s => s.focusSeconds >= 60 || s.focusRounds > 0;
function streak() {
  const c = new Date(); c.setHours(12);
  if (!active(dayStats(c))) { c.setDate(c.getDate() - 1); if (!active(dayStats(c))) return 0; }
  let n = 0; while (active(dayStats(c))) { n++; c.setDate(c.getDate() - 1); } return n;
}
const score = () => { const t = today(); return Math.round((Math.min(1, t.focusRounds / (S.goal || 4)) * .7 + Math.min(1, t.tasksCompleted / 5) * .3) * 100); };
const fmtDur = s => { const h = Math.floor(s / 3600), m = Math.floor(s % 3600 / 60); return h ? `${h}h ${m}m` : m ? `${m}m` : `${s}s`; };

/* ---------- tasks ---------- */
let tasks = store.get("todos", []), filter = "all", newId = null;
const saveTasks = () => store.set("todos", tasks);
const uid = () => Date.now().toString(36) + Math.random().toString(36).slice(2, 6);
const mit = () => tasks.find(t => t.mit && !t.done);
function addTask(title) { title = title.trim(); if (!title) return; const t = { id: uid(), title, done: false, mit: false }; tasks.unshift(t); newId = t.id; }
function toggleTask(t) { t.done = !t.done; bump("tasksCompleted", t.done ? 1 : -1); saveTasks(); renderAll(); }
function renderTasks() {
  $$("#taskFilter button").forEach(b => b.classList.toggle("on", b.dataset.f === filter));
  const ul = $("#taskList"); ul.textContent = "";
  tasks.filter(t => filter === "all" || (filter === "done") === t.done).forEach(t => {
    const li = document.createElement("li"); li.className = (t.done ? "done " : "") + (t.id === newId ? "new" : "");
    const mk = (txt, title, fn, cls) => { const b = document.createElement("button"); b.textContent = txt; b.title = title; b.setAttribute("aria-label", title); if (cls) b.className = cls; b.onclick = fn; return b; };
    const sp = document.createElement("span"); sp.textContent = t.title;
    li.append(mk(t.done ? "✓" : "", "Toggle done", () => toggleTask(t), "chk"), sp,
      mk("▶", "Focus on this", () => { store.set("intention", t.title); $("#intention").value = t.title; show("focus"); }),
      mk(t.mit ? "★" : "☆", "Most important task", () => { const was = t.mit; tasks.forEach(x => x.mit = false); t.mit = !was; saveTasks(); renderAll(); }, t.mit ? "mit" : ""),
      mk("×", "Delete", () => { tasks = tasks.filter(x => x !== t); saveTasks(); renderAll(); }));
    ul.append(li);
  });
  newId = null;
  const open = tasks.filter(t => !t.done).length;
  $("#taskCount").textContent = `${open} open · ${tasks.length - open} done`;
}

/* ---------- audio ---------- */
let ac;
function unlockAudio() { try { ac = ac || new (window.AudioContext || window.webkitAudioContext)(); if (ac.state === "suspended") ac.resume(); } catch {} }
function chime(rev) {
  if (!S.sound) return; unlockAudio(); if (!ac) return;
  const c = CHIMES[S.chime] || CHIMES.bell, notes = rev ? [...c.n].reverse() : c.n;
  notes.forEach((f, i) => {
    const o = ac.createOscillator(), g = ac.createGain(), t = ac.currentTime + i * c.step, v = Math.max(.0002, S.volume / 100 * (c.type === "square" ? .12 : .3));
    o.type = c.type; o.frequency.value = f;
    g.gain.setValueAtTime(.0001, t); g.gain.exponentialRampToValueAtTime(v, t + .02); g.gain.exponentialRampToValueAtTime(.0001, t + c.dur);
    o.connect(g).connect(ac.destination); o.start(t); o.stop(t + c.dur + .1);
  });
}
function notify(title, body) {
  if (!S.notify || !("Notification" in window) || Notification.permission !== "granted") return;
  try { new Notification(title, { body }); } catch {}
}

/* ---------- digits: per-character spans, only changed characters animate ---------- */
function setDigits(el, txt) {
  if (!el || el.dataset.t === txt) return;
  const old = el.dataset.t || ""; el.dataset.t = txt; el.setAttribute("aria-label", txt);
  if (old.length !== txt.length || !el.firstChild) {
    el.textContent = ""; [...txt].forEach(c => { const s = document.createElement("span"); s.className = "d"; s.textContent = c; el.append(s); }); fit(el); return;
  }
  [...txt].forEach((c, i) => { const s = el.children[i]; if (s.textContent !== c) { s.textContent = c; if (!reduced()) { s.classList.remove("flip"); void s.offsetWidth; s.classList.add("flip"); } } });
  fit(el);
}

/* ---------- timer (timestamp-based so it survives throttling/reloads) ---------- */
const MODE_NAME = { focus: "Focus", short: "Short Break", long: "Long Break" };
const dur = m => Math.max(1, S[m]) * 60;
const fmt = s => `${String(Math.floor(s / 60)).padStart(2, "0")}:${String(s % 60).padStart(2, "0")}`;
const saveTimer = () => store.set("timer", { mode: T.mode, total: T.total, remaining: T.remaining, round: T.round, running: T.running, endAt: T.endAt });
let pulseT;
function pulse() {
  clearInterval(pulseT); document.body.classList.toggle("running", T.running);
  if (!T.running || reduced()) { document.body.classList.remove("up"); return; }
  const flip = () => document.body.classList.toggle("up"); document.body.classList.remove("up");
  requestAnimationFrame(() => document.body.classList.add("up")); pulseT = setInterval(flip, 1500);
}
function setMode(m) {
  stop(); T.mode = m; T.total = T.remaining = dur(m);
  $("#suggest").textContent = m === "focus" ? "" : `Break idea: ${BREAKS[Math.floor(Math.random() * BREAKS.length)]}`;
  applyAll(); saveTimer(); renderTimer();
}
function start() {
  unlockAudio(); if (T.running) return;
  if (T.remaining <= 0) T.remaining = T.total;
  T.endAt = Date.now() + T.remaining * 1000; T.running = true; T.timer = setInterval(tick, 250);
  if (S.notify && "Notification" in window && Notification.permission === "default") Notification.requestPermission();
  lockScreen(); pulse(); saveTimer(); renderTimer();
}
function stop() { clearInterval(T.timer); T.running = false; try { T.wake?.release(); } catch {} T.wake = null; pulse(); saveTimer(); }
function lockScreen() { if (T.running && !T.wake) navigator.wakeLock?.request("screen").then(l => { T.wake = l; l.addEventListener?.("release", () => T.wake = null); }).catch(() => {}); }
function tick() {
  const rem = Math.max(0, Math.ceil((T.endAt - Date.now()) / 1000)), d = T.remaining - rem;
  if (d > 0) { bump(T.mode === "focus" ? "focusSeconds" : "breakSeconds", d); T.remaining = rem; if (rem % 5 === 0) saveTimer(); }
  if (rem === 0) return complete();
  renderTimer();
}
function complete() {
  const wasFocus = T.mode === "focus";
  if (wasFocus) {
    bump("focusRounds"); T.round++;
    log.push({ t: Date.now(), min: Math.round(T.total / 60), what: store.get("intention", "") || mit()?.title || "" }); log = log.slice(-200); store.set("log", log);
    chime(false); notify("Focus round complete", "Time for a break."); toast("Focus round complete");
  } else { chime(true); notify("Break over", "Ready to focus?"); toast("Break over"); }
  nextPhase();
  if (S.autoStart) start();
  renderAll();
}
function nextPhase() { setMode(T.mode === "focus" ? (T.round % S.rounds === 0 ? "long" : "short") : "focus"); }
function adjust(m) {
  const d = m * 60; if (T.remaining + d < 60) return;
  T.remaining += d; T.total += d; if (T.running) T.endAt += d * 1000; saveTimer(); renderTimer();
}
function toggle() { T.running ? stop() : start(); renderAll(); }
function renderTimer() {
  const t = fmt(T.remaining), frac = T.total ? 1 - T.remaining / T.total : 0, el = Math.max(0, T.total - T.remaining);
  $$("[data-time]").forEach(e => setDigits(e, t));
  $$("[data-modeLabel]").forEach(e => e.textContent = MODE_NAME[T.mode]);
  $$("[data-toggle]").forEach(b => b.textContent = T.running ? "Pause" : T.remaining < T.total ? "Resume" : "Start");
  $$(".arc").forEach(a => a.style.strokeDashoffset = 100 * frac);
  $$("#pfill,#homeBar").forEach(e => e.style.width = frac * 100 + "%");
  $$("#modeSeg button").forEach(b => b.classList.toggle("on", b.dataset.mode === T.mode));
  const filled = T.mode === "long" ? S.rounds : T.round % S.rounds;
  $("#dots").innerHTML = Array.from({ length: S.rounds }, (_, i) => `<i class="${i < filled ? "on" : ""}"></i>`).join("");
  $("#elapsed").textContent = `Elapsed ${fmt(el)} / ${fmt(T.total)}`;
  const nt = $("#navTimer"); nt.hidden = !(T.running && cur !== "focus"); nt.textContent = `${MODE_NAME[T.mode]} ${t}`;
  document.title = T.running ? `${t} · ${MODE_NAME[T.mode]} — Stwdy` : "Stwdy";
  if (cur === "ambient") renderAmb();
}

/* ---------- views ---------- */
const VIEWS = ["home", "focus", "ambient", "tasks", "notes", "stats", "settings"];
let seq = 0;
function show(v) {
  if (!VIEWS.includes(v)) v = "home";
  const from = $(".view.on"), my = ++seq;
  $$(".tabs button").forEach(b => b.classList.toggle("on", b.dataset.view === v));
  store.set("view", v);
  const go = () => {
    if (my !== seq) return;
    $$(".view").forEach(e => e.classList.remove("on", "leave")); $("#" + v).classList.add("on");
    cur = v; applyAll(); renderAll(); scrollTo(0, 0);
  };
  if (!from || from.id === v || reduced()) go(); else { from.classList.add("leave"); setTimeout(go, 150); }
}
function setZen(on) {
  document.body.classList.toggle("zen", on); $("#zenExit").hidden = !on; applyAll();
  if (on && !document.fullscreenElement && S.zenFS) try { toggleFS(); } catch {}
}
const root = document.documentElement, canFS = !!(root.requestFullscreen || root.webkitRequestFullscreen);
function toggleFS() {
  const on = document.fullscreenElement || document.webkitFullscreenElement;
  try { const r = on ? (document.exitFullscreen || document.webkitExitFullscreen).call(document) : (root.requestFullscreen || root.webkitRequestFullscreen).call(root); r?.catch?.(() => {}); } catch {}
}
let qi = Math.floor(Math.random() * QUOTES.length), qTimer;
function renderQuote() { const [q, a] = QUOTES[qi]; $$("[data-quote]").forEach(e => e.textContent = `“${q}” — ${a}`); }
function nextQuote() { qi = (qi + 1) % QUOTES.length; renderQuote(); }
function startQuotes() { clearInterval(qTimer); qTimer = setInterval(nextQuote, Math.max(1, S.quoteMin) * 60000); }
const greetText = n => { const h = n.getHours(); return h < 5 ? "Still up" : h < 12 ? "Good morning" : h < 18 ? "Good afternoon" : "Good evening"; };
const clockText = (n, secs) => n.toLocaleTimeString([], { hour: S.h24 ? "2-digit" : "numeric", minute: "2-digit", ...(secs ? { second: "2-digit" } : {}), hour12: !S.h24 });
const DATEFMT = { full: { weekday: "long", month: "long", day: "numeric", year: "numeric" }, compact: { weekday: "short", month: "short", day: "numeric" }, numeric: { year: "numeric", month: "2-digit", day: "2-digit" } };
function renderAmb() {
  const n = new Date();
  setDigits($("#ambClock"), clockText(n, S.ambSeconds));
  $("#ambDate").textContent = n.toLocaleDateString([], DATEFMT[S.ambDateStyle] || DATEFMT.full);
  $("#ambGreet").textContent = greetText(n);
  const t = $("#ambTimer"); t.hidden = !(T.running && S.ambTimer); t.textContent = `${MODE_NAME[T.mode]} · ${fmt(T.remaining)}`;
}
function renderCorners(n) {
  setDigits($("#cwClock"), clockText(n, false)); $("#cwDate").textContent = n.toLocaleDateString([], DATEFMT.compact);
  const t = today(); $("#cwStats").textContent = `${t.focusRounds} / ${S.goal} rounds`; $("#cwStats2").textContent = `Streak ${streak()}d · Score ${score()}`;
  const ul = $("#cwTasks"); ul.textContent = "";
  const open = tasks.filter(x => !x.done).sort((p, q) => q.mit - p.mit).slice(0, 3);
  if (!open.length) ul.innerHTML = '<li><span class="muted">Nothing queued</span></li>';
  open.forEach(x => { const li = document.createElement("li"); li.textContent = (x.mit ? "★ " : "○ ") + x.title; ul.append(li); });
}
function renderClock() {
  const n = new Date(); setDigits($("#homeClock"), clockText(n, false)); renderCorners(n);
  $("#greeting").textContent = S.greeting || (S.name ? `${greetText(n)}, ${S.name}` : greetText(n));
  renderAmb();
}
function renderStats() {
  const t = today(), all = Object.values(days);
  $("#stFocus").textContent = fmtDur(t.focusSeconds); $("#stBreak").textContent = fmtDur(t.breakSeconds);
  $("#stTasks").textContent = t.tasksCompleted; $("#stRounds").textContent = `${t.focusRounds} / ${S.goal}`;
  $("#stScore").textContent = score(); const st = streak(); $("#stStreak").textContent = st + (st === 1 ? " day" : " days");
  const bars = [...Array(7)].map((_, i) => { const d = new Date(); d.setDate(d.getDate() - (6 - i)); return { d, s: dayStats(d), i }; });
  const max = Math.max(60, ...bars.map(b => b.s.focusSeconds));
  $("#chart").innerHTML = bars.map(b => `<div class="${b.i === 6 ? "today" : ""}" title="${fmtDur(b.s.focusSeconds)}">${Math.round(b.s.focusSeconds / 60)}<i style="height:${b.s.focusSeconds / max * 100}%"></i>${b.d.toLocaleDateString([], { weekday: "short" })}</div>`).join("");
  $("#weekSum").textContent = `This week: ${fmtDur(bars.reduce((a, b) => a + b.s.focusSeconds, 0))}`;
  const sum = all.reduce((a, s) => a + s.focusSeconds, 0), act = all.filter(active);
  $("#stAll").textContent = fmtDur(sum); $("#stBest").textContent = fmtDur(Math.max(0, ...all.map(s => s.focusSeconds)));
  $("#stAvg").textContent = fmtDur(act.length ? Math.round(act.reduce((a, s) => a + s.focusSeconds, 0) / act.length) : 0);
  const k = dayKey(new Date()), ul = $("#sessions"); ul.textContent = "";
  const todays = log.filter(l => dayKey(new Date(l.t)) === k).reverse();
  if (!todays.length) ul.innerHTML = '<li><span class="muted">No completed rounds yet today.</span></li>';
  todays.forEach(l => { const li = document.createElement("li"), a = document.createElement("span"), b = document.createElement("span");
    a.textContent = `${new Date(l.t).toLocaleTimeString([], { hour: "numeric", minute: "2-digit" })}  ${l.what || "Focus"}`; b.textContent = l.min + "m"; li.append(a, b); ul.append(li); });
}
function renderHome() {
  const m = mit(), t = today();
  $("#homeMit").textContent = m ? m.title : "None set"; $("#homeMitDone").hidden = !m;
  $("#homeScore").textContent = `Focus score ${score()} · streak ${streak()}d`;
  const rp = Math.min(100, t.focusRounds / (S.goal || 1) * 100), mp = Math.min(100, t.focusSeconds / 60 / (S.goalMin || 1) * 100);
  $("#homeRoundsBar").style.width = rp + "%"; $("#homeMinBar").style.width = mp + "%";
  $("#homeRoundsBar").style.background = $("#homeMinBar").style.background = "var(--accent)";
  $("#homeRounds").textContent = `Rounds ${t.focusRounds} of ${S.goal}`; $("#homeMin").textContent = `Focus ${Math.floor(t.focusSeconds / 60)} of ${S.goalMin} min`;
}
function renderAll() {
  renderTimer(); renderTasks(); renderStats(); renderClock(); renderHome();
  const cur2 = mit() || tasks.find(x => !x.done), p = $("#mitPill");
  p.textContent = cur2 ? `${cur2.mit ? "★" : "○"}  Focusing on: ${cur2.title}` : "＋  Add a task";
  const v = $("#notepad").value, nw = v.trim().split(/\s+/).filter(Boolean).length;
  $("#noteCount").textContent = `${nw} word${nw === 1 ? "" : "s"} · ${v.length} characters`;
}
function fillPresets() {
  const all = [...BUILTIN, ...custom], sel = $("#presetSel");
  sel.innerHTML = all.map(p => `<option value="${p.id}">${p.name.replace(/</g, "&lt;")}</option>`).join("") + '<option value="custom">Custom (current)</option>';
  sel.value = all.some(p => p.id === S.preset) ? S.preset : "custom";
}
function applyPreset(id) {
  const p = [...BUILTIN, ...custom].find(x => x.id === id); S.preset = p ? p.id : "custom";
  if (p) Object.assign(S, { focus: p.focus, short: p.short, long: p.long, rounds: p.rounds });
  saveS(); T.round = 0; setMode("focus"); fillPresets(); if (cur === "settings") renderSettings();
}

/* ---------- settings UI (schema-driven) ---------- */
const CW = "clock:Clock,quote:Quote,stats:Today stats,tasks:Up next,off:Off";
const BGS = "mesh:Accent mesh,dusk:Dusk,ocean:Ocean,sunrise:Sunrise,forest:Forest,graphite:Graphite,mono:Black / White";
const SEC = {
  Timer: [["h", "Durations"], ["focus", "Focus (min)", "n", 1, 240], ["short", "Short break (min)", "n", 1, 60], ["long", "Long break (min)", "n", 1, 90], ["rounds", "Rounds before long break", "n", 1, 12],
    ["h", "Goals"], ["goal", "Round goal (score target)", "n", 1, 16], ["goalMin", "Daily focus goal (min)", "n", 10, 720],
    ["h", "Flow"], ["autoStart", "Auto-start next session", "b"], ["h", "Presets"], ["@presets"]],
  Focus: [["h", "Display"], ["focusStyle", "Timer style", "s", "digits:Large digits,ring:Progress ring"], ["tscale", "Timer size", "r", 50, 160, "%"],
    ["weight", "Digit weight", "s", "100:UltraLight,200:Thin,300:Light,400:Regular,500:Medium,600:Semibold,700:Bold"], ["font", "Digit font", "s", "rounded:Rounded,system:System,serif:Serif,mono:Mono"],
    ["h", "Panel"], ["panelStyle", "Panel style", "s", "glass:Glass,minimal:Minimal"], ["focusAlign", "Alignment", "s", "left:Left,center:Center,right:Right"], ["panelScale", "Panel scale", "r", 60, 120, "%"], ["panelOpacity", "Panel opacity", "r", 30, 100, "%"], ["panelRadius", "Corner radius", "r", 8, 64, "px"], ["barThick", "Progress bar thickness", "r", 3, 16, "px"],
    ["h", "Corner widgets"], ["cornerTL", "Top left", "s", CW], ["cornerTR", "Top right", "s", CW], ["cornerBL", "Bottom left", "s", CW], ["cornerBR", "Bottom right", "s", CW], ["cornerStyle", "Widget style", "s", "glass:Glass,plain:Plain"], ["cornerSize", "Widget size", "r", 60, 140, "%"],
    ["h", "Show"], ["showModes", "Mode picker", "b"], ["showPresets", "Preset menu", "b"], ["showCaption", "Mode caption", "b"], ["showElapsed", "Elapsed time", "b"], ["showProgress", "Progress bar", "b"],
    ["showDots", "Round dots", "b"], ["showIntention", "Session intention", "b"], ["showTask", "MIT pill", "b"], ["showBreakIdea", "Break ideas", "b"], ["showAdjust", "Quick adjust (−1m/+5m/+15m)", "b"], ["showReset", "Reset button", "b"], ["showSkip", "Skip button", "b"],
    ["h", "Timer colors"], ["focusHue", "Focus hue", "r", 0, 360], ["shortHue", "Short break hue", "r", 0, 360], ["longHue", "Long break hue", "r", 0, 360], ["tintL", "Timer brightness", "r", 35, 85]],
  Home: [["h", "Greeting"], ["name", "Your name", "t"], ["greeting", "Custom greeting (overrides)", "t"], ["h24", "24-hour clock", "b"],
    ["h", "Show"], ["homeClock", "Clock", "b"], ["homeQuote", "Quote", "b"], ["homeRing", "Timer ring", "b"], ["ringScale", "Ring size", "r", 60, 130, "%"], ["quoteMin", "New quote every (min)", "n", 1, 120]],
  Ambient: [["h", "Clock"], ["ambStyle", "Widget style", "s", "glass:Glass panel,minimal:Minimal"], ["ambAlign", "Alignment", "s", "left:Left,center:Center,right:Right"],
    ["ambSize", "Clock size", "r", 40, 130, "%"], ["ambOpacity", "Widget opacity", "r", 30, 100, "%"], ["ambSeconds", "Show seconds", "b"], ["ambDateStyle", "Date format", "s", "full:Full,compact:Compact,numeric:Numeric"],
    ["h", "Show"], ["ambGreeting", "Greeting", "b"], ["ambDate", "Date", "b"], ["ambQuote", "Quote", "b"], ["ambLabel", "Focus label", "b"], ["ambTimer", "Running timer", "b"], ["drift", "Slow background drift", "b"]],
  Look: [["h", "Theme"], ["theme", "Appearance", "s", "auto:Auto,light:Light,dark:Dark"], ["palette", "Palette", "s", "neutral:Neutral,pastel:Pastel,vibrant:Vibrant"], ["hue", "Accent hue", "r", 0, 360],
    ["glassStyle", "Glass style", "s", "glassmorphism:Glassmorphism,frosted:Frosted,liquid:Liquid,crystal:Crystal"], ["blur", "Glass blur", "r", 0, 50, "px"], ["glass", "Glass opacity", "r", 2, 40, "%"],
    ["h", "Layout"], ["boxMargin", "Clock & timer margin", "r", 0, 64, "px"],
    ["h", "Backgrounds"], ["bgHome", "Home", "s", BGS], ["bgFocus", "Focus", "s", BGS], ["bgAmbient", "Ambient", "s", BGS], ["dim", "Dim", "r", 0, 70, "%"], ["vignette", "Vignette", "b"],
    ["h", "Wallpaper"], ["@act", "Photo wallpaper", "pickWall", "Choose image"], ["@act", "Remove wallpaper", "clearWall", "Remove"], ["wallBlur", "Wallpaper blur", "r", 0, 30, "px"], ["wallBright", "Wallpaper brightness", "r", 30, 130, "%"]],
  Sound: [["sound", "Chimes", "b"], ["chime", "Chime", "s", "bell:Bell,soft:Soft,digital:Digital,wood:Wood"], ["volume", "Volume", "r", 0, 100, "%"], ["@act", "Preview", "testChime", "Play"],
    ["notify", "Desktop notifications", "b"], ["zenFS", "Fullscreen when entering Zen", "b"]],
  Data: [["@act", "Backup (all data)", "backup", "Export JSON"], ["@act", "Restore from backup", "restore", "Import JSON"], ["@act", "Erase everything", "wipe", "Erase"],
    ["h", "Keyboard"], ["@help", "<kbd>1</kbd>–<kbd>7</kbd> switch views · <kbd>Space</kbd> start/pause · <kbd>R</kbd> reset · <kbd>S</kbd> skip · <kbd>Z</kbd> Zen · <kbd>F</kbd> fullscreen · <kbd>Esc</kbd> exit Zen"]]
};
const ACT = {
  pickWall: () => $("#wallFile").click(), clearWall: () => { wall = null; try { localStorage.removeItem("stwdy.wallpaper"); } catch {} applyAll(); toast("Wallpaper removed"); },
  testChime: () => chime(false),
  backup: () => { const o = {}; for (let i = 0; i < localStorage.length; i++) { const k = localStorage.key(i); if (k.startsWith("stwdy.")) o[k] = localStorage.getItem(k); }
    const a = Object.assign(document.createElement("a"), { href: URL.createObjectURL(new Blob([JSON.stringify(o)], { type: "application/json" })), download: `stwdy-backup-${dayKey(new Date())}.json` }); a.click(); },
  restore: () => $("#importFile").click(),
  wipe: () => { if (confirm("Erase all Stwdy data in this browser?")) { Object.keys(localStorage).filter(k => k.startsWith("stwdy.")).forEach(k => localStorage.removeItem(k)); location.reload(); } }
};
let setSec = store.get("setsec", "Timer"); if (!SEC[setSec]) setSec = "Timer";
function onSet(k, v) {
  S[k] = v; saveS();
  if (["focus", "short", "long", "rounds"].includes(k)) { S.preset = "custom"; saveS(); fillPresets(); if (!T.running) setMode(T.mode); }
  if (k === "quoteMin") startQuotes();
  if (k === "notify" && v && "Notification" in window) Notification.requestPermission();
  applyAll(); renderAll();
}
function renderSettings() {
  const nav = $("#setNav"); nav.textContent = "";
  Object.keys(SEC).forEach(n => { const b = document.createElement("button"); b.textContent = n; b.className = n === setSec ? "on" : ""; b.onclick = () => { setSec = n; store.set("setsec", n); renderSettings(); }; nav.append(b); });
  const body = $("#setBody"); body.textContent = "";
  SEC[setSec].forEach(row => {
    const [k, label, type, a, b2, unit] = row;
    if (k === "h") { const h = document.createElement("h3"); h.textContent = label; return body.append(h); }
    if (k === "@help") { const p = document.createElement("p"); p.className = "help"; p.innerHTML = label; return body.append(p); }
    if (k === "@presets") {
      const add = document.createElement("button"); add.className = "btn"; add.textContent = "Save current as preset…";
      add.onclick = () => { const name = (prompt("Preset name", `${S.focus}/${S.short}`) || "").trim().slice(0, 40); if (!name) return;
        const p = { id: "c" + uid(), name, focus: S.focus, short: S.short, long: S.long, rounds: S.rounds }; custom.push(p); store.set("customPresets", custom); S.preset = p.id; saveS(); fillPresets(); renderSettings(); toast("Preset saved"); };
      body.append(add);
      custom.forEach(p => { const r = document.createElement("div"), s = document.createElement("span"), x = document.createElement("button"), use = document.createElement("button");
        r.className = "prow"; s.textContent = `${p.name} — ${p.focus}/${p.short}/${p.long} ×${p.rounds}`; use.className = x.className = "btn"; use.textContent = "Use"; x.textContent = "×"; x.setAttribute("aria-label", "Delete preset");
        use.onclick = () => applyPreset(p.id); x.onclick = () => { custom = custom.filter(c => c.id !== p.id); store.set("customPresets", custom); if (S.preset === p.id) S.preset = "custom"; saveS(); fillPresets(); renderSettings(); };
        const g = document.createElement("span"); g.className = "row"; g.append(use, x); r.append(s, g); body.append(r); });
      return;
    }
    const r = document.createElement("div"); r.className = "r"; const sp = document.createElement("span"); sp.textContent = label; r.append(sp);
    if (k === "@act") { const bt = document.createElement("button"); bt.className = "btn"; bt.textContent = b2; bt.onclick = ACT[type]; r.append(bt); return body.append(r); }
    let el;
    if (type === "b") { el = Object.assign(document.createElement("input"), { type: "checkbox", checked: !!S[k] }); el.onchange = () => onSet(k, el.checked); }
    else if (type === "n") { el = Object.assign(document.createElement("input"), { type: "number", min: a, max: b2, value: S[k], inputMode: "numeric" }); el.onchange = () => { const v = Math.min(b2, Math.max(a, Math.round(+el.value) || a)); el.value = v; onSet(k, v); }; }
    else if (type === "r") { el = Object.assign(document.createElement("input"), { type: "range", min: a, max: b2, value: S[k] }); const val = document.createElement("span"); val.className = "val"; val.textContent = S[k] + (unit || "");
      el.oninput = () => { val.textContent = el.value + (unit || ""); onSet(k, +el.value); }; r.append(el, val); return body.append(r); }
    else if (type === "s") { el = document.createElement("select"); a.split(",").forEach(o => { const [v, l] = o.split(":"); el.add(new Option(l, v)); }); el.value = S[k]; el.onchange = () => onSet(k, el.value); }
    else { el = Object.assign(document.createElement("input"), { type: "text", value: S[k] || "", maxLength: 60 }); el.oninput = () => onSet(k, el.value); }
    r.append(el); body.append(r);
  });
}

/* ---------- boot ---------- */
function bind() {
  $$(".tabs button").forEach(b => b.onclick = () => show(b.dataset.view));
  $$("[data-go]").forEach(b => b.onclick = () => show(b.dataset.go));
  $$("[data-toggle]").forEach(b => b.onclick = toggle);
  $$("#modeSeg button").forEach(b => b.onclick = () => setMode(b.dataset.mode));
  $$("[data-adj]").forEach(b => b.onclick = () => adjust(+b.dataset.adj));
  $$("[data-quote]").forEach(e => e.onclick = nextQuote);
  $("#navTimer").onclick = () => show("focus");
  $("#resetBtn").onclick = () => { setMode(T.mode); renderAll(); };
  $("#skipBtn").onclick = () => { const r = T.running; nextPhase(); if (r) start(); renderAll(); };
  $("#presetSel").onchange = e => applyPreset(e.target.value);
  $("#intention").value = store.get("intention", ""); $("#intention").oninput = e => store.set("intention", e.target.value);
  $("#mitPill").onclick = () => { const t = mit() || tasks.find(x => !x.done); if (t) { toggleTask(t); toast("Task completed"); } else show("tasks"); };
  $("#homeMitDone").onclick = () => { const m = mit(); if (m) { toggleTask(m); toast("MIT completed"); } };
  $("#taskAdd").onclick = () => { addTask($("#taskIn").value); $("#taskIn").value = ""; saveTasks(); renderAll(); };
  $("#taskIn").onkeydown = e => { if (e.key === "Enter") $("#taskAdd").click(); };
  $("#bulkAdd").onclick = () => { $("#bulkIn").value.split(/\r?\n/).reverse().forEach(addTask); $("#bulkIn").value = ""; saveTasks(); renderAll(); };
  $("#clearDone").onclick = () => { tasks = tasks.filter(t => !t.done); saveTasks(); renderAll(); };
  $$("#taskFilter button").forEach(b => b.onclick = () => { filter = b.dataset.f; renderTasks(); });
  $("#notepad").value = store.get("notes", ""); $("#notepad").oninput = e => { store.set("notes", e.target.value); renderAll(); };
  $("#noteCopy").onclick = () => navigator.clipboard?.writeText($("#notepad").value).then(() => toast("Copied"), () => toast("Copy failed"));
  $("#zenBtn").onclick = () => setZen(true); $("#zenExit").onclick = () => setZen(false);
  if (canFS) { $("#fsBtn").hidden = false; $("#fsBtn").onclick = toggleFS; }
  $("#csvBtn").onclick = () => {
    const rows = ["Date,FocusSeconds,BreakSeconds,TasksCompleted,Rounds", ...Object.keys(days).sort().map(k => `${k},${days[k].focusSeconds},${days[k].breakSeconds},${days[k].tasksCompleted},${days[k].focusRounds}`)];
    Object.assign(document.createElement("a"), { href: URL.createObjectURL(new Blob([rows.join("\n")], { type: "text/csv" })), download: "stwdy-stats.csv" }).click();
  };
  $("#resetStats").onclick = () => { if (confirm("Reset all stats?")) { days = {}; log = []; store.set("stats", days); store.set("log", log); renderAll(); } };
  $("#wallFile").onchange = e => { const f = e.target.files[0]; if (!f) return; const img = new Image(), url = URL.createObjectURL(f);
    img.onload = () => { const r = Math.min(1, 1600 / Math.max(img.width, img.height)), c = document.createElement("canvas"); c.width = img.width * r; c.height = img.height * r;
      c.getContext("2d").drawImage(img, 0, 0, c.width, c.height); const d = c.toDataURL("image/jpeg", .8);
      try { localStorage.setItem("stwdy.wallpaper", JSON.stringify(d)); wall = d; applyAll(); toast("Wallpaper set"); } catch { toast("Image too large to store"); } URL.revokeObjectURL(url); };
    img.onerror = () => toast("Could not read image"); img.src = url; e.target.value = ""; };
  $("#importFile").onchange = e => { const f = e.target.files[0]; if (!f) return; f.text().then(t => { const o = JSON.parse(t);
    Object.keys(o).filter(k => k.startsWith("stwdy.")).forEach(k => localStorage.setItem(k, o[k])); location.reload(); }).catch(() => toast("Invalid backup file")); };
  document.addEventListener("visibilitychange", () => { if (!document.hidden && T.running) { tick(); lockScreen(); } });
  document.addEventListener("keydown", e => {
    if (e.metaKey || e.ctrlKey || e.altKey) return;
    const tag = (e.target.tagName || "").toUpperCase();
    if (e.key === "Escape") { setZen(false); return; }
    if (["INPUT", "TEXTAREA", "SELECT"].includes(tag) || e.target.isContentEditable) return;
    const k = e.key.toLowerCase();
    if (/^[1-7]$/.test(k)) show(VIEWS[+k - 1]);
    else if (k === " " && tag !== "BUTTON") { e.preventDefault(); toggle(); }
    else if (k === "r") { setMode(T.mode); renderAll(); } else if (k === "s") $("#skipBtn").click();
    else if (k === "z") setZen(!document.body.classList.contains("zen")); else if (k === "f" && canFS) toggleFS();
  });
}
function restoreTimer() {
  const sv = store.get("timer", null);
  if (!sv || !MODE_NAME[sv.mode] || !(sv.total > 0)) return setMode("focus");
  Object.assign(T, { mode: sv.mode, total: sv.total, remaining: Math.min(sv.total, Math.max(0, sv.remaining)), round: sv.round || 0 });
  if (sv.running && sv.endAt) { T.endAt = sv.endAt; T.running = true; T.timer = setInterval(tick, 250); lockScreen(); pulse(); tick(); }
}
bind(); fillPresets(); restoreTimer(); applyAll(); renderQuote(); startQuotes(); renderSettings();
setInterval(renderClock, 1000);
show(store.get("view", "home"));
})();
