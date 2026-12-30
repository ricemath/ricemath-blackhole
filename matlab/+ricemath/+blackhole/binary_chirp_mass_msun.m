% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = binary_chirp_mass_msun(mass1_msun, mass2_msun, opts)
% Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5)
% Units: masses and result in solar masses.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'mass1_msun', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('binary_chirp_mass_msun', {mass1_msun, mass2_msun}, {'mass1_msun', 'mass2_msun'}, '', opts, nargout);
end
