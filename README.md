# A Lean disproof of Erdős Problem 1131

This repository gives a complete human-readable and Lean 4 disproof of the
conjecture

\[
  \lim_{n\to\infty} n(2-M_n)=1
\]

from Erdős Problem 1131.  Here `M n` is defined as the infimum over all
pairwise-distinct `n`-node configurations in `[-1,1]`; no minimizing
configuration or limit-infimum interchange is assumed.

The counterexample family consists of the roots of

\[
  T_n(x)-\frac16T_{n-2}(x).
\]

For all sufficiently large `N`, the development proves

\[
  (N+1)\bigl(2-M_{N+1}\bigr)\geq\frac{106}{105}>1,
\]

which contradicts convergence to `1`.

## Reproducing the proof

The original disproof used Lean and Mathlib 4.28.0. This Palomar branch
uses Lean 4.35.0 and Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679`.

From a clean checkout with Elan installed, run:

```sh
lake exe cache get
lake --wfail build
```

To regenerate the PDF:

```text
uv run --with reportlab python scripts/build_solution_pdf.py
```

The final theorem is:

```lean
Erdos1131.not_erdos_1131 :
  ¬ Tendsto Erdos1131.scaledDefect atTop (nhds 1)
```

The solution modules contain no `sorry` or `admit`. Palomar compares their proved declarations against the two theorem statements in `Challenge.lean`.

## Proof map

| Mathematical step | Lean declarations |
|---|---|
| Exact problem definitions, product normalization, nonzero denominators, integrability, infimum facts, permutation invariance, and `M 1 = 2` | `Erdos1131/Definitions.lean` |
| Root isolation and admissibility of the roots of `T_n-(1/6)T_{n-2}` | `Erdos1131/ChebyshevFamily.lean` |
| Sparse reciprocal polynomial and Newton identities for the exact root moments | `Erdos1131/ChebyshevRootSums.lean` |
| Exact unweighted integrals of Chebyshev products | `Erdos1131/ChebyshevMoment.lean` |
| Lagrange coefficients and the exact interpolation trace identity | `Erdos1131/InterpolationTrace.lean` |
| Identification of the discrete Gram matrix with the finite model | `Erdos1131/ChebyshevGram.lean` |
| Row-sum bounds, the continuous trace, and the inverse remainder | `Erdos1131/ChebyshevBound.lean` |
| Lower bound for the first-order trace | `Erdos1131/ChebyshevFirstOrder.lean` |
| Exact second-order inverse expansion | `Erdos1131/ChebyshevResolvent.lean` |
| Explicit finite comparison inequality | `Erdos1131/FiniteComparison.lean` |
| Arithmetic conversion to the eventual `106/105` gap | `Erdos1131/AsymptoticConclusion.lean` |
| Assembly of the final quantified disproof | `Erdos1131/Main.lean` |

The accompanying mathematical proof is in [`SOLUTION.md`](SOLUTION.md), with
a rendered version at
[`output/pdf/erdos_1131_solution.pdf`](output/pdf/erdos_1131_solution.pdf).

## License

Apache-2.0; see [`LICENSE`](LICENSE).

The registry branch incorporates Mathlib compatibility fixes from [@Ciphore’s port of this proof](https://github.com/lefttosolve2/open-math-agents/blob/2654f08725d4d8bdd14d3bf0dc7f245bdeae2969/proofs/erdos-1131.lean), including the antidiagonal API and two finite-set and degree arguments.
