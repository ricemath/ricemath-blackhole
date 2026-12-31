# In plain words, part 1

The website shows each text on the page of its function. The formulas, units and limits are in
[functions.md](../functions.md).

### eddington_luminosity_erg_s

**In plain words:** Gives the brightness at which outward light pressure balances the inward pull on gas around a black hole. Use it as a reference when comparing the brightness of feeding black holes.

### eddington_accretion_rate_msun_yr

**In plain words:** Gives the gas supply rate linked to the brightness where light pressure balances gravity. Use it to compare feeding rates while accounting for how much of the incoming mass becomes light.

### thin_disc_flux

**In plain words:** Gives the power released as light from each patch on one face of a thin gas disc. Use it to build a picture of how the disc shines at different distances from the black hole.

### thin_disc_temperature

**In plain words:** Gives the temperature associated with the light leaving a patch of a thin gas disc. Use it to compare hotter and cooler parts of the disc in a model.

### disc_viscous_time_yr

**In plain words:** Gives a time scale for gas to drift through a disc as friction moves its motion around. Use it when comparing how quickly discs of different thicknesses can change.

### toomre_q_gas

**In plain words:** Gives a measure of whether a thin gas disc resists disturbances shaped like rings. Use it to compare the support from gas pressure and orbital motion with the gas pulling itself together.

### bondi_radius

**In plain words:** Gives a distance scale where a black hole draws in the surrounding gas. Use it to compare the reach of gravity in gas with different sound speeds.

### bondi_eigenvalue

**In plain words:** Gives the factor that sets the largest steady gas flow falling inward from all directions. Use it when a feeding model needs to account for how gas pressure changes as the gas is squeezed.

### bondi_accretion_rate_msun_yr

**In plain words:** Gives the rate at which gas falls steadily toward a black hole from all directions. Use it for a feeding estimate based on gas density and sound speed far from the hole.

### bondi_hoyle_lyttleton_rate_msun_yr

**In plain words:** Gives a feeding rate for a black hole moving through gas. Use it when the speed between the hole and the gas matters as well as the gas density and sound speed.

### batch_kernel

**In plain words:** Tells which calculation method the library uses for lists of inputs. Use it when checking whether a group calculation handles values separately or uses a method that works on several values together.

### force_scalar_kernel

**In plain words:** Sets whether group calculations must handle values separately rather than several together. Use it when comparing calculation methods to check that they give the same answers.

### chirp_mass_msun

**In plain words:** Gives a combined mass measure for two bodies orbiting each other. Use it when estimating the gravitational waves they produce, since the separate masses enter the wave strength through this combination.

### eccentricity_enhancement

**In plain words:** Gives how much more power an oval orbit radiates as gravitational waves than a circular orbit of the same size. Use it when comparing energy loss from pairs with different orbit shapes.

### merger_time_yr

**In plain words:** Estimates how long an orbiting pair takes to merge as gravitational waves carry away energy. Use it to compare lifetimes of pairs with different masses, orbit sizes and shapes using the library settings.

### merger_time_yr_with

**In plain words:** Estimates the waiting time for an orbiting pair to merge using settings you supply. Use it to compare choices for the fitted relation that describes the lifetime of an oval orbit.

### stellar_hardening_time_yr

**In plain words:** Gives a time scale for an orbiting pair to shrink as it loses energy to nearby stars. Use it to compare how the surrounding stars affect pairs with different separations.

### text

**In plain words:** Gives a short description of why settings text was rejected. Use it to show a readable explanation when someone enters a value or a line that the settings reader cannot accept.

### apply_yaml

**In plain words:** Applies settings from the library section of indented configuration text and counts the entries used. Use it to update an existing setup from text supplied by your program.

### apply_env_text

**In plain words:** Applies settings from text laid out as a list of environment variable assignments. Use it when your program already has the contents of a settings file in that form.

### apply_env_var

**In plain words:** Applies a setting from a single environment variable name and its value. Use it when your program supplies entries separately and needs to know whether each entry belongs to this library.

### from_yaml

**In plain words:** Builds a setup by applying indented configuration text to the library defaults. Use it when starting a calculation from a saved setup while keeping defaults for entries that the text leaves out.

### yaml

**In plain words:** Gives the complete settings as indented configuration text, with citations for the values. Use it to save a setup that another calculation can read back.

### fingerprint

**In plain words:** Gives a short identifying number based on the full settings text. Use it to label the setup used for a calculation so that results can be compared with their settings.

### fraction

