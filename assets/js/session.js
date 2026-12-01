/* ==========================================================================
   CampuShare - Simulated session guard (HU001)
   1. Access guard: app.html only opens with an active session. Without one,
      the page is hidden and the student is sent to login.html, so the app
      navigation (top menu and bottom tab bar) is never shown before login.
   2. Inactivity timeout: after IDLE_LIMIT_MS without activity a warning
      dialog appears; if the student does not answer within WARNING_MS the
      session is closed and login.html explains why.
   Session data lives only in sessionStorage (removed when the tab closes).
   ========================================================================== */
(function () {
  "use strict";

  const EMAIL_KEY = "campushare.email";
  const ACTIVITY_KEY = "campushare.lastActivity";
  const IDLE_LIMIT_MS = 5 * 60 * 1000; // 5 minutes without activity
  const WARNING_MS = 60 * 1000;         // warning shown during the last minute
  const SECTIONS = ["catalog", "publish", "loans", "chat"];

  function read(key) {
    try {
      return sessionStorage.getItem(key);
    } catch (error) {
      return null;
    }
  }

  function write(key, value) {
    try {
      sessionStorage.setItem(key, value);
    } catch (error) {
      // Storage blocked: the guard already sent the user to login.
    }
  }

  function clearSession() {
    try {
      sessionStorage.removeItem(EMAIL_KEY);
      sessionStorage.removeItem(ACTIVITY_KEY);
    } catch (error) {
      // ignore
    }
  }

  function goToLogin(reason) {
    let url = "login.html?motivo=" + reason;
    const section = window.location.hash.slice(1);
    if (SECTIONS.indexOf(section) !== -1) {
      url += "&next=" + section;
    }
    window.location.replace(url);
  }

  /* ---------- 1. Access guard (runs before the page is painted) ---------- */
  const lastActivity = Number(read(ACTIVITY_KEY)) || 0;
  if (!read(EMAIL_KEY)) {
    document.documentElement.hidden = true;
    goToLogin("sesion");
    return;
  }
  if (lastActivity && Date.now() - lastActivity > IDLE_LIMIT_MS) {
    document.documentElement.hidden = true;
    clearSession();
    goToLogin("inactividad");
    return;
  }

  /* ---------- 2. Inactivity timeout ---------- */
  let lastSeen = Date.now();
  let lastSaved = 0;
  let warningOpen = false;

  function registerActivity() {
    if (warningOpen) {
      return; // only "Seguir conectado" extends the session once warned
    }
    lastSeen = Date.now();
    if (lastSeen - lastSaved > 15000) {
      lastSaved = lastSeen;
      write(ACTIVITY_KEY, String(lastSeen));
    }
  }

  function setupTimeout() {
    const dialog = document.getElementById("session-dialog");
    const countdown = document.getElementById("session-countdown");
    const keepButton = document.getElementById("session-keep");
    const logoutButton = document.getElementById("session-logout");
    let closing = false;

    function keepAlive() {
      warningOpen = false;
      lastSaved = 0;
      registerActivity();
    }

    function expire(reason) {
      closing = true;
      clearSession();
      if (reason === "manual") {
        window.location.replace("index.html");
      } else {
        window.location.replace("login.html?motivo=inactividad");
      }
    }

    ["pointerdown", "keydown", "scroll", "touchstart", "mousemove"].forEach(function (type) {
      document.addEventListener(type, registerActivity, { passive: true, capture: true });
    });

    keepButton.addEventListener("click", function () {
      dialog.close();
    });
    logoutButton.addEventListener("click", function () {
      expire("manual");
    });
    // Closing the warning in any way (button, Esc, backdrop) counts as activity
    dialog.addEventListener("close", function () {
      if (!closing) {
        keepAlive();
      }
    });

    // Checking elapsed time (instead of one long timer) also works when the
    // browser slows down timers in background tabs.
    setInterval(function () {
      const idle = Date.now() - lastSeen;
      if (idle >= IDLE_LIMIT_MS) {
        expire("timeout");
        return;
      }
      if (idle >= IDLE_LIMIT_MS - WARNING_MS) {
        countdown.textContent = String(Math.ceil((IDLE_LIMIT_MS - idle) / 1000));
        if (!warningOpen) {
          warningOpen = true;
          if (!dialog.open) {
            dialog.showModal();
          }
          keepButton.focus();
        }
      }
    }, 1000);

    registerActivity();
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", setupTimeout);
  } else {
    setupTimeout();
  }
})();
