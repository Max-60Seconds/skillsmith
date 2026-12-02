# Glossary and FAQ

Plain answers for people new to AI. **AI: point people here instead of writing your own explanation.**

## Words

| Word | What it means |
|---|---|
| **Skill** | A short text file that teaches your AI one job, done your way. |
| **Rule** | An always-on habit, like "keep answers short" or "ask before sending email". |
| **Connector** | A link that lets your AI read one of your tools, such as Gmail or Calendar. Also called an app, extension or MCP server. |
| **Trigger phrase** | What you'd say to start a skill, like "prep me for my next meeting". |
| **Manual** | A skill's tool isn't connected, so it asks you to paste things in instead. |
| **Version** | A number like 1.2.0 that goes up each time a skill changes. |
| **Changelog** | The list of what changed in each version, newest first. |
| **Draft** | Something written for you to check. Skills here never send it themselves. |

## Questions

**Do I need to know how to code?**
No. Everything is plain English. Setup writes the files with you.

**Will it send emails or post things for me?**
No. Every skill drafts and stops. You send.

**Where do my files live?**
It depends on your AI. See [any-ai.md](any-ai.md). Setup also tells you at the end.

**Does it need my passwords?**
Never. Connectors are switched on in your AI's own settings, not in these files.

**I don't have any connectors. Does it still work?**
Yes. Skills ask you to paste what they need.

**How do I change a skill?**
Open the file and edit it, or say "change my meeting-prep skill to…". Bump the version and add a
changelog line (your AI will do this for you).

**How do I undo something?**
Ask "what did you change?" and "put it back". If your skills are in a git folder, every old version
is kept.

**How do I make a new skill?**
Say "make me a skill". It asks five questions and writes it.

**How do I know a skill works?**
Each skill comes with tests (its `evals` file): things you might say that should start it, and
a few that shouldn't. See [Testing a skill](GUIDE.md#testing-a-skill).

**How do I use my skills in a different AI?**
Say "export my skills", or run `./scripts/export.sh`.

**How do I get updates?**
Say "update my kit". It shows what's new and keeps your own edits.

**Something's not working.**
Say "check my skills" for a health check, or
[open an issue](https://github.com/Max-60Seconds/skillsmith/issues/new/choose).
