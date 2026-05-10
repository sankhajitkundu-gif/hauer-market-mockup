# Hauer Market — Website Mockup

A single-file HTML mockup of the new Hauer Market storefront, built from the design handover document.

## Structure

- `index.html` — the entire site (CSS and JS inline; images hotlinked from Hauer Market's Wix and Shopify CDNs)
- `.nojekyll` — disables Jekyll processing on GitHub Pages
- `README.md` — this file

## Local preview

Open `index.html` directly in any modern browser, or serve it locally:

```bash
python3 -m http.server 8000
# then open http://localhost:8000
```

## Deploy to GitHub Pages

### 1. Create an empty repository on github.com

Sign in to your GitHub account, click **New repository**, name it (e.g. `hauer-market-mockup`), and create it **without** a README, .gitignore, or license — leave it empty.

### 2. Push this folder to your new repository

From this folder in Terminal:

```bash
git remote add origin https://github.com/sankhajitkundu-gif/hauer-market-mockup.git
git branch -M main
git push -u origin main
```

You'll be prompted to authenticate. If you have GitHub CLI installed, run `gh auth login` first; otherwise use a personal access token in place of the password.

### 3. Turn on GitHub Pages

In the repository on github.com:

1. **Settings** → **Pages**
2. **Source**: Deploy from a branch
3. **Branch**: `main` / `(root)`
4. Click **Save**

Within ~30 seconds your site is live at `https://sankhajitkundu-gif.github.io/hauer-market-mockup/`.

## Notes

- The mockup uses original copy and the design system from the handover document (v1.2).
- Imagery is hotlinked from the existing Hauer Market sites; in production, the website team should migrate assets to the new site's CDN.
- Customer Registration opens as a modal from the header sign-in link, the trade teaser, and the footer trade link.
