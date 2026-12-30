% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_roemer_delay_s_propagate(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 5
    ricemath.blackhole.fail_('BadArgument', 'semi_major_axis_au', 'missing argument');
  end
  if nargin < 6, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('orbit_roemer_delay_s', {semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad}, {'semi_major_axis_au', 'eccentricity', 'inclination_rad', 'pericentre_rad', 'eccentric_anomaly_rad'}, '', opts);
end
