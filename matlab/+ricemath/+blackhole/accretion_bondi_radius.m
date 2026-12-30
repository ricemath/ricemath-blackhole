% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_bondi_radius(mass_msun, sound_speed, opts)
% R_B = f G M / c_s^2
% Units: mass in solar masses; sound speed in m/s; result in metres.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_bondi_radius', {mass_msun, sound_speed}, {'mass_msun', 'sound_speed'}, '', opts, nargout);
end
