# Verification report

## Historical mathematical verification

On 6 December 2026, the five statements listed in [CORRESPONDENCE.md](CORRESPONDENCE.md) passed the pinned Lean 4.35.0 Comparator in a clean isolated Linux checkout with its Bubblewrap sandbox enabled. Both NanoDa and Lean's default kernel accepted the same solution export. Comparator exited zero after 874 seconds. The ordinary mathematical build, separate Solution build, five solution axiom probes, and the existing 150 project axiom probes also passed. The axiom reports contained only `propext`, `Quot.sound`, and `Classical.choice`.

The initial launcher attempt exited one before checking a theorem because the host lacked `/run/user`. The successful run used a private mount for that directory and retained the native sandbox. The earlier ordinary build also passed. The initial diagnostic driver stopped before its axiom probes; the completed successful run includes them. The [console excerpt](verification/evidence/historical-comparator.log), [status table](verification/evidence/historical-status.tsv), and [solution axioms](verification/evidence/historical-solution-axioms.log) preserve these outcomes.

The historical checks cover the original mathematical Lean tokens and exact target statements now inventoried in `verification/lean-sources.json` and `verification/statements.json`. Comment changes preserve executable token streams. The package redirects companion Git dependencies to the bundled source at those same revisions, moves the checker entry points to `comparators/`, and adapts the scripts to the local dependency layout. The historical Comparator verdict applies to the original build arrangement. The packaged local-path layout has now passed the ordinary clean-source build and consumers documented below. A fresh Comparator verdict for the packaged layout has not been established.

## Cloud clean-source build — 10 December 2026

The tested release source is `e1c0a44011ef9cc70ac6742bd7a521353283c769`, with mathematical source identifier `2c86a6d5f986587863495c30c14e183dbcc0b10bd81ec92e7be46fcf2f8692fa`. Verification used an isolated Linux x86_64 checkout cloned from that release commit, Lean 4.35.0 (compiler `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), CPU affinity to two cores and `LEAN_NUM_THREADS=2`. The ordinary library build and Solution build passed. The exact-type consumers and all five solution plus 150 project axiom probes passed; their transitive reports contain only `propext`, `Quot.sound`, and `Classical.choice`. This is compilation and axiom evidence, not a new mathematical statement audit.

The root and bundled companions had zero `.olean` files before compilation. All required owned and companion modules were compiled from the bundled source. Only the nine exact pinned public packages reused upstream build artifacts (4233 `.olean` files); their source checkouts were fetched at the revisions in [DEPENDENCIES.md](DEPENDENCIES.md). The run completed with 59 root and 1743 companion `.olean` files. No private dependency source checkout or compiled private artifact was used. The source working tree and build inputs remained unchanged during the checks. Existing style, deprecation and module-system warnings were retained; they were not suppressed.

| Command (all restricted to two CPU cores) | Exit status | Seconds |
| --- | --- | --- |
| `python -B verification/check.py` | 0 | 21.24 |
| `lake --no-cache resolve-deps` | 0 | 5.07 |
| `lake --no-cache --no-ansi build` | 0 | 4031.08 |
| `lake --no-cache --no-ansi build Solution` | 0 | 11.73 |
| `lake --no-cache env lean verification/Check.lean` | 0 | 4.98 |
| `python -B verification/check.py --axiom-log <logs>/check.log` | 0 | 0.05 |
| `lake --no-cache env lean verification/PaperAudit.lean` | 0 | 5.11 |

The first verification driver stopped after recording the library build’s zero exit status, before starting Solution. The remaining four checks were resumed in the same unchanged checkout; the library build was not repeated.

The initial release commit `965c805519deeaed0db5ccbac7ddaac8de6678f2` failed dependency resolution before theorem compilation: hyphenated package names in the generated Lake manifests lacked Lean’s quoted-name encoding. Commit `e1c0a44011ef9cc70ac6742bd7a521353283c769` restores that encoding and normalises the source-integrity path/name comparison. The complete successful run above used a new clone of that corrected commit. No theorem, definition, proof, Lean version or dependency revision changed. The later final documentation, evidence, build-directory ignore and duplicated-word correction do not change the tested build inputs.

The [status table](verification/evidence/clean-build-20261210/status.tsv) and [source-bound record](verification/evidence/clean-build-20261210/record.json) give commands, times, exact public revisions, source/configuration hashes and log hashes. The [ordinary build log](verification/evidence/clean-build-20261210/build.log.gz), [five-result check log](verification/evidence/clean-build-20261210/check.log.gz), [150-probe log](verification/evidence/clean-build-20261210/paper-check.log.gz) and [initial parser diagnostic](verification/evidence/clean-build-20261210/initial-resolve.log) preserve outcomes. Gzip log copies replace absolute checkout, toolchain and log-directory paths with relative paths or explicit placeholders. Their original and sanitised hashes are recorded; substantive diagnostics and verdicts are retained.

Reproduce with the pinned toolchain using `bash scripts/verify.sh`, then `lake --no-cache env lean verification/PaperAudit.lean`. The exact standalone commands above also appear in the record. For fresh-source compilation, use an isolated checkout without owned or companion artifacts; public caches may match only the exact pinned revisions. No new Comparator campaign, standalone proof export, additional kernel replay, Lean4Lean check or GitHub Actions run was performed. The historical independent-checker qualifications remain as stated above.

## Source and packaging checks

The lightweight integrity check verifies every payload hash, every recorded Lean token contract, all five comparator headers and targets, the permitted axiom configuration, the exact public dependency pins, and companion path completeness. Every mathematical Lean file copied from the original source has identical executable tokens. All companion imports used by the library and the verification consumers resolve to bundled source or the fixed public packages. There are exactly five intentional challenge placeholders and no other proof placeholders or new axioms in the bundled Lean source. Shell syntax and internal documentation links were checked. The payload contains no Git history, dependency artifacts, private repository URLs, or workflow files.

## Evidence excerpts

Historical evidence copies omit machine paths, private source Git identifiers, environment data and launcher command lines. The new build evidence uses the path substitution described above. Console selections and the historical source/configuration correspondence are recorded by content hashes in `verification/evidence/record.json`. Original evidence is retained separately. The excerpts preserve checker outcomes and failed diagnostics; they contain no new execution verdict. Hashes identify the evidence and source content and are distinct from kernel acceptance.
