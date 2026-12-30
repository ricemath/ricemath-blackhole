% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_schwarzschild_precession_rad(mass_msun, semi_major_axis_au, eccentricity, opts)
% d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit
% Units: mass in solar masses, a in au; result in radians.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('orbit_schwarzschild_precession_rad', {mass_msun, semi_major_axis_au, eccentricity}, {'mass_msun', 'semi_major_axis_au', 'eccentricity'}, '', opts, nargout);
end
