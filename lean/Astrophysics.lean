import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-astrophysics, Tier 1 pilot

This library builds the recorded problem-level layer of
astrophysics in Lean: stellar structure algebra in a
recorded shell class, the central pressure scale, the
recorded hydrostatic pressure gradient, the
Chandrasekhar mass scaling, the luminosity scaling, and
the escape speed facts. It states the stellar structure
class, the maximum neutron star mass class, and the
nucleosynthesis class as recorded schema forms in the
same file.

The proved layer is elementary real algebra. The
central pressure scale is recorded as G * M^2 / R^4,
and this file proves its positivity and its mass
doubling law. The hydrostatic pressure gradient at a
recorded shell is recorded as - G * M * rho / r^2, and
this file proves it is negative at positive data. The
mass shell rate is recorded as k * r^2 * rho, and this
file proves its radius doubling law. The Chandrasekhar
mass is recorded as c / mu^2, and this file proves its
positivity and its quartering when mu doubles. The
luminosity is recorded as k * R^2 * T^4, and this file
proves its positivity and its factor 16 law when the
temperature doubles. The escape speed is recorded as
sqrt (2 * G * M / R), and this file proves its
positivity and its square law.

The stated layer is the structure layer. The stellar
structure class (the Lane-Emden and polytrope area),
the maximum neutron star mass class (Commons
PC-000074), and the nucleosynthesis class (the
r-process area, Commons PC-000208) are stated as
recorded schema forms with named parameters. Each one
is labelled a recorded schema form in its docstring.
No structure solution, maximum mass, or yield result
of that layer is proved here. That layer is the GAP
step.

The Einstein-Vlasov library of this program holds the
relativistic stellar equilibrium area at statement
level. It is named as background in GAP.md. It is not
imported here. This pilot is self-contained on Mathlib,
like the other pilots of the program. The cosmology
pilot of this program covers expansion only. This
library builds the stellar layer it does not hold.

Physlib holds zero files on astrophysics, stellar
structure, hydrostatic equilibrium, Lane-Emden,
Chandrasekhar, neutron stars, nucleosynthesis, and
accretion. Mathlib holds none of these topics. The
audit is in the expansion run workspace, file
evidence/audit-y3.txt.

The OpenRSI problem classes this library records: the
astrophysics Commons field, 48 problems, with
PC-000050 (the solar cycle magnetic field mechanism),
PC-000051 (coronal heating), PC-000057 (the earliest
supermassive black hole seeds), PC-000058 (the black
hole mass and velocity dispersion relation), PC-000064
(Type Ia supernova progenitors), PC-000074 (the maximum
gravitational mass of a cold neutron star), and
PC-000208 (r-process element sources and yields) as
the named area ids.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the structure classes. It does not prove them.
GAP.md names each gap.
-/

namespace Astrophysics

/-- The recorded central pressure scale: G * M^2 / R^4,
with gravitational constant G, mass M, and radius R. -/
noncomputable def centralPressureScale (G M R : ℝ) : ℝ :=
  G * M ^ 2 / R ^ 4

/-- The recorded hydrostatic pressure gradient at a
shell: - G * M * rho / r^2, with enclosed mass M,
density rho, and shell radius r. -/
noncomputable def pressureGradient (G M rho r : ℝ) : ℝ :=
  - (G * M * rho / r ^ 2)

/-- The recorded mass shell rate: k * r^2 * rho, with
recorded constant k, shell radius r, and density
rho. -/
def shellMassRate (k rho r : ℝ) : ℝ := k * r ^ 2 * rho

/-- The recorded Chandrasekhar mass scaling: c / mu^2,
with recorded constant c and mean molecular weight per
electron mu. -/
noncomputable def chandraMass (c mu : ℝ) : ℝ := c / mu ^ 2

/-- The recorded luminosity scaling: k * R^2 * T^4,
with recorded constant k, radius R, and surface
temperature T. -/
def luminosity (k R T : ℝ) : ℝ := k * R ^ 2 * T ^ 4

/-- The recorded escape speed: sqrt (2 * G * M / R). -/
noncomputable def escapeSpeed (G M R : ℝ) : ℝ :=
  Real.sqrt (2 * G * M / R)

/-- A recorded schema form of the stellar structure
class. `StellarStructure` is a parameter:
`StellarStructure M R` marks the mass value M and the
radius value R as a stellar structure solution pair,
in the sense of the Lane-Emden area. The schema says a
structure pair with positive mass exists. The
structure equations themselves, and their solutions,
are not built here. That layer is the GAP step. This
file does not prove this statement. -/
def StellarStructureStatement
    (StellarStructure : ℝ → ℝ → Prop) : Prop :=
  ∃ M R : ℝ, StellarStructure M R ∧ 0 < M ∧ 0 < R

/-- A recorded schema form of the maximum neutron star
mass class, Commons PC-000074. `MaxNSMass` is a
parameter: `MaxNSMass M` marks M as the maximum
gravitational mass of a cold, nonrotating neutron
star. The schema says such a maximum exists and is
positive. The maximum itself, from the dense matter
equation of state through the TOV equations, is not
built here. That layer is the GAP step. This file does
not prove this statement. -/
def MaxNeutronStarMassStatement (MaxNSMass : ℝ → Prop) :
    Prop :=
  ∃ M : ℝ, MaxNSMass M ∧ 0 < M

