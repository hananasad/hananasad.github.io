# Muhammad Hanan Asad — Personal Portfolio (Flutter Web)

A single-page, responsive personal portfolio web application for **Muhammad Hanan Asad** (Computer Science student at UET Taxila targeting Software Development and DevOps opportunities), built with **Flutter Web**, **Dart**, and **Material 3** using [Reference design.pdf](Reference%20design.pdf) (exported from Stitch) as the primary visual specification.

---

## 1. Project Overview

- **Owner:** Muhammad Hanan Asad
- **Role Focus:** Software Development & DevOps
- **Location:** Rawalpindi, Pakistan
- **Contact Email:** `mhanandev@gmail.com`
- **Architecture:** Single-page scrollable Flutter Web application (`SingleChildScrollView` + section `GlobalKey` anchors) with responsive layouts, smooth scroll navigation, interactive skill category filtering, subtle entrance/hover animations, and static hosting on GitHub Pages.
- **Scope Constraint:** Pure client-side Flutter Web application — no React, Next.js, HTML-based frameworks, or separate backend server.

---

## 2. Reference Design Analysis (`Reference design.pdf`)

The Stitch PDF defines a cohesive dark-mode technical aesthetic with high-contrast typography and mint/emerald accents.

### Color Palette

| Token | Hex (Visual Match) | Usage |
| :--- | :--- | :--- |
| **Background Primary** | `#0B0F17` | Main page canvas and Hero background |
| **Surface / Card** | `#101622` | Section cards (Education, Experience, Skills, Strengths, Contact form) |
| **Surface Elevated / Chip** | `#161E2E` | Skill tags, input fields, profile chips |
| **Border Subtle** | `#1E293B` | `1px` card borders, dividers, input outlines |
| **Accent Primary (Mint)** | `#34D399` | Primary CTA buttons (`Hire Me`, `View CV`, `Send Message`), active filter pill, role/company subtitles, bullet checkmarks |
| **Accent Dark Pill** | `#0D2E26` | Status badge (`UET Taxila • Class of 2027`), active date badges, icon containers |
| **Text Primary** | `#F8FAFC` | Headings, name, card titles |
| **Text Secondary** | `#94A3B8` | Body copy, descriptions, placeholders |
| **Text Muted / Eyebrow** | `#64748B` | Uppercase tracked section eyebrows (`ACADEMIC BACKGROUND`, `CAPABILITIES & STACK`, etc.) |

### Typography

- **Primary Font:** `Inter` or `Plus Jakarta Sans` via `google_fonts` for clean geometric headings and readable body copy.
- **Monospace / Technical Labels:** `JetBrains Mono` (optional accent for code-like tags/dates/eyebrows) or tracked uppercase `Inter`.
- **Hierarchy:**
  - Hero Display Name: ~44–52px Bold (`#F8FAFC`)
  - Section Headings: ~32–36px Bold (`#F8FAFC`)
  - Eyebrow Labels: 11–12px SemiBold, uppercase, wide letter-spacing (`1.5–2.0`)
  - Card Titles: 18–20px SemiBold
  - Body / Descriptions: 14–16px Regular (`#94A3B8`, line height `1.5–1.6`)

### Layout & Visual Rules

- Centered max-width container (`~1140–1200px`) with generous vertical section spacing (`80–110px` on desktop).
- Profile photograph in the Hero section is **blended naturally into `#0B0F17`** using radial/linear gradient masking (no rectangular card, no hard border, and no modification/generation of the face).
- Consistent `12–16px` border radius on cards, `8–10px` on buttons and skill chips, and pill rounding (`999px`) on status/date badges.

---

## 3. Technology Stack

| Technology | Purpose |
| :--- | :--- |
| **Flutter Web** | Cross-browser single-page web UI framework compiled to WebAssembly/JS |
| **Dart** | Strongly typed application logic, state management, and widget composition |
| **Material 3** | Base theming (`ThemeData`), typography scale, surface/border primitives, and form controls |
| **Custom Flutter Widgets** | Reusable section headers, interactive cards, skill chips, timeline nodes, and responsive grids |
| **`google_fonts`** | Loads `Inter` / `Plus Jakarta Sans` cleanly without manual font-file bundling |
| **`flutter_animate`** | Declarative entrance animations (fade + slight slide), staggered list reveals, and subtle transitions |
| **`font_awesome_flutter`** (or Lucide-style icons) | Brand icons (LinkedIn, GitHub) and crisp technical/UI icons |
| **`url_launcher`** | Opens external links (`mailto:`, LinkedIn, GitHub, and CV PDF download/view) |
| **Git & GitHub + GitHub Pages** | Version control and free static HTTPS hosting |

