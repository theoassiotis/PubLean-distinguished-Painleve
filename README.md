# On a distinguished family of random variables and Painlevé equations

Lean formalisation of the paper by Theodoros Assiotis, Benjamin Bedert, Mustafa Alper Gunes and Arun Soor, [arXiv:2009.04760v3](https://arxiv.org/abs/2009.04760v3), dated 23 February 2021.

The library proves Theorem 1.2 for every real `s > -1/2`, Theorems 1.4 and 1.5, Corollary 1.8, and Theorem 3.1. The results concern characteristic functions, complex moments and densities of Hua–Pickrell principal-value sums, a reciprocal sine sum, and a Bessel inverse-point sum. The statements include the separate endpoint hypotheses and the removable singularities of the complex moment formulas.

The entry point is `DistinguishedPainleve.lean`. The five proofs are `DistinguishedPainleve.theorem1_2`, `theorem1_4`, `theorem1_5`, `corollary1_8` and `theorem3_1` in that namespace.

Use Lean 4.35.0 and the exact public dependencies in the Lake manifest. Companion source is bundled under `vendor/`.

```sh
lake build
python3 verification/check.py
bash scripts/verify.sh
bash scripts/verify-comparator.sh /path/to/new-logs nanoda
```

The first command builds the mathematical library. The Python command performs lightweight integrity and interface checks. The verification scripts run the build and axiom checks, with the comparator script also running the sandboxed theorem comparison and both configured kernels. Linux and Bubblewrap are required for Comparator. See [verification commands](VERIFICATION.md) and [verification results](VERIFICATION_REPORT.md) for the exact scope of existing evidence.

[Correspondence](CORRESPONDENCE.md) maps the results and omissions. [Corrections](CORRECTIONS.md) explains mathematical differences from the printed source. [Dependencies](DEPENDENCIES.md) records the local packages and public pins. [References](REFERENCES.md) and [third-party notices](THIRD_PARTY_NOTICES.md) give citations and source notices.

This package is distributed under the [Apache License 2.0](LICENSE). Retained third-party notices specify their applicable terms.
