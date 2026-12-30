% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, opts)
% north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E)
% Units: a and result in arcseconds, angles in radians.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 6
    ricemath.blackhole.fail_('BadArgument', 'semi_major_axis_arcsec', 'missing argument');
  end
  if nargin < 7, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('orbit_sky_offset_north_arcsec', {semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad}, {'semi_major_axis_arcsec', 'eccentricity', 'inclination_rad', 'node_rad', 'pericentre_rad', 'eccentric_anomaly_rad'}, '', opts, nargout);
end
