% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = binary_stellar_hardening_time_yr_propagate(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'semi_major_axis_pc', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('binary_stellar_hardening_time_yr', {semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate}, {'semi_major_axis_pc', 'stellar_density_msun_pc3', 'velocity_dispersion_km_s', 'hardening_rate'}, '', opts);
end
