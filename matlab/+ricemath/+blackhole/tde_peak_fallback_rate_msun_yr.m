% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = tde_peak_fallback_rate_msun_yr(mass_msun, star_mass_msun, star_radius_rsun, opts)
% (n - 1) w m / t_fb
% Units: as tidal_radius; result in solar masses for each year.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('tde_peak_fallback_rate_msun_yr', {mass_msun, star_mass_msun, star_radius_rsun}, {'mass_msun', 'star_mass_msun', 'star_radius_rsun'}, '', opts, nargout);
end
