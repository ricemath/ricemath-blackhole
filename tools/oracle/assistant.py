"""Generate assistant examples from the documented Python calls, never handwritten results.

Run from the repository: PYTHONPATH=python python3 tools/oracle/assistant.py
The documentation and bibliography provide units, signatures, citations and example inputs.
The companion checker executes those inputs to write both catalogs' results.
"""

import ast
import importlib
import inspect
import json
import re
import sys
import tomllib
from collections.abc import Callable
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools"))
CHECKER = importlib.import_module("check_assistant")

# Editorial descriptions of the quantities documented in docs/pages/functions.md.
# Columns: function, user quantity, synonyms (semicolon separated), output unit.
DESCRIPTIONS = (
    (
        "bondi_accretion_rate_msun_yr",
        "Gas accretion rate for steady spherical inflow from stationary surroundings",
        "spherical gas capture;stationary gas inflow",
        "M_sun/yr",
    ),
    (
        "bondi_eigenvalue",
        "Dimensionless maximum spherical inflow factor for a gas adiabatic index",
        "spherical inflow eigenvalue;polytropic accretion factor",
        "1",
    ),
    (
        "bondi_hoyle_lyttleton_rate_msun_yr",
        "Gas accretion rate onto a black hole moving through its surroundings",
        "moving gas capture;wind accretion rate",
        "M_sun/yr",
    ),
    (
        "bondi_radius",
        "Gas capture radius where black hole gravity competes with gas pressure",
        "sound speed capture distance;gravitational capture radius",
        "m",
    ),
    (
        "disc_viscous_time_yr",
        "Time for gas to drift inward through a viscous accretion disk",
        "viscous disk drift time;accretion disk inflow timescale",
        "yr",
    ),
    (
        "eddington_accretion_rate_msun_yr",
        "Gas supply rate at the radiation limit for the chosen efficiency",
        "radiation limited gas swallowing;Eddington mass inflow",
        "M_sun/yr",
    ),
    (
        "eddington_luminosity_erg_s",
        "Luminosity where electron scattering radiation pressure balances gravity",
        "radiation pressure luminosity limit;Eddington brightness",
        "erg/s",
    ),
    (
        "thin_disc_flux",
        "Energy flux from one face of a steady Newtonian thin accretion disk",
        "thin disk surface energy flux;disk radiative flux",
        "W/m^2",
    ),
    (
        "thin_disc_temperature",
        "Surface effective temperature of a thin accretion disk without colour correction",
        "thin disk surface heat;accretion disk temperature",
        "K",
    ),
    (
        "toomre_q_gas",
        "Gas disk stability against its own gravity and ring shaped disturbances",
        "self gravity disk stability;Toomre stability parameter",
        "1",
    ),
    (
        "chirp_mass_msun",
        "Mass combination that sets the gravitational wave chirp of two orbiting bodies",
        "binary chirp mass;gravitational wave mass combination",
        "M_sun",
    ),
    (
        "eccentricity_enhancement",
        "Radiated power of an eccentric binary relative to a circular binary",
        "eccentric radiation enhancement;elliptical orbit power boost",
        "1",
    ),
    (
        "merger_time_yr",
        "Time until a binary merges through gravitational radiation",
        "gravitational wave inspiral lifetime;binary coalescence time",
        "yr",
    ),
    (
        "stellar_hardening_time_yr",
        "Time for stellar encounters to shrink a binary orbit by its present size",
        "stellar scattering shrink time;binary stellar encounter timescale",
        "yr",
    ),
    (
        "background_characteristic_strain",
        "Strain spectrum of a stochastic gravitational wave background power law",
        "stochastic background strain spectrum;power law characteristic strain",
        "1",
    ),
    (
        "gw_frequency_hz",
        "Observed gravitational wave frequency from a source orbital period and redshift",
        "binary second harmonic frequency;observed wave frequency",
        "Hz",
    ),
    (
        "hellings_downs",
        "Angular correlation of timing residuals for two different pulsars",
        "pulsar angular timing correlation;Hellings Downs curve",
        "1",
    ),
    (
        "strain_amplitude_face_on",
        "Gravitational wave strain of a circular binary viewed along its rotation axis",
        "face on wave amplitude;circular binary strain",
        "1",
    ),
    (
        "gravitational_radius",
        "Gravitational length of a black hole mass in metres",
        "black hole gravitational length;GM over c squared",
        "m",
    ),
    (
        "horizon_radius_rg",
        "Event horizon radius of a spinning black hole in gravitational radii",
        "outer event horizon size;Kerr horizon",
        "G M/c^2",
    ),
    (
        "isco_efficiency",
        "Fraction of rest mass radiated by a thin disk ending at its innermost stable orbit",
        "thin disk radiative efficiency;accretion rest mass radiation fraction",
        "1",
    ),
    (
        "isco_radius_rg",
        "Innermost stable circular orbit radius of a spinning black hole",
        "last stable circular orbit;ISCO size",
        "G M/c^2",
    ),
    (
        "orbit_specific_energy",
        "Energy of a circular equatorial orbit per unit rest mass energy",
        "circular orbit binding energy;specific orbital energy",
        "1",
    ),
    (
        "orbital_frequency_hz",
        "Circular orbital frequency seen by a distant observer around a spinning black hole",
        "distant observer orbital turns;Kerr circular orbit frequency",
        "Hz",
    ),
    (
        "photon_orbit_radius_rg",
        "Circular photon orbit radius around a spinning black hole",
        "light ring radius;photon sphere equatorial orbit",
        "G M/c^2",
    ),
    (
        "radial_epicyclic_frequency_hz",
        "Frequency of small radial oscillations around a circular black hole orbit",
        "radial orbit oscillations;radial epicycle",
        "Hz",
    ),
    (
        "spin_from_isco_efficiency",
        "Black hole spin inferred from thin disk radiative efficiency",
        "spin from disk radiation fraction;inverse accretion efficiency",
        "1",
    ),
    (
        "vertical_epicyclic_frequency_hz",
        "Frequency of small vertical oscillations around a circular black hole orbit",
        "vertical orbit oscillations;vertical epicycle",
        "Hz",
    ),
    (
        "eccentric_anomaly_rad",
        "Orbital eccentric anomaly found from mean anomaly by solving Kepler's equation",
        "Kepler equation solution;mean to eccentric angle",
        "rad",
    ),
    (
        "orbital_period_yr",
        "Time for a star to complete a Kepler orbit around a black hole",
        "Kepler revolution time;stellar orbital period",
        "yr",
    ),
    (
        "radial_velocity_km_s",
        "Star velocity along the line of sight, positive away from the observer",
        "line of sight stellar velocity;spectroscopic orbit speed",
        "km/s",
    ),
    (
        "relativistic_redshift",
        "Gravitational and transverse Doppler redshift of an orbiting star",
        "stellar relativistic spectral shift;gravitational transverse Doppler shift",
        "1",
    ),
    (
        "roemer_delay_s",
        "Light travel delay from a star's position along the line of sight",
        "geometric light travel delay;Roemer time delay",
        "s",
    ),
    (
        "schwarzschild_precession_rad",
        "Pericentre advance per revolution from the leading general relativistic correction",
        "relativistic pericentre advance;Schwarzschild apsidal precession",
        "rad",
    ),
    (
        "shapiro_delay_s",
        "Extra light travel time from curved spacetime near the black hole",
        "gravitational light travel delay;Shapiro time delay",
        "s",
    ),
    (
        "sky_offset_east_arcsec",
        "Eastward sky position of an orbiting star, right ascension times cosine of declination",
        "east astrometric position;right ascension projected offset",
        "arcsec",
    ),
    (
        "sky_offset_north_arcsec",
        "Northward sky position of an orbiting star",
        "north astrometric position;declination projected offset",
        "arcsec",
    ),
    (
        "true_anomaly_rad",
        "Orbital angle from pericentre corresponding to an eccentric anomaly",
        "true orbital angle;eccentric to true angle",
        "rad",
    ),
    (
        "final_mass_fraction",
        "Fraction of initial total mass left in the black hole after a merger",
        "merger surviving mass fraction;remnant mass ratio",
        "1",
    ),
    (
        "final_spin",
        "Spin magnitude of a merger remnant for arbitrarily tilted initial spins",
        "tilted spin merger remnant;general final black hole spin",
        "1",
    ),
    (
        "final_spin_aligned",
        "Signed spin of a merger remnant for initial spins aligned with orbital angular momentum",
        "aligned initial spins remnant rotation;aligned merger final spin",
        "1",
    ),
    (
        "qnm_frequency_hz",
        "Ringing frequency of a black hole after a merger for a selected mode",
        "black hole ringdown frequency;quasinormal oscillation frequency",
        "Hz",
    ),
    (
        "qnm_quality_factor",
        "Quality factor measuring how weakly damped a black hole ringing mode is",
        "ringdown damping quality;quasinormal quality factor",
        "1",
    ),
    (
        "recoil_speed_km_s",
        "Kick speed of the merged black hole from asymmetric gravitational radiation",
        "merger recoil velocity;coalescence black hole kick",
        "km/s",
    ),
    (
        "black_hole_growth_rate_msun_yr",
        "Black hole mass growth after subtracting mass radiated during accretion",
        "net hole growth rate;retained accreted mass",
        "M_sun/yr",
    ),
    (
        "capped_bondi_rate_msun_yr",
        "Boosted gas capture rate capped at the radiation limited accretion rate",
        "Eddington capped gas supply;boosted limited accretion",
        "M_sun/yr",
    ),
    (
        "density_boost_factor",
        "Accretion boost from hydrogen gas density relative to a simulation threshold",
        "hydrogen density accretion boost;subgrid density multiplier",
        "1",
    ),
    (
        "rotation_limited_accretion_factor",
        "Fraction of gas accretion allowed after suppression by rotation",
        "rotating gas accretion suppression;angular momentum inflow limiter",
        "1",
    ),
    (
        "thermal_feedback_power_erg_s",
        "Power deposited as thermal feedback by black hole accretion",
        "thermal accretion heating power;simulation feedback energy rate",
        "erg/s",
    ),
    (
        "debris_energy_spread",
        "Spread in specific orbital energy of stellar debris after tidal disruption",
        "tidal debris energy width;disrupted star specific energy spread",
        "J/kg",
    ),
    (
        "fallback_rate_msun_yr",
        "Stellar debris return rate at a time after tidal disruption",
        "time dependent stellar debris return;tidal fallback mass flow",
        "M_sun/yr",
    ),
    (
        "fallback_time_yr",
        "Time until the most bound stellar debris first returns after disruption",
        "first stellar debris return time;tidal fallback time",
        "yr",
    ),
    (
        "hills_mass_msun",
        (
            "Largest black hole mass that disrupts a star before swallowing it "
            "in this Newtonian estimate"
        ),
        "stellar disruption swallowing mass limit;Hills critical mass",
        "M_sun",
    ),
    (
        "peak_fallback_eddington_ratio",
        "Peak stellar debris return rate relative to the radiation limited accretion rate",
        "peak debris Eddington ratio;maximum fallback radiation limit ratio",
        "1",
    ),
    (
        "peak_fallback_rate_msun_yr",
        "Maximum return rate of stellar debris after tidal disruption",
        "peak stellar debris return;maximum tidal fallback flow",
        "M_sun/yr",
    ),
    (
        "penetration_factor",
        "Depth of a stellar encounter, tidal radius divided by pericentre distance",
        "tidal encounter depth;disruption penetration beta",
        "1",
    ),
    (
        "super_eddington_end_time_yr",
        "Time when returning stellar debris falls below the radiation limited accretion rate",
        "super Eddington fallback duration;end of radiation limited debris return",
        "yr",
    ),
    (
        "tidal_radius",
        "Distance where black hole tides tear a star apart",
        "stellar tidal disruption distance;Roche disruption radius",
        "m",
    ),
    (
        "tidal_radius_rg",
        "Stellar tidal disruption distance in black hole gravitational radii",
        "scaled stellar disruption radius;tidal radius over gravitational length",
        "G M/c^2",
    ),
    (
        "energy_driven_outflow_speed_km_s",
        "Speed of shocked outflow beyond an energy driven wind shell",
        "shocked wind gas speed;energy driven gas outflow velocity",
        "km/s",
    ),
    (
        "energy_driven_shell_speed_km_s",
        "Speed of the swept up shell in an energy driven wind",
        "swept up wind shell velocity;energy driven shell expansion",
        "km/s",
    ),
    (
        "momentum_driven_critical_mass_msun",
        "Critical black hole mass for a momentum driven wind in an isothermal galaxy",
        "momentum wind mass threshold;M sigma feedback mass",
        "M_sun",
    ),
)

