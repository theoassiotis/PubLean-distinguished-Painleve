# Dependencies

Lean is pinned to `leanprover/lean4:v4.35.0`, compiler `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. All companion modules required by the library and its verification consumers are bundled under `vendor/`. The packages retain their original namespaces and library configuration in TOML. Their dependencies use local sibling paths. Only the public packages below require network access.

| Bundled package | Local source |
| --- | --- |
| `SineBetaBKT` | `vendor/SineBetaBKT` |
| `laguerrePilot` | `vendor/laguerrePilot` |
| `lean-inverse-Wishart` | `vendor/lean-inverse-Wishart` |
| `jointMoments` | `vendor/jointMoments` |
| `matrixBougerol` | `vendor/matrixBougerol` |
| `leanISDE` | `vendor/leanISDE` |
| `cauchyMoments` | `vendor/cauchyMoments` |
| `orbitalBetaRandomEntireCompat` | `vendor/orbitalBetaRandomEntireCompat` |
| `huaPickrellDiffusions` | `vendor/huaPickrellDiffusions` |
| `leanInterlacingDiffusions` | `vendor/leanInterlacingDiffusions` |
| `lean-orbital-beta` | `vendor/lean-orbital-beta` |

The `orbitalBetaRandomEntireCompat` package contains the random-entire compatibility source and its `upstream/OV` modules. The exact bundled contents are identified by `verification/lean-sources.json`; the mathematical source identifier is in `verification/source.json`. Companion Git history and build artifacts are unnecessary.

| External public package | Exact revision |
| --- | --- |
| [mathlib](https://github.com/leanprover-community/mathlib4.git) | `56a005855ea17e0b0958f73ec801ae140b0a1679` |
| [plausible](https://github.com/leanprover-community/plausible) | `dfa4f38190d07c37e315953e08b90fe2d95b3c24` |
| [LeanSearchClient](https://github.com/leanprover-community/LeanSearchClient) | `d6b4c7be5be75ec4917c873ac50c756dc1436372` |
| [importGraph](https://github.com/leanprover-community/import-graph) | `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93` |
| [proofwidgets](https://github.com/leanprover-community/ProofWidgets4) | `df72b022e558978a1c50264cfc4d7fec86fa8e04` |
| [aesop](https://github.com/leanprover-community/aesop) | `4a174c490d8707121c4a9290800489f105d85e07` |
| [Qq](https://github.com/leanprover-community/quote4) | `dce0ad79c486cb1fb504af04f953c3466b0c6db8` |
| [batteries](https://github.com/leanprover-community/batteries) | `66e469188fe07963e5cf666c7d4433f45b8131c5` |
| [Cli](https://github.com/leanprover/lean4-cli) | `c24fe6078c630e89b489bffe59b3e20ac30d12c8` |
