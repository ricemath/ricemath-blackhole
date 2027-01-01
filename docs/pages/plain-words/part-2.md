# In plain words, part 2

The website shows each text on the page of its function. The formulas, units and limits are in
[functions.md](../functions.md).

### radial_velocity_km_s

**In plain words:** Tells you how fast an orbiting star moves toward or away from you relative to the black hole. Use it to model a star's observed motion before adding effects from relativity or light travel time.

### schwarzschild_precession_rad

**In plain words:** Gives the small turn of an orbit's closest approach after each trip around a black hole that does not spin. Use it when tracking how a star's path changes over repeated orbits.

### relativistic_redshift

**In plain words:** Estimates how much a star's light shifts toward red because of gravity and the star's motion near a black hole. Use it when adding these effects to a model of the light you observe.

### roemer_delay_s

**In plain words:** Gives the change in light travel time caused by a star being nearer or farther along your line of sight. Use it to connect when the star emits light with when that light arrives.

### shapiro_delay_s

**In plain words:** Estimates the extra light travel time caused by a black hole's gravity, relative to a reference position. Use it when modelling arrival times from an orbiting star, especially when the star passes behind the black hole.

### final_spin_aligned

**In plain words:** Estimates how fast the black hole left by a merger spins, including its direction along the orbit's axis. Use it for a merger whose original spins lie along that axis, with the library's default fitted relation.

### final_spin_aligned_with

**In plain words:** Gives the final spin along the orbit's axis using your chosen fitted relation. Use it when comparing predictions for merging black holes whose spins point along or against that axis.

### final_spin

**In plain words:** Estimates the strength of the spin left when black holes merge with tilted spins. Use it in a merger calculation with the library's default fitted relation and spin directions taken close to the merger.

### final_spin_with

**In plain words:** Gives the spin strength of a merged black hole using your chosen fit and the original spin directions near merger. Use it when your model needs different fitted values for tilted spins.

### final_mass_fraction

**In plain words:** Estimates the share of the original combined mass left in the merged black hole after energy escapes. Use it to turn the masses before a merger into a remaining mass with the library's default fitted relation.

### final_mass_fraction_with

**In plain words:** Gives the fraction of the starting mass that remains after a merger using your chosen fitted values. Use it when comparing how different choices for the escaping energy change the mass left behind.

### recoil_speed_km_s

**In plain words:** Estimates the speed of the kick given to a black hole when it forms from a merger. Use it in a merger model with the library's default fitted values and spin directions near the merger.

### recoil_speed_km_s_with

**In plain words:** Gives the kick speed of a merged black hole using the fitted values you supply. Use it to compare recoil predictions with different choices in your merger model.

### qnm_frequency_hz

**In plain words:** Gives the vibration frequency of a black hole as it settles after a merger, for a chosen pattern of vibration. Use it to model the fading signal with the library's default physical constants.

### qnm_frequency_hz_with

**In plain words:** Finds the frequency of a settling black hole's chosen vibration using your physical constants. Use it when the fading signal in your merger model must use the same constants as your other calculations.

### qnm_quality_factor

**In plain words:** Tells you how slowly a chosen vibration fades compared with how fast it repeats. Use it together with the vibration frequency to find how long the signal lasts after a merger.

### by_key

**In plain words:** Finds a stored set of physical constants or fitted values by its name. Use it when your program needs to select a published set without entering all its values again.

### solar_mass

**In plain words:** Gives the mass of the Sun in kilograms, with its uncertainty, from the selected physical constants. Use it when a calculation needs to convert masses measured relative to the Sun into kilograms.

### info

**In plain words:** Gives the names, units, source details and descriptions of the available settings. Use it to build a settings display that explains the choices in your calculation.

### get

**In plain words:** Finds a setting's current number and uncertainty by its name, or reads just its uncertainty. Use it when a program needs to show or inspect a calculation's choices.

### set

**In plain words:** Sets a named value and its uncertainty, or changes only the uncertainty. Use it when your program needs to replace a calculation's default choice with a value you measured or selected.

### set_fraction

**In plain words:** Sets a named value from a fraction written as whole numbers, treating it as having no uncertainty. Use it when entering an exact fraction instead of a rounded decimal.

### set_named

**In plain words:** Sets a named choice to a whole stored set of constants or fitted values. Use it when switching a calculation to another published choice without replacing each value separately.

### validate

**In plain words:** Tells you whether all settings and their uncertainties contain allowed numbers. Use it before a calculation after changing settings directly, so that a bad value can be reported.

### named_set_value

**In plain words:** Finds a single value and its uncertainty within a stored set of constants or fitted values. Use it to inspect a published choice without first selecting that set for your calculation.

