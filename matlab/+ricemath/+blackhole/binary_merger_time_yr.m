% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = binary_merger_time_yr(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, opts)
% T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M)
% Units: masses in solar masses, a in parsec; result in years.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass1_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('binary_merger_time_yr', {mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity}, {'mass1_msun', 'mass2_msun', 'semi_major_axis_pc', 'eccentricity'}, '', opts, nargout);
end
