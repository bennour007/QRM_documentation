/*
 * scorm.js: minimal SCORM 1.2 bridge for the chapter presentations.
 *
 * What it reports to Moodle (nothing is graded):
 *   - lesson_status: "incomplete" on first launch, "completed" once the last slide is reached
 *   - lesson_location: the current slide, so students resume where they left off
 *   - suspend_data: the state of the self-check questions (set by selfcheck.js)
 *   - session_time
 *
 * Outside an LMS (local preview) no API is found and everything falls back to
 * localStorage, so the page works exactly the same.
 */
(function () {
  "use strict";

  function findAPI(win) {
    var tries = 0;
    while (win && !win.API && win.parent && win.parent !== win && tries < 10) {
      win = win.parent;
      tries++;
    }
    return win && win.API ? win.API : null;
  }

  var api = null;
  try {
    api = findAPI(window) || (window.opener ? findAPI(window.opener) : null);
  } catch (e) {
    api = null; // cross-origin parent
  }

  var started = Date.now();
  var active = false;
  var finished = false;
  var storeKey = "qrm-scorm:" + location.pathname;

  function get(key) {
    if (!active) return "";
    try { return String(api.LMSGetValue(key) || ""); } catch (e) { return ""; }
  }
  function set(key, value) {
    if (!active) return false;
    try { return api.LMSSetValue(key, String(value)) === "true"; } catch (e) { return false; }
  }
  function commit() {
    if (!active) return;
    try { api.LMSCommit(""); } catch (e) { /* ignore */ }
  }

  function local() {
    try { return JSON.parse(localStorage.getItem(storeKey) || "{}"); } catch (e) { return {}; }
  }
  function saveLocal(obj) {
    try { localStorage.setItem(storeKey, JSON.stringify(obj)); } catch (e) { /* ignore */ }
  }

  if (api) {
    try { var r = api.LMSInitialize(""); active = r === "true" || r === true; } catch (e) { active = false; }
    if (active) {
      var status = get("cmi.core.lesson_status");
      if (status === "" || status === "not attempted") {
        set("cmi.core.lesson_status", "incomplete");
        commit();
      }
    }
  }

  function sessionTime() {
    var s = Math.round((Date.now() - started) / 1000);
    var h = Math.floor(s / 3600), m = Math.floor((s % 3600) / 60), r = s % 60;
    function pad(n, w) { n = String(n); while (n.length < w) n = "0" + n; return n; }
    return pad(h, 4) + ":" + pad(m, 2) + ":" + pad(r, 2);
  }

  var commitTimer = null;
  function commitSoon() {
    if (!active) return;
    clearTimeout(commitTimer);
    commitTimer = setTimeout(commit, 1500);
  }

  var QRMScorm = {
    connected: active,

    getLocation: function () {
      return active ? get("cmi.core.lesson_location") : (local().location || "");
    },
    setLocation: function (loc) {
      if (active) { set("cmi.core.lesson_location", loc); commitSoon(); }
      else { var o = local(); o.location = loc; saveLocal(o); }
    },

    getState: function () {
      var raw = active ? get("cmi.suspend_data") : (local().state || "");
      try { return raw ? JSON.parse(raw) : null; } catch (e) { return null; }
    },
    setState: function (obj) {
      var raw = JSON.stringify(obj);
      if (active) {
        if (raw.length <= 4096) { set("cmi.suspend_data", raw); commitSoon(); }
      } else { var o = local(); o.state = raw; saveLocal(o); }
    },

    isCompleted: function () {
      var s = active ? get("cmi.core.lesson_status") : (local().completed ? "completed" : "");
      return s === "completed" || s === "passed";
    },
    complete: function () {
      if (QRMScorm.isCompleted()) return;
      if (active) { set("cmi.core.lesson_status", "completed"); commit(); }
      else { var o = local(); o.completed = true; saveLocal(o); }
    },

    reset: function () {
      if (active) { set("cmi.suspend_data", ""); set("cmi.core.lesson_location", ""); commit(); }
      else { saveLocal({}); }
    },

    finish: function () {
      if (!active || finished) return;
      finished = true;
      set("cmi.core.session_time", sessionTime());
      // "suspend" keeps the answers and position for the next visit, also after completion
      set("cmi.core.exit", "suspend");
      commit();
      try { api.LMSFinish(""); } catch (e) { /* ignore */ }
    }
  };

  window.addEventListener("pagehide", QRMScorm.finish);
  window.addEventListener("beforeunload", QRMScorm.finish);

  window.QRMScorm = QRMScorm;
})();
