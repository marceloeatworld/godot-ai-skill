#!/usr/bin/env bash
set -euo pipefail

# Install/update the Godot documentation skill for AI coding assistants
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/marceloeatworld/godot-ai-skill/main/install.sh | bash
#   # or
#   ./install.sh [--claude|--cursor|--windsurf|--copilot|--codex|--gemini|--opencode|--cline|--aider|--amp|--goose|--roo|--agents|--custom PATH]

REPO_URL="https://github.com/marceloeatworld/godot-ai-skill.git"
SKILL_NAME="godot"
TARGET=""

print_help() {
    cat <<'EOF'
Godot AI Skill Installer

Usage: install.sh [OPTIONS]

Options:
  --agents        Cross-agent standard (.agents/skills/godot)
  --claude        Claude Code (~/.claude/skills/godot)
  --cursor        Cursor (.cursor/skills/godot)
  --windsurf      Windsurf (.windsurf/skills/godot)
  --copilot       GitHub Copilot (.github/skills/godot)
  --codex         OpenAI Codex (.agents/skills/godot)
  --gemini        Gemini CLI (.gemini/skills/godot)
  --opencode      OpenCode (.opencode/skills/godot)
  --cline         Cline (.cline/skills/godot)
  --aider         Aider (.aider/skills/godot)
  --amp           Amp (.amp/skills/godot)
  --goose         Goose (.goose/skills/godot)
  --roo           Roo Code (.roo/skills/godot)
  --custom PATH   Custom path
  -h, --help      Show this help

Without options, installs to .agents/skills/godot (cross-agent standard).

To update, just run the install script again (or git pull).
EOF
    exit 0
}

for arg in "$@"; do
    case "$arg" in
        --agents)    TARGET=".agents/skills/$SKILL_NAME" ;;
        --claude)    TARGET="$HOME/.claude/skills/$SKILL_NAME" ;;
        --cursor)    TARGET=".cursor/skills/$SKILL_NAME" ;;
        --windsurf)  TARGET=".windsurf/skills/$SKILL_NAME" ;;
        --copilot)   TARGET=".github/skills/$SKILL_NAME" ;;
        --codex)     TARGET=".agents/skills/$SKILL_NAME" ;;
        --gemini)    TARGET=".gemini/skills/$SKILL_NAME" ;;
        --opencode)  TARGET=".opencode/skills/$SKILL_NAME" ;;
        --cline)     TARGET=".cline/skills/$SKILL_NAME" ;;
        --aider)     TARGET=".aider/skills/$SKILL_NAME" ;;
        --amp)       TARGET=".amp/skills/$SKILL_NAME" ;;
        --goose)     TARGET=".goose/skills/$SKILL_NAME" ;;
        --roo)       TARGET=".roo/skills/$SKILL_NAME" ;;
        --custom)    ;; # next arg will be the path
        --help|-h)   print_help ;;
        *)
            if [[ -z "$TARGET" ]]; then
                TARGET="$arg"
            else
                echo "Unknown option: $arg"
                exit 1
            fi
            ;;
    esac
done

# Default: cross-agent standard
if [[ -z "$TARGET" ]]; then
    TARGET=".agents/skills/$SKILL_NAME"
fi

echo "==> Installing Godot documentation skill"
echo "    Target: $TARGET"

if [[ -d "$TARGET/.git" ]]; then
    echo "==> Updating existing installation..."
    git -C "$TARGET" pull --quiet
else
    echo "==> Cloning repository..."
    mkdir -p "$(dirname "$TARGET")"
    rm -rf "$TARGET"
    git clone --quiet "$REPO_URL" "$TARGET"
fi

echo "==> Verifying..."
if [[ -f "$TARGET/SKILL.md" ]]; then
    REFS=$(find "$TARGET/references" -name '*.rst' 2>/dev/null | wc -l)
    echo "    SKILL.md: OK"
    echo "    References: $REFS files"

    if [[ -f "$TARGET/references/.docs-version" ]]; then
        branch="" commit="" date=""
        # shellcheck source=/dev/null
        source "$TARGET/references/.docs-version"
        echo "    Docs version: godot-docs $branch, $commit ($date)"
    fi
else
    echo "    ERROR: SKILL.md not found!"
    exit 1
fi

echo ""
echo "==> Done!"
echo ""
echo "Update later:  git -C $TARGET pull"
echo "Regenerate:    bash $TARGET/scripts/generate-references.sh"
