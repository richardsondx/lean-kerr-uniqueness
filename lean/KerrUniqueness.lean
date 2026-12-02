import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-kerr-uniqueness, Tier 1 pilot

This library states the Kerr uniqueness theorem in Lean and proves
its first steps.

The Kerr uniqueness theorem says that a stationary, axisymmetric,
asymptotically flat vacuum black hole with a connected,
nondegenerate horizon is a Kerr black hole. The axisymmetric
case is Carter's. The reduction from stationary to axisymmetric
is a separate rigidity step, and GAP item G4 names that step.
Robinson proved the vacuum uniqueness in 1975. The Kerr family itself is fixed by two numbers:
the mass M and the spin parameter a, with a^2 <= M^2.

The OpenRSI problems this library states:
1. Commons PC-000016, the smooth Kerr uniqueness class.
2. Commons PC-000017, the stationary black hole uniqueness class.
3. Commons PC-000019, the near-horizon geometry classification
   class for extremal black holes.

This file proves the algebra of the Kerr family: the horizon radii
r+ and r-, their product and sum, the horizon area formula
A = 8 * pi * M * r+, the surface gravity sign, the extremal case,
the horizon angular velocity form, and the Schwarzschild case.
It states the three uniqueness statements. It does not prove them.
GAP.md names each gap.

## How the recorded data works

A Kerr solution has numbers that the first arguments use: the mass
M and the spin parameter a. `KerrSolution` records those numbers
and the bound a^2 <= M^2. The theorems here run on the recorded
numbers. They are exact. Their scope is the recorded class, and
the README says so. The step from a smooth spacetime to the
recorded numbers is GAP item G1. Our own floor library
lean-geometry-pde proves that the Kerr metric has Ricci = 0 on the
regular exterior chart. This pilot does not import that result.
GAP item G2 names it as a background hypothesis.
-/

namespace KerrUniqueness

/-- One member of the Kerr family, at the level of recorded
numbers: mass `M` and spin parameter `a`, with the subextremal
bound a^2 <= M^2. The bound includes the extremal case a^2 = M^2. -/
structure KerrSolution where
  /-- The mass M. -/
  M : ℝ
  M_pos : 0 < M
  /-- The spin parameter a. The angular momentum is J = a * M. -/
  a : ℝ
  /-- The subextremal bound: a^2 <= M^2. -/
  a_sq_le : a ^ 2 ≤ M ^ 2

/-- The discriminant of the horizon equation: M^2 - a^2. -/
noncomputable def delta (k : KerrSolution) : ℝ := k.M ^ 2 - k.a ^ 2

/-- The discriminant is nonnegative. -/
theorem delta_nonneg (k : KerrSolution) : 0 ≤ delta k := by
  unfold delta
  linarith [k.a_sq_le]

/-- The square root of the discriminant is at most M. -/
theorem sqrt_delta_le (k : KerrSolution) :
    Real.sqrt (delta k) ≤ k.M := by
  calc Real.sqrt (delta k)
      ≤ Real.sqrt (k.M ^ 2) :=
        Real.sqrt_le_sqrt (by
          unfold delta
          linarith [k.a_sq_le, sq_nonneg k.a])
    _ = k.M := Real.sqrt_sq (le_of_lt k.M_pos)

/-- The outer horizon radius: r+ = M + sqrt (M^2 - a^2). -/
noncomputable def rPlus (k : KerrSolution) : ℝ :=
  k.M + Real.sqrt (delta k)

/-- The inner horizon radius: r- = M - sqrt (M^2 - a^2). -/
noncomputable def rMinus (k : KerrSolution) : ℝ :=
  k.M - Real.sqrt (delta k)

/-- The outer horizon radius is at most 2 * M. -/
theorem rPlus_le (k : KerrSolution) : rPlus k ≤ 2 * k.M := by
  unfold rPlus
  linarith [sqrt_delta_le k]

/-- The mass is at most the outer horizon radius. -/
theorem M_le_rPlus (k : KerrSolution) : k.M ≤ rPlus k := by
  unfold rPlus
  linarith [Real.sqrt_nonneg (delta k)]

/-- The outer horizon radius is positive. -/
theorem rPlus_pos (k : KerrSolution) : 0 < rPlus k :=
  lt_of_lt_of_le k.M_pos (M_le_rPlus k)

/-- The inner horizon radius is nonnegative. -/
theorem rMinus_nonneg (k : KerrSolution) : 0 ≤ rMinus k := by
  unfold rMinus
  linarith [sqrt_delta_le k]

/-- The product of the horizon radii is a^2. -/
theorem rPlus_mul_rMinus (k : KerrSolution) :
    rPlus k * rMinus k = k.a ^ 2 := by
  have hs : (Real.sqrt (delta k)) ^ 2 = delta k :=
    Real.sq_sqrt (delta_nonneg k)
  have h : rPlus k * rMinus k = k.M ^ 2 - (Real.sqrt (delta k)) ^ 2 := by
    unfold rPlus rMinus
    ring
  rw [h, hs]
  unfold delta
  ring

