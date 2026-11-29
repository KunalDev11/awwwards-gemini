import { execFileSync } from 'node:child_process';
import { existsSync, readFileSync } from 'node:fs';
import { dirname, join, posix, resolve } from 'node:path';
import { describe, expect, it } from 'vitest';

const root = resolve(process.cwd());

function read(relative) {
  return readFileSync(join(root, relative), 'utf8');
}

/** Files tracked by git. */
function trackedFiles() {
  return execFileSync('git', ['ls-files'], { cwd: root, encoding: 'utf8' })
    .split('\n')
    .filter(Boolean);
}

/** Minimal top-level YAML frontmatter parser. */
function parseFrontmatter(text) {
  const match = text.match(/^---\r?\n([\s\S]*?)\r?\n---/);
  if (!match) return null;
  const fields = {};
  for (const line of match[1].split(/\r?\n/)) {
    const kv = line.match(/^([a-zA-Z_-]+):\s*(.*)$/);
    if (kv) fields[kv[1]] = kv[2].trim();
  }
  return fields;
}

/** Relative markdown links, excluding anchors and external URLs. */
function relativeLinks(markdown) {
  const links = [];
  const pattern = /\[[^\]]*\]\(([^)\s]+)(?:\s+"[^"]*")?\)/g;
  let match;
  while ((match = pattern.exec(markdown)) !== null) {
    const target = match[1];
    if (/^(https?:|mailto:|#|data:)/.test(target)) continue;
    links.push(target.split('#')[0]);
  }
  return links.filter(Boolean);
}

describe('SKILL.md', () => {
  const text = read('SKILL.md');
  const frontmatter = parseFrontmatter(text);

  it('has YAML frontmatter', () => {
    expect(frontmatter).not.toBeNull();
  });

  it('declares skill name awwwards', () => {
    expect(frontmatter.name).toBe('awwwards');
  });

  it('declares a non-empty description', () => {
    expect(frontmatter.description.length).toBeGreaterThan(40);
  });

  it('description lists activation triggers', () => {
    expect(frontmatter.description.toLowerCase()).toContain('use when');
  });

  it('includes Gemini CLI and Antigravity runtime rules', () => {
    expect(text).toContain('## Gemini CLI and Antigravity Runtime Rules');
    expect(text).toContain('Do not assume Claude Code tools');
    expect(text).toContain('references/15-audit.md');
  });
});

describe('Gemini compatibility doc', () => {
  const compat = read('GEMINI-COMPATIBILITY.md');

  it('documents Gemini CLI and Google Antigravity discovery paths', () => {
    expect(compat).toContain('.agents/skills/awwwards/');
    expect(compat).toContain('~/.gemini/skills/awwwards/');
    expect(compat).toContain('~/.gemini/config/skills/awwwards/');
  });
});

describe('plugin manifest', () => {
  const plugin = JSON.parse(read('.claude-plugin/plugin.json'));
  const marketplace = JSON.parse(read('.claude-plugin/marketplace.json'));
  const pkg = JSON.parse(read('package.json'));

  it('marketplace.json lists at least one plugin', () => {
    expect(marketplace.plugins.length).toBeGreaterThan(0);
  });

  it('marketplace version matches package.json', () => {
    expect(marketplace.plugins[0].version).toBe(pkg.version);
  });

  it('plugin source exists on disk', () => {
    const source = marketplace.plugins[0].source;
    expect(existsSync(resolve(root, source))).toBe(true);
  });

  it('plugin.json is valid JSON', () => {
    expect(typeof plugin).toBe('object');
  });
});

describe('relative links in markdown docs', () => {
  const docs = trackedFiles().filter(
    (file) => file.endsWith('.md') && !file.startsWith('docs/demos/'),
  );

  it('finds markdown documents to check', () => {
    expect(docs.length).toBeGreaterThan(5);
  });

  it.each(docs)('%s has no broken relative links', (doc) => {
    const broken = relativeLinks(read(doc)).filter((target) => {
      const absolute = resolve(root, dirname(doc), target);
      return !existsSync(absolute);
    });

    expect(broken).toEqual([]);
  });
});

describe('repo hygiene', () => {
  const tracked = trackedFiles();

  it('does not track scratch directories', () => {
    expect(tracked.filter((file) => file.startsWith('.tmp-'))).toEqual([]);
  });

  it('does not track node_modules', () => {
    expect(tracked.filter((file) => file.includes('node_modules/'))).toEqual([]);
  });

  it('does not track secrets or env files', () => {
    const secrets = tracked.filter((file) =>
      /(^|\/)\.env(\.|$)|\.pem$|\.p12$|id_rsa$/.test(file),
    );
    expect(secrets).toEqual([]);
  });

  it('contains required public repo docs', () => {
    for (const required of [
      'README.md',
      'LICENSE',
      'CONTRIBUTING.md',
      'SECURITY.md',
      'GEMINI-COMPATIBILITY.md',
    ]) {
      expect(tracked, `missing ${required}`).toContain(required);
    }
  });
});

describe('reference pack', () => {
  const references = trackedFiles().filter(
    (file) => file.startsWith('references/') && file.endsWith('.md'),
  );

  it('numbered references are sequential without gaps', () => {
    const numbers = references
      .map((file) => file.match(/references\/(\d+)-/))
      .filter(Boolean)
      .map((match) => Number(match[1]))
      .sort((a, b) => a - b);

    expect(numbers.length).toBe(19);
    expect(numbers).toEqual(
      Array.from({ length: numbers.length }, (_, index) => index + 1),
    );
  });

  it('every reference has a top-level heading', () => {
    for (const reference of references) {
      const firstHeading = read(reference)
        .split(/\r?\n/)
        .find((line) => line.startsWith('#'));
      expect(firstHeading, `${reference} is missing an H1`).toMatch(/^#\s+\S/);
    }
  });
});

describe('installers', () => {
  const sh = read('install.sh');
  const ps1 = read('install.ps1');

  it('install.sh exits on first error', () => {
    expect(sh).toMatch(/^set -eu/m);
  });

  it('install.sh uses fast-forward pulls without destructive resets', () => {
    expect(sh).toContain('--ff-only');
    expect(sh).not.toMatch(/git\s+.*reset\s+--hard/);
  });

  it('install.sh supports Gemini CLI, Antigravity, and project-local paths', () => {
    expect(sh).toContain('GEMINI_SKILLS_DIR');
    expect(sh).toContain('ANTIGRAVITY_SKILLS_DIR');
    expect(sh).toContain('.agents/skills');
    expect(sh).toContain('.gemini/skills');
    expect(sh).toContain('.gemini/config/skills');
  });

  it('install.sh never deletes HOME', () => {
    expect(sh).not.toMatch(/rm\s+-rf\s+[$"']*\$HOME[/"'\s]*$/m);
  });

  it('install.ps1 supports Gemini CLI, Antigravity, and project-local paths', () => {
    expect(ps1).toContain('GEMINI_SKILLS_DIR');
    expect(ps1).toContain('ANTIGRAVITY_SKILLS_DIR');
    expect(ps1).toContain('.agents\\skills');
    expect(ps1).toContain('.gemini\\skills');
    expect(ps1).toContain('.gemini\\config\\skills');
    expect(ps1).toContain('--ff-only');
  });
});

describe('demo HTML', () => {
  const demos = trackedFiles().filter(
    (file) =>
      file.startsWith('docs/demos/') &&
      file.endsWith('index.html') &&
      !file.includes('/render/'),
  );

  it('has demo pages to validate', () => {
    expect(demos.length).toBeGreaterThan(0);
  });

  it.each(demos)('%s declares lang and viewport', (demo) => {
    const html = read(demo);
    expect(html).toMatch(/<html[^>]+lang=/i);
    expect(html).toMatch(/name=["']viewport["']/i);
  });

  it.each(demos)('%s has a non-empty title', (demo) => {
    expect(read(demo)).toMatch(/<title>\s*\S/i);
  });
});

describe('path portability', () => {
  it('git ls-files returns posix paths', () => {
    expect(trackedFiles()[0]).not.toContain('\\');
    expect(posix.basename('a/b/c.md')).toBe('c.md');
  });
});
