---
name: supplier-chase
description: "Finds suppliers who owe you a reply or a delivery and drafts polite chasers. Use when: 'chase my suppliers', 'who hasn't replied', 'what's overdue from suppliers'."
metadata:
  version: "1.0.0"
  updated: "2026-12-02"
  owner: "sam"
---

# Supplier chase

Follows: core habits (`rules/core.md`) · Tools: gmail

## Inputs
- **Suppliers**: default all of them.
- **Overdue after**: default 5 working days.

## Steps
1. Find threads where Sam asked a supplier something and got no reply in that window.
2. List them oldest first.
3. Draft a short, friendly chaser for each, quoting the original ask and its date.

## Output
```text
<supplier> · <what was asked> · <days waiting>
   Draft: <chaser, under 60 words>
```

## Check
- [ ] Each chaser quotes the real ask and date from the thread.
- [ ] No supplier on the list has replied since.

## Never
- Send the chasers. Save them as drafts.
