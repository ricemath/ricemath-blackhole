% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = subgrid_capped_bondi_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, boost_factor, opts)
% min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate)
% Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 5
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 6, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('subgrid_capped_bondi_rate_msun_yr', {mass_msun, density, sound_speed, relative_speed, boost_factor}, {'mass_msun', 'density', 'sound_speed', 'relative_speed', 'boost_factor'}, '', opts, nargout);
end
