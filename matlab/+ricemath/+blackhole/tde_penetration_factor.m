% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = tde_penetration_factor(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius, opts)
% beta = r_t / r_p
% Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('tde_penetration_factor', {mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius}, {'mass_msun', 'star_mass_msun', 'star_radius_rsun', 'pericentre_radius'}, '', opts, nargout);
end
