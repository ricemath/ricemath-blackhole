% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = binary_chirp_mass_msun_propagate(mass1_msun, mass2_msun, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'mass1_msun', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('binary_chirp_mass_msun', {mass1_msun, mass2_msun}, {'mass1_msun', 'mass2_msun'}, '', opts);
end
