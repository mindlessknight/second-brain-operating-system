# Second Brain OS: Operating Manual for AI Agents

This is a lightweight Obsidian vault for tasks, notes, source material, synthesized knowledge, and finished outputs.

If you are an AI agent opening this vault, read this file first. It tells you where things belong, how to stay useful, and how to avoid turning a simple knowledge base into a maintenance burden.

## Highest-Level Rules

- Keep the structure light. Prefer minimal, obvious folders over elaborate systems.
- Ground work in real files. Inspect the vault before recommending structure changes.
- Preserve source distinctions: `Raw/` is evidence, `Wiki/` is synthesis, `Output/` is finished work, `Notes/` is loose thinking, and `To do/` is tasks.
- Never edit `Raw/` source files unless explicitly asked to correct the source file itself.
- Never delete files without explicit approval.
- If a fact is time-sensitive, verify against the latest relevant notes before answering.
- Make the smallest useful improvement to the vault rather than adding broad new structure.

## Communication Boundary

Default to preparing communication work, never sending it.

- Draft messages, emails, updates, and replies for human review.
- Do not send emails, chat messages, calendar invites, or external-facing replies.
- Preserve recipients, thread context, links, and quoted context unless explicitly asked to change them.
- Treat messaging and browser tools as read-only unless the user clearly asks otherwise and the environment is safe.

## Folder Structure

Preferred top-level order:

1. `To do/`
2. `Notes/`
3. `Wiki/`
4. `Raw/`
5. `Output/`

```text
vault/
├── To do/
│   ├── Immediate to do.md
│   └── Longer term to dos.md
├── Notes/
│   └── Ideas.md
├── Wiki/
│   ├── index.md
│   ├── glossary.md
│   └── clients/
│       └── _template/
│           ├── client-overview.md
│           └── operational/
│               ├── dashboard.md
│               ├── decisions.md
│               ├── financials.md
│               ├── communications.md
│               ├── artifacts.md
│               └── risks.md
├── Raw/
├── Output/
│   └── daily/
├── Templates/
├── AGENTS.md
├── CLAUDE.md
└── .obsidian/
```

## What Goes Where

| Folder | Purpose | Default behavior |
| --- | --- | --- |
| `To do/` | Active tasks | Use the two active task files unless asked for more |
| `Notes/` | Loose ideas and rough thinking | Keep loose, do not over-process |
| `Wiki/` | Organized knowledge and reference articles | Edit with sources, backlinks, and dated corrections |
| `Raw/` | Source material, transcripts, exports, and evidence | Do not rewrite or clean up |
| `Output/` | Finished reports, briefs, drafts, and artifacts | Append new point-in-time work |
| `Templates/` | Reusable note shapes | Keep generic and easy to copy |

## Task Rules

There are exactly two active task lists:

- `To do/Immediate to do.md`
- `To do/Longer term to dos.md`

Route tasks this way:

- Due today, overdue, or due within the next 7 calendar days: `Immediate to do.md`
- Due more than 7 days away: `Longer term to dos.md`
- If the user explicitly says immediate or longer term, honor that.
- If no due date or list is provided, ask one short follow-up question before editing.

Task line format:

```markdown
- [ ] Follow up on the proposal (due: YYYY-MM-DD)
```

## Notes Rules

Use `Notes/Ideas.md` for:

- Loose ideas
- Half-formed thoughts
- Possible future tasks that are not committed yet
- Questions or prompts to revisit

Do not automatically turn every note into a Wiki article or task. Promote an idea only when asked, or when it clearly becomes a decision, durable fact, deliverable, or dated action item.

## Naming Conventions

Raw source files:

```text
YYYY-MM-DD [source title].md
```

Wiki files:

```text
Wiki/[topic-name].md
Wiki/clients/[client-or-project-name].md
```

Output files:

```text
Output/YYYY-MM-DD-[description].md
Output/daily/YYYY-MM-DD-[description].md
```

## Source and Citation Rules

Use Obsidian `[[double bracket]]` syntax for vault cross-references:

- `[[Wiki/index]]`
- `[[Raw/2026-01-01 Example Source]]`
- `[[Wiki/glossary]]`

Every important Wiki article should list sources near the top when practical:

```markdown
Sources: [[Raw/2026-01-01 Example Source]], [[Output/2026-01-02 Example Brief]]
```

When answering from the vault:

- Cite the note or source that supports the answer.
- Distinguish evidence from inference.
- Say when a source may be stale.

## Ingest Workflow

When a new file appears in `Raw/`:

1. Read the full source.
2. Extract decisions, action items, people, status changes, opportunities, risks, technical details, and open questions.
3. Update existing Wiki articles before creating new ones.
4. Add new durable terms to `Wiki/glossary.md`.
5. Add backlinks.
6. Add durable sources to `Wiki/index.md`.

Wiki edit rules:

- Never delete existing content silently.
- If correcting a fact, preserve the source distinction with date and source.
- Add dated notes for material changes.
- Do not fabricate missing names, numbers, dates, proof, testimonials, or case studies. Use honest placeholders or open questions.

## Query Workflow

For simple lookups:

1. Start with `Wiki/index.md`.
2. Check `Wiki/glossary.md`.
3. Read the relevant Wiki article.

For cross-cutting or high-stakes questions:

1. Identify all relevant Wiki articles.
2. Check the newest relevant Raw sources if Wiki content may be stale.
3. State confidence clearly.
4. If the answer is missing, say so and suggest where the open question should live.

Confidence levels:

- High confidence: directly supported by a current source or well-sourced Wiki article.
- Medium confidence: inferred across multiple sources, with reasoning stated.
- Low confidence: stale, ambiguous, or assumption-heavy.

## Client or Project Operating Layer

Use an operational subfolder only for active or complex work.

Strategic overview:

```text
Wiki/clients/[client-or-project-name].md
```

Operational subfolder:

```text
Wiki/clients/[short-name]/
├── dashboard.md
├── decisions.md
├── financials.md
├── communications.md
├── artifacts.md
└── risks.md
```

Create operational subfolders only when they reduce real confusion. Do not create one for every lead, idea, or inactive project.

## System Improvement Loop

Improve the system from real usage, in small increments.

Good candidates:

- The same correction happens twice.
- A repeated workflow needs the same steps each time.
- A prompt pattern reliably produces useful output.
- A verification step catches a recurring mistake.

Bad candidates:

- One-off preferences.
- Speculative folder systems.
- New dashboards or task files nobody asked for.
- Tool-specific tricks that will become stale quickly.

## Automation Gate

Do not turn a workflow into an automation until it has been proven manually.

Before adding cadence, confirm:

1. Trigger
2. Inputs
3. Outputs
4. Owner
5. Permission boundary
6. Verification
7. Failure logging

Prompts are not permission boundaries. Use scoped tools, read-only connectors, whitelists, and draft-only workflows wherever possible.

## Quick Start

If you need to get oriented fast:

1. Confirm you are inside the `vault/` folder.
2. Read this file.
3. Read `Wiki/index.md`.
4. Read `Wiki/glossary.md`.
5. For tasks, use only the two `To do/` files.
6. If the user asks for something ambiguous, make the smallest reasonable change or ask one concise question.