UNITS = {
    "density": "kg/m^3",
    "sound_speed": "m/s",
    "relative_speed": "m/s",
    "rotation_speed": "m/s",
    "epicyclic_frequency": "rad/s",
    "surface_density": "kg/m^2",
    "pericentre_radius": "m",
    "settings": "1",
    "correlation": "1",
    "mode_key": "1",
    "hydrogen_density_cm3": "cm^-3",
    "stellar_density_msun_pc3": "M_sun/pc^3",
}
SUFFIXES = {
    "_msun_yr": "M_sun/yr",
    "_km_s": "km/s",
    "_msun": "M_sun",
    "_rsun": "R_sun",
    "_rg": "G M/c^2",
    "_rad": "rad",
    "_au": "au",
    "_pc": "pc",
    "_mpc": "Mpc",
    "_arcsec": "arcsec",
    "_yr": "yr",
    "_hz": "Hz",
}
MEANINGS = {
    "settings": "Optional Settings or mapping of overrides; None uses the package settings.",
    "correlation": "Optional input correlation matrix in signature order; None means independent.",
    "mode_key": "Quasinormal mode key or QnmMode calibration record.",
    "mass_ratio": "Secondary mass divided by primary mass, with the primary heavier.",
    "spin": "Signed dimensionless spin; positive for a prograde orbit.",
    "mass_msun": "Black hole mass; for orbital_period_yr use total mass if neither body is light.",
    "mass1_msun": "First binary component mass.",
    "mass2_msun": "Second binary component mass.",
    "mass_final_msun": "Remnant mass; multiply by (1 + redshift) for observed ringing frequency.",
    "star_mass_msun": "Mass of the star being tidally disrupted.",
    "star_radius_rsun": "Radius of the star being tidally disrupted.",
    "density": "Gas mass density far from the hole.",
    "sound_speed": "Gas sound speed supplied by the caller.",
    "relative_speed": "Speed of the black hole relative to the surrounding gas.",
    "rotation_speed": "Gas azimuthal rotation speed.",
    "adiabatic_index": "Ratio of gas specific heats.",
    "accretion_rate_msun_yr": "Mass inflow before radiated mass is subtracted.",
    "radius_rg": "Orbital or disk radius divided by G M / c^2.",
    "inner_radius_rg": "Inner disk radius divided by G M / c^2.",
    "viscosity_alpha": "Dimensionless alpha viscosity parameter.",
    "aspect_ratio": "Disk height divided by its radius.",
    "epicyclic_frequency": "Angular epicyclic frequency of the gas disk.",
    "surface_density": "Gas disk mass per unit area.",
    "eccentricity": "Orbital eccentricity of a bound elliptical orbit.",
    "semi_major_axis_pc": "Semimajor axis of the relative binary orbit.",
    "semi_major_axis_au": "Semimajor axis of the stellar orbit.",
    "semi_major_axis_arcsec": "Angular semimajor axis of the stellar orbit.",
    "stellar_density_msun_pc3": "Mass density of stars surrounding the binary.",
    "velocity_dispersion_km_s": "One dimensional stellar or isothermal galaxy velocity dispersion.",
    "hardening_rate": "H in d(1/a)/dt = G rho H / sigma, supplied by the caller.",
    "frequency_hz": "Frequency at which to evaluate the background spectrum.",
    "reference_frequency_hz": "Frequency at which the background amplitude is specified.",
    "amplitude": "Characteristic strain at the reference frequency.",
    "spectral_exponent": "Power law exponent of characteristic strain versus frequency.",
    "orbital_period_yr": "Binary orbital period in the source frame.",
    "redshift": "Cosmological source redshift.",
    "separation_rad": "Angular separation of two different pulsars.",
    "chirp_mass_msun": "Chirp mass; redshifted with observed frequency and luminosity distance.",
    "gw_frequency_hz": "Gravitational wave frequency, using the same frame as chirp mass.",
    "distance_mpc": "Luminosity distance for redshifted mass; else transverse comoving distance.",
    "efficiency": "Radiated energy fraction for a thin disk terminating at the stable orbit.",
    "mean_anomaly_rad": "Uniform mean orbital phase in Kepler's equation.",
    "eccentric_anomaly_rad": "Eccentric orbital anomaly, with the desired whole turn retained.",
    "pericentre_rad": "Argument of pericentre of the stellar orbit.",
    "spin1": "Magnitude of the primary black hole spin near merger.",
    "spin2": "Magnitude of the secondary black hole spin near merger.",
    "spin_final": "Dimensionless spin magnitude of the remnant, below one.",
    "tilt1_rad": "Angle between the primary spin and orbital angular momentum near merger.",
    "tilt2_rad": "Angle between the secondary spin and orbital angular momentum near merger.",
    "delta_phi_rad": "Angle between the two in-plane spin projections near merger.",
    "boost_factor": "Multiplier of the Bondi Hoyle Lyttleton rate before the Eddington cap.",
    "hydrogen_density_cm3": "Hydrogen number density used by the density boost prescription.",
    "viscosity_parameter": "C_visc in the rotation suppression rule, supplied by the caller.",
    "time_yr": "Elapsed time since tidal disruption.",
    "pericentre_radius": "Closest distance of the stellar encounter, in metres.",
    "eddington_ratio": "Driving luminosity divided by the Eddington luminosity.",
    "gas_fraction": "Gas mass fraction of the isothermal galaxy.",
    "spin1_parallel": "First spin component along orbital angular momentum.",
    "spin2_parallel": "Second spin component along orbital angular momentum.",
    "gas_fraction_ratio": "Reference gas fraction divided by the ambient gas fraction.",
    "phase_rad": "Recoil angle Theta near merger, supplied by the caller.",
    "node_rad": "Ascending node angle measured north through east.",
    "inclination_rad": "Orbit inclination; zero is face on.",
}
GROUPS = {
    "accretion": "Gas accretion and disks",
    "binary": "Binary evolution",
    "gw": "Gravitational waves",
    "kerr": "Spinning black holes",
    "orbit": "Stellar orbits and light travel",
    "remnant": "Merger remnants and ringing",
    "subgrid": "Simulation accretion and feedback",
    "tde": "Tidal disruption of stars",
    "winds": "Galactic winds",
    "configuration": "Settings and calibration discovery",
}


