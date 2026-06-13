# simple-ubs workspace root

Standalone Unified Business Suite (UBS) kernel scaffold, built on the Simple
language/toolchain. MDSOC-native: the business is modelled as overlapping concern
*dimensions* composed over an event-sourced core, not modules synced at runtime.

## Allowed Entries
- README.md
- VERSION.md
- FILE.md
- .gitignore
- run-tests.shs
- src/
- test/
- verify/
- doc/
- scripts/
- bin/        (env-local, gitignored)
- .spipe/     (spipe submodule)

## Child Manifests
- [src/FILE.md](src/FILE.md)
- [test/FILE.md](test/FILE.md)
