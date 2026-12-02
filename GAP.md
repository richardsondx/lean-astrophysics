# GAP, lean-astrophysics

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: Stellar structure solutions: existence and properties of solutions of the stellar structure equations, the Lane-Emden equation for polytropes. Source: Emden, Gaskugeln (1907); Lane, On the theoretical temperature of the Sun, American Journal of Science 50 (1870). Status: stated in Lean as a recorded schema form, StellarStructureStatement, with `StellarStructure` as a parameter, not proved.
- G2: The maximum gravitational mass of a cold, nonrotating neutron star: the TOV maximum from the dense matter equation of state. Source: Tolman, Static solutions of Einstein's field equations for spheres of fluid, Physical Review 55 (1939); Oppenheimer and Volkoff, On massive neutron cores, Physical Review 55 (1939). Status: stated in Lean as a recorded schema form, MaxNeutronStarMassStatement, with `MaxNSMass` as a parameter, not proved. Commons id: PC-000074.
- G3: Relativistic stellar equilibria at field level: static spherically symmetric equilibria of the Einstein-Vlasov system. Source: open in this library. Status: not built here. The Einstein-Vlasov library of this program, lean-einstein-vlasov, holds that area at statement level and is named as background. No field equation is defined in this file.
- G4: The r-process sources and yields: which astrophysical sites produce the r-process elements and in what amounts. Source: open. Status: stated in Lean as a recorded schema form, NucleosynthesisStatement, with `RProcessYield` as a parameter, not proved. Commons id: PC-000208.
- G5: The solar cycle magnetic field mechanism and coronal heating. Source: open. Status: not built here. The plasma library of this program, lean-plasma-mhd, holds the dynamo class at statement level. Commons ids: PC-000050, PC-000051.
- G6: The earliest supermassive black hole seeds and growth, and the black hole mass and velocity dispersion relation. Source: open. Status: not built here. No accretion or galaxy layer is defined in this file. Commons ids: PC-000057, PC-000058.
- G7: The link from the recorded algebra of this file to the structure layer: from pressure scales, gradients, and mass scalings as real numbers, to solutions of the structure equations for specific stars. Source: open in Lean. The recorded class is proved in this file. The structure layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: central pressure scale positivity and mass doubling, hydrostatic gradient sign, mass shell rate positivity and radius doubling, Chandrasekhar scaling positivity and quartering, luminosity positivity and temperature doubling, and escape speed positivity and square law.
- It states the stellar structure class, the maximum neutron star mass class, and the nucleosynthesis class as recorded schema forms. It does not prove them.
- It does not solve the structure equations for any specific star, and it does not determine the maximum neutron star mass.
- It does not rebuild any Physlib field. Physlib holds no astrophysics file.
