% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = kerr_vertical_epicyclic_frequency_hz_propagate(mass_msun, spin, radius_rg, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('kerr_vertical_epicyclic_frequency_hz', {mass_msun, spin, radius_rg}, {'mass_msun', 'spin', 'radius_rg'}, '', opts);
end
