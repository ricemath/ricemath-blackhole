% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = kerr_isco_radius_rg(spin, opts)
% r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100
% Units: spin has no unit; result in G M / c^2.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'spin', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('kerr_isco_radius_rg', {spin}, {'spin'}, '', opts, nargout);
end