**In plain words:** Gives the nearest representable value of a fraction made from whole numbers, or refuses numbers outside its limits. Use it when entering a fraction without first rounding it to decimal text.

### gw_frequency_hz

**In plain words:** Gives how often gravitational waves from a circular orbit repeat for an observer. Use it to connect an orbital period to an observed wave frequency while allowing for the stretching of light and waves from distant sources.

### strain_amplitude_face_on

**In plain words:** Gives the strength of gravitational waves from a circular orbit seen face on. Use it to estimate the stretching and squeezing caused by an orbiting pair at a given distance.

### background_characteristic_strain

**In plain words:** Gives the strength of a gravitational wave background at a chosen frequency. Use it to extend a reference strength across a range of frequencies with a slope you choose.

### hellings_downs

**In plain words:** Gives the expected link between timing shifts in different pulsing stars from a shared gravitational wave background. Use it when comparing pairs of stars separated by different angles on the sky.

### gravitational_radius

**In plain words:** Gives a length scale set by the mass of a black hole using the library constants. Use it to turn distances expressed relative to the hole into distances in metres.

### gravitational_radius_with

**In plain words:** Gives the length scale associated with a black hole mass using constants you supply. Use it when a distance calculation must follow your chosen set of physical constants.

### horizon_radius_rg

**In plain words:** Gives the size of the outer boundary beyond which light cannot escape a black hole. Use it to compare boundary sizes for holes spinning at different rates, measured relative to their mass scale.

### isco_radius_rg

**In plain words:** Finds the smallest circular orbit that remains stable around a spinning black hole. Use it when placing the inner edge of a thin gas disc in a model.

### photon_orbit_radius_rg

**In plain words:** Gives the radius of a circular path that light can follow around a spinning black hole. Use it when checking the inner limit allowed by the library for circular orbits of matter.

### orbit_specific_energy

**In plain words:** Gives the energy of matter in a circular orbit relative to the energy in its rest mass. Use it when comparing how tightly matter is bound at different distances from a spinning black hole.

### isco_efficiency

**In plain words:** Gives the share of incoming rest mass energy that a thin disc can release before reaching its innermost stable orbit. Use it to estimate how efficiently feeding a spinning black hole can produce light.

### orbital_frequency_hz

**In plain words:** Gives how often matter circles a spinning black hole as seen from far away. Use it to compare the pace of circular orbits at different distances with the library constants.

### orbital_frequency_hz_with

**In plain words:** Gives the rate of circular motion around a spinning black hole using constants you choose. Use it when comparing orbital clocks while keeping the physical constants of your own setup.

### radial_epicyclic_frequency_hz

**In plain words:** Gives the rate of small inward and outward swings about a circular orbit. Use it to compare radial motion near a spinning black hole with the rate of circling it, using the library constants.

### radial_epicyclic_frequency_hz_with

**In plain words:** Gives how often a small inward and outward orbital wobble repeats using your chosen constants. Use it to compare these swings across setups with different physical constants.

### vertical_epicyclic_frequency_hz

**In plain words:** Gives the rate of small swings above and below the plane of a circular orbit. Use it to compare this rocking motion with the rate of circling a spinning black hole, using the library constants.

### vertical_epicyclic_frequency_hz_with

**In plain words:** Gives how often a small orbital wobble above and below the orbit plane repeats using constants you supply. Use it when a model of this rocking motion needs your chosen physical constants.

### spin_from_isco_efficiency

**In plain words:** Finds the spin of a black hole from the share of rest mass energy released by a thin disc ending at its innermost stable orbit. Use it to turn an assumed disc efficiency into a spin estimate.

### orbital_period_yr

**In plain words:** Gives the time needed to complete an orbit from its size and the mass pulling the bodies together. Use it when turning an orbital size estimate into a repeating time scale.

### eccentric_anomaly_rad

**In plain words:** Finds an angle used to track progress around an oval orbit from a steadily advancing orbital clock. Use it as the first step in working out where an orbiting body is at a chosen time.

### true_anomaly_rad

**In plain words:** Gives the actual direction of an orbiting body from the angle used to track its progress around an oval orbit. Use it when turning an orbital clock calculation into a direction from the body being orbited.

### sky_offset_north_arcsec

**In plain words:** Gives how far north an orbiting star appears from the black hole on the sky. Use it to draw the northward part of a predicted track for comparison with telescope positions.

### sky_offset_east_arcsec

**In plain words:** Gives how far east an orbiting star appears from the black hole on the sky. Use it to draw the eastward part of a predicted track alongside its northward motion.
