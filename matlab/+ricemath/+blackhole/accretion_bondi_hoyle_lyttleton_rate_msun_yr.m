% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_bondi_hoyle_lyttleton_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, opts)
% Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)
% Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_bondi_hoyle_lyttleton_rate_msun_yr', {mass_msun, density, sound_speed, relative_speed}, {'mass_msun', 'density', 'sound_speed', 'relative_speed'}, '', opts, nargout);
end