/-- A recorded schema form of the nucleosynthesis
class, the r-process area of Commons PC-000208.
`RProcessYield` is a parameter: `RProcessYield Y`
marks Y as an r-process yield value a source assigns.
The schema says a positive yield value exists in the
recorded class. The sources and yields themselves are
not built here. That layer is the GAP step. This file
does not prove this statement. -/
def NucleosynthesisStatement (RProcessYield : ℝ → Prop) :
    Prop :=
  ∃ Y : ℝ, RProcessYield Y ∧ 0 < Y

/-- The central pressure scale is positive at positive
data. The positivity of G, of M, and of R are
hypotheses of the theorem. -/
theorem centralPressureScale_pos {G M R : ℝ} (hG : 0 < G)
    (hM : 0 < M) (hR : 0 < R) :
    0 < centralPressureScale G M R := by
  unfold centralPressureScale
  positivity

/-- Doubling the mass quadruples the central pressure
scale. The radius is nonzero, a hypothesis of the
theorem. -/
theorem centralPressureScale_double_mass {G M R : ℝ}
    (hR : R ≠ 0) :
    centralPressureScale G (2 * M) R
      = 4 * centralPressureScale G M R := by
  have h4 : (R : ℝ) ^ 4 ≠ 0 := pow_ne_zero 4 hR
  unfold centralPressureScale
  field_simp
  ring

/-- The recorded hydrostatic pressure gradient at
positive data is negative: pressure falls outward. The
positivity of G, of M, of rho, and of r are hypotheses
of the theorem. -/
theorem pressureGradient_neg {G M rho r : ℝ} (hG : 0 < G)
    (hM : 0 < M) (hrho : 0 < rho) (hr : 0 < r) :
    pressureGradient G M rho r < 0 := by
  unfold pressureGradient
  exact neg_lt_zero.mpr
    (div_pos (mul_pos (mul_pos hG hM) hrho) (pow_pos hr 2))

/-- The mass shell rate is positive at positive data.
The positivity of k, of rho, and of r are hypotheses
of the theorem. -/
theorem shellMassRate_pos {k rho r : ℝ} (hk : 0 < k)
    (hrho : 0 < rho) (hr : 0 < r) :
    0 < shellMassRate k rho r := by
  unfold shellMassRate
  positivity

/-- Doubling the shell radius quadruples the mass
shell rate. -/
theorem shellMassRate_double_radius (k rho r : ℝ) :
    shellMassRate k rho (2 * r)
      = 4 * shellMassRate k rho r := by
  unfold shellMassRate
  ring

/-- The Chandrasekhar mass scaling value is positive
at positive data. The positivity of c and of mu are
hypotheses of the theorem. -/
theorem chandraMass_pos {c mu : ℝ} (hc : 0 < c)
    (hmu : 0 < mu) : 0 < chandraMass c mu := by
  unfold chandraMass
  positivity

/-- Doubling mu quarters the Chandrasekhar mass
scaling value. The value mu is nonzero, a hypothesis
of the theorem. -/
theorem chandraMass_double_mu {c mu : ℝ} (hmu : mu ≠ 0) :
    chandraMass c (2 * mu) = chandraMass c mu / 4 := by
  have hmu2 : (mu : ℝ) ^ 2 ≠ 0 := pow_ne_zero 2 hmu
  unfold chandraMass
  field_simp
  ring

/-- The luminosity is positive at positive data. The
positivity of k, of R, and of T are hypotheses of the
theorem. -/
theorem luminosity_pos {k R T : ℝ} (hk : 0 < k)
    (hR : 0 < R) (hT : 0 < T) : 0 < luminosity k R T := by
  unfold luminosity
  positivity

/-- Doubling the surface temperature multiplies the
luminosity by 16. -/
theorem luminosity_double_temp (k R T : ℝ) :
    luminosity k R (2 * T) = 16 * luminosity k R T := by
  unfold luminosity
  ring

/-- The escape speed is positive when the quantity
under the root is positive. The positivity of
2 * G * M / R is a hypothesis of the theorem. -/
theorem escapeSpeed_pos {G M R : ℝ}
    (h : 0 < 2 * G * M / R) : 0 < escapeSpeed G M R :=
  Real.sqrt_pos.mpr h

/-- The square of the escape speed is 2 * G * M / R.
The quantity under the root is nonnegative, a
hypothesis of the theorem. -/
theorem escapeSpeed_sq {G M R : ℝ}
    (h : 0 ≤ 2 * G * M / R) :
    escapeSpeed G M R ^ 2 = 2 * G * M / R :=
  Real.sq_sqrt h

end Astrophysics

#print axioms Astrophysics.centralPressureScale_pos
#print axioms Astrophysics.centralPressureScale_double_mass
#print axioms Astrophysics.pressureGradient_neg
#print axioms Astrophysics.shellMassRate_pos
#print axioms Astrophysics.shellMassRate_double_radius
#print axioms Astrophysics.chandraMass_pos
#print axioms Astrophysics.chandraMass_double_mu
#print axioms Astrophysics.luminosity_pos
#print axioms Astrophysics.luminosity_double_temp
#print axioms Astrophysics.escapeSpeed_pos
#print axioms Astrophysics.escapeSpeed_sq
