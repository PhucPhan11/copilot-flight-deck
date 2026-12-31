# Vision

## What "harness" means here

A harness is everything around the model that shapes how it works: the instructions it reads, the workflows it can call, the actions it may take, and the checks on its output.

Claude Code already provides the agent itself. This project is the team's configuration on top of it, not a new agent.

## The problem

- Each person sets up Claude Code differently, so the same request gives different results depending on who asks.
- Useful prompts and workflows stay on one person's machine.
- Safety depends on each person noticing a risky action in time.
- When the agent makes a mistake, the fix stays in that conversation, and the mistake comes back later.

## Goals

| Goal | We know it works when |
|---|---|
| Consistent conventions | Two people giving the same task get code that follows the same standards |
| Reusable workflows | A common task starts from a shared skill, not a prompt written from scratch |
| Safety guardrails | A listed risky action is stopped even if nobody is watching |
| Learning from mistakes | A mistake we have recorded and fixed does not come back unnoticed |

## Out of scope

- A custom agent loop or model client
- A dashboard for starting or monitoring agent sessions
- A benchmark suite for comparing agents or models
- Support for GitHub Copilot or other coding agents

## Principles

1. **Keep it small.** Instructions take up the agent's context, and long files are followed less reliably.
2. **Add a rule only after a real need.** Each rule should point to a mistake or a team decision.
3. **Enforce what must not fail.** A written rule is guidance. If breaking it would cause harm, use a permission rule or a hook as well.
4. **Change it by pull request.** The harness affects everyone, so the team reviews changes to it like code.

Next: [Architecture](architecture.md)
