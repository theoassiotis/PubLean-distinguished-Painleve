# Verification commands

Use the exact Lean version and manifest pins. `python3 verification/check.py` checks source hashes, the complete payload inventory, lexical source contracts, local dependency resolution and the five statement contracts. It runs no Lean build. It requires Python 3.11 or later.

```sh
python3 verification/check.py
bash scripts/verify.sh
bash scripts/verify-comparator.sh /path/to/new-logs nanoda
bash scripts/verify-comparator.sh /path/to/other-new-logs lean
```

`verify.sh` builds the library and Solution and checks the five solution axiom reports. `verification/Check.lean` consumes the actual exports at the five complete recorded types. `verification/PaperAudit.lean` preserves the existing exact consumers and 150 axiom probes.

The comparator script uses the pinned toolchain's `lake comparator`, Bubblewrap and the original two-kernel configuration. The `nanoda` profile runs NanoDa and Lean's default kernel; `lean` selects the same statements with Lean's kernel. The script limits affinity to two available CPUs, with `COMPARATOR_CPUS` as an override, and a 75-minute timeout, adjustable through `COMPARATOR_TIMEOUT`. On hosts without `/run/user` it creates the required mount point in a private outer Bubblewrap mount namespace, then uses Lake's own supported sandbox for the checks. Linux, Bubblewrap namespace support, Git, Python, `taskset`, GNU `timeout` and the actual pinned Lean binaries on `PATH` are required.

The five intentional placeholders occur only in `comparators/Challenge.lean`, excluded from the ordinary default target. The solution is accepted only with the configured axioms `propext`, `Quot.sound`, and `Classical.choice`. The files and configuration are compared structurally by Comparator, which also traverses their referenced definitions. The challenge trusts the four project statement modules and the pinned law definitions and auxiliary dependencies they import. It imports the explicit main proof modules through Solution only.

[VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) states which checks have been run and the scope of the historical evidence.
