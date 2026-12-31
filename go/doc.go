// Package blackhole calculates formulas of black hole physics: Kerr orbits, accretion, binaries,
// gravitational waves, mergers, tidal disruption events, winds and stellar orbits. Each function
// returns a value and an error. The constants that a paper measured or chose are settings with
// cited values; see spec/settings.md for their meaning.
//
// A plain call takes plain numbers. For example, the spin of a black hole gives the radius of its
// innermost stable circular orbit:
//
//	r, err := blackhole.IscoRadiusRg(0.5)
//
// The functions are listed, with their units and forms, in the README.md of this folder.
package blackhole
