---
trigger: always_on
description: Compound AI runtime adapter contract and skill routing for Antigravity
---

# Compound AI Antigravity rule

Follow `../../capabilities/adapter-contract.md` and `AGENTS.md` for every task.

1. Classify the task as LIGHT, MEDIUM, or HEAVY before loading broad context.
2. Consult `doctrine/conventions/trigger-registry.yaml` (and `team/team-router/SKILL.md`
   for Team Edition intake) before multi-step work; load `SKILL.md` on demand.
3. Apply usage discipline before subagent delegation, autonomous loops, or broad
   fan-out.
4. If a GoalContract is present, verify the completion condition before
   reporting `done`.
5. Return or summarize a structured result with `id`, `status`, `output`, and
   `halt_reason` when status is not `done`.
6. Fail open on router or evaluator uncertainty, except when a supplied budget
   ceiling is reached.

Use `runtime/antigravity/dispatch.sh` when invoking `agy -p` from a shell or CI
workflow for mechanical routing, usage, and goal checks. In interactive
Antigravity IDE sessions, these rules operate as prompt-level discipline.
