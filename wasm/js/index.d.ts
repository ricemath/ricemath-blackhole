// Written by tools/gen_js.py from wasm/src/generated.rs. Do not edit.
/** A number with a standard deviation. `stdDev` is 0 when it is missing. */
export interface Measure {
  value: number;
  stdDev?: number;
}
/** A result with its standard deviation. `warning` is null when there is none. */
export interface Uncertain {
  value: number;
  stdDev: number;
  warning: "nearLimit" | "outsideCalibration" | null;
}
/** Options of a call: the settings that the call uses (the default settings when missing). */
export interface CallOptions {
  settings?: Settings;
  /** Correlation matrix of the inputs (n by n, rows); only for calls with a value that has an uncertainty. */
  correlation?: number[][];
}
export type ErrorKind =
  | "NullPointer" | "Internal" | "BadArgument" | "BufferTooSmall" | "OutOfRange" | "NotFinite"
  | "BadStdDev" | "BadCorrelation" | "Unavailable"
  | "UnknownKey" | "UnknownSet" | "BadNumber" | "NegativeStdDev" | "BadSyntax" | "TooDeep"
  | "DuplicateKey" | "DuplicateSection" | "NotSupported";
/** The error of each call. `argument` is the name of the Rust argument, or null when none applies. */
export class BlackholeError extends Error {
  readonly kind: ErrorKind;
  readonly argument: string | null;
  readonly reason: string;
  constructor(kind: ErrorKind, reason: string, argument?: string | null);
}
/** A config error of `Settings`: `line`, `start` and `end` are those of the config text (0 when none). */
export class ConfigError extends BlackholeError {
  readonly line: number;
  readonly start: number;
  readonly end: number;
}
/** Starts the module. The argument is the bytes of the wasm file, a `WebAssembly.Module` or a `Response`
 * (or a promise of one of them). With no argument, loads the bundled wasm file. */
export function init(source?: BufferSource | WebAssembly.Module | Response | Promise<BufferSource | WebAssembly.Module | Response>): Promise<void>;
/** Loads the bundled wasm file, or the bytes/module/response provided by the caller. */
export const load: typeof init;
/** The size of the wasm memory in bytes. */
export function memoryBytes(): number;
/** Settings: a handle in the wasm memory. Call `free()` when done (a collected object frees itself). */
export class Settings {
  constructor();
  static fromYaml(text: string): Settings;
  static fromEnvText(text: string): Settings;
  get(key: string): { value: number; stdDev: number };
  set(key: string, value: number, stdDev?: number): this;
  setFraction(key: string, num: number | bigint, den: number | bigint): this;
  setNamed(key: string, setKey: string): this;
  applyYaml(text: string): number;
  applyEnvText(text: string): number;
  applyEnvVar(name: string, value: string): boolean;
  yaml(): string;
  fingerprint(): bigint;
  validate(): void;
  reset(): this;
  free(): void;
}

