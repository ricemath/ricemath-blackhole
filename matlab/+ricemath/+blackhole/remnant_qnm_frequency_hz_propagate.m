% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_qnm_frequency_hz_propagate(mode_key, mass_final_msun, spin_final, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mode_key', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('remnant_qnm_frequency_hz', {mass_final_msun, spin_final}, {'mass_final_msun', 'spin_final'}, mode_key, opts);
end
