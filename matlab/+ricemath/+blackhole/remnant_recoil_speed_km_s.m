% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_recoil_speed_km_s(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad, opts)
% v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q)
% Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 7
    ricemath.blackhole.fail_('BadArgument', 'mass_ratio', 'missing argument');
  end
  if nargin < 8, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('remnant_recoil_speed_km_s', {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad}, {'mass_ratio', 'spin1', 'spin2', 'tilt1_rad', 'tilt2_rad', 'delta_phi_rad', 'phase_rad'}, '', opts, nargout);
end