> **Package Discipline:** Keep dependencies minimal (`google_fonts`, `flutter_animate`, `font_awesome_flutter`, `url_launcher`) to minimize Flutter Web bundle size and startup time.

---

## 4. Planned Folder Structure

```text
e:\protfolio\
├── README.md
├── Reference design.pdf
├── pubspec.yaml
├── assets/
│   ├── images/
│   │   └── profile.jpg               # Copied from original photo in workspace root
│   └── cv/
│       └── Muhammad_Hanan_Asad_CV.pdf # Resume PDF (pending user upload)
├── web/
│   ├── index.html                    # Title, meta description, OpenGraph tags, loader
│   ├── manifest.json                 # Web app metadata
│   └── favicon.png                   # Site favicon
└── lib/
    ├── main.dart                     # App entry point & MaterialApp setup
    ├── core/
    │   ├── theme/
    │   │   ├── app_colors.dart       # Centralized color palette from Stitch PDF
    │   │   ├── app_text_styles.dart  # Centralized Google Fonts typography
    │   │   └── app_theme.dart        # Material 3 ThemeData & input/button themes
    │   ├── constants/
    │   │   ├── portfolio_data.dart   # All factual content (Education, Experience, Skills, Strengths, Contact)
    │   │   └── app_links.dart        # Email, LinkedIn, GitHub, CV path
    │   └── utils/
    │       ├── responsive.dart       # Breakpoints & LayoutBuilder helpers
    │       └── url_helpers.dart      # Safe url_launcher & clipboard helpers
    ├── widgets/
    │   ├── navbar.dart               # Sticky top bar + mobile drawer/menu
    │   ├── section_header.dart       # Eyebrow + Title + optional description
    │   ├── hover_card.dart           # Reusable dark card with hover border/elevation transition
    │   ├── skill_chip.dart           # Styled technology tag
    │   └── footer.dart               # Copyright, Back to Top, email link
    ├── sections/
    │   ├── hero_section.dart         # 1. Home / Hero + blended profile photo
    │   ├── education_section.dart    # 2. Education + vertical timeline
    │   ├── experience_section.dart   # 3. Experience cards + checkmark bullets
    │   ├── skills_section.dart       # 4. Technical Skills + interactive category filter
    │   ├── strengths_section.dart    # 5. Strengths 8-card grid
    │   └── contact_section.dart      # 6. Contact Me info + validated form UI
    └── pages/
        └── portfolio_page.dart       # Main scrollable page coordinating section keys & active nav state
```

---

## 5. Website Section Breakdown

Following the exact order in [Reference design.pdf](Reference%20design.pdf):

1. **Navigation Bar (Sticky Header)**
   - Left: Green status dot + `Hanan Asad`
   - Center: `Home`, `Education`, `Experience`, `Skills`, `Strengths`, `Contact` (smooth-scrolls to each section and highlights the active section)
   - Right: `Hire Me` mint-green CTA button (scrolls to `Contact Me`)
   - Mobile/Tablet: Collapses into a hamburger menu opening a clean slide-out drawer or dropdown sheet.

2. **Section 1: Home / Hero**
   - **Left Column:**
     - Status badge: `UET Taxila • Class of 2027` + `RAWALPINDI, PAKISTAN`
     - Display Name: `Muhammad Hanan Asad`
     - Role Subtitle: `Computer Science Student`
     - Bio summary covering Flutter, Linux, Docker, cloud deployment, and SAP ERP exposure at FFC.
     - Action buttons: `View CV` (primary mint button) and `Contact Me ↓` (secondary outlined button).
     - `PROFILES` row: `LinkedIn` and `GitHub` quick-link chips.
   - **Right Column:**
     - Original portrait photograph blended seamlessly into `#0B0F17` via radial/edge gradient masks (no rectangular card).

3. **Section 2: Education**
   - Asymmetric 2-column layout (title/intro on left, vertical timeline on right).
   - **BS Computer Science** (`2023 – 2027` | `UNDERGRADUATE DEGREE`) — University of Engineering and Technology (UET), Taxila.
   - **Intermediate – Pre-Engineering** (`2021 – 2023` | `HIGHER SECONDARY`) — Emalah Foundation School & College.

