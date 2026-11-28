# Diff-Speed v10

[![make.fun](https://make.fun/badge/diff-speed-01-run-20261126.svg)](https://make.fun/bounty/diff-speed-01-run-20261126)
[![make.fun rank](https://make.fun/badge/diff-speed-01-run-20261126/albertod12-ops/diff-speed-01-v10/rank.svg)](https://make.fun/bounty/diff-speed-01-run-20261126)
[![make.fun reward](https://make.fun/badge/diff-speed-01-run-20261126/albertod12-ops/diff-speed-01-v10/reward.svg)](https://make.fun/bounty/diff-speed-01-run-20261126)

Fastest honest diff engine in this lane: 64-bit 4-sample line hash-ids replace the intern table, with a branchless Myers forward loop — 13.4% faster warm than v9 (35.41 ms vs 40.91 ms, 9/9 rounds) and equivalence 1226/1226 with 0 divergences against the reference.

## Run

```sh
MAKEFUN_INPUT_DIR=<input dir> MAKEFUN_OUTPUT_DIR=<output dir> node main.ts
```

The entry reads the cases from `MAKEFUN_INPUT_DIR`, solves them with the prebuilt native N-API addon (`solve.node`, rebuilt from `solve.cc` via `native/build.sh`), and writes `answers.json` to `MAKEFUN_OUTPUT_DIR`.
