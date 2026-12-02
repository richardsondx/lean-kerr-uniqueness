# GAP, lean-kerr-uniqueness

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: A smooth stationary axisymmetric vacuum spacetime with a connected horizon gives the recorded data: one mass M and one spin parameter a with a^2 <= M^2, and the horizon radii, area, surface gravity, and angular velocity of this file. Source: open in Lean. Mathlib holds no Lorentzian black hole API today.
- G2: The Kerr metric on the regular exterior chart has Ricci = 0. Status: proved in our own floor library lean-geometry-pde (KerrMetric.lean, pushed 30 Nov 2026). This pilot does not import it. It names it here as background.
- G3: The surface gravity and horizon angular velocity formulas at field level, from the Killing horizon of a smooth spacetime. Source: Wald, General Relativity (1984), Chapter 5. Status: the recorded formulas are stated as definitions in this pilot.
- G4: The Kerr uniqueness theorem at field level: a stationary, axisymmetric, asymptotically flat vacuum black hole with a connected nondegenerate horizon is Kerr. This is the statement class of PC-000016 and PC-000017. Source: Robinson, Commun. Math. Phys. 172 (1995); Carter, Phys. Rev. Lett. 26 (1971). Status: stated in Lean as KerrUniquenessStatement, not proved.
- G5: The near-horizon classification at field level: the near-horizon geometry of an extremal vacuum black hole is the extremal Kerr near-horizon geometry. This is the statement class of PC-000019. Source: Kunduri and Lucietti, A classification of near-horizon geometries of extremal vacuum black holes, J. Math. Phys. 50 (2009). Status: stated in Lean as NearHorizonClassificationStatement, not proved.
- G6: The Schwarzschild uniqueness theorem at field level: a static asymptotically flat vacuum black hole is Schwarzschild. Source: Israel, Phys. Rev. 164 (1967); Bunting and Masood-ul-Alam, Gen. Relativ. Gravit. 19 (1987). Status: stated in Lean as SchwarzschildUniquenessStatement, not proved.
- G7: Maxwell field decay on extremal Kerr, the statement class of PC-000030. Status: open. This pilot does not state it. It belongs to the wave decay track on the floor.

## Non-claims

- This library states the uniqueness problems and proves the algebra of the Kerr family.
- It does not solve PC-000016, PC-000017, or PC-000019.
- It does not prove the Kerr uniqueness theorem.