4. **Section 3: Experience**
   - Asymmetric 2-column layout (title/intro on left, stacked cards on right).
   - **SAP Intern** — *Fauji Fertilizer Company (FFC)* (`JULY 2026 – AUGUST 2026`):
     - Exposure to **SAP MM** (Materials Management) and **SAP SD** (Sales & Distribution).
     - Hands-on practice of the end-to-end **Order-to-Cash (O2C)** process in **SAP S/4HANA IDES**.
   - **Freelance Customer Experience Support** — *Self-Employed* (`2026 – PRESENT`):
     - **Shopify** order management, customer inquiries, song edits, refunds, and cancellations.
     - Daily support operations using **Gorgias**, **CommsLayer**, and **Shopify**.
   - *Strict accuracy rule:* Only verified responsibilities and tools above are displayed—no invented metrics, achievements, or duties.

5. **Section 4: Technical Skills**
   - Header with interactive filter pills: `All`, `Programming`, `Development`, `DevOps & Cloud`, `Enterprise`, `AI-Assisted`.
   - 5 categorized skill cards:
     - **Programming:** `C/C++`, `Python`, `Dart`
     - **Development:** `Flutter`, `Git`, `GitHub`
     - **DevOps & Cloud:** `Linux`, `Docker`, `Docker Compose`, `AWS EC2`
     - **Enterprise Tools:** `SAP ERP (MM & SD)`, `Shopify`
     - **AI-Assisted Development:** `Google Antigravity`

6. **Section 5: Strengths**
   - 8 attribute cards in a responsive grid (`4×2` desktop, `2×4` tablet, `1×8` mobile):
     1. Problem-Solving
     2. Quick Learning
     3. Adaptability
     4. Effective Communication
     5. Teamwork & Collaboration
     6. Continuous Learning Mindset
     7. Time Management
     8. Customer-Centric Approach

7. **Section 6: Contact Me & Footer**
   - **Left Column:** Contact heading, availability note, Email card (`mhanandev@gmail.com` with working `Copy` button), Location card (`Rawalpindi, Pakistan`), and `LinkedIn` / `GitHub` profile buttons (configured in `app_links.dart`; if a URL is not yet set, it will not act as a broken/fake link and will show a clear unconfigured notice).
   - **Right Column:** Validated Contact Form (`Full Name`, `Email Address`, `Subject`, `Message`, and `Send Message` button). Validates all fields and opens a pre-filled `mailto:mhanandev@gmail.com` draft in the user's email client—never claiming that a message was sent through a backend.
   - **Footer:** `© 2026 Muhammad Hanan Asad. All rights reserved.`, `Back to Top` smooth-scroll link, and `mhanandev@gmail.com`.

---

## 6. Responsive Strategy

Using Flutter's `LayoutBuilder` and `MediaQuery` with a centralized `Responsive` utility:

| Breakpoint | Width | Layout Behavior |
| :--- | :--- | :--- |
| **Desktop** | `>= 1024px` | Full horizontal navbar; 2-column Hero; asymmetric 2-column Education & Experience; 3+2 Skills grid; 4×2 Strengths grid; 2-column Contact |
| **Tablet / Small Laptop** | `600px – 1023px` | Compact navbar or drawer; stacked/scaled Hero; single-column Education & Experience headers above cards; 2-column Skills & Strengths grids; stacked Contact |
| **Mobile (Android / iPhone)** | `< 600px` | Hamburger menu + Drawer; vertical Hero (image above or below text with clean fade); 1-column cards across all sections; horizontal wrap for skill filter pills |

---

## 7. Animation & Interaction Strategy

- **Smooth Section Scrolling:** `Scrollable.ensureVisible` on section `GlobalKey`s with `Curves.easeInOutCubic` (`500–650ms`), plus scroll-listener tracking to update the active navbar item.
- **Entrance Animations:** Subtle `flutter_animate` fade-in + `12–20px` upward slide triggered once per section/card without blocking readability or causing layout shifts.
- **Hover Effects:** `MouseRegion` + `AnimatedContainer` on cards, buttons, and chips for subtle border brightening (`#1E293B` → `#34D399` at low opacity), slight lift, and pointer cursors.
- **Interactive Controls:**
  - Live skill category filtering in Technical Skills.
  - One-click email copy (`Clipboard.setData`) with snackbar confirmation.
  - `View CV` button ready for the actual CV PDF; if the file is missing, displays a clear notice instead of opening a broken link.
  - Social links (`LinkedIn`, `GitHub`) managed centrally in `app_links.dart`—never invented or faked if unconfigured.
  - Form validation (`Form` + `TextFormField` validators for required fields and valid email format) that launches a pre-filled `mailto:mhanandev@gmail.com` draft.

---

## 8. Asset Requirements & Missing Information

