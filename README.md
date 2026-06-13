# Second Brain Operating System

A clean Obsidian vault template for running a lightweight personal knowledge base with AI agents.

This repository contains structure only. It does not include private notes, transcripts, contacts, client work, browser sessions, credentials, calendars, analytics, or personal documents.

## Quick Start

1. Download this repository as a ZIP or clone it.
2. Open the `vault/` folder in Obsidian.
3. Read `vault/AGENTS.md` first if you want an AI coding or writing agent to help maintain the vault.
4. Start with the five main folders: `To do/`, `Notes/`, `Wiki/`, `Raw/`, and `Output/`.

## Folder Model

```text
vault/
├── To do/       Active task lists
├── Notes/       Loose ideas and free-form thinking
├── Wiki/        Synthesized knowledge and reference articles
├── Raw/         Source material, transcripts, exports, notes, and evidence
├── Output/      Finished briefs, reports, drafts, and point-in-time work
├── Templates/   Optional reusable note templates
├── AGENTS.md    Operating manual for AI agents
└── CLAUDE.md    Claude-compatible pointer to AGENTS.md
```

## Privacy Boundary

The public version is intentionally skeletal:

- No original note contents were copied.
- No private folder names were copied.
- No client, contact, transcript, calendar, message, analytics, or document data is included.
- Obsidian workspace/session files are ignored because they can expose local state.
- Local browser, WhatsApp, Claude, Codex, and other tool state is ignored.

Before publishing updates, run:

```bash
bash scripts/privacy-check.sh
```

The check is conservative and cannot prove perfection, but it catches common leaks such as emails, phone numbers, API key patterns, local filesystem paths, and Obsidian workspace state.

