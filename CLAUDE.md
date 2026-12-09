# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Static, bilingual (English/Spanish) single-page portfolio in plain HTML, CSS and vanilla JS. There is no build step, package manager, linter or test suite. It is hosted on Azure Static Web Apps (Free tier) and deployed by GitHub Actions on every push to `main` (see Deployment).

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
- A project can have a description page, such as `en/task-manager.html` and `es/task-manager.html`. These are EN/ES pairs with the same rules as the index pages: same markup and section ids, an EN/ES switch that goes to the other version of the same page, and `hreflang` tags that point at the file. Diagrams are plain HTML and CSS (`.diagram`, `.node`, `.flow` in `style.css`).
- The résumé PDF is deliberately not published. The hero button ("Request my résumé" / "Solicitar mi CV") is a `mailto:` link with a prefilled subject (English and Spanish). Do not add PDFs of the résumé to the repo.

## Deployment

- `.github/workflows/azure-static-web-apps.yml` logs in to Azure with OIDC, deploys `infra/main.bicep` (the Static Web App, Free tier, `eastus2`) to resource group `rg-portfolio`, fetches the deployment token at runtime and uploads the site. Pull requests run a Bicep `what-if` instead and get a preview environment, which is deleted when the PR closes.
- Only the site files are published: the workflow's "Stage site files" step copies `index.html`, `en/`, `es/`, `style.css`, `theme.js` and `staticwebapp.config.json` into `dist/`. **A new top-level site file or folder must be added to that step**, or it won't be deployed.
- `staticwebapp.config.json` sets security headers and redirects 404s to the root language redirect.
- The one-time Azure/GitHub setup (resource group, app registration, federated credentials, secrets) is in `README.md`.
