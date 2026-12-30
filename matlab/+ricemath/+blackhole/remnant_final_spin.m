% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_final_spin(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, opts)
% chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par
% Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 6
    ricemath.blackhole.fail_('BadArgument', 'mass_ratio', 'missing argument');
  end
  if nargin < 7, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('remnant_final_spin', {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad}, {'mass_ratio', 'spin1', 'spin2', 'tilt1_rad', 'tilt2_rad', 'delta_phi_rad'}, '', opts, nargout);
end
