% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = binary_eccentricity_enhancement(eccentricity, opts)
% F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2)
% Units: no unit.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'eccentricity', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('binary_eccentricity_enhancement', {eccentricity}, {'eccentricity'}, '', opts, nargout);
end
