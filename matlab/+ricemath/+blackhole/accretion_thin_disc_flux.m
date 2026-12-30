% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_thin_disc_flux(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, opts)
% F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2
% Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_thin_disc_flux', {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg}, {'mass_msun', 'accretion_rate_msun_yr', 'radius_rg', 'inner_radius_rg'}, '', opts, nargout);
end
