% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_final_spin_propagate(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 6
    ricemath.blackhole.fail_('BadArgument', 'mass_ratio', 'missing argument');
  end
  if nargin < 7, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('remnant_final_spin', {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad}, {'mass_ratio', 'spin1', 'spin2', 'tilt1_rad', 'tilt2_rad', 'delta_phi_rad'}, '', opts);
end
