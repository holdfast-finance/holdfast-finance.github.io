# Engineering instructions — Holdfast Marketing Site

Shared entry point for every coding agent (Claude Code, Antigravity/Gemini, Codex, Grok).
Agent-specific overlays (`CLAUDE.md`, `GEMINI.md`) only add deltas for that agent.

Before making changes, read this file and `README.md` (if present), and check `git status`.

## Scope & Stack
- **Purpose:** Static GitHub Pages site for Holdfast (`holdfast-finance.github.io`).
- **Stack:** Static HTML, CSS, JS, and assets (`index.html`, `sitemap.xml`, `robots.txt`).

## Non-negotiables
- Smallest testable change; verify before handing back.
- Never commit secrets, `.env` files, credentials, or local machine state.
- Never weaken checks or force-push to `main`/`master`.

## Commands
- Verify valid HTML/JS and relative asset links before handing back.
- Never commit tracking secrets or private keys.

## Before handing back
Summary; files changed; checks run with results; open questions or risks.
