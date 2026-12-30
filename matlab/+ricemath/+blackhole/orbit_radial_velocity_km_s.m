% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_radial_velocity_km_s(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, opts)
% dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2)))
% Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 6
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 7, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('orbit_radial_velocity_km_s', {mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad}, {'mass_msun', 'semi_major_axis_au', 'eccentricity', 'inclination_rad', 'pericentre_rad', 'eccentric_anomaly_rad'}, '', opts, nargout);
end
