% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = binary_merger_time_yr_propagate(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass1_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('binary_merger_time_yr', {mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity}, {'mass1_msun', 'mass2_msun', 'semi_major_axis_pc', 'eccentricity'}, '', opts);
end
