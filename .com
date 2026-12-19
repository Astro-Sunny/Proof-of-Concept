<!DOCTYPE html>
<html lang="de">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Proof of Concept – Blog über Physik, Informatik, Mathematik und Alltag</title>
  <meta name="description" content="Proof of Concept: ein sachlicher, neugieriger Blog über Physik, Informatik, Mathematik sowie Alltag und Gedanken.">
  <meta name="color-scheme" content="light dark">
  <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'%3E%3Crect width='32' height='32' rx='6' fill='%233e5f8a'/%3E%3Cpath d='M8 16.5l5.5 5.5L24.5 10.5' fill='none' stroke='%23fff' stroke-width='3' stroke-linecap='round' stroke-linejoin='round'/%3E%3C/svg%3E">

  <!-- ============================================================
       DESIGN (CSS). Farben ändern: Abschnitt "1. FARBEN" ganz oben.
       Akzentfarbe RAL 5007 ≈ #3E5F8A
       ============================================================ -->
  <style>
/* ==========================================================================
   Proof of Concept – Stylesheet
   ========================================================================== */

/* 1. FARBEN ---------------------------------------------------------------
   Akzentfarbe: RAL 5007 (Brillantblau) ≈ #3E5F8A.
   Andere Farbe? Ändere nur --ral-5007 (und ggf. die abgeleiteten Töne).
   ------------------------------------------------------------------------- */
:root {
  --ral-5007: #3e5f8a;

  /* Helles Design (Standard) */
  --bg: #fbfbf9;
  --bg-soft: #f1f3f6;
  --text: #1d2530;
  --text-muted: #566170;
  --border: #dde2e9;
  --accent: var(--ral-5007);
  --accent-strong: #2c4668;
  --accent-soft: #e7edf5;
  --on-accent: #ffffff;
}

/* Dunkles Design – wird per Umschalter gesetzt (data-theme="dark") */
:root[data-theme="dark"] {
  --bg: #11161d;
  --bg-soft: #19212b;
  --text: #e3e8ef;
  --text-muted: #9aa6b5;
  --border: #2a3441;
  --accent: #8badd8;
  --accent-strong: #b3cbea;
  --accent-soft: #1b2a3e;
  --on-accent: #0d1520;
}

/* Fallback ohne JavaScript: Systemeinstellung des Geräts übernehmen */
@media (prefers-color-scheme: dark) {
  :root:not([data-theme]) {
    --bg: #11161d;
    --bg-soft: #19212b;
    --text: #e3e8ef;
    --text-muted: #9aa6b5;
    --border: #2a3441;
    --accent: #8badd8;
    --accent-strong: #b3cbea;
    --accent-soft: #1b2a3e;
    --on-accent: #0d1520;
  }
}

/* 2. TYPOGRAFIE & MASSE (nur Systemschriften: schnell und datenschutzfreundlich) */
:root {
  --font-sans: system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
  --font-serif: Charter, "Iowan Old Style", "Palatino Linotype", Palatino, Georgia, serif;
  --font-mono: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;

  --content-width: 44rem;   /* Breite der Inhaltsspalte */
  --gutter: 1.25rem;        /* Seitenrand */
  --radius: 6px;
}

/* 3. GRUNDLAGEN */
*, *::before, *::after { box-sizing: border-box; }
html { -webkit-text-size-adjust: 100%; }

body {
  margin: 0;
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  background: var(--bg);
  color: var(--text);
  font-family: var(--font-sans);
  font-size: 1rem;
  line-height: 1.6;
}

main { flex: 1; padding-block: 2.5rem 4rem; }

.container {
  width: 100%;
  max-width: var(--content-width);
  margin-inline: auto;
  padding-inline: var(--gutter);
}

a {
  color: var(--accent);
  text-underline-offset: 0.18em;
  text-decoration-thickness: 1px;
}
a:hover { color: var(--accent-strong); }

h1, h2, h3 { line-height: 1.25; letter-spacing: -0.01em; }

/* 4. KOPFZEILE & NAVIGATION */
.site-header { border-bottom: 1px solid var(--border); }

.header-inner {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 0.5rem 1.5rem;
  padding-block: 1rem;
}

.brand {
  font-weight: 700;
  font-size: 1.125rem;
  letter-spacing: -0.01em;
  color: var(--text);
  text-decoration: none;
}
.brand:hover { color: var(--accent); }

