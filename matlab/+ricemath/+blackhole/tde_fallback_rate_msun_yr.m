% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = tde_fallback_rate_msun_yr(time_yr, mass_msun, star_mass_msun, star_radius_rsun, opts)
% h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0
% Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'time_yr', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('tde_fallback_rate_msun_yr', {time_yr, mass_msun, star_mass_msun, star_radius_rsun}, {'time_yr', 'mass_msun', 'star_mass_msun', 'star_radius_rsun'}, '', opts, nargout);
end
