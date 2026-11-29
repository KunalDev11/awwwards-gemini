#!/usr/bin/env sh
# Install the "awwwards" Agent Skill for Gemini CLI and Google Antigravity.
#
# Usage:
#   ./install.sh                  # install globally for Gemini CLI + Antigravity
#   ./install.sh --gemini         # install to ~/.gemini/skills/awwwards
#   ./install.sh --antigravity    # install to ~/.gemini/config/skills/awwwards
#   ./install.sh --project [DIR]  # install to [DIR]/.agents/skills/awwwards
#
# Environment overrides:
#   GEMINI_SKILLS_DIR       (default: $HOME/.gemini/skills)
#   ANTIGRAVITY_SKILLS_DIR  (default: $HOME/.gemini/config/skills)
#   AWWWARDS_GEMINI_REPO    (optional remote git repo URL when run outside checkout)

set -eu

NAME="awwwards"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" 2>/dev/null && pwd || pwd)"
GEMINI_ROOT="${GEMINI_SKILLS_DIR:-$HOME/.gemini/skills}"
ANTIGRAVITY_ROOT="${ANTIGRAVITY_SKILLS_DIR:-$HOME/.gemini/config/skills}"
TARGET="all"
PROJECT_DIR="."

while [ "$#" -gt 0 ]; do
  case "$1" in
    --gemini)
      TARGET="gemini"
      ;;
    --antigravity)
      TARGET="antigravity"
      ;;
    --all)
      TARGET="all"
      ;;
    --project)
      TARGET="project"
      if [ "${2:-}" != "" ] && [ "${2#-}" = "$2" ]; then
        PROJECT_DIR="$2"
        shift
      fi
      ;;
    -h|--help)
      sed -n '2,14p' "$0"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
  shift
done

install_from_local() {
  DEST="$1"
  mkdir -p "$DEST"
  (
    cd "$SCRIPT_DIR"
    tar --exclude='./.git' \
        --exclude='./node_modules' \
        --exclude='./audit' \
        --exclude='./.tmp-*' \
        -cf - .
  ) | (
    cd "$DEST"
    tar -xf -
  )
}

install_from_git() {
  DEST="$1"
  REPO="$2"
  if ! command -v git >/dev/null 2>&1; then
    echo "  git is required for remote installation." >&2
    exit 1
  fi
  if [ -e "$DEST" ] && [ ! -d "$DEST/.git" ]; then
    echo "  $DEST exists and is not a git checkout." >&2
    echo "  Move or remove it first, then re-run." >&2
    exit 1
  fi
  if [ -d "$DEST/.git" ]; then
    echo "  updating $DEST..."
    git -C "$DEST" pull --ff-only --quiet
  else
    mkdir -p "$(dirname "$DEST")"
    echo "  cloning into $DEST..."
    git clone --depth 1 --quiet "$REPO" "$DEST"
  fi
}

install_one() {
  DEST="$1"
  printf '  awwwards skill -> %s\n' "$DEST"
  if [ -f "$SCRIPT_DIR/SKILL.md" ] && [ -f "$SCRIPT_DIR/GEMINI-COMPATIBILITY.md" ]; then
    install_from_local "$DEST"
  elif [ -n "${AWWWARDS_GEMINI_REPO:-}" ]; then
    install_from_git "$DEST" "$AWWWARDS_GEMINI_REPO"
  else
    echo "  Run from a local awwwards-gemini checkout or set AWWWARDS_GEMINI_REPO." >&2
    exit 1
  fi

  test -f "$DEST/SKILL.md"
  test -f "$DEST/GEMINI-COMPATIBILITY.md"
  test -d "$DEST/references"
  test -d "$DEST/assets"
}

printf '\n  awwwards-gemini skill\n\n'

case "$TARGET" in
  gemini)
    install_one "$GEMINI_ROOT/$NAME"
    ;;
  antigravity)
    install_one "$ANTIGRAVITY_ROOT/$NAME"
    ;;
  project)
    install_one "$PROJECT_DIR/.agents/skills/$NAME"
    ;;
  all)
    install_one "$GEMINI_ROOT/$NAME"
    install_one "$ANTIGRAVITY_ROOT/$NAME"
    ;;
esac

cat <<EOF

  Installed successfully.

  Next:
  1. Restart Gemini CLI (or run /skills list) and/or reload Antigravity.
  2. Ask: "Build an Awwwards-level website following all eight phases."
  3. Ask: "Audit this website against Awwwards criteria."

EOF
