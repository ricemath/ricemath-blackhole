% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = gw_strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc, opts)
% h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D)
% Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'chirp_mass_msun', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('gw_strain_amplitude_face_on', {chirp_mass_msun, gw_frequency_hz, distance_mpc}, {'chirp_mass_msun', 'gw_frequency_hz', 'distance_mpc'}, '', opts, nargout);
end
