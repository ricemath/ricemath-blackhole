% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_eccentric_anomaly_rad_propagate(mean_anomaly_rad, eccentricity, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'mean_anomaly_rad', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('orbit_eccentric_anomaly_rad', {mean_anomaly_rad, eccentricity}, {'mean_anomaly_rad', 'eccentricity'}, '', opts);
end
