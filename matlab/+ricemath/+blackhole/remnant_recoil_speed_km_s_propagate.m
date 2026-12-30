% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_recoil_speed_km_s_propagate(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 7
    ricemath.blackhole.fail_('BadArgument', 'mass_ratio', 'missing argument');
  end
  if nargin < 8, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('remnant_recoil_speed_km_s', {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad}, {'mass_ratio', 'spin1', 'spin2', 'tilt1_rad', 'tilt2_rad', 'delta_phi_rad', 'phase_rad'}, '', opts);
end
