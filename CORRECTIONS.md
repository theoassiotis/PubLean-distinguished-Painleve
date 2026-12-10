# Mathematical differences from the printed source

The locations refer to [arXiv:2009.04760v3](https://arxiv.org/pdf/2009.04760v3). These entries distinguish printed errors, representations, and limitations of scope.

| Identifier and location | Printed issue | Formulation, justification and Lean implementation | Effect |
| --- | --- | --- | --- |
| C01, Definition 1.1, pp. 1–2 | The second Bessel factor lacks a sign and the scalar is `1/(2π)`. | Multiply the second factor by `sgn(x)` and use `1/π`, as in Qiu (58). At `s=0` the literal printed diagonal is `sgn(x)/(2πx²)`, which is negative on the negative half-line. `JointMoments.huaPickrellKernel` and `huaPickrellKernel_eq_qiu` implement the positive intensity. | Determines the actual law used for the Hua–Pickrell results. |
| C02, (7), p. 3 | The Barnes product starts at `j=0` with division by `j`. | Start at `j=1`. `JointMoments.logBarnesGOneAdd` uses shifted positive indices. `barnesConstant s = G(s+1)²/G(2s+1)`, with one denominator factor. | Fixes the Barnes convention and constants in the moments. |
| C03, (30), p. 9 and footnote 16 | The Lebesgue sine kernel omits `1/π`. | Use `sin(x-y)/(π(x-y))` with diagonal `1/π`. The printed Fourier multiplier has height `π`, violating the positive-contraction condition. Dilation requires its Jacobian. `sineKernel` and `sineKernelReciprocalGauge` implement this convention. | Gives the Cauchy scale in Corollary 1.8. |
| C04, (41), p. 11 | The Fourier entry omits row/column Gamma and dilation factors. | For `a=s+1+k`, `b=s+1+j`, restore `2π 2^(1-a-b)/(Γ(a)Γ(b))`. The convolution of Gamma densities supplies this constant. `WinnEntry` and `winnEntry` retain it explicitly. | Produces the printed final finite integral (39) at its correct scale. |
| C05, (59), p. 16 | The half-line integral omits the factor `2^(1-2h)`. | Evenness gives `2` and the moment scale gives `2^(-2h)`. At zero the printed integral gives `1/2` rather than `1`. `complexJointMoment_zero` and `theorem1_4` use the full factor. | The final formula (19) is preserved. |
| C06, (61), p. 16 | Some displayed ordinary Laguerre degrees become negative at small ranks. | Use `N≥s-1`, sufficient for the limit. `finitePhi_eq_laguerrePaperMatrix_gamma` records that condition. | Qualifies the finite determinant identity without restricting the limiting theorem. |
| C07, (64), p. 17 | The Bessel argument retains the old variable after the square substitution. | Substituting `u=t²` gives `2√2 t`. `integral_integer_phi_halfLine_eq_square` checks the substitution. | Preserves the density formulas (21)–(26). |
| C08, (97), p. 25 | The Gamma ratio is inverted and scaled incorrectly. | For `0<k<ν+1`, use `2^(-k) E[e₁^k] = Γ(ν+1-k)/Γ(ν+1)`. At `k=1`, (94) and (101) give `1/ν`, while the printed expression gives `ν/4`. `inverseLaguerre_one_absRpow_moment` and `finiteLaguerreInverseMean_rpow_bound` prove the required moment bound. | Supplies uniform integrability and the endpoint clauses of Theorem 3.1. |
| C09, prose after (82), p. 22 | The text identifies `Y` with the cited inverse-Laguerre coordinate `γ₁`. | For the cited normalisation, particles transform as `x ↦ 8/x` and `γ₁` is their sum. Thus `Y` has law `γ₁/8`. `integral_four_besselPointSum_eq_besselBoundary` gives `4Y` as `γ₁/2`, consistent with (89). | Theorem 3.1 already uses the correctly scaled variable (82). |
| C10, linear term of (91), p. 24 | A derivative carries superscript `s`, which is unbound. | Use the parameter `ν` throughout, as in `Proposition3_2`. | Corrects a parameter label in the finite equation. |

## Representations and alternative arguments

R01. `Proposition2_6` uses the entire modified-Bessel series after cancelling the row and column powers in every determinant term. For nonzero time this is (60); at zero it gives its continuous value. `ComplexMomentFormula` expresses the removable complex values as punctured limits and simple-zero derivative quotients.

R02. The Bessel endpoint is a right endpoint on `[0,∞)`. The formal statement uses actual within derivatives, retaining `ν>0` for continuity/value and `ν>1` for the derivative. The Hua–Pickrell endpoint retains the distinct hypotheses `s>0` and `s>1/2`.

R03. The finite deformed Laguerre equation is proved from orthogonal polynomial ladder identities and analytic continuation. The singular Laguerre equation is obtained by confluence of that checked equation. Holomorphy arguments use dominated parameter integrals and a normal-family argument. These alternatives retain the finite determinants and the limiting equations of the source.

## Scope qualifications

S01. The full real-axis compact-uniform assertions in (36) and (90), including zero, are outside the exact checked declarations. Pointwise real convergence and compact-local convergence in the open half-plane are proved.

S02. The general negative-parameter smooth density of Remark 2.5, the closed normalising product (88), the additional numerical and rational-coefficient evaluations in Remarks 1.3, 2.7 and 2.8, and the separate Aomoto route (78)–(79) are outside the exact coverage. The five main results and the removable-value assertions are proved. The Hardy-function conjectures remain conjectural. See [CORRESPONDENCE.md](CORRESPONDENCE.md).
