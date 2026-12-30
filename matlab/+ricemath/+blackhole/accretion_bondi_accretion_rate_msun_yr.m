% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_bondi_accretion_rate_msun_yr(mass_msun, density, sound_speed, adiabatic_index, opts)
% Mdot = 4 pi lambda (G M)^2 rho / c_s^3
% Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_bondi_accretion_rate_msun_yr', {mass_msun, density, sound_speed, adiabatic_index}, {'mass_msun', 'density', 'sound_speed', 'adiabatic_index'}, '', opts, nargout);
end
