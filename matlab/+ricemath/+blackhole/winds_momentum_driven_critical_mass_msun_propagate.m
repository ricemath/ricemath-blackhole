% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = winds_momentum_driven_critical_mass_msun_propagate(velocity_dispersion_km_s, gas_fraction, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'velocity_dispersion_km_s', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('winds_momentum_driven_critical_mass_msun', {velocity_dispersion_km_s, gas_fraction}, {'velocity_dispersion_km_s', 'gas_fraction'}, '', opts);
end
