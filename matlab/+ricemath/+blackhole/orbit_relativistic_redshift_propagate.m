% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_relativistic_redshift_propagate(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('orbit_relativistic_redshift', {mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad}, {'mass_msun', 'semi_major_axis_au', 'eccentricity', 'eccentric_anomaly_rad'}, '', opts);
end
