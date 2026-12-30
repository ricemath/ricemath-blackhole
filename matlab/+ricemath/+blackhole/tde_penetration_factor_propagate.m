% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = tde_penetration_factor_propagate(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('tde_penetration_factor', {mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius}, {'mass_msun', 'star_mass_msun', 'star_radius_rsun', 'pericentre_radius'}, '', opts);
end