### Available Assets
1. **Original Profile Photograph:** Found in workspace (`ChatGPT Image Aug 29, 2026, 03_19_20 AM.jpg`). It will be copied into `assets/images/profile.jpg` (preserving the original file) and blended naturally into the `#0B0F17` Hero background without any rectangular card, visible border, or facial modification.
2. **Design Reference:** `Reference design.pdf` (Stitch export).

### Missing Assets & Information
1. **CV / Resume PDF (Missing Asset):**
   - Needed for the `View CV` button (`assets/cv/Muhammad_Hanan_Asad_CV.pdf`). Until provided, the `View CV` button will display a clear informational message rather than opening a broken link.
2. **LinkedIn & GitHub URLs (Placeholder in Reference PDF):**
   - Currently shown as `LinkedIn (Placeholder)` and `GitHub (Placeholder)` in the reference PDF. Please provide the exact profile URLs for `app_links.dart`. Until provided, they will not act as fake working links.
3. **GitHub Repository Name (Deployment Config — Needed Before Deployment):**
   - Needed when deploying to GitHub Pages to set the exact `--base-href` (`/` for `<username>.github.io` vs `/<repo-name>/` for a project repo). Development and local testing will be completed first before deployment.

---

## 9. Development Roadmap

1. **Phase 1 — Project Initialization & Assets:** Initialize Flutter Web project (`flutter create --platforms=web .`), configure `pubspec.yaml`, add `assets/`, and set up `web/index.html` SEO metadata and favicon.
2. **Phase 2 — Core Theme & Data:** Implement `app_colors.dart`, `app_text_styles.dart`, `app_theme.dart`, `responsive.dart`, and `portfolio_data.dart`.
3. **Phase 3 — Shared Widgets & Navigation:** Build `navbar.dart`, `section_header.dart`, `hover_card.dart`, `skill_chip.dart`, and `footer.dart`.
4. **Phase 4 — Sections Implementation:** Build all 6 sections (`hero_section.dart` through `contact_section.dart`) matching [Reference design.pdf](Reference%20design.pdf).
5. **Phase 5 — Interactivity & Polish:** Wire smooth scrolling, active nav tracking, skill filtering, hover states, entrance animations, form validation, and URL/clipboard actions.
6. **Phase 6 — Local Testing & Optimization:** Verify responsive breakpoints, asset sizing, `flutter analyze`, and local `flutter run -d chrome` / release build checks.
7. **Phase 7 — GitHub Pages Deployment (Only After Local Testing & Approval):** Build with the correct `--base-href` and publish to GitHub Pages.

---

## 10. Testing Plan

- **Static Analysis:** `flutter analyze` with zero errors/warnings.
- **Widget & Unit Tests:** Verify `portfolio_data.dart` integrity, skill filter state transitions, and contact form validation rules.
- **Responsive Verification (Chrome DevTools):**
  - Desktop (`1440×900`, `1280×800`)
  - Tablet (`768×1024`)
  - Mobile (`390×844` iPhone, `360×800` Android)
- **Functional Checks:**
  - Every navbar link, `Hire Me`, `Contact Me ↓`, and `Back to Top` scrolls to the exact target.
  - `Copy` email button copies `mhanandev@gmail.com` and shows feedback.
  - External links (LinkedIn, GitHub, View CV) open properly in a new tab.
  - Zero horizontal overflow (`RenderFlex overflow`) at any viewport width.

---

## 11. GitHub Pages Deployment Instructions

### A. Production Build

For a **user/organization site** (`https://<username>.github.io/`):
```bash
flutter build web --release --base-href "/"
```

For a **project repository** (`https://<username>.github.io/<repo-name>/`):
```bash
flutter build web --release --base-href "/<repo-name>/"
```

### B. GitHub Repository Setup

1. Initialize Git in `e:\protfolio` and push the source code to a GitHub repository (`main` branch).
2. Ensure `build/web` is either deployed via **GitHub Actions** (recommended) or pushed to a `gh-pages` branch.

### C. GitHub Pages Deployment

- **Option 1 (Recommended — GitHub Actions):**
  - Add `.github/workflows/deploy.yml` to build `flutter build web --release --base-href "/<repo-name>/"` on every push to `main` and publish `build/web` using `actions/deploy-pages`.
  - In GitHub Repository → **Settings → Pages → Build and deployment**, set Source to **GitHub Actions**.
- **Option 2 (Manual `gh-pages` branch):**
  - Push the contents of `build/web/` to the `gh-pages` branch and select `gh-pages` in **Settings → Pages**.

### D. Updating the Live Website

- With GitHub Actions: commit and push changes to `main`; the site automatically rebuilds and redeploys.
- With manual deployment: run `flutter build web --release --base-href "/<repo-name>/"` and push the updated `build/web/` output to `gh-pages`.
