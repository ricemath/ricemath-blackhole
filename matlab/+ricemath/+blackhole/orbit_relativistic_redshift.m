% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_relativistic_redshift(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad, opts)
% z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a))
% Units: mass in solar masses, a in au; result has no dimension.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('orbit_relativistic_redshift', {mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad}, {'mass_msun', 'semi_major_axis_au', 'eccentricity', 'eccentric_anomaly_rad'}, '', opts, nargout);
end
