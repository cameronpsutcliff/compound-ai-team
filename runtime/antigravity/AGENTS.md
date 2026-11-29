# Antigravity runtime directives

This directory adapts Antigravity (IDE and `agy` CLI) to the shared capability
contract in `../../capabilities/adapter-contract.md`.

## Dispatch discipline

For every task:

1. Treat the user request as `dispatch(task) -> result`.
2. Classify the task as LIGHT, MEDIUM, or HEAVY via
   `doctrine/conventions/trigger-registry.yaml` before loading broad context.
3. Apply usage discipline before spawning subagents, running workflows, or
   launching parallel fan-out.
4. If a GoalContract is supplied, verify the completion condition before
   returning `done`.
5. Return a result with `id`, `status`, and `output`; include `halt_reason`
   whenever status is not `done`.

## Skills and rule discovery

- Workspace rules: `.agents/rules/compound-ai.md` (copy or symlink into your
  project's `.agents/rules/`).
- Workspace skills: point `.agents/skills/` (or `~/.agents/skills/`) at the
  active skills in `doctrine/skills/` (and `team/team-router/` for Team Edition)
  per `doctrine/conventions/universal-skill-routing.md`.
- Keep pointer files (`AGENT.md`, `AGENTS.md`, `SKILL.md`) under 100 lines;
  load `reference/` files only on demand.

## Runtime mapping

- Native instructions: this `AGENTS.md` and `.agents/rules/compound-ai.md`.
- Mechanical wrapper: `dispatch.sh` (recommended for headless `agy -p` runs).
- Shared fallback: `../generic/prompt-prelude.md`.

Antigravity does not get privileged behavior. It implements the same capability
contract as every other runtime.
