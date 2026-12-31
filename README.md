# copilot-flight-deck

A custom harness for [Claude Code](https://code.claude.com/docs/en/overview): one shared set of instructions, skills, agents, hooks and settings, so that Claude Code works the same way for everyone on the team.

Despite the name, this project targets Claude Code, not GitHub Copilot.

> **Status: early.** The first workflow, creating GitHub issues, is ready to install. The conventions and guardrails are planned but not built yet.

## Goals

- **Consistent conventions:** everyone's agent follows the same coding standards and project rules.
- **Reusable workflows:** repeated work such as planning, review and testing is done the same way each time.
- **Safety guardrails:** risky commands, secret leaks and unwanted edits are stopped before they happen.
- **Learning from mistakes:** a repeated agent mistake becomes a lasting rule, check or test.

## What you can use today

| Name | Type | What it does |
|---|---|---|
| [`create-issue`](skills/create-issue/SKILL.md) | Skill | Turns a bug report or change request into a GitHub issue. Shows a preview and posts only after you approve it. |
| [`issue-researcher`](agents/issue-researcher.md) | Agent | Reads the project's code so the issue is accurate. It cannot edit files, run commands or post. |

## Install

You need Claude Code, PowerShell, and the [GitHub CLI](https://cli.github.com/) signed in with `gh auth login`.

```powershell
./install.ps1 -WhatIf   # show what would be copied
./install.ps1           # install for your user, in all projects
```

If Windows blocks the script, run `powershell -ExecutionPolicy Bypass -File install.ps1`.

To update, pull this repository and run `./install.ps1 -Force`. This replaces the installed copies, including any edits you made to them, so make changes here instead.

Then, in any project hosted on GitHub:

```text
/create-issue the export button does nothing when the list is empty
```

If you ask Claude for a fix or change without mentioning an issue, it should offer to open one first. That is guidance, so it may occasionally be missed; the command always works.

## Documentation

| Document | What it covers |
|---|---|
| [Vision](docs/vision.md) | The problem, the goals, and what is out of scope |
| [Architecture](docs/architecture.md) | The planned parts and how they fit together |
| [Roadmap](docs/roadmap.md) | The order of work and the open questions |
