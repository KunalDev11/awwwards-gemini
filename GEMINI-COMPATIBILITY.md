# Gemini CLI and Antigravity Compatibility

This skill uses the open Agent Skills directory format (`SKILL.md` + bundled `references/`,
`assets/`, `docs/`, and `test/`).

## Supported targets

- **Gemini CLI**
- **Google Antigravity IDE**
- **Google Antigravity CLI**

## Discovery locations

| Scope | Gemini CLI | Google Antigravity |
|---|---|---|
| Project-local (shared) | `.agents/skills/awwwards/` | `.agents/skills/awwwards/` |
| Global (user-wide) | `~/.gemini/skills/awwwards/` | `~/.gemini/config/skills/awwwards/` |

## Runtime expectations

- `SKILL.md` is the entry point and includes the **Gemini CLI and Antigravity Runtime Rules**.
- All 19 reference files in [`references/`](references/) and starter code in
  [`assets/templates/`](assets/templates/) remain bundled and intact.
- Use native Gemini CLI / Antigravity filesystem, terminal, and browser automation tools (or
  `chrome-devtools-axi` / Lighthouse CLI when running [`references/15-audit.md`](references/15-audit.md)).
- Do not assume Claude Code-specific tools or slash commands exist.
- Never invent browser measurements, Lighthouse scores, or test outputs; clearly distinguish
  measured values from estimates.

## License and attribution

Adapted for Gemini CLI and Google Antigravity from
[SandroHub013/awwwards-skill](https://github.com/SandroHub013/awwwards-skill) under the
[MIT License](LICENSE).

"Awwwards" is a trademark of Awwwards S.L. This project is an independent, unofficial reference
and is not affiliated with, endorsed by, or sponsored by Awwwards.