.nav { display: flex; flex-wrap: wrap; gap: 0.25rem 1.25rem; margin-left: auto; }

.nav a {
  color: var(--text-muted);
  text-decoration: none;
  padding-block: 0.25rem;
  border-bottom: 2px solid transparent;
}
.nav a:hover { color: var(--text); }
.nav a[aria-current="page"] { color: var(--text); border-bottom-color: var(--accent); }

.theme-toggle {
  font: inherit;
  font-size: 0.875rem;
  color: var(--text-muted);
  background: transparent;
  border: 1px solid var(--border);
  border-radius: var(--radius);
  padding: 0.3rem 0.7rem;
  cursor: pointer;
}
.theme-toggle:hover { color: var(--text); border-color: var(--text-muted); }
.theme-toggle[hidden] { display: none; }

/* 5. STARTSEITE */
.intro h1 {
  font-size: clamp(2rem, 5vw, 2.75rem);
  margin: 0 0 1rem;
}
.intro .lead {
  font-family: var(--font-serif);
  font-size: 1.1875rem;
  line-height: 1.7;
  color: var(--text);
  margin: 0 0 0.75rem;
}
.intro p { max-width: 38rem; margin: 0 0 0.75rem; }
.intro .topics { color: var(--text-muted); font-size: 0.9375rem; }

.posts-section { margin-top: 3rem; }
.posts-section h2 { font-size: 1.25rem; margin: 0 0 1rem; }

.filters { display: flex; flex-direction: column; gap: 0.75rem; margin-bottom: 0.5rem; }
.chips { display: flex; flex-wrap: wrap; gap: 0.5rem; }

.chip {
  font: inherit;
  font-size: 0.875rem;
  color: var(--accent);
  background: var(--accent-soft);
  border: 1px solid transparent;
  border-radius: 999px;
  padding: 0.25rem 0.8rem;
  cursor: pointer;
}
.chip:hover { border-color: var(--accent); }
.chip[aria-pressed="true"] {
  background: var(--ral-5007);
  color: #ffffff;
  border-color: var(--ral-5007);
}
.chip .count { opacity: 0.7; margin-left: 0.25rem; }

.search input {
  width: 100%;
  font: inherit;
  color: var(--text);
  background: var(--bg-soft);
  border: 1px solid var(--border);
  border-radius: var(--radius);
  padding: 0.55rem 0.8rem;
}
.search input::placeholder { color: var(--text-muted); }

.filter-status {
  min-height: 1.5rem;
  margin: 0.5rem 0 0;
  font-size: 0.875rem;
  color: var(--text-muted);
}
.link-button {
  font: inherit;
  color: var(--accent);
  background: none;
  border: 0;
  padding: 0;
  margin-left: 0.5rem;
  text-decoration: underline;
  cursor: pointer;
}

.post-list { list-style: none; margin: 0; padding: 0; }
.post-item { padding-block: 1.5rem; border-top: 1px solid var(--border); }
.post-item:last-child { border-bottom: 1px solid var(--border); }
.post-item h3 { font-size: 1.35rem; margin: 0.25rem 0 0.5rem; }
.post-item h3 a { color: var(--text); text-decoration: none; }
.post-item h3 a:hover { color: var(--accent); text-decoration: underline; }
.post-item .summary { margin: 0 0 0.75rem; color: var(--text); }

.meta { margin: 0; font-size: 0.875rem; color: var(--text-muted); }
.meta .sep { margin-inline: 0.4rem; }
.meta a { color: var(--text-muted); }
.meta a:hover { color: var(--accent); }

.tags { list-style: none; display: flex; flex-wrap: wrap; gap: 0.25rem 0.75rem; margin: 0; padding: 0; font-size: 0.875rem; }
.tags a { color: var(--accent); text-decoration: none; }
.tags a::before { content: "#"; opacity: 0.6; }
.tags a:hover { text-decoration: underline; }

.empty { padding-block: 2rem; color: var(--text-muted); }

/* 6. BEITRAGSANSICHT (Artikel-Typografie: Serifenschrift, ca. 65–70 Zeichen pro Zeile) */
.post-header h1 {
  font-size: clamp(1.75rem, 4.5vw, 2.5rem);
  margin: 0.5rem 0 0.75rem;
}
.post-header .tags { margin-top: 0.75rem; }
.back-link { font-size: 0.9375rem; text-decoration: none; }
.back-link:hover { text-decoration: underline; }

