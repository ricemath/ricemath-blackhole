% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_true_anomaly_rad_propagate(eccentric_anomaly_rad, eccentricity, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'eccentric_anomaly_rad', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('orbit_true_anomaly_rad', {eccentric_anomaly_rad, eccentricity}, {'eccentric_anomaly_rad', 'eccentricity'}, '', opts);
end
