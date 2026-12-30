% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = kerr_isco_efficiency(spin, opts)
% 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included
% Units: spin has no unit; result has no unit.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'spin', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('kerr_isco_efficiency', {spin}, {'spin'}, '', opts, nargout);
end
