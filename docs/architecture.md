# Architecture

> **Mostly planned.** Only the first workflow exists so far: the `create-issue` skill, the `issue-researcher` agent and the install script. Everything else on this page is a proposal.

## Which part serves which goal

| Goal | Claude Code feature | Location in this repository |
|---|---|---|
| Consistent conventions | [`CLAUDE.md` and rules](https://code.claude.com/docs/en/memory) | `CLAUDE.md`, `rules/` (planned) |
| Reusable workflows | [Skills](https://code.claude.com/docs/en/skills) and [subagents](https://code.claude.com/docs/en/sub-agents) | `skills/`, `agents/` |
| Safety guardrails | [Permission rules](https://code.claude.com/docs/en/permissions) and [hooks](https://code.claude.com/docs/en/hooks) | `settings.json`, `hooks/` (planned) |
| Learning from mistakes | Our own process, described [below](#the-learning-loop) | `docs/failures/` (planned) |

## Guidance and enforcement

The harness has two kinds of parts, and the difference matters:

- **Guidance** is `CLAUDE.md`, rules, skills and subagent instructions. Claude reads them as context and usually follows them, but nothing guarantees it.
- **Enforcement** is permission rules and hooks. Claude Code applies these itself, whatever the model decides.

Enforcement has limits that the design must respect:

- Permission rules for shell commands match the command text. The same program called in another form can get past them, so they are not a security boundary. [Sandboxing](https://code.claude.com/docs/en/sandboxing) is the stronger option.
- A `PreToolUse` hook blocks an action by exiting with code 2. By default, a hook that fails in another way, such as with exit code 1, lets the action go ahead. Every blocking hook therefore needs a test.
- People can turn off project hooks in their local settings. Only [managed settings](https://code.claude.com/docs/en/managed-settings), deployed by an organization, prevent that.

The guardrails are meant to prevent accidents. They do not stop someone who is trying to get around them.

## The create-issue workflow

The work is split in two:

- The **skill** runs in the main conversation. It asks questions, searches for duplicates, drafts the issue, shows the preview and posts it.
- The **agent** reads the code in its own context and reports facts back. It has only read and search tools.

A subagent cannot ask the user questions, so everything that needs an answer or an approval stays in the skill. The skill pre-approves only `gh` commands that read. Posting is not pre-approved, so Claude Code's own permission settings still apply to it.

## Layout

```text
copilot-flight-deck/
├── README.md
├── install.ps1             # copies skills and agents to the user's Claude Code folder
├── skills/
│   └── create-issue/       # SKILL.md and the issue templates
├── agents/
│   └── issue-researcher.md
├── docs/
│   ├── vision.md
│   ├── architecture.md
│   ├── roadmap.md
│   └── failures/           # planned: one short record per repeated mistake
├── CLAUDE.md               # planned: short, always-loaded team instructions
├── rules/                  # planned: one topic per file
├── settings.json           # planned: permission rules and hook registration
├── hooks/                  # planned: scripts called by the hooks
└── tests/                  # planned: checks that the hooks block what they should
```

Skills and agents are kept at the top level, not in `.claude/`, for two reasons:

- When a skill and an agent exist both in a project and in the user's folder, Claude Code uses the user's copy of the skill but the project's copy of the agent. Keeping the sources out of `.claude/` avoids running mismatched versions inside this repository.
- Plugins use the same top-level folders, so moving to a plugin later stays easy.

The planned parts may move once the [distribution question](roadmap.md#how-do-projects-get-the-harness) is settled.

## The learning loop

1. **Notice:** the agent makes a mistake that has happened before or is likely to happen again.
2. **Record:** add a short note with what happened, what was expected, and the cause if known.
3. **Fix:** choose the lightest change that will work:
   - a rule, if clearer guidance is enough
   - a skill change, if a workflow left out a step
   - a permission rule or hook, if it must not happen again
   - a test, if the mistake can be detected in code
4. **Review:** open a pull request that links the record to the fix.
5. **Prune:** remove rules that no longer help.

Next: [Roadmap](roadmap.md)