/-- The sum of the horizon radii is 2 * M. -/
theorem rPlus_add_rMinus (k : KerrSolution) :
    rPlus k + rMinus k = 2 * k.M := by
  unfold rPlus rMinus
  ring

/-- The horizon area: A = 4 * pi * (r+^2 + a^2). -/
noncomputable def horizonArea (k : KerrSolution) : ℝ :=
  4 * Real.pi * (rPlus k ^ 2 + k.a ^ 2)

/-- The key identity: r+^2 + a^2 = 2 * M * r+. -/
theorem rPlus_sq_add (k : KerrSolution) :
    rPlus k ^ 2 + k.a ^ 2 = 2 * k.M * rPlus k := by
  have hs : (Real.sqrt (delta k)) ^ 2 = delta k :=
    Real.sq_sqrt (delta_nonneg k)
  unfold rPlus delta at *
  nlinarith [hs]

/-- The horizon area formula: A = 8 * pi * M * r+. -/
theorem area_eq (k : KerrSolution) :
    horizonArea k = 8 * Real.pi * k.M * rPlus k := by
  unfold horizonArea
  rw [rPlus_sq_add k]
  ring

/-- The horizon area is positive. -/
theorem area_pos (k : KerrSolution) : 0 < horizonArea k := by
  rw [area_eq k]
  exact mul_pos (mul_pos (mul_pos (by norm_num) Real.pi_pos) k.M_pos)
    (rPlus_pos k)

/-- The surface gravity: kappa = (r+ - r-) / (2 * (r+^2 + a^2)).
For the Kerr family this is the standard formula. The derivation
from the Killing horizon in a smooth spacetime is GAP item G3. -/
noncomputable def surfaceGravity (k : KerrSolution) : ℝ :=
  (rPlus k - rMinus k) / (2 * (rPlus k ^ 2 + k.a ^ 2))

/-- The surface gravity is nonnegative. -/
theorem surfaceGravity_nonneg (k : KerrSolution) :
    0 ≤ surfaceGravity k := by
  have hnum : 0 ≤ rPlus k - rMinus k := by
    unfold rPlus rMinus
    linarith [Real.sqrt_nonneg (delta k)]
  have hden : 0 ≤ 2 * (rPlus k ^ 2 + k.a ^ 2) := by positivity
  exact div_nonneg hnum hden

/-- Extremality: the spin bound is saturated, a^2 = M^2. -/
def Extremal (k : KerrSolution) : Prop := k.a ^ 2 = k.M ^ 2

/-- An extremal Kerr black hole has zero surface gravity. -/
theorem extremal_surfaceGravity (k : KerrSolution) (h : Extremal k) :
    surfaceGravity k = 0 := by
  have hd : delta k = 0 := by
    unfold delta Extremal at *
    linarith
  have hs : Real.sqrt (delta k) = 0 := by rw [hd, Real.sqrt_zero]
  have hrr : rPlus k - rMinus k = 0 := by
    unfold rPlus rMinus
    rw [hs]
    ring
  unfold surfaceGravity
  rw [hrr]
  exact zero_div _

/-- The horizon angular velocity: Omega = a / (r+^2 + a^2). -/
noncomputable def angularVelocity (k : KerrSolution) : ℝ :=
  k.a / (rPlus k ^ 2 + k.a ^ 2)

/-- The horizon angular velocity in mass form:
Omega = a / (2 * M * r+). -/
theorem angularVelocity_eq (k : KerrSolution) :
    angularVelocity k = k.a / (2 * k.M * rPlus k) := by
  unfold angularVelocity
  rw [rPlus_sq_add k]

/-- The spin bound in absolute form: |a| <= M. -/
theorem spin_abs_le (k : KerrSolution) : |k.a| ≤ k.M :=
  abs_le_of_sq_le_sq k.a_sq_le (le_of_lt k.M_pos)

/-- At zero spin the outer horizon radius is 2 * M.
This is the Schwarzschild radius. -/
theorem rPlus_of_zero_spin (k : KerrSolution) (ha : k.a = 0) :
    rPlus k = 2 * k.M := by
  have hd : delta k = k.M ^ 2 := by
    unfold delta
    rw [ha]
    ring
  unfold rPlus
  rw [hd, Real.sqrt_sq (le_of_lt k.M_pos)]
  ring

/-- At zero spin the horizon area is 16 * pi * M^2.
This is the Schwarzschild horizon area. -/
theorem area_of_zero_spin (k : KerrSolution) (ha : k.a = 0) :
    horizonArea k = 16 * Real.pi * k.M ^ 2 := by
  rw [area_eq k, rPlus_of_zero_spin k ha]
  ring

