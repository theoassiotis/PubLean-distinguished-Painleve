# Verification report

## Historical mathematical verification

On 6 December 2026, the five statements listed in [CORRESPONDENCE.md](CORRESPONDENCE.md) passed the pinned Lean 4.35.0 Comparator in a clean isolated Linux checkout with its Bubblewrap sandbox enabled. Both NanoDa and Lean's default kernel accepted the same solution export. Comparator exited zero after 874 seconds. The ordinary mathematical build, separate Solution build, five solution axiom probes, and the existing 150 project axiom probes also passed. The axiom reports contained only `propext`, `Quot.sound`, and `Classical.choice`.

The initial launcher attempt exited one before checking a theorem because the host lacked `/run/user`. The successful run used a private mount for that directory and retained the native sandbox. The earlier ordinary build also passed. The initial diagnostic driver stopped before its axiom probes; the completed successful run includes them. The [console excerpt](verification/evidence/historical-comparator.log), [status table](verification/evidence/historical-status.tsv), and [solution axioms](verification/evidence/historical-solution-axioms.log) preserve these outcomes.

The historical checks cover the original mathematical Lean tokens and exact target statements now inventoried in `verification/lean-sources.json` and `verification/statements.json`. Comment changes preserve executable token streams. The package redirects companion Git dependencies to the bundled source at those same revisions, moves the checker entry points to `comparators/`, and adapts the scripts to the local dependency layout. These packaging and launcher arrangements have passed the lightweight checks below. The historical Comparator verdict applies to the original build arrangement. A fresh clean build or Comparator verdict for this packaged layout has not been established.

## Source and packaging checks

The lightweight integrity check verifies every payload hash, every recorded Lean token contract, all five comparator headers and targets, the permitted axiom configuration, the exact public dependency pins, and companion path completeness. Every mathematical Lean file copied from the original source has identical executable tokens. All companion imports used by the library and the verification consumers resolve to bundled source or the fixed public packages. There are exactly five intentional challenge placeholders and no other proof placeholders or new axioms in the bundled Lean source. Shell syntax and internal documentation links were checked. The payload contains no Git history, dependency artifacts, private repository URLs, or workflow files.

## Evidence excerpts

Evidence copies omit machine paths, source Git identifiers, environment data and launcher command lines. Console selections and the historical source/configuration correspondence are recorded by content hashes in `verification/evidence/record.json`. Original evidence is retained separately. The excerpts preserve checker outcomes and failed diagnostics; they contain no new execution verdict. Hashes identify the evidence and source content and are distinct from kernel acceptance.
