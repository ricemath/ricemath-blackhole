% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_shapiro_delay_s_propagate(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 5
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 6, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('orbit_shapiro_delay_s', {mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad}, {'mass_msun', 'eccentricity', 'inclination_rad', 'pericentre_rad', 'eccentric_anomaly_rad'}, '', opts);
end
