% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_radial_velocity_km_s_propagate(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 6
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 7, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('orbit_radial_velocity_km_s', {mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad}, {'mass_msun', 'semi_major_axis_au', 'eccentricity', 'inclination_rad', 'pericentre_rad', 'eccentric_anomaly_rad'}, '', opts);
end