.prose {
  max-width: 68ch;
  margin-top: 2rem;
  font-family: var(--font-serif);
  font-size: 1.1875rem;
  line-height: 1.75;
}
.prose > :first-child { margin-top: 0; }
.prose p { margin: 0 0 1.25em; }
.prose h2 { font-family: var(--font-sans); font-size: 1.5rem; margin: 2.25em 0 0.6em; }
.prose h3 { font-family: var(--font-sans); font-size: 1.2rem; margin: 1.75em 0 0.5em; }
.prose ul, .prose ol { margin: 0 0 1.25em; padding-left: 1.4em; }
.prose li { margin-bottom: 0.4em; }
.prose li::marker { color: var(--accent); }
.prose strong { font-weight: 700; }

.prose blockquote {
  margin: 1.75em 0;
  padding: 0.25em 0 0.25em 1.25em;
  border-left: 3px solid var(--accent);
  color: var(--text-muted);
  font-style: italic;
}
.prose blockquote p:last-child { margin-bottom: 0; }

.prose code {
  font-family: var(--font-mono);
  font-size: 0.85em;
  background: var(--bg-soft);
  border-radius: 4px;
  padding: 0.12em 0.35em;
}
.prose pre {
  margin: 0 0 1.5em;
  padding: 1rem 1.25rem;
  overflow-x: auto;
  background: var(--bg-soft);
  border: 1px solid var(--border);
  border-radius: var(--radius);
  font-size: 0.9rem;
  line-height: 1.6;
}
.prose pre code { background: none; padding: 0; font-size: inherit; }

.prose table { border-collapse: collapse; margin: 0 0 1.5em; font-family: var(--font-sans); font-size: 0.95rem; }
.prose th, .prose td { border-bottom: 1px solid var(--border); padding: 0.5em 1em 0.5em 0; text-align: left; }
.prose img { max-width: 100%; height: auto; }
.prose hr { border: 0; border-top: 1px solid var(--border); margin: 2.5em 0; }

.post-nav {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1rem;
  margin-top: 3.5rem;
  padding-top: 1.5rem;
  border-top: 1px solid var(--border);
}
.post-nav a { display: block; text-decoration: none; color: var(--text); }
.post-nav a:hover { color: var(--accent); }
.post-nav .post-nav-label { display: block; font-size: 0.8125rem; color: var(--text-muted); }
.post-nav .next { grid-column: 2; text-align: right; }
.post-nav .prev { grid-column: 1; }

/* Statische Seiten (Über mich, Impressum) */
.page h1 { font-size: clamp(1.75rem, 4.5vw, 2.5rem); margin: 0 0 1.5rem; }
.page h2 { font-size: 1.25rem; margin: 2rem 0 0.5rem; }
.page p, .page li { max-width: 40rem; }
.placeholder { background: var(--accent-soft); border-radius: 4px; padding: 0 0.3em; }

/* 7. FOOTER */
.site-footer {
  border-top: 1px solid var(--border);
  padding-block: 1.5rem;
  font-size: 0.875rem;
  color: var(--text-muted);
}
.footer-inner { display: flex; flex-wrap: wrap; justify-content: space-between; gap: 0.5rem 1.5rem; }
.site-footer a { color: var(--text-muted); }
.site-footer a:hover { color: var(--accent); }
.site-footer nav { display: flex; gap: 1.25rem; }

/* 8. HILFSKLASSEN, FOKUS, DRUCK */
.visually-hidden {
  position: absolute !important;
  width: 1px; height: 1px;
  overflow: hidden;
  clip: rect(0 0 0 0);
  white-space: nowrap;
}

.skip-link {
  position: absolute;
  left: 1rem; top: -4rem;
  background: var(--accent);
  color: var(--on-accent);
  padding: 0.5rem 1rem;
  border-radius: var(--radius);
  z-index: 10;
}
.skip-link:focus { top: 1rem; }

:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }

@media (max-width: 40rem) {
  main { padding-block: 1.75rem 3rem; }
  .nav { margin-left: 0; width: 100%; order: 3; }
  .theme-toggle { margin-left: auto; }
  .prose { font-size: 1.125rem; }
  .post-nav { grid-template-columns: 1fr; }
  .post-nav .next { grid-column: 1; text-align: left; }
}

@media (prefers-reduced-motion: reduce) {
  * { transition: none !important; scroll-behavior: auto !important; }
}

