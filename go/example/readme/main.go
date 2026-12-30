// Command readme is the example of go/README.md. The gate runs it and compares its output with the page.
package main

import (
	"errors"
	"fmt"

	blackhole "github.com/ricemath/ricemath-blackhole/go"
)

func main() {
	// A plain call: the spin of a black hole gives the radius of its innermost stable circular orbit.
	r, err := blackhole.IscoRadiusRg(0.5)
	fmt.Printf("isco radius: %.6f rg, error: %v\n", r, err)

	// A call with an uncertainty: a value and its standard deviation.
	u, err := blackhole.TidalRadiusU(blackhole.Measured{Value: 1e6, SD: 1e5}, blackhole.Measured{Value: 1}, blackhole.Measured{Value: 1})
	fmt.Printf("tidal radius: %.4g +/- %.2g m, error: %v\n", u.Value, u.StdDev, err)

	// A quasinormal mode of the final black hole.
	f, err := blackhole.QnmFrequencyHz("berti06_l2_m2_n0", 10, 0)
	fmt.Printf("ringdown frequency: %.1f Hz, error: %v\n", f, err)

	// A setting: change the radiative efficiency for one call.
	s := blackhole.BuiltinSettings()
	if err := s.Set("radiative_efficiency", blackhole.Measured{Value: 0.2}); err != nil {
		fmt.Println(err)
		return
	}
	v, err := blackhole.EnergyDrivenShellSpeedKmS(200, 0.1, 0.5, &s)
	fmt.Printf("shell speed: %.2f km/s, error: %v\n", v, err)

	// An error: a spin above 1 is out of range.
	_, err = blackhole.IscoRadiusRg(1.5)
	var e *blackhole.Error
	if errors.As(err, &e) {
		fmt.Println("kind:", e.Kind, "argument:", e.Argument)
	}
	fmt.Println("out of range:", errors.Is(err, blackhole.KindOutOfRange))
}