### capped_bondi_rate_msun_yr

**In plain words:** Estimates how fast a black hole takes in surrounding gas, with a limit set by radiation pushing back. Use it in a gas simulation that needs the library's default choices for this limit and gas capture.

### capped_bondi_rate_msun_yr_with

**In plain words:** Gives a gas intake rate limited by radiation, using your chosen settings. Use it when a simulation needs its own choices for gas capture and for the radiation limit.

### rotation_limited_accretion_factor

**In plain words:** Tells you how much rotating gas reduces the estimated flow into a black hole. Use it in a simulation where gas circling the hole can slow its intake.

### density_boost_factor

**In plain words:** Gives the multiplier that raises an estimated gas intake rate in dense gas, using the default density rule. Use it when a simulation represents dense gas with a simpler intake prescription.

### density_boost_factor_with

**In plain words:** Finds the increase to an estimated gas intake rate from density using your chosen rule. Use it when comparing simulation choices for where the increase starts and how strongly it grows.

### thermal_feedback_power_erg_s

**In plain words:** Estimates how much energy per second gas flowing into a black hole supplies as heat to its surroundings. Use it when a simulation needs the heating power associated with that gas intake.

### black_hole_growth_rate_msun_yr

**In plain words:** Gives the rate at which a black hole gains mass after accounting for the share of incoming mass radiated as energy. Use it to update the hole's mass from a simulated gas intake rate.

### tidal_radius

**In plain words:** Estimates the distance from a black hole where its uneven pull can tear a star apart, in metres. Use it when checking how close a star must pass for disruption.

### tidal_radius_rg

**In plain words:** Gives the estimated distance where a star is torn apart, measured against the black hole's own gravity length scale. Use it to compare disruption distances around black holes of different masses.

### penetration_factor

**In plain words:** Tells you how deeply a star passes inside the estimated distance where it can be torn apart. Use it to compare encounters, with a larger result meaning a closer passage relative to that distance.

### hills_mass_msun

**In plain words:** Estimates the limiting black hole mass where a star's disruption distance meets a chosen inner boundary. Use it to assess whether the star could be swallowed whole, in a model that leaves out black hole spin.

### debris_energy_spread

**In plain words:** Estimates how widely the energy per unit mass varies among pieces of a star torn apart by a black hole. Use it when modelling the later orbits and return of the stellar debris.

### fallback_time_yr

**In plain words:** Estimates how long the most tightly bound stellar debris takes to return after disruption. Use it as the starting time for a debris return model when the star is torn apart rather than swallowed whole.

### peak_fallback_rate_msun_yr

**In plain words:** Estimates the highest rate at which debris returns after a black hole tears a star apart. Use it to set the peak of a simple return model, rather than for a star swallowed whole.

### fallback_rate_msun_yr

**In plain words:** Gives the estimated rate of stellar debris returning at a chosen time after disruption, using the default decay rule. Use it to follow the return history; the rate is zero before the first debris comes back.

### fallback_rate_msun_yr_with

**In plain words:** Finds the debris return rate at a chosen time using your settings for disruption and decay. Use it when comparing return histories with different choices for the returning share of the star or how quickly the rate falls.

### peak_fallback_eddington_ratio

**In plain words:** Tells you how the peak stellar debris return rate compares with the gas intake rate limited by radiation pushing back. Use it to judge how strongly the returning supply exceeds that limit after a star is torn apart.

### super_eddington_end_time_yr

**In plain words:** Estimates when the returning stellar debris supply drops to the intake rate limited by radiation. Use it to find the end of the period above that limit, provided the return rate starts high enough.

### linear_from_log10

**In plain words:** Gives an ordinary value and lower and upper uncertainty bounds from a logarithmic value on a scale based on ten. Use it when turning a result that compresses a large range into numbers for a report.

### log10_from_linear

**In plain words:** Gives a positive measured value and its uncertainty on a logarithmic scale based on ten. Use it when preparing ordinary measurements for a calculation that works with compressed ranges of values.

### momentum_driven_critical_mass_msun

**In plain words:** Estimates the critical black hole mass for a shell of gas driven by the push of a wind. Use it when studying how a black hole's wind acts on the gas in its galaxy.

### energy_driven_shell_speed_km_s

**In plain words:** Estimates how fast a gas shell moves when driven by energy from a black hole's wind. Use it when a galaxy model needs the speed of the gas just behind the wind's outer front.

### energy_driven_outflow_speed_km_s

**In plain words:** Gives the speed of the outer shock, the advancing front driven by energy from a black hole's wind. Use it to track the front entering gas at rest, rather than the gas shell behind it.
