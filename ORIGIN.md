# Extraction provenance

Upstream: https://github.com/hyperswine/fprisc

Application revision: `d992545670eb7a52f75724278763ecb07370d268` (re-extracted 2026-12-09; first extracted at `8a25e670b5a7edf52f1286d294b0d14d053d98dc`).

Application inputs:

- `examples/inventory.fpr`
- `examples/lib/appearance.fpr`
- `examples/lib/pagination.fpr`

Local changes:

- Package the application in its own repository and retain its original behavior.
- Add Sol build/launch/test orchestration and isolated, ignored data directories.
- Resolve app-local imports within this repository and standard modules through installed toolchain homes.
- Default persistent application files to `data/`; preserve explicit path flags.
- Develop `src/inventory.fpr` here (pipelines, guards and clause matching, std/json typed fields, a pure `update` whose journal append and timing are std/live commands); it is not overwritten by upstream's copy.
- Keep the appearance and pagination modules under `src/lib/`, as upstream keeps them under `examples/lib/`.

Re-extraction merges upstream's changes since the previous revision with this repository's own (a three-way merge), so the local changes above and later local commits are kept.

Generated artifacts and test captures are not upstream source; reports identify the checks actually run.
