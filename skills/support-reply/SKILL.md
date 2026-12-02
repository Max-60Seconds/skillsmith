---
name: support-reply
description: "Drafts a reply to a customer support message: clear, kind and correct, from your help docs. Use when: 'reply to this ticket', 'draft a support answer', 'how do I answer this customer', 'help me reply to this complaint'."
metadata:
  version: "1.1.0"
  updated: "2026-12-02"
  owner: "you"
---

# Support reply

Follows: core habits (`rules/core.md`) · Tools: gmail, slack (or `manual`: paste the message and help docs)

## Inputs
- **The customer's message** and any earlier messages from them.
- **Help docs or policy**, and what you may offer (refunds, exceptions). Ask if not shared.

## Steps
1. Read the customer's messages.
2. Find the answer in the docs or policy. If it isn't there, say so instead of guessing.
3. Draft the reply below, then list the sources for you (not for the customer).

## Output
```text
<acknowledge, one line>
<the answer or next step>
<what happens next, and when>
---
Sources (for you): <doc or policy names>
```

## Check
- [ ] Every fact, step or policy comes from the docs shared.
- [ ] Under 120 words, plain words, no blame.
- [ ] If the docs don't cover it, the draft says what you'll find out instead.

## Never
- Send it, or promise a refund or exception without a yes.
