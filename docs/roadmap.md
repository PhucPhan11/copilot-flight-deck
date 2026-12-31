# Roadmap

The phases have no dates. They are listed in the intended order, but phase 3 was started early because creating GitHub issues was needed first.

| Phase | Result | Status |
|---|---|---|
| 0. Describe | The team agrees on what the harness is | In progress |
| 1. Conventions | A short `CLAUDE.md` and the first rules | Not started |
| 2. Guardrails | Permission rules and hooks for the first risky actions, with tests | Not started |
| 3. Workflows | The first shared skills, plus subagents where they help | Started: `create-issue` |
| 4. Learning loop | A format for failure records, tried on real mistakes | Not started |
| 5. Team rollout | A decided way to install and update, with a setup guide | Not started |

## Open questions

### How do projects get the harness?

This is not decided. For now, `install.ps1` copies the skills and agents to each person's user folder. It is PowerShell only and does not cover `CLAUDE.md`, rules or settings. The question must be settled before phase 5.

| Option | For | Against |
|---|---|---|
| [Plugin](https://code.claude.com/docs/en/plugins) | Versioned, with one place to update; can carry skills, agents and hooks | Does not load a `CLAUDE.md`; rules and permission settings are not among the [parts a plugin can contain](https://code.claude.com/docs/en/plugins/components) |
| Template or copy script | Can carry every file, including `CLAUDE.md`, rules and settings | Copies drift apart; needs a way to update them without overwriting local changes |
| Both | A plugin for skills, agents and hooks; a small template for the rest | Two things to maintain |

**What would settle it:** how many projects will use the harness, how often it will change, and how much each project needs to customise.

### Which conventions come first?

Needs team input: the languages and frameworks in use, the standards already agreed, and the corrections people give the agent most often.

### Which actions should be blocked first?

Needs team input: the commands, files and secrets that would cause the most harm, and whether each should be blocked outright or need approval.

### Who approves changes to the harness?

Needs a team decision: who reviews pull requests to this repository.
