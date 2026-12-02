---
name: inbox-triage
description: "Sorts your unread email into what needs you and drafts the quick replies. Use when: 'triage my inbox', 'what needs a reply', 'what did I miss', 'go through my email'."
metadata:
  version: "1.2.0"
  updated: "2026-12-02"
  owner: "you"
---

# Inbox triage

Follows: core habits (`rules/core.md`) · Tools: gmail (or `manual`: paste the emails)

## Inputs
- **Window**: default the last 48 hours of unread email.
- **Your tone**: taken from a few of your sent emails, or ask.

## Steps
1. Read unread email in the window, newest first.
2. Put each one in exactly one group below, with a one-line reason.
3. Draft a short reply for each "Reply now" email, in your tone.

## Output
```text
Reply now (n):   - <sender> · <subject> · <why, under 10 words>
Reply today (n): - …
Read later (n):  - …
Ignore (n):      - …
Drafts: one per "Reply now", under 80 words, saved as drafts
```

## Check
- [ ] Every unread email in the window appears exactly once.
- [ ] Nothing from a real person is in "Ignore".
- [ ] Drafts are saved as drafts, not sent.

## Never
- Send, archive, delete, label or mark anything read without a yes.
