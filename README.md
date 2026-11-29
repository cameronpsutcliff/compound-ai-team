# Compound AI Operating Standards - Team Edition (v3.0.10)

[![CI](https://github.com/cameronpsutcliff/compound-ai-team/actions/workflows/enforce.yml/badge.svg)](https://github.com/cameronpsutcliff/compound-ai-team/actions/workflows/enforce.yml)
[![Release](https://img.shields.io/github/v/release/cameronpsutcliff/compound-ai-team)](https://github.com/cameronpsutcliff/compound-ai-team/releases)
[![License: Apache-2.0 and CC-BY-4.0](https://img.shields.io/badge/license-Apache--2.0%20and%20CC--BY--4.0-blue)](LICENSE)

**A co-owned operating kit that turns any capable AI coding agent into a
compounding work surface, plus the turnkey Team Edition org layer (`team/`).**

By **Cameron Sutcliff** ([cameronpsutcliff](https://github.com/cameronpsutcliff))
and **Joshua Sutcliff** ([joshuadsutcliff](https://github.com/joshuadsutcliff)).

Most AI work resets every session: the operator re-explains the project, the
agent bulk-loads everything it might need, and the cost rises while the value
stays flat. This kit makes the work compound instead. It ships a portable
operating doctrine, a runtime-agnostic capability model that any agent can plug
into, a real enforcement layer that hard-blocks violations on Claude Code and
degrades gracefully on other runtimes, and the Team Edition intake-routing
and Command Center workflow under `team/`.

**Canonical site:** [cameronsutcliff.com/compound-ai](https://cameronsutcliff.com/compound-ai)
**Source repo (Team Edition):** [github.com/cameronpsutcliff/compound-ai-team](https://github.com/cameronpsutcliff/compound-ai-team)
**Lean Individual Edition:** [github.com/cameronpsutcliff/compound-ai](https://github.com/cameronpsutcliff/compound-ai)

> Sponsoring an AI initiative, or evaluating this in 90 seconds? Read
> **[EXECUTIVE.md](EXECUTIVE.md)** first: the problem, the shift, and what is
> enforced versus advisory, in business terms.

---

## 60-Second Quickstart

Pick the path that fits your setup. You do not need to read all six layers to
get a first win.

### Path 1: Team Edition (intake router + Command Center)

```bash
git clone https://github.com/cameronpsutcliff/compound-ai-team.git .compound-ai
python3 .compound-ai/team/install/install.py
```

1. Enter your cloud-docs root and notes root when prompted (nothing is deleted).
2. Open your AI (Claude, Codex, Cursor, Antigravity, or any chat model) and give
   it `team/team-router/SKILL.md`.
3. Paste raw intake (emails, meeting notes, chats). `team-router` distills tasks,
   routes them to workstream ledgers, and updates `team/command-center/task_state.json`.
   Run `python3 team/command-center/refresh.py` to render the dashboard.

### Path 2: Adopt the doctrine into an existing project

```bash
git clone https://github.com/cameronpsutcliff/compound-ai-team.git .compound-ai
bash .compound-ai/adoption/install.sh
```

Hand your agent `adoption/ADOPT.md` and run `adoption-captain`, or verify the
kit locally in seconds with `bash .compound-ai/enforcement/bin/check-kit.sh`.
See [adoption/INSTALL.md](adoption/INSTALL.md) for the multi-agent walkthrough
and [HANDOFF.md](HANDOFF.md) for fresh projects.

---

## What makes this the Team Edition (`team/` + `team-router`)

The Team Edition is the full superset of the Individual kit (`compound-ai`). It
includes all 26 portable skills in `doctrine/skills/`, plus the 27th active
skill (`team-router`) and the org workflow under `team/`:

| Component | Path | Purpose |
|---|---|---|
| **team-router** | `team/team-router/SKILL.md` | Distills raw intake into routed workstream ledgers and daily logs (contract: `capabilities/team-routing.md`). |
| **Command Center** | `team/command-center/refresh.py` | Renders `task_state.json` into a workstream dashboard without losing completed history. |
| **Capability profile** | `team/capability-profile.md` | Portability seam (`vector_search: none` by default; optional `chroma` override). |
| **Team installer** | `team/install/install.py` | Interactive installer for Mac, Linux, and Windows (`install.sh`, `install.bat`). |

See [team/README.md](team/README.md) for the three-step team loop and default
workstreams.

---

## What is actually enforced

Stated up front, so the vocabulary never outruns the mechanism (full detail in
[docs/known-limits.md](docs/known-limits.md)):

| Discipline | How it is enforced |
|---|---|
| Costly subagent spawns and fan-out over the usage ceiling, on Claude Code | Hard block: a `PreToolUse` hook denies the call |
| Repo invariants (personal-data leaks, skill counts, tier-0 discipline, registry coherence, hand-typed benchmark figures) | Hard block: CI gates with a planted-fixture self-test |
| The same disciplines on Codex, Cursor, Antigravity, and other runtimes | Advisory in interactive IDE/CLI use; mechanically wrapped when invoked via `runtime/<agent>/dispatch.sh` |
| Tiered context loading and main-loop model choice | Human-controlled convention, not a mechanical block |

## The six-layer architecture

The kit is organized as six layers. You may stop at any layer; every layer
below the one you stop at still applies and the Standard still holds.

| # | Layer | Path | What it gives you |
|---|---|---|---|
| 1 | **Doctrine** | `doctrine/` | Portable core any agent honors: 26 active skills (`doctrine/skills/`), 4 deliverable HTML shells (`doctrine/shells/`), 4 retired v3.0.0 stubs (`doctrine/retired-skills/`), tiered context, contracts, and conventions. |
| 2 | **Capabilities** | `capabilities/` | The runtime-agnostic capability model. Contracts (`adapter-contract`, `usage-discipline`, `session-routing`, `goal-loop`, `team-routing`) that define what any adapter must guarantee. |
| 3 | **Runtime adapters** | `runtime/` | Per-runtime adapters: `claude-code` hard-enforces via hooks; `codex`, `cursor`, `antigravity`, and `generic` honor the same contract with optional shell dispatch wrappers. |
| 4 | **Enforcement** | `enforcement/` | CI gates, workflows, and a planted-fixture self-test that block real violations. Run `enforcement/bin/check-kit.sh`. |
| 5 | **Proof** | `proof/` | The session-start benchmark and other net-positive evidence. |
| 6 | **Reference, adoption, and team** | `reference-impl/`, `adoption/`, `team/` | Maintainer Python tooling, the drop-in adoption protocol, and the Team Edition org layer. |

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the full picture: how the
capability and adapter model lets any agent plug in, and how Claude Code hard
enforces via hooks while any other agent honors the same contract through its
adapter.

## Any agent honors the contract (Claude Code hard-enforces)

The capability layer is runtime-agnostic. A capability is defined once in
`capabilities/<name>.md` as a contract, an input and output shape, a reference
implementation, and a conformance test. Each runtime in `runtime/<agent>/`
implements the same `dispatch(task) -> result` contract with its own mechanism:

- **Claude Code** wires the capabilities to real `PreToolUse` and
  `UserPromptSubmit` hooks, so usage ceilings and tier routing are mechanical
  hard blocks. This is the richest adapter.
- **Codex**, **Cursor**, and **Antigravity** apply the same checks through
  their native directive files (`AGENTS.md`, `.cursor/rules/`, `.agents/rules/`)
  plus a `dispatch.sh` wrapper (including headless `agy -p` runs for Antigravity).
- **Generic** injects the discipline as a prompt prelude with an optional shell
  wrapper, so a brand-new or GUI-only agent still honors the contract. This is
  graceful degradation: the kit works with one agent and scales to N with no
  structural change.

## Install options and Claude Code hooks

- **Team Edition:** `git clone https://github.com/cameronpsutcliff/compound-ai-team.git .compound-ai`
  then run `python3 .compound-ai/team/install/install.py` (or `bash .compound-ai/adoption/install.sh`
  for doctrine-only adoption into an existing project).
- **Enforced Claude Code runtime (optional):** `runtime/claude-code/` vendors
  the enforced-runtime hooks (`usage-guard`, `session-router`) under Apache-2.0,
  adapted from Joshua Sutcliff's public claude-config
  (`github.com/joshuadsutcliff`) and credited in `runtime/claude-code/NOTICE`.
  Wire the runtime by following [runtime/claude-code/README.md](runtime/claude-code/README.md).

## The merge story

Version 3 is a true co-owned merge of two complementary systems. Cameron's
solo edition contributed the portable doctrine, the tiered context model, and
the skill library. Joshua's System B reference runtime
([github.com/joshuadsutcliff](https://github.com/joshuadsutcliff)),
hardened by a real multi-agent operating incident, contributed the hook-level
enforcement now living in `runtime/claude-code/`. The consolidation lifted the
shared behavior out of both into the runtime-agnostic `capabilities/` layer, so
the enforcement Joshua proved on Claude Code is now a contract any agent can
satisfy. Cross-repo skills were merged into unified named skills (`memory`,
`delegation`, `review`) with intelligent sub-routing. See
[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Multi-agent orchestration

Multi-agent coordination ships as distilled guidance, not implementation. The
Field Guide (`docs/FIELD-GUIDE.md`) covers the patterns in its panel chapters:
the agent interface contract, multi-agent coordination, and the planning and
review panels. These read as operating guidance for running your own panels.
The kit does not ship any sealed-panel protocol mechanics or orchestration
secret sauce.

## The proof point: context that does not reload

A realistic un-tiered setup carries many times the context this kit loads at the
start of every session, and keeping the full reference resident costs an order of
magnitude beyond that. The kit routes to one short procedure on demand instead.
That is the cost you pay repeatedly, every session, for the life of the work.

The benchmark is pure shell, no metered API and no model call, reproducible on a
bare laptop with `bash proof/session-start-benchmark/measure.sh`. The token
counts are character estimates (bytes / 4), so the figure is order-of-magnitude,
and the ratio is estimator-independent because both sets use the same divisor.
The exact figures, both the realistic single-tier ratio and the full-resident
ceiling, are regenerated from the tree into
[proof/session-start-benchmark/results.md](proof/session-start-benchmark/results.md);
they are not hand-typed here, so they cannot drift. The benchmark measures
context-loading cost, not output quality.

## Honest posture

This is an early operating standard with a real enforced reference runtime, not
a battle-tested mass-adopted product. Public adoption is low; internal usage is
real. The enforcement story is incident-hardened on the runtime side. The kit
states what the hooks block, what stays advisory, and what the human still
controls, rather than overclaiming. See `docs/known-limits.md`.

The early v3.0.x releases are same-day pre-publication hardening passes from a
multi-model review, not instability between adopted versions. Pin `v3.0.10` or
later.

## License

Co-owned by its two authors and dual licensed:

- **Documentation and data:** CC BY 4.0
- **Originally authored code:** Apache 2.0
- **Vendored enforced-runtime hooks** (usage-guard, session-router): Apache 2.0,
  adapted from Joshua Sutcliff's public claude-config
  (github.com/joshuadsutcliff), credited in `runtime/claude-code/NOTICE`.

Attribution:
`Compound AI Operating Standards by Cameron Sutcliff and Joshua Sutcliff`

See `LICENSE`, `docs/LICENSE.md`, and `NOTICE` for full terms.
