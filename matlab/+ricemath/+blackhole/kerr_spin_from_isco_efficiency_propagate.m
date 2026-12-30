% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = kerr_spin_from_isco_efficiency_propagate(efficiency, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'efficiency', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('kerr_spin_from_isco_efficiency', {efficiency}, {'efficiency'}, '', opts);
end
