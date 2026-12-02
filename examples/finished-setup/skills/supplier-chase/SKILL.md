---
name: supplier-chase
description: "Finds suppliers who owe you a reply or a delivery and drafts polite chasers. Use when: 'chase my suppliers', 'who hasn't replied', 'what's overdue from suppliers'."
metadata:
  version: "1.0.0"
  updated: "2026-12-02"
  owner: "sam"
---

# Supplier chase

Follows: `rules/core.md` · Tools: gmail

## Ask first
- Which suppliers, if not all? How many days counts as overdue (default: 5 working days)?

## Steps
1. Find threads where Sam asked a supplier something and got no reply in that window.
2. List them: supplier, what was asked, days waiting. Oldest first.
3. Draft a short, friendly chaser for each, quoting the original ask and date.

## Check
- [ ] Each chaser quotes the real ask and date from the thread.
- [ ] No supplier already replied since.

## Never
- Send the chasers. Save them as drafts.
