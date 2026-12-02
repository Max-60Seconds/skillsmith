# Skill checklist

Run every new or changed skill through this before saving it. **AI: check each line yourself, fix
what fails, then show the person the result.** All ten should be "yes".

1. **One job.** Does it do exactly one thing? (No "and" in the name.)
2. **Name.** Is `name` kebab-case and the same as the folder name?
3. **Triggers.** Does the description end with `Use when:` and 3–5 phrases a real person would say?
4. **Version.** Is `metadata.version` x.y.z, bumped for this change, with today's date in
   `metadata.updated`, and no extra top-level fields?
5. **Changelog.** Does `CHANGELOG.md` have an entry for this exact version?
6. **Structure.** Is the body `Follows: rules/core.md · Tools: …`, then `## Ask first`, `## Steps`,
   `## Check`, `## Never`, in that order?
7. **Short.** Is it under 30 lines, with nothing repeated from `rules/core.md`?
8. **Tools.** Is every tool really connected, or marked `manual` with a fallback (ask for a paste)?
9. **Checks.** Can each check be answered yes or no, and does one ask for sources?
10. **Safe.** Does `## Never` stop it sending, posting, spending or deleting without a yes? No
    passwords, keys or personal data in the file?

`./scripts/check.sh` checks 2, 4 and 5 automatically. The rest need judgement.
