# lean-kerr-uniqueness

[![Lean](https://github.com/richardsondx/lean-kerr-uniqueness/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-kerr-uniqueness/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Kerr black hole uniqueness in Lean. The library states the Kerr uniqueness theorem, the Schwarzschild uniqueness theorem, and the near-horizon classification as Lean statements. It proves the algebra of the Kerr family: the horizon radii, the area formula, the surface gravity sign, the extremal case, and the Schwarzschild case. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of recorded numbers: mass and spin. It does not import the floor repo. GAP.md item G2 names the floor result as background, and it is not imported or used. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: Kerr 0 files in Physlib, 0 in Mathlib. Kerr uniqueness 0 and 0. Robinson 0 and 0. Carter 0 and 0.

## What Lean has checked

Seventeen named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `delta_nonneg` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the discriminant M^2 - a^2 is nonnegative.
- `sqrt_delta_le` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the square root of the discriminant is at most M.
- `rPlus_le` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the outer horizon radius is at most 2 * M.
- `M_le_rPlus` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the mass is at most the outer horizon radius.
- `rPlus_pos` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the outer horizon radius is positive.
- `rMinus_nonneg` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the inner horizon radius is nonnegative.
- `rPlus_mul_rMinus` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the product of the horizon radii is a^2.
- `rPlus_add_rMinus` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the sum of the horizon radii is 2 * M.
- `rPlus_sq_add` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): r+^2 + a^2 = 2 * M * r+.
- `area_eq` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the horizon area is 8 * pi * M * r+.
- `area_pos` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the horizon area is positive.
- `surfaceGravity_nonneg` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the surface gravity is nonnegative.
- `extremal_surfaceGravity` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): an extremal Kerr black hole has zero surface gravity.
- `angularVelocity_eq` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the horizon angular velocity is a / (2 * M * r+).
- `spin_abs_le` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): the spin bound in absolute form, |a| <= M.
- `rPlus_of_zero_spin` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): at zero spin the outer horizon radius is 2 * M.
- `area_of_zero_spin` in [lean/KerrUniqueness.lean](lean/KerrUniqueness.lean): at zero spin the horizon area is 16 * pi * M^2.

Three statements sit in the same file, stated and not proved:

- `KerrUniquenessStatement`: a recorded schema form of the Kerr uniqueness statement over Kerr parameter data, for the stationary axisymmetric class, the statement class of PC-000016. PC-000017 is the wider stationary-only class and stays a named gap. The field-level statement over an arbitrary admissible spacetime is the gap in GAP.md.
- `SchwarzschildUniquenessStatement`: a recorded schema form of the Schwarzschild uniqueness statement over Kerr parameter data. The field-level statement over an arbitrary static spacetime is the gap in GAP.md.
- `NearHorizonClassificationStatement`: the near-horizon classification with the axisymmetry hypothesis, the statement class of PC-000019.

Lean exits 0, no sorry, no admit.

## What this project covers

- The Kerr family at the level of recorded numbers: mass M and spin parameter a, with a^2 <= M^2.
- The horizon radii r+ and r-, with their product, sum, and bounds.
- The horizon area formula A = 8 * pi * M * r+.
- The surface gravity sign, and the extremal case of zero surface gravity.
- The horizon angular velocity in mass form.
- The Schwarzschild case at zero spin.
- Lean statements of the three uniqueness problems.

## What this project does not claim

- It does not solve PC-000016, PC-000017, or PC-000019.
- It does not prove the Kerr uniqueness theorem. It states it, and proves the algebra of the Kerr family.
- It does not build a Lorentzian spacetime or a Killing horizon in Lean. GAP.md names those steps.
- It does not import the floor result that the Kerr metric has Ricci = 0. GAP.md item G2 names that result as background.
- It does not claim any open problem as proved.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build KerrUniqueness
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/KerrUniqueness.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds no Kerr file and no black hole uniqueness file. Mathlib holds no Kerr file. Our own floor library lean-geometry-pde proves that the Kerr metric has Ricci = 0 on the regular exterior chart, and holds a Kerr stability statement with 13 wave decay theorems. This project is the uniqueness side of that track. The audit is in the expansion run workspace, file evidence/audit-u3.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-kerr-uniqueness,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-kerr-uniqueness: Kerr black hole uniqueness in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-kerr-uniqueness}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
