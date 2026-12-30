% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = subgrid_black_hole_growth_rate_msun_yr_propagate(accretion_rate_msun_yr, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'accretion_rate_msun_yr', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('subgrid_black_hole_growth_rate_msun_yr', {accretion_rate_msun_yr}, {'accretion_rate_msun_yr'}, '', opts);
end
