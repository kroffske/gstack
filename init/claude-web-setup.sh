#!/usr/bin/env bash
# claude-web-setup.sh — bootstrap gstack for Claude Code on the web
# Sourced by the one-liner install script after cloning the repo.

# Resolve repo root (caller sets GSTACK_DIR, or detect from this script's location)
GSTACK_DIR="${GSTACK_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"

# Symlink into Claude Code skills directory
mkdir -p ~/.claude/skills
ln -snf "$GSTACK_DIR" ~/.claude/skills/gstack

# Run setup (skip Playwright — CDN is blocked on Claude Code web)
GSTACK_SKIP_BROWSER=1 "$GSTACK_DIR/setup"
