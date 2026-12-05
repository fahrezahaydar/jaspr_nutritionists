# Nutritionist

A responsive nutrition coaching website built with **Jaspr** and **Dart** as a fully static, design-heavy marketing site.

[**Live Demo**](https://fahrezahaydar.github.io/jaspr_nutritionists/)

---

## About

This is a personal portfolio project focused on clean visual design and a static-first architecture. Pages are pre-rendered to HTML, interactive parts are hydrated with a small Dart client bundle, and all assets are served locally.

The site includes a complete marketing flow: services, team, process, pricing, blog, and contact.

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Dart |
| Framework | [Jaspr](https://jaspr.site) 0.23 |
| Styling | Tailwind CSS v4 |
| Routing | `jaspr_router` |
| Browser APIs | `universal_web` |
| Fonts | Self-hosted Urbanist + Material Icons |
| Images | WebP, responsive `srcset` for team photos |
| Form | Formspree/API endpoint or `mailto:` fallback |

## Pages

- `/` — Home
- `/about` — About and 10-part company story
- `/team` — Team directory with category tabs
- `/process` — Step-by-step coaching process
- `/pricing` — Monthly/yearly plans, feature comparison, FAQ
- `/blog` — Article listing with category filters
- `/blog/:slug` — 12 article detail pages
- `/contact-us` — Contact form and location map
- `/404` — Static 404 page

## Features

- Fully static, pre-rendered pages
- Responsive desktop, tablet, and mobile layouts
- Client-side routing with browser-friendly deep links
- Pricing toggle with monthly and yearly prices
- Feature comparison table with sticky labels on mobile
- Accessible FAQ accordion
- Blog category filtering and article detail pages
- Testimonial pagination based on visible cards
- Contact form with validation, plan prefill, and success/error states
- Self-hosted fonts and optimized WebP images
- Per-page SEO metadata, Open Graph, Twitter Cards, canonical URLs
- JSON-LD for Organization, Article, and FAQ
- Generated `sitemap.xml`, `robots.txt`, and `404.html`

## Getting Started

### Prerequisites

- **Flutter 3.47.9** (includes Dart)
- **Node.js 22**
- **Jaspr CLI 0.23.5**

Install the Jaspr CLI:

```bash
dart pub global activate jaspr_cli 0.23.5
```

Make sure Dart's global executables are on your `PATH`:

```bash
export PATH="$HOME/.pub-cache/bin:$PATH"
```

### Install dependencies

```bash
flutter pub get
npm ci
```

### Run locally

```bash
npm run serve
```

The site will be available at `http://localhost:8080`.

### Build

```bash
npm run build
```

The static output is written to `build/jaspr/`.

The build also generates:

- `sitemap.xml`
- `robots.txt`
- `404.html`
- `.nojekyll`

## Environment Variables

These are compile-time values passed to the build:

| Variable | Default | Purpose |
|---|---|---|
| `SITE_URL` | `https://nutritionist.example.com` | Canonical URL, Open Graph URL, sitemap base URL |
| `BASE_PATH` | `/` | Subpath when serving from a subdirectory |
| `CONTACT_ENDPOINT` | empty | Form backend URL (Formspree, Netlify Forms, custom API) |

Example:

```bash
SITE_URL=https://yourdomain.com/portfolio \
BASE_PATH=/portfolio/ \
npm run build
```

If `CONTACT_ENDPOINT` is empty, the contact form opens the user's email client with the message pre-filled.

## Project Structure

```text
.
├── lib/
│   ├── components/       # Header, footer, SEO, top bar
│   ├── constants/        # Site and profile settings
│   ├── data/             # Models and raw content
│   ├── pages/            # Page components
│   ├── utils/            # Stylesheet helpers
│   └── widgets/          # Shared UI components
├── scripts/postbuild.mjs # Sitemap, robots, 404, base-path rewrite
├── web/                  # Static assets, fonts, images, manifest
├── package.json
└── pubspec.yaml
```

## SEO & Performance

- Pre-rendered HTML for every public route
- Per-page title, description, canonical URL, Open Graph, and Twitter metadata
- Article and FAQ structured data
- Static `sitemap.xml` and `robots.txt`
- Local fonts and images — no third-party font/image requests
- WebP images with responsive `srcset` for team photos
- Lazy loading for below-the-fold images and eager/high-priority hero images
- Self-hosted Material Icons instead of external icon stylesheets

Detailed Lighthouse checks were run during development for the main pages and blog detail pages.

## Accessibility

- One `<h1>` per page
- Semantic `<header>`, `<main>`, and `<footer>`
- Skip-to-content link
- Accessible form labels, validation messages, and live regions
- Keyboard-friendly FAQ accordion and pagination controls
- Visible focus styles
- Decorative images use empty `alt` text; meaningful images have descriptions

## Credits

- Design: [Nutritionist — Light Theme Healthy Diet Planning Website UI Design Template](https://www.figma.com/community/file/1295130769939712364/nutritionist-light-theme-healthy-diet-planning-website-ui-design-template-free-editable)
- Built by [Fahreza Haydar](https://github.com/fahrezahaydar)
