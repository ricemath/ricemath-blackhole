% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_eccentric_anomaly_rad(mean_anomaly_rad, eccentricity, opts)
% E - e sin E = m
% Units: radians.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'mean_anomaly_rad', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('orbit_eccentric_anomaly_rad', {mean_anomaly_rad, eccentricity}, {'mean_anomaly_rad', 'eccentricity'}, '', opts, nargout);
end
