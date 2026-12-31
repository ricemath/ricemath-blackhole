- Input numbers for the `_ratio` forms: `ExactNumber` is implemented for `i32`, `u32`, `i64`, `u64`, `Fraction` and the pair `(i64, i64)`; an integer that `f64` cannot hold, or a pair with denominator 0, is refused with an error and not rounded.

- The 13 `_with` functions without `_u` form (`merger_time_yr_with`, `gravitational_radius_with`, the Kerr frequency forms, the remnant forms, `capped_bondi_rate_msun_yr_with`, `density_boost_factor_with`, `fallback_rate_msun_yr_with`) are listed with the reason that the `_u` form of the base function takes the same settings.
