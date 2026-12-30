% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = tde_hills_mass_msun(star_mass_msun, star_radius_rsun, opts)
% G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m)
% Units: star mass in solar masses, radius in solar radii; result in solar masses.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'star_mass_msun', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('tde_hills_mass_msun', {star_mass_msun, star_radius_rsun}, {'star_mass_msun', 'star_radius_rsun'}, '', opts, nargout);
end
