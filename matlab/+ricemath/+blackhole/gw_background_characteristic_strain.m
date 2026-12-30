% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = gw_background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent, opts)
% h_c = A (f / f_ref)^alpha
% Units: frequencies in hertz; amplitude and result have no unit.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'frequency_hz', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('gw_background_characteristic_strain', {frequency_hz, amplitude, reference_frequency_hz, spectral_exponent}, {'frequency_hz', 'amplitude', 'reference_frequency_hz', 'spectral_exponent'}, '', opts, nargout);
end
