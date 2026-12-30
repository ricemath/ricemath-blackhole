% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = tde_fallback_rate_msun_yr_propagate(time_yr, mass_msun, star_mass_msun, star_radius_rsun, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'time_yr', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('tde_fallback_rate_msun_yr', {time_yr, mass_msun, star_mass_msun, star_radius_rsun}, {'time_yr', 'mass_msun', 'star_mass_msun', 'star_radius_rsun'}, '', opts);
end
