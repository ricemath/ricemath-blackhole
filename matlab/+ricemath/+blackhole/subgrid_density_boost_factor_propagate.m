% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = subgrid_density_boost_factor_propagate(hydrogen_density_cm3, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'hydrogen_density_cm3', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('subgrid_density_boost_factor', {hydrogen_density_cm3}, {'hydrogen_density_cm3'}, '', opts);
end
