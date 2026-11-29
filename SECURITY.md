# Security policy

## Reporting a vulnerability

Report privately — do not open a public issue.

- GitHub private advisories: **Security → Report a vulnerability** on this
  repository.
- Email: boni.alessandro997@gmail.com

Expect an acknowledgement within 3 working days and an assessment within
10.

## What this repository is

A Gemini CLI and Google Antigravity Agent Skill: markdown instructions, reference documents,
templates and browser demos. It ships no service and stores no data. The attack surface is
what runs on a user's machine or in their browser.

## Scope

- **`install.sh` / `install.ps1`** — the only code that runs on a user's
  machine with their permissions. Both scripts install into
  `${GEMINI_SKILLS_DIR:-~/.gemini/skills}/awwwards`,
  `${ANTIGRAVITY_SKILLS_DIR:-~/.gemini/config/skills}/awwwards`, or a target project's
  `.agents/skills/awwwards` directory and touch nothing outside those destinations. Remote
  git updates use `git pull --ff-only` so a force-push upstream cannot rewrite a local
  checkout silently. `test/structure.test.js` pins these properties.
- **`assets/templates/`** — starter code that users copy into their own
  projects. A defect here propagates into their sites.
- **`docs/demos/`** — WebGL and scroll demos published on GitHub Pages.
  They render no user input.

## Verifying an install

Verify the installed files match this repository before trusting a fresh install:

```sh
git -C .agents/skills/awwwards rev-parse --short HEAD
```

To skip installer scripts entirely, copy or clone directly into your skill folder:

```sh
mkdir -p .agents/skills/awwwards
cp -R . .agents/skills/awwwards
```

## Secrets

No credentials are tracked. CI asserts that no `.env`, `.pem`, `.p12` or
`id_rsa` file is ever committed.

## Supported versions

The `main` branch is the only supported version.
