% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = subgrid_capped_bondi_rate_msun_yr_propagate(mass_msun, density, sound_speed, relative_speed, boost_factor, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 5
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 6, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('subgrid_capped_bondi_rate_msun_yr', {mass_msun, density, sound_speed, relative_speed, boost_factor}, {'mass_msun', 'density', 'sound_speed', 'relative_speed', 'boost_factor'}, '', opts);
end
