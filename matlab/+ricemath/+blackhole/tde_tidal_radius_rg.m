% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = tde_tidal_radius_rg(mass_msun, star_mass_msun, star_radius_rsun, opts)
% r_t c^2 / (G M)
% Units: as tidal_radius; result has no unit.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('tde_tidal_radius_rg', {mass_msun, star_mass_msun, star_radius_rsun}, {'mass_msun', 'star_mass_msun', 'star_radius_rsun'}, '', opts, nargout);
end
