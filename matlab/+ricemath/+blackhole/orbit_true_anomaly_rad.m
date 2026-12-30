% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_true_anomaly_rad(eccentric_anomaly_rad, eccentricity, opts)
% f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2))
% Units: radians.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'eccentric_anomaly_rad', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('orbit_true_anomaly_rad', {eccentric_anomaly_rad, eccentricity}, {'eccentric_anomaly_rad', 'eccentricity'}, '', opts, nargout);
end
