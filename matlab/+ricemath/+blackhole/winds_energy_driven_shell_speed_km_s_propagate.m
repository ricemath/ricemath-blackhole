% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = winds_energy_driven_shell_speed_km_s_propagate(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'velocity_dispersion_km_s', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('winds_energy_driven_shell_speed_km_s', {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio}, {'velocity_dispersion_km_s', 'eddington_ratio', 'gas_fraction_ratio'}, '', opts);
end
