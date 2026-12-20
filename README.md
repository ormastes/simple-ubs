<p align="center"><img src="https://raw.githubusercontent.com/ormastes/simple/release/1.0.0/assets/brand/simple-iceman.svg" width="72" alt="Simple"></p>

# simple-ubs — Unified Business Suite

An MDSOC-native business suite kernel in [Simple](https://github.com/ormastes/simple): the business is modeled as overlapping concern dimensions composed at commit time, so the ledger provably balances and every record is one composition.

Part of the [Simple](https://github.com/ormastes/simple) ecosystem — catalog: [simply](https://github.com/ormastes/simply).

See [`doc/unified_business_suite_mdsoc.md`](doc/unified_business_suite_mdsoc.md) for the feature catalog and architecture.

## Status

Kernel scaffold (build-order step 1, version in [`VERSION.md`](VERSION.md)). Runtime guards stand in for design targets that need compiler features not yet wired (compile-time unit types, AOP weaving, the effect system); each module documents its target inline.

| Area | Module | Provides |
|---|---|---|
| Units | `src/units/money.spl` | nominal Money (no silent currency coercion) and `newunit` IDs |
| Kernel | `src/kernel/event_log.spl` | append-only event log, the only write surface |
| Kernel | `src/kernel/projection.spl` | ledger projection and the balanced-entry invariant |
| Kernel | `src/kernel/commit_loop.spl` | two-tree stage, validate, atomic promote or rollback |
| Dimensions | `src/dimensions/*.spl` | eight concerns: identity, money, time, location, approval, permission, audit, comms |
| Verify | `verify/ledger_balances.lean` | Lean 4 proof of the balanced-ledger theorem |

## Requirements

- A Simple checkout/toolchain (passed to the setup script)
- Lean 4, only to check `verify/ledger_balances.lean`

## Quick start

```sh
# one-time: link the toolchain + std + SPipe submodule into the project
sh scripts/setup.shs --simple-repo /path/to/simple

# run the spec suite
sh run-tests.shs
```

`scripts/setup.shs` creates gitignored symlinks `bin/simple` and `src/lib` (std) and initializes `.spipe/spipe`. `run-tests.shs` runs `bin/simple test` with the bootstrap seed driver, taken from `SIMPLE_BOOTSTRAP_DRIVER` or derived from `SIMPLE_REPO`.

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

## Testing

```sh
sh run-tests.shs [path]    # default: test/
lean verify/ledger_balances.lean
```

## License

No license file yet.
