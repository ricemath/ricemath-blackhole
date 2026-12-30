% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = gw_hellings_downs_propagate(separation_rad, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'separation_rad', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('gw_hellings_downs', {separation_rad}, {'separation_rad'}, '', opts);
end
