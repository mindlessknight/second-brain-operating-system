# Privacy Notes

This repository is designed to share an operating system, not a personal archive.

## What Belongs Here

- Folder structure
- Empty placeholders
- Generic templates
- Generic instructions for humans and AI agents
- Obsidian settings that do not expose local state

## What Does Not Belong Here

- Personal notes
- Client names or client work
- Meeting transcripts
- Message exports
- Emails
- Contact lists
- Financials
- Calendars
- Screenshots
- Browser session files
- Local app caches
- API keys, tokens, or credentials

## Before You Publish Changes

Run the privacy check from the repository root:

```bash
bash scripts/privacy-check.sh
```

Then manually review anything under `Raw/`, `Output/`, and `Wiki/clients/`, because those are the folders most likely to accumulate sensitive context in a real vault.

