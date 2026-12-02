# Good skill vs bad skill

AI learns best from examples. Here's the same job written badly, then well.

## ✗ Bad

```markdown
---
name: Email Helper
description: Helps with emails.
---

You are an expert email assistant. Help the user with all their email needs,
including writing, replying, summarising, organising and following up. Be
professional and helpful. Always do your best work and make sure emails are
high quality. Use best practices.
```

## ✓ Good

```markdown
---
name: follow-up-draft
description: "Drafts a follow-up email after a meeting, from the notes and the last thread. Use when: 'draft a follow-up', 'write the follow-up to today's call', 'send them a recap'."
metadata:
  version: "1.0.0"
  updated: "2026-12-02"
  owner: "you"
---

# Follow-up draft

Follows: `rules/core.md` · Tools: gmail, google-calendar

## Ask first
- Which meeting, if not the last one? Anything agreed that isn't in the notes?

## Steps
1. Read the meeting notes (or ask for them) and the last email thread with the attendees.
2. Draft: thanks (1 line), what we agreed (bullets), next steps with owners and dates, sign-off.

## Check
- [ ] Every agreed point and date comes from the notes or thread.
- [ ] Under 150 words.

## Never
- Send it. Save as a draft.
```

## Why the good one works

| | Bad | Good |
|---|---|---|
| **Job** | "All email needs": five jobs | One job: the follow-up after a meeting |
| **When to use** | "Helps with emails": the AI can't tell when | Real phrases a person would say |
| **Steps** | "Do your best work" | What to read, then the exact shape of the draft |
| **Checks** | None | Two yes/no checks, one about sources |
| **Safety** | Nothing stops it sending | `## Never` keeps it a draft |
| **Versioned** | No | Yes, with a changelog |
| **Filler** | "You are an expert…", "best practices" | None: every line changes what the AI does |

**Rule of thumb:** if deleting a line wouldn't change what the AI does, delete it.
