% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(mass_msun, density, sound_speed, relative_speed, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('accretion_bondi_hoyle_lyttleton_rate_msun_yr', {mass_msun, density, sound_speed, relative_speed}, {'mass_msun', 'density', 'sound_speed', 'relative_speed'}, '', opts);
end