/-- A recorded schema form of the Kerr uniqueness statement,
over Kerr parameter data. `KerrSolution` records only the mass
`M` and the spin parameter `a`. The predicates `IsKerrFamily`
and `IsAdmissibleBH` are free parameters of this definition.
So this definition does not state the field-level theorem about
an arbitrary admissible spacetime. That field-level statement
is the gap named in GAP items G1 and G4. `IsKerrFamily k`
records that the spacetime with recorded data `k` is isometric to
a member of the Kerr family. `IsAdmissibleBH k` records that the
spacetime is stationary, axisymmetric, asymptotically flat,
vacuum, and has a connected nondegenerate horizon. The stated
class is the stationary axisymmetric class, the statement class
of Commons PC-000016. Commons PC-000017 is the stationary-only
class. That class is wider, and it stays a named gap in GAP
item G4. The smooth class of PC-000016 is open. This file does
not prove this statement. Source for the axisymmetric case:
Robinson, vacuum Kerr uniqueness (1975); Carter, Axisymmetric
black hole has only two degrees of freedom, Phys. Rev. Lett.
26 (1971). -/
def KerrUniquenessStatement
    (IsKerrFamily : KerrSolution → Prop)
    (IsAdmissibleBH : KerrSolution → Prop) : Prop :=
  ∀ k : KerrSolution, IsAdmissibleBH k → IsKerrFamily k

/-- A recorded schema form of the Schwarzschild uniqueness
statement, over Kerr parameter data. `KerrSolution` records
only the mass `M` and the spin parameter `a`. The predicates
`IsSchwarzschild` and `IsStaticAdmissible` are free parameters
of this definition. So this definition does not state the
field-level theorem about an arbitrary static spacetime. That
field-level statement is the gap named in GAP item G6. A
static, asymptotically flat vacuum black hole is Schwarzschild.
`IsSchwarzschild k` records that the spacetime is isometric to
Schwarzschild. `IsStaticAdmissible k` records the static class.
This file does not prove this statement. Source: Israel, Event
horizons in static vacuum black-hole space-times, Phys. Rev. 164
(1967); Robinson, A simple proof of the generalisation of
Israel's theorem, Gen. Relativ. Gravit. 8 (1977); Bunting and
Masood-ul-Alam, Nonexistence of multiple black holes in
asymptotically Euclidean static vacuum data, Gen. Relativ.
Gravit. 19 (1987). -/
def SchwarzschildUniquenessStatement
    (IsSchwarzschild : KerrSolution → Prop)
    (IsStaticAdmissible : KerrSolution → Prop) : Prop :=
  ∀ k : KerrSolution, IsStaticAdmissible k → IsSchwarzschild k

/-- The near-horizon classification, as a statement. The
near-horizon geometry of an extremal, axisymmetric black hole
in the recorded class is the near-horizon geometry of extremal
Kerr. The axisymmetry hypothesis is part of the statement, as
in the Kunduri and Lucietti class. `Axisymmetric k` records
that hypothesis. `HasNearHorizonLimit k` and
`IsKerrNearHorizon k` are recorded predicates. The field-level
predicates are GAP item G5. This file does not prove this
statement. This is the statement class of Commons PC-000019.
Source: Kunduri and Lucietti, A classification of near-horizon
geometries of extremal vacuum black holes, J. Math. Phys. 50
(2009). -/
def NearHorizonClassificationStatement
    (Axisymmetric : KerrSolution → Prop)
    (HasNearHorizonLimit : KerrSolution → Prop)
    (IsKerrNearHorizon : KerrSolution → Prop) : Prop :=
  ∀ k : KerrSolution, Extremal k → Axisymmetric k →
    HasNearHorizonLimit k → IsKerrNearHorizon k

end KerrUniqueness

#print axioms KerrUniqueness.delta_nonneg
#print axioms KerrUniqueness.sqrt_delta_le
#print axioms KerrUniqueness.rPlus_le
#print axioms KerrUniqueness.M_le_rPlus
#print axioms KerrUniqueness.rPlus_pos
#print axioms KerrUniqueness.rMinus_nonneg
#print axioms KerrUniqueness.rPlus_mul_rMinus
#print axioms KerrUniqueness.rPlus_add_rMinus
#print axioms KerrUniqueness.rPlus_sq_add
#print axioms KerrUniqueness.area_eq
#print axioms KerrUniqueness.area_pos
#print axioms KerrUniqueness.surfaceGravity_nonneg
#print axioms KerrUniqueness.extremal_surfaceGravity
#print axioms KerrUniqueness.angularVelocity_eq
#print axioms KerrUniqueness.spin_abs_le
#print axioms KerrUniqueness.rPlus_of_zero_spin
#print axioms KerrUniqueness.area_of_zero_spin