export const accretion: {
  bondiAccretionRateMsunYr(mass_msun: number, density: number, sound_speed: number, adiabatic_index: number, options?: CallOptions): number;
  bondiAccretionRateMsunYr(mass_msun: number | Measure, density: number | Measure, sound_speed: number | Measure, adiabatic_index: number | Measure, options?: CallOptions): Uncertain;
  bondiAccretionRateMsunYr(args: { mass_msun: number; density: number; sound_speed: number; adiabatic_index: number }, options?: CallOptions): number;
  bondiAccretionRateMsunYr(args: { mass_msun: number | Measure; density: number | Measure; sound_speed: number | Measure; adiabatic_index: number | Measure }, options?: CallOptions): Uncertain;
  bondiEigenvalue(adiabatic_index: number): number;
  bondiEigenvalue(adiabatic_index: number | Measure): Uncertain;
  bondiEigenvalue(args: { adiabatic_index: number }): number;
  bondiEigenvalue(args: { adiabatic_index: number | Measure }): Uncertain;
  bondiHoyleLyttletonRateMsunYr(mass_msun: number, density: number, sound_speed: number, relative_speed: number, options?: CallOptions): number;
  bondiHoyleLyttletonRateMsunYr(mass_msun: number | Measure, density: number | Measure, sound_speed: number | Measure, relative_speed: number | Measure, options?: CallOptions): Uncertain;
  bondiHoyleLyttletonRateMsunYr(args: { mass_msun: number; density: number; sound_speed: number; relative_speed: number }, options?: CallOptions): number;
  bondiHoyleLyttletonRateMsunYr(args: { mass_msun: number | Measure; density: number | Measure; sound_speed: number | Measure; relative_speed: number | Measure }, options?: CallOptions): Uncertain;
  bondiRadius(mass_msun: number, sound_speed: number, options?: CallOptions): number;
  bondiRadius(mass_msun: number | Measure, sound_speed: number | Measure, options?: CallOptions): Uncertain;
  bondiRadius(args: { mass_msun: number; sound_speed: number }, options?: CallOptions): number;
  bondiRadius(args: { mass_msun: number | Measure; sound_speed: number | Measure }, options?: CallOptions): Uncertain;
  discViscousTimeYr(mass_msun: number, radius_rg: number, viscosity_alpha: number, aspect_ratio: number, options?: CallOptions): number;
  discViscousTimeYr(mass_msun: number | Measure, radius_rg: number | Measure, viscosity_alpha: number | Measure, aspect_ratio: number | Measure, options?: CallOptions): Uncertain;
  discViscousTimeYr(args: { mass_msun: number; radius_rg: number; viscosity_alpha: number; aspect_ratio: number }, options?: CallOptions): number;
  discViscousTimeYr(args: { mass_msun: number | Measure; radius_rg: number | Measure; viscosity_alpha: number | Measure; aspect_ratio: number | Measure }, options?: CallOptions): Uncertain;
  eddingtonAccretionRateMsunYr(mass_msun: number, options?: CallOptions): number;
  eddingtonAccretionRateMsunYr(mass_msun: number | Measure, options?: CallOptions): Uncertain;
  eddingtonAccretionRateMsunYr(args: { mass_msun: number }, options?: CallOptions): number;
  eddingtonAccretionRateMsunYr(args: { mass_msun: number | Measure }, options?: CallOptions): Uncertain;
  eddingtonLuminosityErgS(mass_msun: number, options?: CallOptions): number;
  eddingtonLuminosityErgS(mass_msun: number | Measure, options?: CallOptions): Uncertain;
  eddingtonLuminosityErgS(args: { mass_msun: number }, options?: CallOptions): number;
  eddingtonLuminosityErgS(args: { mass_msun: number | Measure }, options?: CallOptions): Uncertain;
  thinDiscFlux(mass_msun: number, accretion_rate_msun_yr: number, radius_rg: number, inner_radius_rg: number, options?: CallOptions): number;
  thinDiscFlux(mass_msun: number | Measure, accretion_rate_msun_yr: number | Measure, radius_rg: number | Measure, inner_radius_rg: number | Measure, options?: CallOptions): Uncertain;
  thinDiscFlux(args: { mass_msun: number; accretion_rate_msun_yr: number; radius_rg: number; inner_radius_rg: number }, options?: CallOptions): number;
  thinDiscFlux(args: { mass_msun: number | Measure; accretion_rate_msun_yr: number | Measure; radius_rg: number | Measure; inner_radius_rg: number | Measure }, options?: CallOptions): Uncertain;
  thinDiscTemperature(mass_msun: number, accretion_rate_msun_yr: number, radius_rg: number, inner_radius_rg: number, options?: CallOptions): number;
  thinDiscTemperature(mass_msun: number | Measure, accretion_rate_msun_yr: number | Measure, radius_rg: number | Measure, inner_radius_rg: number | Measure, options?: CallOptions): Uncertain;
  thinDiscTemperature(args: { mass_msun: number; accretion_rate_msun_yr: number; radius_rg: number; inner_radius_rg: number }, options?: CallOptions): number;
  thinDiscTemperature(args: { mass_msun: number | Measure; accretion_rate_msun_yr: number | Measure; radius_rg: number | Measure; inner_radius_rg: number | Measure }, options?: CallOptions): Uncertain;
  toomreQGas(sound_speed: number, epicyclic_frequency: number, surface_density: number, options?: CallOptions): number;
  toomreQGas(sound_speed: number | Measure, epicyclic_frequency: number | Measure, surface_density: number | Measure, options?: CallOptions): Uncertain;
  toomreQGas(args: { sound_speed: number; epicyclic_frequency: number; surface_density: number }, options?: CallOptions): number;
  toomreQGas(args: { sound_speed: number | Measure; epicyclic_frequency: number | Measure; surface_density: number | Measure }, options?: CallOptions): Uncertain;
};
export const binary: {
  chirpMassMsun(mass1_msun: number, mass2_msun: number): number;
  chirpMassMsun(mass1_msun: number | Measure, mass2_msun: number | Measure): Uncertain;
  chirpMassMsun(args: { mass1_msun: number; mass2_msun: number }): number;
  chirpMassMsun(args: { mass1_msun: number | Measure; mass2_msun: number | Measure }): Uncertain;
  eccentricityEnhancement(eccentricity: number): number;
  eccentricityEnhancement(eccentricity: number | Measure): Uncertain;
  eccentricityEnhancement(args: { eccentricity: number }): number;
  eccentricityEnhancement(args: { eccentricity: number | Measure }): Uncertain;
  mergerTimeYr(mass1_msun: number, mass2_msun: number, semi_major_axis_pc: number, eccentricity: number, options?: CallOptions): number;
  mergerTimeYr(mass1_msun: number | Measure, mass2_msun: number | Measure, semi_major_axis_pc: number | Measure, eccentricity: number | Measure, options?: CallOptions): Uncertain;
  mergerTimeYr(args: { mass1_msun: number; mass2_msun: number; semi_major_axis_pc: number; eccentricity: number }, options?: CallOptions): number;
  mergerTimeYr(args: { mass1_msun: number | Measure; mass2_msun: number | Measure; semi_major_axis_pc: number | Measure; eccentricity: number | Measure }, options?: CallOptions): Uncertain;
  stellarHardeningTimeYr(semi_major_axis_pc: number, stellar_density_msun_pc3: number, velocity_dispersion_km_s: number, hardening_rate: number, options?: CallOptions): number;
  stellarHardeningTimeYr(semi_major_axis_pc: number | Measure, stellar_density_msun_pc3: number | Measure, velocity_dispersion_km_s: number | Measure, hardening_rate: number | Measure, options?: CallOptions): Uncertain;
  stellarHardeningTimeYr(args: { semi_major_axis_pc: number; stellar_density_msun_pc3: number; velocity_dispersion_km_s: number; hardening_rate: number }, options?: CallOptions): number;
  stellarHardeningTimeYr(args: { semi_major_axis_pc: number | Measure; stellar_density_msun_pc3: number | Measure; velocity_dispersion_km_s: number | Measure; hardening_rate: number | Measure }, options?: CallOptions): Uncertain;
};
export const gw: {
  backgroundCharacteristicStrain(frequency_hz: number, amplitude: number, reference_frequency_hz: number, spectral_exponent: number): number;
  backgroundCharacteristicStrain(frequency_hz: number | Measure, amplitude: number | Measure, reference_frequency_hz: number | Measure, spectral_exponent: number | Measure): Uncertain;
  backgroundCharacteristicStrain(args: { frequency_hz: number; amplitude: number; reference_frequency_hz: number; spectral_exponent: number }): number;
  backgroundCharacteristicStrain(args: { frequency_hz: number | Measure; amplitude: number | Measure; reference_frequency_hz: number | Measure; spectral_exponent: number | Measure }): Uncertain;
  gwFrequencyHz(orbital_period_yr: number, redshift: number, options?: CallOptions): number;
  gwFrequencyHz(orbital_period_yr: number | Measure, redshift: number | Measure, options?: CallOptions): Uncertain;
  gwFrequencyHz(args: { orbital_period_yr: number; redshift: number }, options?: CallOptions): number;
  gwFrequencyHz(args: { orbital_period_yr: number | Measure; redshift: number | Measure }, options?: CallOptions): Uncertain;
  hellingsDowns(separation_rad: number): number;
  hellingsDowns(separation_rad: number | Measure): Uncertain;
  hellingsDowns(args: { separation_rad: number }): number;
  hellingsDowns(args: { separation_rad: number | Measure }): Uncertain;
  strainAmplitudeFaceOn(chirp_mass_msun: number, gw_frequency_hz: number, distance_mpc: number, options?: CallOptions): number;
  strainAmplitudeFaceOn(chirp_mass_msun: number | Measure, gw_frequency_hz: number | Measure, distance_mpc: number | Measure, options?: CallOptions): Uncertain;
  strainAmplitudeFaceOn(args: { chirp_mass_msun: number; gw_frequency_hz: number; distance_mpc: number }, options?: CallOptions): number;
  strainAmplitudeFaceOn(args: { chirp_mass_msun: number | Measure; gw_frequency_hz: number | Measure; distance_mpc: number | Measure }, options?: CallOptions): Uncertain;
};
export const kerr: {
  gravitationalRadius(mass_msun: number, options?: CallOptions): number;
  gravitationalRadius(mass_msun: number | Measure, options?: CallOptions): Uncertain;
  gravitationalRadius(args: { mass_msun: number }, options?: CallOptions): number;
  gravitationalRadius(args: { mass_msun: number | Measure }, options?: CallOptions): Uncertain;
  horizonRadiusRg(spin: number): number;
  horizonRadiusRg(spin: number | Measure): Uncertain;
  horizonRadiusRg(args: { spin: number }): number;
  horizonRadiusRg(args: { spin: number | Measure }): Uncertain;
  iscoEfficiency(spin: number): number;
  iscoEfficiency(spin: number | Measure): Uncertain;
  iscoEfficiency(args: { spin: number }): number;
  iscoEfficiency(args: { spin: number | Measure }): Uncertain;
  iscoRadiusRg(spin: number): number;
  iscoRadiusRg(spin: number | Measure): Uncertain;
  iscoRadiusRg(args: { spin: number }): number;
  iscoRadiusRg(args: { spin: number | Measure }): Uncertain;
  orbitSpecificEnergy(spin: number, radius_rg: number): number;
  orbitSpecificEnergy(spin: number | Measure, radius_rg: number | Measure): Uncertain;
  orbitSpecificEnergy(args: { spin: number; radius_rg: number }): number;
  orbitSpecificEnergy(args: { spin: number | Measure; radius_rg: number | Measure }): Uncertain;
  orbitalFrequencyHz(mass_msun: number, spin: number, radius_rg: number, options?: CallOptions): number;
  orbitalFrequencyHz(mass_msun: number | Measure, spin: number | Measure, radius_rg: number | Measure, options?: CallOptions): Uncertain;
  orbitalFrequencyHz(args: { mass_msun: number; spin: number; radius_rg: number }, options?: CallOptions): number;
  orbitalFrequencyHz(args: { mass_msun: number | Measure; spin: number | Measure; radius_rg: number | Measure }, options?: CallOptions): Uncertain;
  photonOrbitRadiusRg(spin: number): number;
  photonOrbitRadiusRg(spin: number | Measure): Uncertain;
  photonOrbitRadiusRg(args: { spin: number }): number;
  photonOrbitRadiusRg(args: { spin: number | Measure }): Uncertain;
  radialEpicyclicFrequencyHz(mass_msun: number, spin: number, radius_rg: number, options?: CallOptions): number;
  radialEpicyclicFrequencyHz(mass_msun: number | Measure, spin: number | Measure, radius_rg: number | Measure, options?: CallOptions): Uncertain;
  radialEpicyclicFrequencyHz(args: { mass_msun: number; spin: number; radius_rg: number }, options?: CallOptions): number;
  radialEpicyclicFrequencyHz(args: { mass_msun: number | Measure; spin: number | Measure; radius_rg: number | Measure }, options?: CallOptions): Uncertain;
  spinFromIscoEfficiency(efficiency: number): number;
  spinFromIscoEfficiency(efficiency: number | Measure): Uncertain;
  spinFromIscoEfficiency(args: { efficiency: number }): number;
  spinFromIscoEfficiency(args: { efficiency: number | Measure }): Uncertain;
  verticalEpicyclicFrequencyHz(mass_msun: number, spin: number, radius_rg: number, options?: CallOptions): number;
  verticalEpicyclicFrequencyHz(mass_msun: number | Measure, spin: number | Measure, radius_rg: number | Measure, options?: CallOptions): Uncertain;
  verticalEpicyclicFrequencyHz(args: { mass_msun: number; spin: number; radius_rg: number }, options?: CallOptions): number;
  verticalEpicyclicFrequencyHz(args: { mass_msun: number | Measure; spin: number | Measure; radius_rg: number | Measure }, options?: CallOptions): Uncertain;
};
export const orbit: {
  eccentricAnomalyRad(mean_anomaly_rad: number, eccentricity: number): number;
  eccentricAnomalyRad(mean_anomaly_rad: number | Measure, eccentricity: number | Measure): Uncertain;
  eccentricAnomalyRad(args: { mean_anomaly_rad: number; eccentricity: number }): number;
  eccentricAnomalyRad(args: { mean_anomaly_rad: number | Measure; eccentricity: number | Measure }): Uncertain;
  orbitalPeriodYr(mass_msun: number, semi_major_axis_au: number, options?: CallOptions): number;
  orbitalPeriodYr(mass_msun: number | Measure, semi_major_axis_au: number | Measure, options?: CallOptions): Uncertain;
  orbitalPeriodYr(args: { mass_msun: number; semi_major_axis_au: number }, options?: CallOptions): number;
  orbitalPeriodYr(args: { mass_msun: number | Measure; semi_major_axis_au: number | Measure }, options?: CallOptions): Uncertain;
  radialVelocityKmS(mass_msun: number, semi_major_axis_au: number, eccentricity: number, inclination_rad: number, pericentre_rad: number, eccentric_anomaly_rad: number, options?: CallOptions): number;
  radialVelocityKmS(mass_msun: number | Measure, semi_major_axis_au: number | Measure, eccentricity: number | Measure, inclination_rad: number | Measure, pericentre_rad: number | Measure, eccentric_anomaly_rad: number | Measure, options?: CallOptions): Uncertain;
  radialVelocityKmS(args: { mass_msun: number; semi_major_axis_au: number; eccentricity: number; inclination_rad: number; pericentre_rad: number; eccentric_anomaly_rad: number }, options?: CallOptions): number;
  radialVelocityKmS(args: { mass_msun: number | Measure; semi_major_axis_au: number | Measure; eccentricity: number | Measure; inclination_rad: number | Measure; pericentre_rad: number | Measure; eccentric_anomaly_rad: number | Measure }, options?: CallOptions): Uncertain;
  relativisticRedshift(mass_msun: number, semi_major_axis_au: number, eccentricity: number, eccentric_anomaly_rad: number, options?: CallOptions): number;
  relativisticRedshift(mass_msun: number | Measure, semi_major_axis_au: number | Measure, eccentricity: number | Measure, eccentric_anomaly_rad: number | Measure, options?: CallOptions): Uncertain;
  relativisticRedshift(args: { mass_msun: number; semi_major_axis_au: number; eccentricity: number; eccentric_anomaly_rad: number }, options?: CallOptions): number;
  relativisticRedshift(args: { mass_msun: number | Measure; semi_major_axis_au: number | Measure; eccentricity: number | Measure; eccentric_anomaly_rad: number | Measure }, options?: CallOptions): Uncertain;
  roemerDelayS(semi_major_axis_au: number, eccentricity: number, inclination_rad: number, pericentre_rad: number, eccentric_anomaly_rad: number, options?: CallOptions): number;
  roemerDelayS(semi_major_axis_au: number | Measure, eccentricity: number | Measure, inclination_rad: number | Measure, pericentre_rad: number | Measure, eccentric_anomaly_rad: number | Measure, options?: CallOptions): Uncertain;
  roemerDelayS(args: { semi_major_axis_au: number; eccentricity: number; inclination_rad: number; pericentre_rad: number; eccentric_anomaly_rad: number }, options?: CallOptions): number;
  roemerDelayS(args: { semi_major_axis_au: number | Measure; eccentricity: number | Measure; inclination_rad: number | Measure; pericentre_rad: number | Measure; eccentric_anomaly_rad: number | Measure }, options?: CallOptions): Uncertain;
  schwarzschildPrecessionRad(mass_msun: number, semi_major_axis_au: number, eccentricity: number, options?: CallOptions): number;
  schwarzschildPrecessionRad(mass_msun: number | Measure, semi_major_axis_au: number | Measure, eccentricity: number | Measure, options?: CallOptions): Uncertain;
  schwarzschildPrecessionRad(args: { mass_msun: number; semi_major_axis_au: number; eccentricity: number }, options?: CallOptions): number;
  schwarzschildPrecessionRad(args: { mass_msun: number | Measure; semi_major_axis_au: number | Measure; eccentricity: number | Measure }, options?: CallOptions): Uncertain;
  shapiroDelayS(mass_msun: number, eccentricity: number, inclination_rad: number, pericentre_rad: number, eccentric_anomaly_rad: number, options?: CallOptions): number;
  shapiroDelayS(mass_msun: number | Measure, eccentricity: number | Measure, inclination_rad: number | Measure, pericentre_rad: number | Measure, eccentric_anomaly_rad: number | Measure, options?: CallOptions): Uncertain;
  shapiroDelayS(args: { mass_msun: number; eccentricity: number; inclination_rad: number; pericentre_rad: number; eccentric_anomaly_rad: number }, options?: CallOptions): number;
  shapiroDelayS(args: { mass_msun: number | Measure; eccentricity: number | Measure; inclination_rad: number | Measure; pericentre_rad: number | Measure; eccentric_anomaly_rad: number | Measure }, options?: CallOptions): Uncertain;
  skyOffsetEastArcsec(semi_major_axis_arcsec: number, eccentricity: number, inclination_rad: number, node_rad: number, pericentre_rad: number, eccentric_anomaly_rad: number): number;
  skyOffsetEastArcsec(semi_major_axis_arcsec: number | Measure, eccentricity: number | Measure, inclination_rad: number | Measure, node_rad: number | Measure, pericentre_rad: number | Measure, eccentric_anomaly_rad: number | Measure): Uncertain;
  skyOffsetEastArcsec(args: { semi_major_axis_arcsec: number; eccentricity: number; inclination_rad: number; node_rad: number; pericentre_rad: number; eccentric_anomaly_rad: number }): number;
  skyOffsetEastArcsec(args: { semi_major_axis_arcsec: number | Measure; eccentricity: number | Measure; inclination_rad: number | Measure; node_rad: number | Measure; pericentre_rad: number | Measure; eccentric_anomaly_rad: number | Measure }): Uncertain;
  skyOffsetNorthArcsec(semi_major_axis_arcsec: number, eccentricity: number, inclination_rad: number, node_rad: number, pericentre_rad: number, eccentric_anomaly_rad: number): number;
  skyOffsetNorthArcsec(semi_major_axis_arcsec: number | Measure, eccentricity: number | Measure, inclination_rad: number | Measure, node_rad: number | Measure, pericentre_rad: number | Measure, eccentric_anomaly_rad: number | Measure): Uncertain;
  skyOffsetNorthArcsec(args: { semi_major_axis_arcsec: number; eccentricity: number; inclination_rad: number; node_rad: number; pericentre_rad: number; eccentric_anomaly_rad: number }): number;
  skyOffsetNorthArcsec(args: { semi_major_axis_arcsec: number | Measure; eccentricity: number | Measure; inclination_rad: number | Measure; node_rad: number | Measure; pericentre_rad: number | Measure; eccentric_anomaly_rad: number | Measure }): Uncertain;
  trueAnomalyRad(eccentric_anomaly_rad: number, eccentricity: number): number;
  trueAnomalyRad(eccentric_anomaly_rad: number | Measure, eccentricity: number | Measure): Uncertain;
  trueAnomalyRad(args: { eccentric_anomaly_rad: number; eccentricity: number }): number;
  trueAnomalyRad(args: { eccentric_anomaly_rad: number | Measure; eccentricity: number | Measure }): Uncertain;
};
export const remnant: {
  finalMassFraction(mass_ratio: number, spin1_parallel: number, spin2_parallel: number, options?: CallOptions): number;
  finalMassFraction(mass_ratio: number | Measure, spin1_parallel: number | Measure, spin2_parallel: number | Measure, options?: CallOptions): Uncertain;
  finalMassFraction(args: { mass_ratio: number; spin1_parallel: number; spin2_parallel: number }, options?: CallOptions): number;
  finalMassFraction(args: { mass_ratio: number | Measure; spin1_parallel: number | Measure; spin2_parallel: number | Measure }, options?: CallOptions): Uncertain;
  finalSpin(mass_ratio: number, spin1: number, spin2: number, tilt1_rad: number, tilt2_rad: number, delta_phi_rad: number, options?: CallOptions): number;
  finalSpin(mass_ratio: number | Measure, spin1: number | Measure, spin2: number | Measure, tilt1_rad: number | Measure, tilt2_rad: number | Measure, delta_phi_rad: number | Measure, options?: CallOptions): Uncertain;
  finalSpin(args: { mass_ratio: number; spin1: number; spin2: number; tilt1_rad: number; tilt2_rad: number; delta_phi_rad: number }, options?: CallOptions): number;
  finalSpin(args: { mass_ratio: number | Measure; spin1: number | Measure; spin2: number | Measure; tilt1_rad: number | Measure; tilt2_rad: number | Measure; delta_phi_rad: number | Measure }, options?: CallOptions): Uncertain;
  finalSpinAligned(mass_ratio: number, spin1_parallel: number, spin2_parallel: number, options?: CallOptions): number;
  finalSpinAligned(mass_ratio: number | Measure, spin1_parallel: number | Measure, spin2_parallel: number | Measure, options?: CallOptions): Uncertain;
  finalSpinAligned(args: { mass_ratio: number; spin1_parallel: number; spin2_parallel: number }, options?: CallOptions): number;
  finalSpinAligned(args: { mass_ratio: number | Measure; spin1_parallel: number | Measure; spin2_parallel: number | Measure }, options?: CallOptions): Uncertain;
  qnmFrequencyHz(mode: string, mass_final_msun: number, spin_final: number, options?: CallOptions): number;
  qnmFrequencyHz(args: { mode: string; mass_final_msun: number; spin_final: number }, options?: CallOptions): number;
  qnmQualityFactor(mode: string, spin_final: number): number;
  qnmQualityFactor(args: { mode: string; spin_final: number }): number;
  recoilSpeedKmS(mass_ratio: number, spin1: number, spin2: number, tilt1_rad: number, tilt2_rad: number, delta_phi_rad: number, phase_rad: number, options?: CallOptions): number;
  recoilSpeedKmS(mass_ratio: number | Measure, spin1: number | Measure, spin2: number | Measure, tilt1_rad: number | Measure, tilt2_rad: number | Measure, delta_phi_rad: number | Measure, phase_rad: number | Measure, options?: CallOptions): Uncertain;
  recoilSpeedKmS(args: { mass_ratio: number; spin1: number; spin2: number; tilt1_rad: number; tilt2_rad: number; delta_phi_rad: number; phase_rad: number }, options?: CallOptions): number;
  recoilSpeedKmS(args: { mass_ratio: number | Measure; spin1: number | Measure; spin2: number | Measure; tilt1_rad: number | Measure; tilt2_rad: number | Measure; delta_phi_rad: number | Measure; phase_rad: number | Measure }, options?: CallOptions): Uncertain;
};
export const subgrid: {
  blackHoleGrowthRateMsunYr(accretion_rate_msun_yr: number, options?: CallOptions): number;
  blackHoleGrowthRateMsunYr(accretion_rate_msun_yr: number | Measure, options?: CallOptions): Uncertain;
  blackHoleGrowthRateMsunYr(args: { accretion_rate_msun_yr: number }, options?: CallOptions): number;
  blackHoleGrowthRateMsunYr(args: { accretion_rate_msun_yr: number | Measure }, options?: CallOptions): Uncertain;
  cappedBondiRateMsunYr(mass_msun: number, density: number, sound_speed: number, relative_speed: number, boost_factor: number, options?: CallOptions): number;
  cappedBondiRateMsunYr(mass_msun: number | Measure, density: number | Measure, sound_speed: number | Measure, relative_speed: number | Measure, boost_factor: number | Measure, options?: CallOptions): Uncertain;
  cappedBondiRateMsunYr(args: { mass_msun: number; density: number; sound_speed: number; relative_speed: number; boost_factor: number }, options?: CallOptions): number;
  cappedBondiRateMsunYr(args: { mass_msun: number | Measure; density: number | Measure; sound_speed: number | Measure; relative_speed: number | Measure; boost_factor: number | Measure }, options?: CallOptions): Uncertain;
  densityBoostFactor(hydrogen_density_cm3: number, options?: CallOptions): number;
  densityBoostFactor(hydrogen_density_cm3: number | Measure, options?: CallOptions): Uncertain;
  densityBoostFactor(args: { hydrogen_density_cm3: number }, options?: CallOptions): number;
  densityBoostFactor(args: { hydrogen_density_cm3: number | Measure }, options?: CallOptions): Uncertain;
  rotationLimitedAccretionFactor(sound_speed: number, rotation_speed: number, viscosity_parameter: number): number;
  rotationLimitedAccretionFactor(sound_speed: number | Measure, rotation_speed: number | Measure, viscosity_parameter: number | Measure): Uncertain;
  rotationLimitedAccretionFactor(args: { sound_speed: number; rotation_speed: number; viscosity_parameter: number }): number;
  rotationLimitedAccretionFactor(args: { sound_speed: number | Measure; rotation_speed: number | Measure; viscosity_parameter: number | Measure }): Uncertain;
  thermalFeedbackPowerErgS(accretion_rate_msun_yr: number, options?: CallOptions): number;
  thermalFeedbackPowerErgS(accretion_rate_msun_yr: number | Measure, options?: CallOptions): Uncertain;
  thermalFeedbackPowerErgS(args: { accretion_rate_msun_yr: number }, options?: CallOptions): number;
  thermalFeedbackPowerErgS(args: { accretion_rate_msun_yr: number | Measure }, options?: CallOptions): Uncertain;
};
export const tde: {
  debrisEnergySpread(mass_msun: number, star_mass_msun: number, star_radius_rsun: number, options?: CallOptions): number;
  debrisEnergySpread(mass_msun: number | Measure, star_mass_msun: number | Measure, star_radius_rsun: number | Measure, options?: CallOptions): Uncertain;
  debrisEnergySpread(args: { mass_msun: number; star_mass_msun: number; star_radius_rsun: number }, options?: CallOptions): number;
  debrisEnergySpread(args: { mass_msun: number | Measure; star_mass_msun: number | Measure; star_radius_rsun: number | Measure }, options?: CallOptions): Uncertain;
  fallbackRateMsunYr(time_yr: number, mass_msun: number, star_mass_msun: number, star_radius_rsun: number, options?: CallOptions): number;
  fallbackRateMsunYr(time_yr: number | Measure, mass_msun: number | Measure, star_mass_msun: number | Measure, star_radius_rsun: number | Measure, options?: CallOptions): Uncertain;
  fallbackRateMsunYr(args: { time_yr: number; mass_msun: number; star_mass_msun: number; star_radius_rsun: number }, options?: CallOptions): number;
  fallbackRateMsunYr(args: { time_yr: number | Measure; mass_msun: number | Measure; star_mass_msun: number | Measure; star_radius_rsun: number | Measure }, options?: CallOptions): Uncertain;
  fallbackTimeYr(mass_msun: number, star_mass_msun: number, star_radius_rsun: number, options?: CallOptions): number;
  fallbackTimeYr(mass_msun: number | Measure, star_mass_msun: number | Measure, star_radius_rsun: number | Measure, options?: CallOptions): Uncertain;
  fallbackTimeYr(args: { mass_msun: number; star_mass_msun: number; star_radius_rsun: number }, options?: CallOptions): number;
  fallbackTimeYr(args: { mass_msun: number | Measure; star_mass_msun: number | Measure; star_radius_rsun: number | Measure }, options?: CallOptions): Uncertain;
  hillsMassMsun(star_mass_msun: number, star_radius_rsun: number, options?: CallOptions): number;
  hillsMassMsun(star_mass_msun: number | Measure, star_radius_rsun: number | Measure, options?: CallOptions): Uncertain;
  hillsMassMsun(args: { star_mass_msun: number; star_radius_rsun: number }, options?: CallOptions): number;
  hillsMassMsun(args: { star_mass_msun: number | Measure; star_radius_rsun: number | Measure }, options?: CallOptions): Uncertain;
  peakFallbackEddingtonRatio(mass_msun: number, star_mass_msun: number, star_radius_rsun: number, options?: CallOptions): number;
  peakFallbackEddingtonRatio(mass_msun: number | Measure, star_mass_msun: number | Measure, star_radius_rsun: number | Measure, options?: CallOptions): Uncertain;
  peakFallbackEddingtonRatio(args: { mass_msun: number; star_mass_msun: number; star_radius_rsun: number }, options?: CallOptions): number;
  peakFallbackEddingtonRatio(args: { mass_msun: number | Measure; star_mass_msun: number | Measure; star_radius_rsun: number | Measure }, options?: CallOptions): Uncertain;
  peakFallbackRateMsunYr(mass_msun: number, star_mass_msun: number, star_radius_rsun: number, options?: CallOptions): number;
  peakFallbackRateMsunYr(mass_msun: number | Measure, star_mass_msun: number | Measure, star_radius_rsun: number | Measure, options?: CallOptions): Uncertain;
  peakFallbackRateMsunYr(args: { mass_msun: number; star_mass_msun: number; star_radius_rsun: number }, options?: CallOptions): number;
  peakFallbackRateMsunYr(args: { mass_msun: number | Measure; star_mass_msun: number | Measure; star_radius_rsun: number | Measure }, options?: CallOptions): Uncertain;
  penetrationFactor(mass_msun: number, star_mass_msun: number, star_radius_rsun: number, pericentre_radius: number, options?: CallOptions): number;
  penetrationFactor(mass_msun: number | Measure, star_mass_msun: number | Measure, star_radius_rsun: number | Measure, pericentre_radius: number | Measure, options?: CallOptions): Uncertain;
  penetrationFactor(args: { mass_msun: number; star_mass_msun: number; star_radius_rsun: number; pericentre_radius: number }, options?: CallOptions): number;
  penetrationFactor(args: { mass_msun: number | Measure; star_mass_msun: number | Measure; star_radius_rsun: number | Measure; pericentre_radius: number | Measure }, options?: CallOptions): Uncertain;
  superEddingtonEndTimeYr(mass_msun: number, star_mass_msun: number, star_radius_rsun: number, options?: CallOptions): number;
  superEddingtonEndTimeYr(mass_msun: number | Measure, star_mass_msun: number | Measure, star_radius_rsun: number | Measure, options?: CallOptions): Uncertain;
  superEddingtonEndTimeYr(args: { mass_msun: number; star_mass_msun: number; star_radius_rsun: number }, options?: CallOptions): number;
  superEddingtonEndTimeYr(args: { mass_msun: number | Measure; star_mass_msun: number | Measure; star_radius_rsun: number | Measure }, options?: CallOptions): Uncertain;
  tidalRadius(mass_msun: number, star_mass_msun: number, star_radius_rsun: number, options?: CallOptions): number;
  tidalRadius(mass_msun: number | Measure, star_mass_msun: number | Measure, star_radius_rsun: number | Measure, options?: CallOptions): Uncertain;
  tidalRadius(args: { mass_msun: number; star_mass_msun: number; star_radius_rsun: number }, options?: CallOptions): number;
  tidalRadius(args: { mass_msun: number | Measure; star_mass_msun: number | Measure; star_radius_rsun: number | Measure }, options?: CallOptions): Uncertain;
  tidalRadiusRg(mass_msun: number, star_mass_msun: number, star_radius_rsun: number, options?: CallOptions): number;
  tidalRadiusRg(mass_msun: number | Measure, star_mass_msun: number | Measure, star_radius_rsun: number | Measure, options?: CallOptions): Uncertain;
  tidalRadiusRg(args: { mass_msun: number; star_mass_msun: number; star_radius_rsun: number }, options?: CallOptions): number;
  tidalRadiusRg(args: { mass_msun: number | Measure; star_mass_msun: number | Measure; star_radius_rsun: number | Measure }, options?: CallOptions): Uncertain;
};
export const winds: {
  energyDrivenOutflowSpeedKmS(velocity_dispersion_km_s: number, eddington_ratio: number, gas_fraction_ratio: number, adiabatic_index: number, options?: CallOptions): number;
  energyDrivenOutflowSpeedKmS(velocity_dispersion_km_s: number | Measure, eddington_ratio: number | Measure, gas_fraction_ratio: number | Measure, adiabatic_index: number | Measure, options?: CallOptions): Uncertain;
  energyDrivenOutflowSpeedKmS(args: { velocity_dispersion_km_s: number; eddington_ratio: number; gas_fraction_ratio: number; adiabatic_index: number }, options?: CallOptions): number;
  energyDrivenOutflowSpeedKmS(args: { velocity_dispersion_km_s: number | Measure; eddington_ratio: number | Measure; gas_fraction_ratio: number | Measure; adiabatic_index: number | Measure }, options?: CallOptions): Uncertain;
  energyDrivenShellSpeedKmS(velocity_dispersion_km_s: number, eddington_ratio: number, gas_fraction_ratio: number, options?: CallOptions): number;
  energyDrivenShellSpeedKmS(velocity_dispersion_km_s: number | Measure, eddington_ratio: number | Measure, gas_fraction_ratio: number | Measure, options?: CallOptions): Uncertain;
  energyDrivenShellSpeedKmS(args: { velocity_dispersion_km_s: number; eddington_ratio: number; gas_fraction_ratio: number }, options?: CallOptions): number;
  energyDrivenShellSpeedKmS(args: { velocity_dispersion_km_s: number | Measure; eddington_ratio: number | Measure; gas_fraction_ratio: number | Measure }, options?: CallOptions): Uncertain;
  momentumDrivenCriticalMassMsun(velocity_dispersion_km_s: number, gas_fraction: number, options?: CallOptions): number;
  momentumDrivenCriticalMassMsun(velocity_dispersion_km_s: number | Measure, gas_fraction: number | Measure, options?: CallOptions): Uncertain;
  momentumDrivenCriticalMassMsun(args: { velocity_dispersion_km_s: number; gas_fraction: number }, options?: CallOptions): number;
  momentumDrivenCriticalMassMsun(args: { velocity_dispersion_km_s: number | Measure; gas_fraction: number | Measure }, options?: CallOptions): Uncertain;
};
