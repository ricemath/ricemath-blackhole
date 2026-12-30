% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_disc_viscous_time_yr(mass_msun, radius_rg, viscosity_alpha, aspect_ratio, opts)
% t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3)
% Units: mass in solar masses; radius in G M / c^2; result in Julian years.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_disc_viscous_time_yr', {mass_msun, radius_rg, viscosity_alpha, aspect_ratio}, {'mass_msun', 'radius_rg', 'viscosity_alpha', 'aspect_ratio'}, '', opts, nargout);
end
