% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_shapiro_delay_s(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, opts)
% delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w))
% Units: mass in solar masses, angles in radians; result in seconds.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 5
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 6, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('orbit_shapiro_delay_s', {mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad}, {'mass_msun', 'eccentricity', 'inclination_rad', 'pericentre_rad', 'eccentric_anomaly_rad'}, '', opts, nargout);
end
