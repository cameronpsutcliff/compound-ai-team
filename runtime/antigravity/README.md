# Antigravity runtime adapter

Antigravity implements the shared capability contract in
`capabilities/adapter-contract.md` with:

- `AGENTS.md` for Antigravity IDE and `agy` CLI workspace instructions.
- `.agents/rules/compound-ai.md` for automatic workspace rule discovery and
  skills routing pointers.
- `dispatch.sh` for mechanical `dispatch(task) -> result` checks around
  headless `agy` or scripted execution.
- `CONFORMANCE.md` for capability-contract mapping.

## Headless `agy` CLI and shared skills

1. **Workspace rules and skills:** Antigravity discovers rules in
   `.agents/rules/*.md` and skills in `.agents/skills/*/SKILL.md` (or
   `~/.agents/skills/` globally). Link shared kit skills from `doctrine/skills/`
   per `doctrine/conventions/universal-skill-routing.md` instead of copying.
2. **Headless invocation:** Wrap non-interactive `agy -p` runs through
   `dispatch.sh` so `session-router` and `usage-guard` run around execution:

```bash
./runtime/antigravity/dispatch.sh --input task.json \
  --agent-cmd 'agy -p "$(cat)"'
```

   For explicitly bounded automation where interactive approval prompts would
   stall a headless run, pass `--dangerously-skip-permissions` to `agy` only
   inside a scoped sandbox.
3. **Enforcement boundary:** Interactive Antigravity IDE and `agy` sessions
   honor the contract through `AGENTS.md` and `.agents/rules/` (advisory).
   Shell `dispatch.sh` adds mechanical routing, usage-ceiling, and GoalContract
   checks by delegating to `runtime/generic/dispatch.sh` with
   `CAOS_RUNTIME_NAME=antigravity`.
