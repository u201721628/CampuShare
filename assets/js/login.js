/* ==========================================================================
   CampuShare - Simulated login (HU001)
   There is no user system: the form only checks that the email belongs to a
   university domain (*.edu.pe or *.edu) and then opens the demo app.
   The email is kept in sessionStorage only to greet the student in the demo;
   it is removed when the browser tab is closed.
   Security in the design:
   - After MAX_ATTEMPTS rejected attempts the form is locked for LOCK_MS.
     The counter is kept in localStorage so reloading the page does not
     skip the lock (only a counter and a time are stored, no credentials).
   - Shows why the student arrived here (no session or inactivity timeout).
   ========================================================================== */
(function () {
  "use strict";

  const INSTITUTIONAL_EMAIL = /^[^\s@]+@([a-z0-9-]+\.)+(edu\.pe|edu)$/i;
  const MAX_ATTEMPTS = 3;
  const LOCK_MS = 60 * 1000;
  const GUARD_KEY = "campushare.loginGuard";
  const SECTIONS = ["catalog", "publish", "loans", "chat"];
  const REASONS = {
    sesion: { kind: "info", text: "Inicia sesión con tu correo institucional para entrar a CampuShare." },
    inactividad: { kind: "warn", text: "Tu sesión se cerró por inactividad. Vuelve a ingresar para continuar." }
  };

  const form = document.getElementById("login-form");
  const email = document.getElementById("email");
  const password = document.getElementById("password");
  const emailField = document.getElementById("email-field");
  const passwordField = document.getElementById("password-field");
  const emailHint = document.getElementById("email-hint");
  const passwordHint = document.getElementById("password-hint");
  const togglePassword = document.getElementById("toggle-password");
  const forgotLink = document.getElementById("forgot-link");
  const toastRegion = document.getElementById("toast-region");
  const alertBox = document.getElementById("login-alert");
  const alertText = document.getElementById("login-alert-text");
  const submitButton = form.querySelector("button[type='submit']");
  const params = new URLSearchParams(window.location.search);
  let guard = loadGuard();
  let lockTimer = null;

  /* ---------- Failed attempts and temporary lock ---------- */
  function loadGuard() {
    try {
      const saved = JSON.parse(localStorage.getItem(GUARD_KEY));
      if (saved && typeof saved.fails === "number" && typeof saved.lockedUntil === "number") {
        // A lock that already ended starts a new round of attempts
        return saved.lockedUntil && saved.lockedUntil <= Date.now() ? { fails: 0, lockedUntil: 0 } : saved;
      }
    } catch (error) {
      // Storage blocked or invalid value: start a fresh in-memory counter.
    }
    return { fails: 0, lockedUntil: 0 };
  }

  function saveGuard() {
    try {
      localStorage.setItem(GUARD_KEY, JSON.stringify(guard));
    } catch (error) {
      // The lock still works in memory while the page is open.
    }
  }

  function setAlert(kind, message) {
    if (!kind) {
      alertBox.hidden = true;
      alertText.textContent = "";
      return;
    }
    alertBox.className = "notice notice--" + kind;
    alertText.textContent = message;
    alertBox.hidden = false;
  }

  function formatWait(ms) {
    const seconds = Math.ceil(ms / 1000);
    return Math.floor(seconds / 60) + ":" + String(seconds % 60).padStart(2, "0");
  }

  function setFormLocked(locked) {
    [email, password, togglePassword, submitButton].forEach(function (element) {
      element.disabled = locked;
    });
  }

  function isLocked() {
    return guard.lockedUntil > Date.now();
  }

  function updateLock() {
    const remaining = guard.lockedUntil - Date.now();
    if (remaining > 0) {
      setAlert("error", "Demasiados intentos fallidos. Por seguridad, el ingreso está bloqueado. Vuelve a intentarlo en " + formatWait(remaining) + ".");
      return;
    }
    clearInterval(lockTimer);
    lockTimer = null;
    guard = { fails: 0, lockedUntil: 0 };
    saveGuard();
    setFormLocked(false);
    setAlert("info", "Ya puedes volver a intentarlo. Revisa tu correo institucional y tu contraseña.");
    email.focus();
  }

  function startLock() {
    setFormLocked(true);
    updateLock();
    if (!lockTimer) {
      lockTimer = setInterval(updateLock, 1000);
    }
  }

  function registerFailure() {
    guard.fails += 1;
    if (guard.fails >= MAX_ATTEMPTS) {
      guard.lockedUntil = Date.now() + LOCK_MS;
      saveGuard();
      startLock();
      return;
    }
    saveGuard();
    const left = MAX_ATTEMPTS - guard.fails;
    setAlert("warn", "No pudimos validar tus datos. Te queda" + (left === 1 ? " 1 intento" : "n " + left + " intentos") +
      " antes de un bloqueo temporal de 1 minuto.");
  }

  function showToast(message) {
    const toast = document.createElement("div");
    toast.className = "toast";
    toast.innerHTML = '<svg class="icon" aria-hidden="true"><use href="#i-info"></use></svg><span></span>';
    toast.querySelector("span").textContent = message;
    toastRegion.appendChild(toast);
    setTimeout(function () {
      toast.remove();
    }, 4000);
  }

  function setState(field, input, hint, state, message) {
    field.classList.remove("is-error", "is-valid");
    if (state) {
      field.classList.add(state === "error" ? "is-error" : "is-valid");
    }
    input.setAttribute("aria-invalid", state === "error" ? "true" : "false");
    hint.textContent = message;
  }

  function validateEmail() {
    const value = email.value.trim();
    if (!value) {
      setState(emailField, email, emailHint, "error", "Ingresa tu correo institucional.");
      return false;
    }
    if (!INSTITUTIONAL_EMAIL.test(value)) {
      setState(emailField, email, emailHint, "error",
        "Ese correo no es institucional. Ingresa con el correo de tu universidad (ej. u202312345@upc.edu.pe).");
      return false;
    }
    const domain = value.split("@")[1].toLowerCase();
    const university = domain.indexOf("upc.edu.pe") !== -1 ? "de la UPC" : "universitario";
    setState(emailField, email, emailHint, "valid", "Correo " + university + " reconocido.");
    return true;
  }

  function validatePassword() {
    if (password.value.length < 6) {
      setState(passwordField, password, passwordHint, "error", "La contraseña debe tener al menos 6 caracteres.");
      return false;
    }
    setState(passwordField, password, passwordHint, null, "Mínimo 6 caracteres.");
    return true;
  }

  email.addEventListener("blur", function () {
    if (email.value.trim()) {
      validateEmail();
    }
  });

  email.addEventListener("input", function () {
    if (emailField.classList.contains("is-error")) {
      validateEmail();
    }
  });

  togglePassword.addEventListener("click", function () {
    const visible = password.type === "text";
    password.type = visible ? "password" : "text";
    togglePassword.setAttribute("aria-pressed", String(!visible));
    togglePassword.setAttribute("aria-label", visible ? "Mostrar contraseña" : "Ocultar contraseña");
  });

  forgotLink.addEventListener("click", function (event) {
    event.preventDefault();
    showToast("Te enviaríamos un enlace de recuperación a tu correo institucional (simulado).");
  });

  form.addEventListener("submit", function (event) {
    event.preventDefault();
    if (isLocked()) {
      startLock();
      return;
    }
    const emailOk = validateEmail();
    const passwordOk = validatePassword();
    // Only complete submissions that are rejected count as failed attempts
    if ((!emailOk || !passwordOk) && email.value.trim() && password.value) {
      registerFailure();
      if (isLocked()) {
        return;
      }
    }
    if (!emailOk) {
      email.focus();
      return;
    }
    if (!passwordOk) {
      password.focus();
      return;
    }
    try {
      sessionStorage.setItem("campushare.email", email.value.trim().toLowerCase());
      sessionStorage.setItem("campushare.lastActivity", String(Date.now()));
    } catch (error) {
      // Without storage the session cannot be kept, so the app would not open.
      setAlert("error", "Tu navegador está bloqueando el almacenamiento de la sesión. Habilítalo para poder ingresar.");
      return;
    }
    guard = { fails: 0, lockedUntil: 0 };
    saveGuard();
    // Return to the section the student wanted (only known sections allowed)
    const next = params.get("next");
    window.location.href = "app.html#" + (SECTIONS.indexOf(next) !== -1 ? next : "catalog");
  });

  /* ---------- Initial state ---------- */
  if (isLocked()) {
    startLock();
  } else if (Object.prototype.hasOwnProperty.call(REASONS, params.get("motivo"))) {
    const reason = REASONS[params.get("motivo")];
    setAlert(reason.kind, reason.text);
  }
})();
