# simple-ubs — Unified Business Suite (kernel scaffold)

An MDSOC-native business suite built on the [Simple](https://github.com/ormastes/simple)
language/toolchain. The bet: **model the business as overlapping concern
dimensions composed at commit time, not as modules synchronized at runtime.**
The books *provably balance*, every record is one composition instead of ten
synced copies, and agent actions are capability-bounded.

See [`doc/unified_business_suite_mdsoc.md`](doc/unified_business_suite_mdsoc.md)
for the full feature catalog and architecture.

## Status

Build-order **step 1 (kernel scaffold)** — compiles and tests green:

| Area | Module | What it provides |
|---|---|---|
| Units | `src/units/money.spl` | nominal Money (no silent currency coercion) + `newunit` IDs |
| Kernel | `src/kernel/event_log.spl` | append-only event log — the only write surface |
| Kernel | `src/kernel/projection.spl` | ledger projection + the balanced-entry invariant |
| Kernel | `src/kernel/commit_loop.spl` | two-tree stage → validate → atomic promote / rollback |
| Dimensions | `src/dimensions/*.spl` | the 8 cross-cutting concerns (identity, money, time, location, approval, permission, audit, comms) |
| Verify | `verify/ledger_balances.lean` | Lean 4 proof of the balanced-ledger theorem — checks with `lean verify/ledger_balances.lean` (exit 0) |

Runtime guards stand in for the design targets that need compiler features not
yet wired (compile-time unit types, AOP weaving, the effect system); each module
documents its target inline.

## Setup

```sh
# one-time: link the toolchain + std + spipe submodule into the project
sh scripts/setup.shs --simple-repo /path/to/simple

# run the spec suite
sh run-tests.shs
```

`scripts/setup.shs` creates env-local (gitignored) symlinks `bin/simple` and
`src/lib` (std) and initializes `.spipe/spipe`. The installed `simple` is the
self-hosted stage4 binary, so `run-tests.shs` provides the bootstrap seed driver.

## Layout

```
src/units/        Money + nominal IDs
src/kernel/       event log, projection, commit loop
src/dimensions/   the 8 cross-cutting concern dimensions
test/             SPipe specs (describe/it + expect().to_equal())
verify/           Lean 4 invariants
doc/              architecture
.spipe/spipe      SPipe submodule
```
