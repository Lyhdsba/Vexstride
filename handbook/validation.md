# Validation record

Local verification on 2026-11-07 used moonc `0.10.20+65efd5b93`, Moon `0.1.20261104`, the matching core library and `moonbitlang/x@0.5.5`. These results describe this tested SDK, not every past or future compiler.

## Observed checks

| Check | Observed outcome |
| --- | --- |
| Strict check, build and test on Wasm, Wasm-GC and JavaScript | Initial run: 21 tests on each computation target. The RC1 suite has 23 per target. The Wasm CLI is skipped on unsupported targets. |
| Deterministic recurrence and Morris moves | Golden Park-Miller vector, single-factor coordinates, one-change-per-step and each-factor-once checks passed. |
| Analytic summaries | Signed linear effects, quadratic mean/dispersion, cancellation, constant output and overflow checks passed. |
| CSV and JSON | Quoting, line endings, round trips, duplicate keys, identity and non-finite-result checks passed. |
| Three real-file workflows | Heat 160, stock 192, spring 160 evaluations; complete input/output exchange, result merging and report generation passed. |
| CLI failure cases | Exit 2 for invalid/duplicate/oversized data; 3 for missing results; 64 for usage; 74 for inaccessible files and malformed UTF-8. |
| UTF-8 BOM | Initial test found rejection; explicit BOM stripping fixed it and the resulting plan matches the BOM-free input. |
| Separate source consumer | Public facade used successfully from a separate module; price/quantity model result exchange and screening passed. |
| Committed-source export | Exported the Git tree into a fresh directory without working-tree artifacts; strict three-target check/build/test, all CLI workflows, SALib comparisons and the separate consumer passed again. |
| Standalone mathematical note | Independently checked and tested outside the module with MoonBit single-file mode, then included as executable documentation. |
| HTML | Desktop browser inspection of the generated heat report; readable charts, table, assumptions and full-precision hover values. Metadata escaping is tested. |

## Independent numerical reference

`SALib==1.5.2` ran outside the production dependency graph. `oracle.mbtx` exports the **same** normalized design matrices and output vectors as the MoonBit runs, then invokes SALib's Morris analysis CLI.

All 13 factors across the three studies agreed for μ, μ* and sample σ, using absolute and relative comparison tolerances `1e-6` to account for the reference CLI's printed precision. This is a differential test of those summaries for these designs, not a proof for every model.

Bootstrap intervals were not compared to SALib: Vexstride uses empirical percentile endpoints, while SALib's displayed μ* interval estimate uses a different construction. A two-trajectory quadratic fixture checks the percentile endpoints against a hand-derived discrete resampling distribution. The zero-effect mass parameter in the spring fixture supplies an independent physical-model invariant.

## Reproduction

```sh
moon fmt --check
moon check --target wasm,wasm-gc,js --deny-warn
moon build --target wasm,wasm-gc,js --deny-warn
moon test --target wasm,wasm-gc,js --deny-warn
moon run verify.mbtx --deny-warn
moon run oracle.mbtx --deny-warn -- python
moon -C consumer run . --deny-warn
```

The oracle command requires Python with SALib 1.5.2 installed. Scripts report that core async APIs are experimental in this toolchain. No warning suppression is used for numerical code.

## Public GitHub snapshot

GitHub Actions passed on commit [6cb2a1d](https://github.com/Lyhdsba/Vexstride/actions/runs/42386801910), including the three computation targets, CLI workflows, SALib comparison and separate consumer.

## Local pre-submission follow-up

Added regression coverage for a physical grid that collapses under floating-point rounding and for reversed-order result batches. The CLI now rejects an aggregate row or text budget overrun while loading batches. The end-to-end check verifies that an over-budget request fails before the next file is opened.

The local changes passed formatting, strict check/build/test across Wasm, Wasm-GC and JavaScript (22 tests per target), the three CLI workflows, the 13-factor SALib comparison, the separate source consumer and local package creation. The [current public CI run](https://github.com/Lyhdsba/Vexstride/actions/runs/46112114124) includes these regressions.

## Release archive verification

On 2026-11-28, `moon package` built `Lyhdsba/vexstride@0.1.0`. The extracted ZIP contained one module with the library, CLI, runnable studies and Apache-2.0 license. Repository identity tooling and the contest application were excluded. From the extracted archive, formatting, strict check/build/test on Wasm, Wasm-GC and JavaScript (22 tests each), all three CLI studies and the 13-factor SALib comparison passed. The price × quantity consumer also passed using the extracted module as its workspace dependency.

## Mooncakes release

Mooncakes accepted the 0.1.0 package from commit `c706add`. In a fresh directory outside the checkout, Moon downloaded `Lyhdsba/vexstride@0.1.0` from the registry. Strict checking and the price × quantity consumer run passed. The dependency tree resolved Vexstride 0.1.0 and moonbitlang/x 0.5.5.

## External CSV walkthrough

The [README walkthrough](../README.md#bring-your-own-model) was replayed from a fresh clone of `ebc245e`. The linear score was calculated from the exported physical input values in a separate process. The CLI reported 48 missing IDs with exit code 3 after one batch, then `[]` after both. Merging the files in reverse order restored all 96 rows in plan order. The resulting signed effects were 6 and −12, with mean absolute effects of 6 and 12 and sample dispersion below `2e-15` for both factors. The HTML report was generated from the merged results.

## MoonBit 1.0 RC1 verification

The November 30 verification used moonc `1.0.0-rc1+3c0520448` and Moon `0.1.20261126`. The project uses the current process API for verification and identity scripts. JSON exchange retains its 16-container nesting limit and duplicate-key rejection. A regression checks both sides of the nesting boundary.

Strict checks, builds and all 23 tests passed on Wasm, Wasm-GC and JavaScript. All three CLI studies, the 13-factor SALib comparison, the source consumer and local packaging passed. The independent consumer also passed against the published Mooncakes 0.1.0 dependency with RC1.

## Open verification items

The [contest application](https://github.com/Lyhdsba/Vexstride/blob/main/Vexstride-%E7%94%B3%E6%8A%A5%E4%B9%A6.md) records the owner's completed checks. The remaining owner review items are listed in the [development notes](../DEVELOPMENT.md). A real user's external-model trial remains open. No measured throughput, optimality, statistical coverage guarantee or production deployment is claimed.