def unit(name: str) -> str:
    """Read the argument unit from the documented name convention and explicit SI quantities."""
    return UNITS.get(name, next((v for k, v in SUFFIXES.items() if name.endswith(k)), "1"))


def arguments(function: Callable[..., object]) -> dict:
    """Parse the documented literal example call without evaluating code."""
    doc = inspect.getdoc(function) or ""
    example = re.search(r">>> (.+)", doc)
    if example is None:
        msg = "The function needs a documented example call"
        raise ValueError(msg)
    call = ast.parse(example[1], mode="eval").body
    if not isinstance(call, ast.Call):
        msg = "The documented example must be a function call"
        raise TypeError(msg)
    positional = dict(
        zip(inspect.signature(function).parameters, map(ast.literal_eval, call.args), strict=False)
    )
    return positional | {k.arg: ast.literal_eval(k.value) for k in call.keywords}


def main() -> None:
    """Write catalog metadata and let the checker generate every result."""
    package = importlib.import_module("pyrmathblackhole")
    bibliography = tomllib.loads((ROOT / "docs/bibliography/functions.toml").read_text())
    descriptions = {r[0]: r[1:] for r in DESCRIPTIONS}
    entries = []
    helpers = {
        "calibrations": (
            "Available calibration set keys and their source citations",
            ["available fitted relations", "calibration citation lookup"],
            {},
        ),
        "resolve": (
            "Settings used by a single call after applying explicit overrides",
            ["per call settings", "configuration overrides"],
            {"override": {}},
        ),
        "load_env_file": (
            "Settings read from a dotenv file without changing the process environment",
            ["read dotenv configuration", "load environment settings file"],
            {"path": "python/pyrmathblackhole/py.typed"},
        ),
    }
    for name, function in sorted(CHECKER.public(package).items()):
        short = name.rsplit(".", 1)[-1]
        if name in helpers:
            summary, aliases, example = helpers[name]
            group, output_unit, source = "configuration", "1", "definition"
        else:
            summary, aliases_text, output_unit = descriptions[short]
            aliases = [*aliases_text.split(";"), "BLACKHOLE_" + short.upper()]
            group = name.split(".")[0]
            example = arguments(function)
            record = bibliography[short]
            source = record["refs"][0]["work"] if record["kind"] == "published" else "derivation"
        inputs = [
            {"name": p, "unit": unit(p), "meaning": MEANINGS.get(p, "Optional helper argument.")}
            for p in inspect.signature(function).parameters
        ]
        if name == "load_env_file":
            inputs = [{"name": "path", "unit": "1", "meaning": "Path of a dotenv text file."}]
        if name == "resolve":
            inputs = [{"name": "override", "unit": "1", "meaning": "Optional Settings or mapping."}]
        module = package if "." not in name else getattr(package, group)
        entries.append(
            {
                "function": name,
                "summary": summary,
                "other_names": aliases,
                "group": group,
                "whole_task": short not in {"bondi_eigenvalue", "eccentricity_enhancement"},
                "inputs": inputs,
                "outputs": [{"name": "result", "unit": output_unit, "meaning": summary}],
                "forms": [
                    name + suffix for suffix in CHECKER.FORMS if hasattr(module, short + suffix)
                ],
                "example": {"arguments": example},
                "source": source,
            }
        )
    data = {
        "library": "pyrmathblackhole",
        "groups": [{"id": k, "title": v} for k, v in GROUPS.items()],
        "functions": entries,
    }
    (ROOT / "docs/assistant/functions.json").write_text(json.dumps(data) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
