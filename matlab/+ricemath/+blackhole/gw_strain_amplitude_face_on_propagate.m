% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = gw_strain_amplitude_face_on_propagate(chirp_mass_msun, gw_frequency_hz, distance_mpc, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'chirp_mass_msun', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('gw_strain_amplitude_face_on', {chirp_mass_msun, gw_frequency_hz, distance_mpc}, {'chirp_mass_msun', 'gw_frequency_hz', 'distance_mpc'}, '', opts);
end
