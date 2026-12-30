% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_thin_disc_temperature_propagate(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('accretion_thin_disc_temperature', {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg}, {'mass_msun', 'accretion_rate_msun_yr', 'radius_rg', 'inner_radius_rg'}, '', opts);
end
