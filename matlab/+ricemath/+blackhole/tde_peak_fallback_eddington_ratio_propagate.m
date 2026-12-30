% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = tde_peak_fallback_eddington_ratio_propagate(mass_msun, star_mass_msun, star_radius_rsun, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('tde_peak_fallback_eddington_ratio', {mass_msun, star_mass_msun, star_radius_rsun}, {'mass_msun', 'star_mass_msun', 'star_radius_rsun'}, '', opts);
end
