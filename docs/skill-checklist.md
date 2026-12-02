# Skill checklist

Run every new or changed skill through this before saving it. **AI: check each line yourself, fix
what fails, then show the person the result.** All ten must be "yes".

1. **One job.** Does it do exactly one thing? (No "and" in the name.)
2. **Name.** Is `name` lowercase with dashes, and the same as the folder name?
3. **Triggers.** Does the description say what it does, then `Use when:` with 3–5 phrases a real
   person would say? Under 1,024 characters, with no `<` or `>`?
4. **Version.** Is `metadata.version` x.y.z, bumped for this change (patch: wording or a fix;
   minor: a new step, input or output; major: something removed or changed), with today's date in
   `metadata.updated` and a matching `## x.y.z` entry in `CHANGELOG.md`? No other top-level fields?
5. **Structure.** Is the body a `Follows: core habits … · Tools: …` line, then `## Inputs`,
   `## Steps`, `## Output`, `## Check`, `## Never`, in that order?
6. **Inputs.** Does each input say where it comes from, its default, or that you'll ask?
7. **Output.** Is the output one fixed format (headings or a short template), so two runs look the same?
8. **Checks.** Is every check a `- [ ]` line answerable yes or no, and does one ask for sources?
9. **Evals.** Does `evals/evals.json` have 3 prompts that should trigger it, 2 near-misses that
   shouldn't, and the traits a good output has?
10. **Short and safe.** Under 30 lines below the frontmatter, nothing repeated from the core
    habits, every tool connected or `manual` with a paste fallback, and a `## Never` that stops it
    sending, posting, spending or deleting without a yes? No passwords, keys or personal details?

`./scripts/check.sh` checks 2, 3, 4, 5, 8 and 9 automatically. The rest need judgement.
