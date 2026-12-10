/*
 * selfcheck.js: interactive, ungraded self-check questions for the chapter slides.
 *
 * selfcheck.lua turns each placeholder into a ".sc-card"; this script adds the
 * behaviour:
 *   sc   click an option; a wrong option is marked and you may try again
 *   mc   select options, then "Check"
 *   num  type a number, then "Check" (or Enter); comma or point as decimal mark
 * It also keeps a progress pill, fills the ".selfcheck-summary" results slide,
 * and stores state/position through window.QRMScorm (scorm.js).
 */
(function () {
  "use strict";

  var cards = [];
  var byId = {};
  var state = { v: 1, q: {} };
  var scorm = window.QRMScorm || null;

  /* ---------- helpers ---------- */

  function el(tag, cls, text) {
    var e = document.createElement(tag);
    if (cls) e.className = cls;
    if (text != null) e.textContent = text;
    return e;
  }
  function qs(root, sel) { return root.querySelector(sel); }
  function qsa(root, sel) { return Array.prototype.slice.call(root.querySelectorAll(sel)); }

  function parseNumber(s) {
    s = String(s || "").trim().replace(/[\s\u00a0'%]/g, "");
    if (s === "") return NaN;
    if (/^-?\d{1,3}(,\d{3})+(\.\d+)?$/.test(s)) s = s.replace(/,/g, "");       // 2,460 or 2,460.5
    else if (/^-?\d{1,3}(\.\d{3})+(,\d+)?$/.test(s)) s = s.replace(/\./g, "").replace(",", "."); // 2.460,5
    else s = s.replace(",", ".");                                                   // 76,4
    return /^-?\d*\.?\d+$/.test(s) ? parseFloat(s) : NaN;
  }

  function formatNumber(x) {
    var s = String(x);
    return s.replace(/\B(?=(\d{3})+(?!\d))/g, function (m, off) {
      return s.indexOf(".") >= 0 && off > s.indexOf(".") ? "" : "\u2009";
    });
  }

  function record(card) {
    var r = state.q[card.qid];
    if (!r) { r = state.q[card.qid] = { a: 0, f: null, d: 0 }; }
    return r;
  }

  function save() {
    if (scorm) scorm.setState(state);
    updateProgress();
    renderSummaries();
  }

  /* ---------- card UI ---------- */

  function setStatus(card, text, kind) {
    card.status.textContent = text;
    card.status.className = "sc-status" + (kind ? " is-" + kind : "");
  }

  function showFeedback(card) {
    card.root.classList.add("show-feedback");
  }

  function lock(card) {
    card.root.classList.add("is-locked");
    card.checkBtn && (card.checkBtn.hidden = true);
    card.retryBtn.hidden = true;
    card.revealBtn.hidden = true;
    if (card.input) card.input.disabled = true;
    card.opts.forEach(function (o) { o.setAttribute("tabindex", "-1"); o.setAttribute("aria-disabled", "true"); });
  }

  function markAll(card, chosen) {
    card.opts.forEach(function (o) {
      var c = o.dataset.correct === "1";
      o.classList.remove("is-selected", "is-wrong");
      if (c) o.classList.add(chosen && chosen.indexOf(o) < 0 ? "is-missed" : "is-correct");
    });
  }

  function solved(card, firstTry) {
    var r = record(card);
    if (r.f === null) r.f = 1;
    r.d = 1;
    markAll(card, null);
    if (card.type === "num") card.input.classList.add("is-correct");
    setStatus(card, firstTry ? "Correct, well done!" : "Correct!", "good");
    showFeedback(card);
    lock(card);
    card.root.classList.add("pop");
    save();
  }

  function wrongAttempt(card) {
    var r = record(card);
    if (r.f === null) r.f = 0;
    card.root.classList.remove("shake");
    void card.root.offsetWidth; // restart animation
    card.root.classList.add("shake");
    card.revealBtn.hidden = false;
    save();
  }

  function reveal(card) {
    var r = record(card);
    if (r.f === null) r.f = 0;
    r.d = 2;
    markAll(card, null);
    if (card.type === "num") {
      card.input.value = formatNumber(card.answer);
      card.input.classList.remove("is-wrong");
      card.input.classList.add("is-revealed");
    }
    setStatus(card, "Here is the answer. Read the explanation below.", "info");
    showFeedback(card);
    lock(card);
    save();
  }

  function attempt(card) {
    var r = record(card);
    r.a += 1;
    return r.a === 1;
  }

  function initCard(root) {
    var card = {
      root: root,
      qid: root.dataset.qid,
      type: root.dataset.type,
      title: root.dataset.title || root.dataset.qid,
      opts: qsa(root, ".sc-opt"),
    };

    var actions = el("div", "sc-actions");
    card.status = el("span", "sc-status");
    card.status.setAttribute("aria-live", "polite");
    card.retryBtn = el("button", "sc-btn sc-btn-ghost", "Try again");
    card.revealBtn = el("button", "sc-btn sc-btn-ghost", "Show answer");
    card.retryBtn.hidden = true;
    card.revealBtn.hidden = true;

    if (card.type === "sc") {
      card.opts.forEach(function (o) {
        o.setAttribute("role", "button");
        o.setAttribute("tabindex", "0");
        o.addEventListener("click", function () {
          if (root.classList.contains("is-locked") || o.classList.contains("is-wrong")) return;
          var first = attempt(card);
          if (o.dataset.correct === "1") { solved(card, first); }
          else {
            o.classList.add("is-wrong");
            o.setAttribute("aria-disabled", "true");
            setStatus(card, "Not quite. Try another option.", "bad");
            wrongAttempt(card);
          }
        });
      });
    }

    if (card.type === "mc") {
      card.checkBtn = el("button", "sc-btn", "Check");
      card.opts.forEach(function (o) {
        o.setAttribute("role", "checkbox");
        o.setAttribute("aria-checked", "false");
        o.setAttribute("tabindex", "0");
        o.addEventListener("click", function () {
          if (root.classList.contains("is-locked") || root.classList.contains("is-checked")) return;
          o.classList.toggle("is-selected");
          o.setAttribute("aria-checked", o.classList.contains("is-selected") ? "true" : "false");
        });
      });
      card.checkBtn.addEventListener("click", function () {
        var chosen = card.opts.filter(function (o) { return o.classList.contains("is-selected"); });
        if (!chosen.length) { setStatus(card, "Select at least one option.", "bad"); return; }
        var first = attempt(card);
        var ok = card.opts.every(function (o) {
          return (o.dataset.correct === "1") === o.classList.contains("is-selected");
        });
        if (ok) { solved(card, first); return; }
        var wrong = 0;
        chosen.forEach(function (o) { if (o.dataset.correct !== "1") { o.classList.add("is-wrong"); wrong++; } });
        var nCorrect = card.opts.filter(function (o) { return o.dataset.correct === "1"; }).length;
        var hit = chosen.length - wrong;
        setStatus(card, wrong
          ? "Not quite: " + wrong + " of your choices " + (wrong === 1 ? "is" : "are") + " wrong (marked)."
          : "Good so far, but you found " + hit + " of the " + nCorrect + " correct statements.", "bad");
        root.classList.add("is-checked");
        card.checkBtn.hidden = true;
        card.retryBtn.hidden = false;
        wrongAttempt(card);
      });
      card.retryBtn.addEventListener("click", function () {
        root.classList.remove("is-checked");
        card.opts.forEach(function (o) { o.classList.remove("is-wrong"); });
        card.retryBtn.hidden = true;
        card.checkBtn.hidden = false;
        setStatus(card, "", "");
      });
    }

    if (card.type === "num") {
      var box = qs(root, ".sc-num");
      card.answer = parseFloat(box.dataset.answer);
      card.tol = Math.abs(parseFloat(box.dataset.tolerance || "0")) || 0;
      card.input = el("input", "sc-input");
      card.input.type = "text";
      card.input.setAttribute("inputmode", "decimal");
      card.input.setAttribute("autocomplete", "off");
      card.input.setAttribute("aria-label", "Your answer");
      card.input.placeholder = "Your answer";
      box.appendChild(card.input);
      if (box.dataset.unit) box.appendChild(el("span", "sc-unit", box.dataset.unit));
      card.checkBtn = el("button", "sc-btn", "Check");
      var check = function () {
        if (root.classList.contains("is-locked")) return;
        var x = parseNumber(card.input.value);
        if (isNaN(x)) { setStatus(card, "Please type a number.", "bad"); return; }
        var first = attempt(card);
        if (Math.abs(x - card.answer) <= card.tol + 1e-9) { card.input.classList.remove("is-wrong"); solved(card, first); }
        else {
          card.input.classList.add("is-wrong");
          setStatus(card, "Not quite. Check your calculation and try again.", "bad");
          wrongAttempt(card);
        }
      };
      card.checkBtn.addEventListener("click", check);
      card.input.addEventListener("keydown", function (e) {
        e.stopPropagation(); // keep typing away from the slide shortcuts
        if (e.key === "Enter") { e.preventDefault(); check(); }
      });
      card.input.addEventListener("input", function () { card.input.classList.remove("is-wrong"); });
    }

    // keyboard: Enter/Space on an option acts like a click (and does not change slide)
    card.opts.forEach(function (o) {
      o.addEventListener("keydown", function (e) {
        if (e.key === "Enter" || e.key === " ") { e.preventDefault(); e.stopPropagation(); o.click(); }
      });
    });

    card.revealBtn.addEventListener("click", function () { reveal(card); });

    if (card.checkBtn) actions.appendChild(card.checkBtn);
    actions.appendChild(card.retryBtn);
    actions.appendChild(card.revealBtn);
    actions.appendChild(card.status);
    var fb = qs(root, ".sc-feedback");
    root.insertBefore(actions, fb);
    var fbLabel = el("div", "sc-feedback-label", "Why?");
    fb.insertBefore(fbLabel, fb.firstChild);

    root.addEventListener("animationend", function () { root.classList.remove("shake", "pop"); });

    cards.push(card);
    byId[card.qid] = card;
  }

  /* restore a card from saved state (shown as answered, with the explanation) */
  function restore(card) {
    var r = state.q[card.qid];
    if (!r || !r.d) return;
    markAll(card, null);
    if (card.type === "num") {
      card.input.value = formatNumber(card.answer);
      card.input.classList.add(r.d === 1 ? "is-correct" : "is-revealed");
    }
    setStatus(card, r.d === 1 ? (r.f ? "You got this right first time." : "You solved this one.") :
      "You looked at the answer for this one.", r.d === 1 ? "good" : "info");
    showFeedback(card);
    lock(card);
  }

  function resetAll() {
    state = { v: 1, q: {} };
    if (scorm) { scorm.setState(state); }
    location.reload();
  }

  /* ---------- progress pill ---------- */

  var pill = null;
  function updateProgress() {
    if (!cards.length) return;
    if (!pill) {
      pill = el("div", "sc-progress");
      pill.setAttribute("title", "Self-check questions answered");
      document.body.appendChild(pill);
    }
    var done = cards.filter(function (c) { var r = state.q[c.qid]; return r && r.d; }).length;
    pill.innerHTML = "";
    var bar = el("span", "sc-progress-bar");
    var fill = el("span", "sc-progress-fill");
    fill.style.width = Math.round(100 * done / cards.length) + "%";
    bar.appendChild(fill);
    pill.appendChild(el("span", "sc-progress-label", "Self-checks " + done + "/" + cards.length));
    pill.appendChild(bar);
    pill.classList.toggle("is-complete", done === cards.length);
  }

  /* ---------- results slide ---------- */

  function slideIndexOf(node) {
    var R = window.Reveal;
    var section = node.closest("section.slide") || node.closest("section");
    if (!R || !section || !R.getIndices) return null;
    return R.getIndices(section);
  }

  function renderSummaries() {
    qsa(document, ".selfcheck-summary").forEach(function (box) {
      var n = cards.length;
      var first = 0, solvedN = 0, revealed = 0;
      cards.forEach(function (c) {
        var r = state.q[c.qid];
        if (!r) return;
        if (r.f === 1) first++;
        if (r.d === 1) solvedN++;
        if (r.d === 2) revealed++;
      });
      var open = n - solvedN - revealed;
      var pct = n ? Math.round(100 * first / n) : 0;

      box.innerHTML = "";
      box.classList.add("sc-summary");

      var top = el("div", "sc-summary-top");
      var ring = el("div", "sc-ring");
      ring.style.setProperty("--pct", pct);
      ring.appendChild(el("span", "sc-ring-value", first + "/" + n));
      ring.appendChild(el("span", "sc-ring-label", "first try"));
      top.appendChild(ring);

      var msg = el("div", "sc-summary-msg");
      var head;
      if (open === n) head = "You have not tried any self-checks yet.";
      else if (open > 0) head = "You have " + open + " self-check" + (open === 1 ? "" : "s") + " left.";
      else if (first === n) head = "Perfect: every question right on the first try!";
      else if (pct >= 70) head = "Great work: you know the core ideas of this chapter.";
      else head = "Good start: revisit the topics marked below.";
      msg.appendChild(el("p", "sc-summary-head", head));
      msg.appendChild(el("p", "sc-summary-sub",
        "Right first time: " + first + " · Solved after a retry: " + (solvedN - first < 0 ? 0 : solvedN - first) +
        " · Answer shown: " + revealed + " · Not tried: " + open));
      msg.appendChild(el("p", "sc-summary-note", "Nothing here is graded. Click a question to go back to it."));
      top.appendChild(msg);
      box.appendChild(top);

      var list = el("ol", "sc-summary-list");
      cards.forEach(function (c) {
        var r = state.q[c.qid] || {};
        var kind = !r.d ? "open" : (r.f === 1 ? "first" : (r.d === 1 ? "retry" : "shown"));
        var li = el("li", "sc-chip is-" + kind);
        li.appendChild(el("span", "sc-chip-icon", { open: "\u2022", first: "\u2713", retry: "\u21bb", shown: "!" }[kind]));
        li.appendChild(el("span", "sc-chip-text", c.title));
        li.setAttribute("role", "link");
        li.setAttribute("tabindex", "0");
        var go = function () {
          var idx = slideIndexOf(c.root);
          if (idx && window.Reveal) window.Reveal.slide(idx.h, idx.v);
        };
        li.addEventListener("click", go);
        li.addEventListener("keydown", function (e) { if (e.key === "Enter") { e.stopPropagation(); go(); } });
        list.appendChild(li);
      });
      box.appendChild(list);

      var reset = el("button", "sc-btn sc-btn-ghost sc-reset", "Clear my answers and start again");
      reset.addEventListener("click", function () {
        if (window.confirm("Clear all your self-check answers?")) resetAll();
      });
      box.appendChild(reset);
    });
  }

  /* ---------- Reveal integration: resume + completion ---------- */

  function toast(text, actionText, action) {
    var t = el("div", "sc-toast");
    t.appendChild(el("span", null, text));
    if (actionText) {
      var b = el("button", "sc-btn sc-btn-small", actionText);
      b.addEventListener("click", function () { action(); t.remove(); });
      t.appendChild(b);
    }
    var x = el("button", "sc-toast-close", "\u00d7");
    x.setAttribute("aria-label", "Close");
    x.addEventListener("click", function () { t.remove(); });
    t.appendChild(x);
    document.body.appendChild(t);
    setTimeout(function () { t.classList.add("is-fading"); }, 7000);
    setTimeout(function () { t.remove(); }, 8000);
  }

  function withReveal(fn) {
    var tries = 0;
    (function wait() {
      var R = window.Reveal;
      if (R && R.isReady && R.isReady()) return fn(R);
      if (tries++ < 200) setTimeout(wait, 100);
    })();
  }

  function onSlide(R) {
    var i = R.getIndices();
    if (scorm) {
      scorm.setLocation(i.h + "." + (i.v || 0));
      if (R.isLastSlide()) scorm.complete();
    }
  }

  function start() {
    var saved = scorm && scorm.getState();
    if (saved && saved.v === 1 && saved.q) state = saved;

    qsa(document, ".sc-card").forEach(initCard);
    cards.forEach(restore);
    updateProgress();
    renderSummaries();

    withReveal(function (R) {
      var loc = scorm ? scorm.getLocation() : "";
      var m = /^(\d+)\.(\d+)$/.exec(loc || "");
      var startH = R.getIndices().h;
      if (m && (+m[1] > 0) && startH === 0) {
        R.slide(+m[1], +m[2]);
        toast("Welcome back! You are where you left off.", "Start from the beginning", function () { R.slide(0, 0); });
      }
      R.on("slidechanged", function () { onSlide(R); renderSummaries(); });
      onSlide(R);
    });
  }

  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", start);
  else start();
})();
