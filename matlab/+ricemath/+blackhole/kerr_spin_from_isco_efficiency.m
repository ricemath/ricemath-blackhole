% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = kerr_spin_from_isco_efficiency(efficiency, opts)
% r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search
% Units: efficiency has no unit; result is the spin.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'efficiency', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('kerr_spin_from_isco_efficiency', {efficiency}, {'efficiency'}, '', opts, nargout);
end
