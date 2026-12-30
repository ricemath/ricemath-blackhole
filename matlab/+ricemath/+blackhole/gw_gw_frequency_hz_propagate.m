% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = gw_gw_frequency_hz_propagate(orbital_period_yr, redshift, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'orbital_period_yr', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('gw_gw_frequency_hz', {orbital_period_yr, redshift}, {'orbital_period_yr', 'redshift'}, '', opts);
end
