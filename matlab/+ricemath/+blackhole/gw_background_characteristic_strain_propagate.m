% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = gw_background_characteristic_strain_propagate(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'frequency_hz', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('gw_background_characteristic_strain', {frequency_hz, amplitude, reference_frequency_hz, spectral_exponent}, {'frequency_hz', 'amplitude', 'reference_frequency_hz', 'spectral_exponent'}, '', opts);
end
