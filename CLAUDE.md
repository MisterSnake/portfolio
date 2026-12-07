# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Static, bilingual (English/Spanish) single-page portfolio in plain HTML, CSS and vanilla JS. There is no build step, package manager, linter or test suite. It is deployed with GitHub Pages from `main`, root folder.

## Preview

Open `en/index.html` or `es/index.html` directly in a browser, or serve the folder:

```sh
python -m http.server 8000   # then visit http://localhost:8000/en/ or /es/
```

## Architecture

- `en/index.html` and `es/index.html` are **parallel translations of the same page**: same markup, same section ids (`#about`, `#projects`, `#experience`, `#education`, `#contact`), and only the text differs. Any content or structural change must be made in **both** files and kept in sync. That includes `<meta>`/Open Graph tags, `lang`, `og:locale` and the `aria-current` on the EN/ES switch.
- `index.html` (root) is only a language redirect: browsers whose first language is Spanish go to `es/index.html`, everyone else to `en/index.html`. There is a `<noscript>` fallback and a manual picker.
- Shared assets sit at the root and are referenced with `../` from the language pages: `style.css` and `theme.js`.
- Internal links point at explicit `index.html` files (for example `../es/index.html`, not `../es/`) so the site also works when opened over `file://`. Keep that pattern. The `hreflang` `<link rel="alternate">` tags are the exception: they use directory URLs.

### Theming

- Dark theme is the default. Colors are CSS custom properties at the top of `style.css`, and `[data-theme="light"]` overrides them.
- An inline script in each page's `<head>` sets `data-theme` on `<html>` before the first paint, from `localStorage.theme` or else `prefers-color-scheme`. This avoids a flash of the wrong theme, so don't move it into `theme.js`.
- `theme.js` (loaded at the end of `<body>`) handles the `#theme-toggle` button and fills in the footer `#year`. The button's accessible labels come from its `data-label-light`/`data-label-dark` attributes, so the shared script stays language-neutral. Put translatable strings in the HTML, not in the JS.

### Content

- Projects are `<article class="card">` elements. Copy an existing one to add another.
- The "Download résumé" buttons link to `resume.pdf` in the repo root. That file isn't committed yet.
