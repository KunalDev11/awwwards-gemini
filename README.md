<div align="center">

# awwwards-gemini skill

**Awwwards is not a style. It's a scoring system.**
A Gemini CLI and Google Antigravity Agent Skill encoding that system as a build method.

[![License: MIT](https://img.shields.io/badge/license-MIT-d8f34a.svg?style=flat-square)](LICENSE)
[![Gemini CLI & Antigravity](https://img.shields.io/badge/Gemini%20CLI%20%2B%20Antigravity-Agent%20Skill-000?style=flat-square)](GEMINI-COMPATIBILITY.md)
[![Upstream](https://img.shields.io/badge/adapted%20from-SandroHub013%2Fawwwards--skill-d8f34a?style=flat-square)](https://github.com/SandroHub013/awwwards-skill)

[Read SKILL.md](SKILL.md) · [Gemini compatibility](GEMINI-COMPATIBILITY.md) · [Browse the 19 references](references/)

<img src="docs/media/showcase.png" alt="The awwwards skill showcase page: a dark editorial layout with the headline 'Awwwards is not a style. It's a scoring system', an install one-liner, and the four scoring weights" width="820">

</div>

## Installation

Install directly from GitHub or from a local clone for **both** Gemini CLI and Google
Antigravity, or into a project's shared `.agents/skills/awwwards/` folder:

```sh
# macOS / Linux (one-liner)
curl -fsSL https://raw.githubusercontent.com/KunalDev11/awwwards-gemini/main/install.sh | sh

# Or from a local clone (global Gemini CLI + Antigravity)
./install.sh

# Or install into a project (shared by Gemini CLI & Antigravity)
./install.sh --project /path/to/your-project
```

```powershell
# Windows PowerShell (one-liner)
irm https://raw.githubusercontent.com/KunalDev11/awwwards-gemini/main/install.ps1 | iex

# Or from a local clone (global Gemini CLI + Antigravity)
.\install.ps1

# Or install into a project (shared by Gemini CLI & Antigravity)
.\install.ps1 -Target project -ProjectDir C:\path\to\your-project
```

<details>
<summary><b>Manual or target-specific installation</b></summary>

```sh
# Project-local (discovered automatically by both Gemini CLI and Antigravity)
mkdir -p .agents/skills/awwwards
cp -R . .agents/skills/awwwards

# Gemini CLI global only
./install.sh --gemini

# Antigravity global only
./install.sh --antigravity
```

```powershell
# Windows target-specific installs
.\install.ps1 -Target gemini
.\install.ps1 -Target antigravity
.\install.ps1 -Target all
```

</details>

Restart Gemini CLI (or run `/skills list`) or reload Antigravity, then try:

```
"Build an Awwwards-level portfolio website for a creative digital studio. Follow all eight phases."
"Audit my existing website against the Awwwards scoring system and give me a score out of 10."
"Create a cinematic WebGL website using Three.js, GSAP and scroll-driven storytelling."
```

---

## Why this exists

Most "make it look premium" prompts produce the same competent, forgettable page. Awwwards
publishes the actual mechanism, and it changes what you should optimise for:

| Criterion  | Weight | |
|---|---|---|
| Design     | **40%** | hierarchy, type system, colour intent, spacing, states, consistency |
| Usability  | **30%** | navigation, speed, responsiveness, accessibility, Core Web Vitals |
| Creativity | **20%** | one idea, one signature moment, original interaction |
| Content    | **10%** | real copy, real imagery, art direction and content authored together |

At least **18 jurors**, and the **3 most extreme scores are dropped automatically**.

Two consequences drive every rule in this skill:

1. **You don't win because one juror loves it.** The outliers are discarded, so you win by
   giving no juror a reason to mark you down. Usability is 30% *and* objectively
   measurable, which is why it quietly eliminates the most beautiful sites.
2. **One signature moment beats twenty effects.** Every recent Site of the Day has a single
   interaction people describe out loud. Scattered effects read as noise and cost points in
   Design *and* Usability.

Thresholds: **≥ 6.5** Honorable Mention (jury *and* users, independently) · **highest of the
day** Site of the Day · **> 7** Developer Award, re-scored by a developer jury.

## Built with it

Eight demo sites from the upstream repository, each produced by running the method end to end,
each scored against the same rubric with the numbers printed rather than implied:

| | |
|---|---|
| [**wonk**](https://sandrohub013.github.io/awwwards-skill/demos/wonk/) | A Fraunces specimen for one number: `WONK` defaults to 1, so the typeface ships crooked. Editorial, no WebGL. [Score](docs/demos/wonk/SCORE.md) |
| [**descent**](https://sandrohub013.github.io/awwwards-skill/demos/descent/) | 8,556 real earthquakes of 2025 at their own depth — a quake map is the top face of a solid. WebGL, no webfont. [Score](docs/demos/descent/SCORE.md) |
| [**nothing here was filmed**](https://sandrohub013.github.io/awwwards-skill/demos/reel/) | A reel whose footage came out of a model — the scroll bar is the film's transport, and every prompt, cost and byte is printed. Video-first. [Score](docs/demos/reel/SCORE.md) |
| [**abyss**](https://sandrohub013.github.io/awwwards-skill/demos/abyss/) | A real-time water column. The dark is the default and the pointer aims the lamp. Four draw calls, zero textures, no assets at all. [Score](docs/demos/abyss/SCORE.md) |
| [**ichi**](https://sandrohub013.github.io/awwwards-skill/demos/sakura/) | A samurai drawing a sword under cherry blossom, performed by the scroll bar. No model file — a bone hierarchy and a recursion. [Score](docs/demos/sakura/SCORE.md) |
| [**il sistema solare**](https://sandrohub013.github.io/awwwards-skill/demos/orbit/) | A primary-school lesson: every drawing of the solar system is wrong, and this one says by how much. Real JPL data, in Italian. [Score](docs/demos/orbit/SCORE.md) |
| [**gamut**](https://sandrohub013.github.io/awwwards-skill/demos/gamut/) | Scroll, and every colour your display cannot emit drains to grey. The 1931 measurements, 31 KB, no libraries. [Score](docs/demos/gamut/SCORE.md) |
| [**cupola**](https://sandrohub013.github.io/awwwards-skill/demos/cupola/) | Brunelleschi's dome, laid one course at a time by the scroll bar — the *quinto acuto* profile, beds on cones, herringbone computed per pixel. [Score](docs/demos/cupola/SCORE.md) |

## What you get

An 8-phase workflow (concept → art direction → signature moment → build → craft → hardening
→ self-score → submission) plus 19 references the agent loads only when the current phase
needs them:

| | |
|---|---|
| [`01-scoring`](references/01-scoring.md) | Rubric decoded, thresholds, self-scoring sheet |
| [`02-concept`](references/02-concept.md) | Concept statement, 7 art-direction registers, narrative spines |
| [`03-typography`](references/03-typography.md) | Fluid scale, variable fonts, zero-CLS loading, kinetic type |
| [`04-color-and-layout`](references/04-color-and-layout.md) | OKLCH colour roles, contrast, grid, spacing, composition |
| [`05-motion`](references/05-motion.md) | Easing language, choreography, the signature moment |
| [`06-stack`](references/06-stack.md) | Stack decision matrix, current versions, project structure |
| [`07-scroll`](references/07-scroll.md) | Lenis + ScrollTrigger, native scroll-driven CSS, pinning |
| [`08-webgl`](references/08-webgl.md) | Three.js patterns, DOM sync, shaders, GPU budgets, disposal |
| [`09-transitions`](references/09-transitions.md) | Preloaders, page transitions, View Transitions API |
| [`10-interactions`](references/10-interactions.md) | Cursor, magnetic, hover, sound, micro-detail checklist |
| [`11-performance`](references/11-performance.md) | Budgets, Core Web Vitals, asset pipeline, frame budget |
| [`12-accessibility`](references/12-accessibility.md) | WCAG 2.2 AA for motion-heavy sites, Developer Award |
| [`13-responsive`](references/13-responsive.md) | Mobile Excellence, touch, breakpoint discipline |
| [`14-anti-patterns`](references/14-anti-patterns.md) | Score killers, ordered by how fast a juror notices |
| [`15-audit`](references/15-audit.md) | Runnable real-browser verification, not guessed numbers |
| [`16-submission`](references/16-submission.md) | Timing, thumbnail, deploy freeze, other awards |
| [`17-video`](references/17-video.md) | Video-first sites: encoding ladder, HLS, preview patterns, accessible player |
| [`18-deepdive`](references/18-deepdive.md) | Dissect an awarded site into a reusable idea card: evidence, not assertion |
| [`19-scroll-scrub`](references/19-scroll-scrub.md) | Camera flight as the site: frame-lock seams, blob seeks, playback autoplay |

Plus a [no-build starter template](assets/templates/starter/) that encodes the doctrine, a
[DOM-synced WebGL layer](assets/templates/webgl-hero/gl.js) with real teardown, and a
[printable pre-flight checklist](assets/checklists/pre-flight.md).

## Non-negotiables

The hard rules. Breaking any one caps a site below 7.

- 60 fps sustained on a **mid-range** device, not on your laptop
- LCP < 1.5 s · CLS < 0.05 · INP < 100 ms · first view < 3 MB
- `prefers-reduced-motion` honoured everywhere, with equivalent non-animated cues
- Keyboard operable: visible focus, logical order, skip link, no traps
- Mobile is **designed**, not shrunk. Hover-only interactions have touch equivalents
- Real content. No lorem ipsum, no stock, ever
- Same design language on inner pages, forms, footer and 404
- No template smell. A jury of working designers recognises defaults in seconds

## Verification

Run the structural test suite:

```sh
npm install
npm test
```

## Contributing & License

Conventions and sync rules: [CONTRIBUTING.md](CONTRIBUTING.md).

[MIT](LICENSE). Adapted from [SandroHub013/awwwards-skill](https://github.com/SandroHub013/awwwards-skill)
by Alessandro Boni.

"Awwwards" is a trademark of Awwwards S.L. This is an independent, unofficial reference and
is not affiliated with, endorsed by, or sponsored by Awwwards.
