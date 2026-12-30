% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_roemer_delay_s(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, opts)
% delay = z / c, z = r sin i sin(w + f)
% Units: a in au, angles in radians; result in seconds.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 5
    ricemath.blackhole.fail_('BadArgument', 'semi_major_axis_au', 'missing argument');
  end
  if nargin < 6, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('orbit_roemer_delay_s', {semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad}, {'semi_major_axis_au', 'eccentricity', 'inclination_rad', 'pericentre_rad', 'eccentric_anomaly_rad'}, '', opts, nargout);
end
