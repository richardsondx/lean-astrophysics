# lean-astrophysics

[![Lean](https://github.com/richardsondx/lean-astrophysics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-astrophysics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Astrophysics in Lean. The library builds the recorded problem-level layer of astrophysics: the central pressure scale is recorded as G * M^2 / R^4, the hydrostatic pressure gradient is recorded as - G * M * rho / r^2, the mass shell rate is recorded as k * r^2 * rho, the Chandrasekhar mass is recorded as c / mu^2, the luminosity is recorded as k * R^2 * T^4, and the escape speed is recorded as sqrt (2 * G * M / R). It proves the central pressure positivity and mass doubling law, the hydrostatic gradient sign, the mass shell rate positivity and radius doubling law, the Chandrasekhar positivity and quartering law, the luminosity positivity and temperature doubling law, and the escape speed positivity and square law. It states the stellar structure class, the maximum neutron star mass class, and the nucleosynthesis class as recorded schema forms with named parameters. No structure solution, maximum mass, or yield result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: stellar structure algebra, hydrostatic equilibrium algebra, and mass and luminosity scalings, with the structure layer as recorded schema forms. The Einstein-Vlasov library of this program holds the relativistic stellar equilibrium area at statement level and is named as background in GAP.md. Physlib holds zero files on astrophysics. This pilot builds the missing problem-level layer only, which Physlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on astrophysics, stellar structure, hydrostatic equilibrium, Lane-Emden, Chandrasekhar, neutron stars, nucleosynthesis, and accretion. The cosmology pilot of this program covers cosmic expansion. It holds no stellar layer. This library is separate from it. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: astrophysics 0 files in Physlib, 0 in Mathlib. Stellar structure 0 and 0. Hydrostatic equilibrium 0 and 0. Lane-Emden 0 and 0. Chandrasekhar 0 and 0. Neutron star 0 and 0. Nucleosynthesis 0 and 0. Accretion 0 and 0. No Physlib or Mathlib file holds a star, a structure equation, or a neutron star mass.

## What Lean has checked

Eleven named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `centralPressureScale_pos` in [lean/Astrophysics.lean](lean/Astrophysics.lean): the central pressure scale is positive at positive data. The positivity of G, of M, and of R are hypotheses of the theorem.
- `centralPressureScale_double_mass` in [lean/Astrophysics.lean](lean/Astrophysics.lean): doubling the mass quadruples the central pressure scale. The radius is nonzero, a hypothesis of the theorem.
- `pressureGradient_neg` in [lean/Astrophysics.lean](lean/Astrophysics.lean): the recorded hydrostatic pressure gradient at positive data is negative. The positivity of G, of M, of rho, and of r are hypotheses of the theorem.
- `shellMassRate_pos` in [lean/Astrophysics.lean](lean/Astrophysics.lean): the mass shell rate is positive at positive data. The positivity of k, of rho, and of r are hypotheses of the theorem.
- `shellMassRate_double_radius` in [lean/Astrophysics.lean](lean/Astrophysics.lean): doubling the shell radius quadruples the mass shell rate.
- `chandraMass_pos` in [lean/Astrophysics.lean](lean/Astrophysics.lean): the Chandrasekhar mass scaling value is positive at positive data. The positivity of c and of mu are hypotheses of the theorem.
- `chandraMass_double_mu` in [lean/Astrophysics.lean](lean/Astrophysics.lean): doubling mu quarters the Chandrasekhar mass scaling value. The value mu is nonzero, a hypothesis of the theorem.
- `luminosity_pos` in [lean/Astrophysics.lean](lean/Astrophysics.lean): the luminosity is positive at positive data. The positivity of k, of R, and of T are hypotheses of the theorem.
- `luminosity_double_temp` in [lean/Astrophysics.lean](lean/Astrophysics.lean): doubling the surface temperature multiplies the luminosity by 16.
- `escapeSpeed_pos` in [lean/Astrophysics.lean](lean/Astrophysics.lean): the escape speed is positive. The positivity of 2 * G * M / R is a hypothesis of the theorem.
- `escapeSpeed_sq` in [lean/Astrophysics.lean](lean/Astrophysics.lean): the square of the escape speed is 2 * G * M / R. The nonnegativity of 2 * G * M / R is a hypothesis of the theorem.

Three statements sit in the same file, stated and not proved:

- `StellarStructureStatement`: a recorded schema form of the stellar structure class, the Lane-Emden area. `StellarStructure` is a parameter that marks a mass and radius pair as a structure solution pair. The schema says a structure pair with positive mass and radius exists.
- `MaxNeutronStarMassStatement`: a recorded schema form of the maximum neutron star mass class, Commons PC-000074. `MaxNSMass` is a parameter that marks a mass value as the maximum gravitational mass of a cold, nonrotating neutron star. The schema says such a maximum exists and is positive.
- `NucleosynthesisStatement`: a recorded schema form of the nucleosynthesis class, the r-process area of Commons PC-000208. `RProcessYield` is a parameter that marks a yield value as one a source assigns. The schema says a positive yield value exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded stellar structure algebra: central pressure scale, hydrostatic gradient sign, and mass shell rate.
- The Chandrasekhar mass scaling: positivity and the quartering law.
- The luminosity scaling: positivity and the factor 16 temperature law.
- The escape speed class: positivity and the square law.
- Recorded schema forms, in Lean, of the stellar structure class, the maximum neutron star mass class, and the nucleosynthesis class.

## What this project does not claim

- It does not solve the structure equations for any specific star.
- It does not determine the maximum neutron star mass. That value is a GAP item.
- It does not identify the r-process sources or their yields.
- It does not build a field equation, an equation of state, or an accretion layer.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build Astrophysics
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/Astrophysics.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on astrophysics, stellar structure, hydrostatic equilibrium, Lane-Emden, Chandrasekhar, neutron stars, nucleosynthesis, and accretion. Mathlib holds none of these topics. The Einstein-Vlasov library of this program holds the relativistic equilibrium area at statement level. This project builds the recorded problem-level class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-y3.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-astrophysics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-astrophysics: Astrophysics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-astrophysics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