@media print {
  .site-header, .site-footer, .post-nav, .back-link { display: none; }
  body { background: #fff; color: #000; }
  .prose { font-size: 11pt; }
}

/* 9. ERGÄNZUNGEN */

/* Das Attribut "hidden" soll immer gewinnen (Ansichten, Filter, Schalter) */
[hidden] { display: none !important; }

/* Teilen-Bereich unter einem Beitrag */
.share { display: flex; flex-wrap: wrap; align-items: center; gap: 0.75rem; margin-top: 2.5rem; }
.share-button {
  font: inherit;
  font-size: 0.9375rem;
  color: var(--on-accent);
  background: var(--accent);
  border: 0;
  border-radius: var(--radius);
  padding: 0.5rem 1rem;
  cursor: pointer;
}
.share-button:hover { background: var(--accent-strong); color: var(--bg); }
.share-status { font-size: 0.875rem; color: var(--text-muted); }
  </style>

  <!-- Hell/Dunkel-Umschalter: läuft vor dem Zeichnen, damit nichts aufblitzt -->
  <script>
(function () {
  'use strict';

  var KEY = 'poc-theme';
  var root = document.documentElement;

  function stored() {
    try { return localStorage.getItem(KEY); } catch (e) { return null; }
  }
  function systemPrefersDark() {
    return !!(window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches);
  }
  function apply(theme) {
    root.setAttribute('data-theme', theme);
  }

  apply(stored() || (systemPrefersDark() ? 'dark' : 'light'));

  document.addEventListener('DOMContentLoaded', function () {
    var button = document.getElementById('theme-toggle');
    var label = document.getElementById('theme-label');
    if (!button || !label) return;

    function sync() {
      label.textContent = root.getAttribute('data-theme') === 'dark' ? 'Hell' : 'Dunkel';
    }

    button.hidden = false;
    sync();

    button.addEventListener('click', function () {
      var next = root.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
      apply(next);
      try { localStorage.setItem(KEY, next); } catch (e) { /* z. B. privater Modus */ }
      sync();
    });
  });
})();
  </script>
</head>
<body>
  <a class="skip-link" href="#inhalt">Zum Inhalt springen</a>

  <!-- ======================= KOPFZEILE ======================= -->
  <header class="site-header">
    <div class="container header-inner">
      <a class="brand" href="#/">Proof of Concept</a>
      <nav class="nav" aria-label="Hauptnavigation">
        <a href="#/" data-route="home">Beiträge</a>
        <a href="#/ueber-mich" data-route="about">Über mich</a>
        <a href="#/impressum" data-route="impressum">Impressum &amp; Kontakt</a>
      </nav>
      <button type="button" class="theme-toggle" id="theme-toggle" hidden
              aria-label="Zwischen hellem und dunklem Design wechseln">
        <span id="theme-label">Dunkel</span>
      </button>
    </div>
  </header>

  <main id="inhalt">

    <!-- ================= ANSICHT: STARTSEITE ================= -->
    <div class="view" id="view-home">

      <!-- KURZVORSTELLUNG – Text frei änderbar -->
      <section class="container intro" aria-labelledby="blog-titel">
        <h1 id="blog-titel">Proof of Concept</h1>
        <p class="lead">Ein Blog über Dinge, die ich verstehen will: kleine Versuche, nachvollziehbare Argumente und ehrliche Ergebnisse.</p>
        <p>Hier schreibe ich über Physik, Informatik und Mathematik – und über Gedanken, die dazwischen und daneben entstehen. Sachlich, neugierig und ohne Schnörkel.</p>
        <p class="topics">Themen: Physik · Informatik · Mathematik · Alltag &amp; Gedanken</p>
      </section>

      <!-- BEITRAGSÜBERSICHT – wird aus der Liste BLOG_POSTS (siehe unten) erzeugt -->
      <section class="container posts-section" aria-labelledby="beitraege-titel">
        <h2 id="beitraege-titel">Beiträge</h2>

        <div class="filters" id="filters">
          <div class="chips" id="category-chips" role="group" aria-label="Nach Kategorie filtern"></div>
          <label class="search">
            <span class="visually-hidden">Beiträge durchsuchen</span>
            <input type="search" id="search" placeholder="Beiträge durchsuchen …" autocomplete="off">
          </label>
        </div>

        <p class="filter-status" id="filter-status" aria-live="polite"></p>
        <ol class="post-list" id="post-list"></ol>
      </section>
    </div>

    <!-- ================= ANSICHT: EINZELNER BEITRAG ================= -->
    <div class="view" id="view-post" hidden>
      <article class="container" id="post"></article>
    </div>

    <!-- ================= ANSICHT: ÜBER MICH ================= -->
    <div class="view" id="view-about" hidden>
      <article class="container page">
        <h1>Über mich</h1>

        <!-- ✏️ HIER EIGENEN TEXT EINTRAGEN. Alles in [eckigen Klammern] ist ein Platzhalter. -->
        <p>Hallo, ich bin <span class="placeholder">[Dein Name]</span>. <span class="placeholder">[Ein bis zwei Sätze: Was machst du beruflich oder im Studium? Was fasziniert dich an Physik, Informatik und Mathematik?]</span></p>

        <h2>Worum es hier geht</h2>
        <p>„Proof of Concept“ ist mein Ort, um Ideen zu prüfen: Ich stelle eine konkrete Frage, baue den kleinsten Versuch, der sie beantwortet, und schreibe das Ergebnis auf – auch dann, wenn es anders ausfällt als erhofft.</p>

        <h2>Was du hier findest</h2>
        <ul>
          <li><strong>Physik:</strong> Phänomene erklärt, ohne Hokuspokus.</li>
          <li><strong>Informatik:</strong> Algorithmen, Denkweisen und gelegentlich Code.</li>
          <li><strong>Mathematik:</strong> Argumente, die man nachrechnen kann.</li>
          <li><strong>Alltag &amp; Gedanken:</strong> Notizen zu allem, was sich nicht in eine Schublade fügt.</li>
        </ul>

        <h2>Kontakt</h2>
        <p>Hinweise, Korrekturen und Fragen sind willkommen. Die Kontaktdaten stehen im <a href="#/impressum">Impressum &amp; Kontakt</a>.</p>
      </article>
    </div>

    <!-- ================= ANSICHT: IMPRESSUM & KONTAKT ================= -->
    <div class="view" id="view-impressum" hidden>
      <article class="container page">
        <h1>Impressum &amp; Kontakt</h1>

        <!-- ✏️ PLATZHALTER: Bitte alle Angaben in [eckigen Klammern] durch deine echten Daten ersetzen.
             Hinweis: In Deutschland besteht für die meisten öffentlichen Webseiten eine
             Impressumspflicht (z. B. nach § 5 DDG bzw. § 18 MStV). Welche Angaben genau
             nötig sind, hängt vom Einzelfall ab – im Zweifel rechtlich prüfen lassen.
             Dies ist keine Rechtsberatung. -->

        <h2>Angaben gemäß § 5 DDG</h2>
        <p>
          <span class="placeholder">[Vor- und Nachname]</span><br>
          <span class="placeholder">[Straße und Hausnummer]</span><br>
          <span class="placeholder">[PLZ und Ort]</span>
        </p>

        <h2>Kontakt</h2>
        <p>E-Mail: <span class="placeholder">[deine-adresse@example.org]</span></p>

        <h2>Verantwortlich für den Inhalt (§ 18 Abs. 2 MStV)</h2>
        <p><span class="placeholder">[Name und Anschrift wie oben]</span></p>

        <h2>Datenschutz</h2>
        <!-- ✏️ Platzhalter-Text. Passe ihn an, sobald du Dienste (Kommentare, Statistik, Newsletter …) ergänzt. -->
        <p>Diese Seite setzt keine Cookies und bindet keine Analyse- oder Werbedienste ein. Die gewählte Darstellung (hell/dunkel) wird ausschließlich lokal in deinem Browser gespeichert und nicht an einen Server übertragen.</p>
        <p>Beim Aufruf der Seite verarbeitet der Hosting-Anbieter technisch notwendige Verbindungsdaten (z. B. IP-Adresse, Zeitpunkt, aufgerufene Seite) in Server-Logfiles. Hosting-Anbieter: <span class="placeholder">[Name und Anschrift des Anbieters, z. B. GitHub, Cloudflare oder Netlify – siehe deren Datenschutzhinweise]</span>.</p>
      </article>
    </div>

    <noscript><div class="container"><p>Für diese Seite wird JavaScript benötigt.</p></div></noscript>
  </main>

  <!-- ======================= FUSSZEILE ======================= -->
  <footer class="site-footer">
    <div class="container footer-inner">
      <span>© <span data-year>2026</span> Proof of Concept</span>
      <nav aria-label="Rechtliches">
        <a href="#/ueber-mich">Über mich</a>
        <a href="#/impressum">Impressum &amp; Kontakt</a>
      </nav>
    </div>
  </footer>

  <!-- ==========================================================================
       BEITRÄGE & KATEGORIEN  –  HIER PFLEGST DU ALLE INHALTE
       ==========================================================================
       Aktuell ist die Liste BLOG_POSTS leer, es gibt also noch keine Beiträge.

       NEUEN BEITRAG HINZUFÜGEN:
       1. Kopiere die Vorlage unten (ohne die Kommentarzeichen) zwischen die
          eckigen Klammern von BLOG_POSTS.
       2. Passe id, title, date, category, tags, summary und content an.
       3. Speichern und die Datei erneut hochladen. Reihenfolge (neueste oben),
          Lesezeit, Filter und Teilen-Link ergeben sich automatisch.
          Mehrere Beiträge werden durch ein Komma getrennt: { … }, { … }

       Erlaubte HTML-Elemente im "content": <p>, <h2>, <h3>, <ul>, <ol>, <li>,
       <blockquote>, <strong>, <em>, <sup>, <sub>, <pre><code>, <a>, <img>.
       In Code-Blöcken "<" als &lt; ">" als &gt; und "&" als &amp; schreiben.
       Im content keine Backticks verwenden.
       ========================================================================== -->
  <script>
    /* Kategorien (Reihenfolge = Reihenfolge der Filter-Buttons) */
    window.BLOG_CATEGORIES = [
      { name: 'Physik' },
      { name: 'Informatik' },
      { name: 'Mathematik' },
      { name: 'Alltag & Gedanken' }
    ];

    /* Beiträge */
    window.BLOG_POSTS = [

      /* VORLAGE – so sieht ein Beitrag aus (zum Verwenden Kommentarzeichen entfernen):

      {
        id: 'kurzer-url-name',            // nur a-z, 0-9 und Bindestriche, einmalig!
        title: 'Titel des Beitrags',
        date: '2026-12-31',               // Format JJJJ-MM-TT
        category: 'Physik',               // exakt wie in BLOG_CATEGORIES
        tags: ['stichwort1', 'stichwort2'],
        summary: 'Ein bis zwei Sätze für die Übersicht.',
        content: `
          <p>Text des Beitrags …</p>
          <h2>Zwischenüberschrift</h2>
          <p>…</p>
        `
      }

      */

    ];
  </script>

  <!-- ============================================================
       BLOG-LOGIK (Routing, Filter, Suche, Teilen). Normalerweise nichts ändern.
       ============================================================ -->
  <script>
(function () {
  'use strict';

  const SITE_TITLE = 'Proof of Concept';
  const HOME_TITLE = 'Proof of Concept – Blog über Physik, Informatik, Mathematik und Alltag';
  const WORDS_PER_MINUTE = 200;

  // Beiträge: neueste zuerst
  const POSTS = (window.BLOG_POSTS || []).slice()
    .sort((a, b) => b.date.localeCompare(a.date));
  const CATEGORIES = window.BLOG_CATEGORIES || [];

  /* ---------- Hilfsfunktionen ---------- */

  function el(tag, props, ...children) {
    const node = document.createElement(tag);
    for (const [key, value] of Object.entries(props || {})) {
      if (key === 'class') node.className = value;
      else if (key === 'text') node.textContent = value;
      else node.setAttribute(key, value);
    }
    children.flat().filter(Boolean).forEach(child => node.append(child));
    return node;
  }

  const sep = () => el('span', { class: 'sep', 'aria-hidden': 'true', text: '·' });

  const formatDate = iso =>
    new Date(iso + 'T12:00:00').toLocaleDateString('de-DE', {
      day: 'numeric', month: 'long', year: 'numeric'
    });

  function readingMinutes(html) {
    const words = html.replace(/<[^>]+>/g, ' ').split(/\s+/).filter(Boolean).length;
    return Math.max(1, Math.round(words / WORDS_PER_MINUTE));
  }

  const postHref = id => '#/beitrag/' + encodeURIComponent(id);
  const categoryHref = name => '#/?kategorie=' + encodeURIComponent(name);
  const tagHref = tag => '#/?tag=' + encodeURIComponent(tag);

  function buildMeta(post) {
    return el('p', { class: 'meta' },
      el('time', { datetime: post.date, text: formatDate(post.date) }),
      sep(),
      el('a', { href: categoryHref(post.category), text: post.category }),
      sep(),
      el('span', { text: readingMinutes(post.content) + ' Min. Lesezeit' })
    );
  }

  function buildTags(post) {
    if (!post.tags || !post.tags.length) return null;
    return el('ul', { class: 'tags', 'aria-label': 'Tags' },
      post.tags.map(tag => el('li', {}, el('a', { href: tagHref(tag), text: tag })))
    );
  }

  /* ---------- Ansicht: Startseite (Übersicht, Filter, Suche) ---------- */

  const home = (function () {
    const listEl = document.getElementById('post-list');
    const chipsEl = document.getElementById('category-chips');
    const searchEl = document.getElementById('search');
    const statusEl = document.getElementById('filter-status');
    const filtersEl = document.getElementById('filters');

    const state = { category: '', tag: '', q: '' };
    const isFiltered = () => !!(state.category || state.tag || state.q);

    function hashFor(s) {
      const p = new URLSearchParams();
      if (s.category) p.set('kategorie', s.category);
      if (s.tag) p.set('tag', s.tag);
      if (s.q) p.set('q', s.q);
      const qs = p.toString();
      return '#/' + (qs ? '?' + qs : '');
    }

    function matches(post) {
      if (state.category && post.category !== state.category) return false;
      if (state.tag && !(post.tags || []).some(t => t.toLowerCase() === state.tag.toLowerCase())) return false;
      if (state.q) {
        const haystack = [post.title, post.summary, post.category, ...(post.tags || [])]
          .join(' ').toLowerCase();
        if (!state.q.toLowerCase().split(/\s+/).every(word => haystack.includes(word))) return false;
      }
      return true;
    }

    const chipButtons = [{ name: '', label: 'Alle' }]
      .concat(CATEGORIES.map(c => ({ name: c.name, label: c.name })))
      .map(item => {
        const count = POSTS.filter(p => !item.name || p.category === item.name).length;
        const button = el('button', { type: 'button', class: 'chip', 'aria-pressed': 'false' },
          item.label, el('span', { class: 'count', text: '(' + count + ')' }));
        button.addEventListener('click', () => {
          location.hash = hashFor({ category: item.name, tag: '', q: state.q });
        });
        chipsEl.append(button);
        return { button, name: item.name };
      });

    function render() {
      filtersEl.hidden = POSTS.length === 0;
      if (POSTS.length === 0) {
        statusEl.replaceChildren();
        listEl.replaceChildren(el('li', { class: 'empty', text: 'Noch keine Beiträge – schau bald wieder vorbei.' }));
        return;
      }

      chipButtons.forEach(({ button, name }) =>
        button.setAttribute('aria-pressed', String(name === state.category)));

      const visible = POSTS.filter(matches);
      listEl.replaceChildren();
      if (!visible.length) {
        listEl.append(el('li', { class: 'empty', text: 'Keine Beiträge gefunden. Versuche einen anderen Begriff oder setze die Filter zurück.' }));
      }
      visible.forEach(post => {
        listEl.append(
          el('li', { class: 'post-item' },
            el('article', {},
              buildMeta(post),
              el('h3', {}, el('a', { href: postHref(post.id), text: post.title })),
              el('p', { class: 'summary', text: post.summary }),
              buildTags(post)
            )
          )
        );
      });

      const parts = [];
      if (state.category) parts.push('Kategorie „' + state.category + '“');
      if (state.tag) parts.push('Tag „' + state.tag + '“');
      if (state.q) parts.push('Suche „' + state.q + '“');
      const n = visible.length;
      statusEl.replaceChildren(
        el('span', { text: n + (n === 1 ? ' Beitrag' : ' Beiträge') + (parts.length ? ' · ' + parts.join(' · ') : '') })
      );
      if (isFiltered()) {
        const resetBtn = el('button', { type: 'button', class: 'link-button', text: 'Filter zurücksetzen' });
        resetBtn.addEventListener('click', () => { location.hash = '#/'; });
        statusEl.append(resetBtn);
      }
    }

    searchEl.addEventListener('input', () => {
      state.q = searchEl.value.trim();
      render();
      try { history.replaceState(null, '', hashFor(state)); } catch (e) { /* unkritisch */ }
    });

    function show(params) {
      state.category = params.get('kategorie') || '';
      state.tag = params.get('tag') || '';
      state.q = params.get('q') || '';
      searchEl.value = state.q;
      render();
    }

    return { show };
  })();

  /* ---------- Ansicht: einzelner Beitrag ---------- */

  // Teilen-Button: auf dem Handy öffnet er das Teilen-Menü, sonst kopiert er den Link
  function buildShare(post) {
    const status = el('span', { class: 'share-status', role: 'status' });
    const button = el('button', { type: 'button', class: 'share-button', text: 'Beitrag teilen' });
    button.addEventListener('click', async () => {
      const url = location.href;
      try {
        if (navigator.share) {
          await navigator.share({ title: post.title, text: post.summary, url });
          return;
        }
      } catch (e) {
        if (e && e.name === 'AbortError') return;
      }
      try {
        await navigator.clipboard.writeText(url);
        status.textContent = 'Link kopiert.';
      } catch (e) {
        window.prompt('Link zum Kopieren:', url);
      }
    });
    return el('div', { class: 'share' }, button, status);
  }

  function showPost(id) {
    const root = document.getElementById('post');
    const index = POSTS.findIndex(p => p.id === id);

    if (index === -1) {
      document.title = 'Beitrag nicht gefunden – ' + SITE_TITLE;
      root.replaceChildren(
        el('h1', { text: 'Beitrag nicht gefunden' }),
        el('p', {}, 'Diesen Beitrag gibt es nicht (mehr). ', el('a', { href: '#/', text: 'Zurück zur Übersicht' }), '.')
      );
      return;
    }

    const post = POSTS[index];
    document.title = post.title + ' – ' + SITE_TITLE;

    const header = el('header', { class: 'post-header' },
      el('a', { class: 'back-link', href: '#/', text: '← Alle Beiträge' }),
      el('h1', { text: post.title }),
      buildMeta(post),
      buildTags(post)
    );

    const body = el('div', { class: 'prose' });
    body.innerHTML = post.content;

    const newer = POSTS[index - 1];
    const older = POSTS[index + 1];
    const nav = (newer || older) ? el('nav', { class: 'post-nav', 'aria-label': 'Weitere Beiträge' },
      older && el('a', { class: 'prev', href: postHref(older.id), rel: 'prev' },
        el('span', { class: 'post-nav-label', text: '← Älterer Beitrag' }),
        el('span', { text: older.title })),
      newer && el('a', { class: 'next', href: postHref(newer.id), rel: 'next' },
        el('span', { class: 'post-nav-label', text: 'Neuerer Beitrag →' }),
        el('span', { text: newer.title }))
    ) : null;

    root.replaceChildren(header, body, buildShare(post), nav);
  }

  /* ---------- Routing: Adresse -> Ansicht ---------- */

  const views = {
    home: document.getElementById('view-home'),
    post: document.getElementById('view-post'),
    about: document.getElementById('view-about'),
    impressum: document.getElementById('view-impressum')
  };

  function parseHash() {
    const raw = location.hash.replace(/^#\/?/, '');
    const q = raw.indexOf('?');
    const path = q === -1 ? raw : raw.slice(0, q);
    const params = new URLSearchParams(q === -1 ? '' : raw.slice(q + 1));
    let segments = path.split('/').filter(Boolean);
    try { segments = segments.map(decodeURIComponent); } catch (e) { /* kaputte Adresse ignorieren */ }
    return { segments, params };
  }

  function route() {
    const { segments, params } = parseHash();
    let name = 'home';
    if (segments[0] === 'beitrag') name = 'post';
    else if (segments[0] === 'ueber-mich') name = 'about';
    else if (segments[0] === 'impressum') name = 'impressum';

    Object.entries(views).forEach(([key, node]) => { node.hidden = key !== name; });

    const current = name === 'post' ? 'home' : name;
    document.querySelectorAll('.nav a').forEach(a => {
      if (a.dataset.route === current) a.setAttribute('aria-current', 'page');
      else a.removeAttribute('aria-current');
    });

    if (name === 'home') { document.title = HOME_TITLE; home.show(params); }
    if (name === 'post') showPost(segments[1]);
    if (name === 'about') document.title = 'Über mich – ' + SITE_TITLE;
    if (name === 'impressum') document.title = 'Impressum & Kontakt – ' + SITE_TITLE;

    window.scrollTo(0, 0);
  }

  document.querySelectorAll('[data-year]').forEach(n => { n.textContent = new Date().getFullYear(); });
  window.addEventListener('hashchange', route);
  route();
})();
  </script>
</body>
</html>
