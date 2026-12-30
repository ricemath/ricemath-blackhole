% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_qnm_frequency_hz(mode_key, mass_final_msun, spin_final, opts)
% f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass
% Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mode_key', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('remnant_qnm_frequency_hz', {mass_final_msun, spin_final}, {'mass_final_msun', 'spin_final'}, mode_key, opts, nargout);
end
