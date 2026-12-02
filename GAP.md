# GAP, lean-kerr-uniqueness

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: A smooth stationary axisymmetric vacuum spacetime with a connected horizon gives the recorded data: one mass M and one spin parameter a with a^2 <= M^2, and the horizon radii, area, surface gravity, and angular velocity of this file. Source: open in Lean. Mathlib holds no Lorentzian black hole API today.
- G2: The Kerr metric on the regular exterior chart has Ricci = 0. Status: proved as a theorem of our own floor library lean-geometry-pde (KerrMetric.lean, Ric = 0 on the regular exterior chart, pushed 30 Nov 2026). The rule at the top of this file allows a named theorem in place of a paper, and this line uses that route with the floor library theorem. This pilot does not import it. It names it here as background.
- G3: The surface gravity and horizon angular velocity formulas at field level, from the Killing horizon of a smooth spacetime. Source: Wald, General Relativity (1984), the surface gravity and horizon algebra results, the zeroth-law class. Status: the recorded formulas are stated as definitions in this pilot.
- G4: The Kerr uniqueness theorem at field level: a stationary, axisymmetric, asymptotically flat vacuum black hole with a connected nondegenerate horizon is Kerr. The axisymmetric case is the theorem of Robinson, vacuum Kerr uniqueness (1975), with Carter, Axisymmetric black hole has only two degrees of freedom, Phys. Rev. Lett. 26 (1971), for the axisymmetric case. The reduction from stationary to axisymmetric is a separate rigidity step. The smooth class of PC-000016 is open. PC-000017 is the stationary-only class, wider than the stated stationary axisymmetric class, and it stays open as a gap. Status: stated in Lean as KerrUniquenessStatement, a recorded schema form over Kerr parameter data, not proved.
- G5: The near-horizon classification at field level: the near-horizon geometry of an extremal, axisymmetric vacuum black hole is the extremal Kerr near-horizon geometry. The axisymmetry hypothesis is part of the stated result. This is the statement class of PC-000019. Source: Kunduri and Lucietti, A classification of near-horizon geometries of extremal vacuum black holes, J. Math. Phys. 50 (2009). Status: stated in Lean as NearHorizonClassificationStatement, with the axisymmetry hypothesis, not proved.
- G6: The Schwarzschild uniqueness theorem at field level: a static asymptotically flat vacuum black hole is Schwarzschild. Source: Israel, Phys. Rev. 164 (1967); Robinson, A simple proof of the generalisation of Israel's theorem, Gen. Relativ. Gravit. 8 (1977); Bunting and Masood-ul-Alam, Gen. Relativ. Gravit. 19 (1987). Status: stated in Lean as SchwarzschildUniquenessStatement, a recorded schema form over Kerr parameter data, not proved.
- G7: Maxwell field decay on extremal Kerr, the statement class of PC-000030. Status: open. This pilot does not state it. It belongs to the wave decay track on the floor.

## Non-claims

- This library states the uniqueness problems and proves the algebra of the Kerr family.
- It does not solve PC-000016, PC-000017, or PC-000019.
- It does not prove the Kerr uniqueness theorem.
