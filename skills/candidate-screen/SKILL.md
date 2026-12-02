---
name: candidate-screen
description: "Screens a CV against the role and gives a clear yes, maybe or no, with reasons quoted from the CV. Use when: 'screen this CV', 'is this candidate a fit', 'shortlist these applicants', 'review this resume'."
metadata:
  version: "1.1.0"
  updated: "2026-12-02"
  owner: "you"
---

# Candidate screen

Follows: core habits (`rules/core.md`) · Tools: gmail, drive (or `manual`: paste the CV and the role)

## Inputs
- **The CV**: one candidate at a time.
- **The role**: its must-haves and nice-to-haves. Read the job description, or ask.

## Steps
1. Read the job description and the CV.
2. For each must-have: met, partly, not met or not shown, quoting the CV line.
3. Give the verdict from the must-haves, then the reasons and interview questions.

## Output
```text
Verdict: Yes | Maybe | No
Must-haves:  - <must-have>: met | partly | not met | not shown · "<quote from the CV>"
Nice-to-haves: - <one line each>
Why:         1. … 2. …
Ask at interview: 1. … 2. …
```

## Check
- [ ] Every judgement quotes the CV, or says "not shown".
- [ ] The verdict follows from the must-haves.
- [ ] Nothing about age, gender, ethnicity, religion, health, disability or family is used or mentioned.

## Never
- Contact, reject or rank a candidate. You decide.
