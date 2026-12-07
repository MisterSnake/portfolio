# Portfolio

A single-page portfolio built with plain HTML and CSS — no build step, no dependencies.

## Languages and URLs

| URL | Page |
| --- | --- |
| `/en/` | English version (`en/index.html`) |
| `/es/` | Spanish version (`es/index.html`) |
| `/` | Redirects to `/es/` for Spanish browsers, otherwise `/en/` |

Both pages share `style.css` and `theme.js`. When you change content, update **both** `en/index.html` and `es/index.html`.

## Edit the content

- Projects — each project is an `<article class="card">`; copy one to add another
- Put your résumé in the repo root as `resume.pdf` (both "Download résumé" buttons link to it)

Colors are CSS variables at the top of `style.css` (dark theme first, then `[data-theme="light"]`).

## Preview locally

Open `index.html` (or `en/index.html` / `es/index.html`) directly in a browser, or serve the folder:

```sh
python -m http.server 8000
# then visit http://localhost:8000/en/ or http://localhost:8000/es/
```

## Deploy to GitHub Pages

1. Push this repo to GitHub.
2. Go to **Settings → Pages**, pick **Deploy from a branch**, choose `main` and `/ (root)`.
3. Your site will be at `https://<username>.github.io/<repo>/en/` and `.../es/`.
