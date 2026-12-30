% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = subgrid_density_boost_factor(hydrogen_density_cm3, opts)
% 1 for n <= n*, else (n / n*)^slope
% Units: n in hydrogen atoms for each cm^3; no unit for the result.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'hydrogen_density_cm3', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('subgrid_density_boost_factor', {hydrogen_density_cm3}, {'hydrogen_density_cm3'}, '', opts, nargout);
end
