% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = tde_hills_mass_msun_propagate(star_mass_msun, star_radius_rsun, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'star_mass_msun', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('tde_hills_mass_msun', {star_mass_msun, star_radius_rsun}, {'star_mass_msun', 'star_radius_rsun'}, '', opts);
end
