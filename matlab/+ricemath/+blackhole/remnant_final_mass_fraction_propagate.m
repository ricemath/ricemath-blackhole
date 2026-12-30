% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_final_mass_fraction_propagate(mass_ratio, spin1_parallel, spin2_parallel, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mass_ratio', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('remnant_final_mass_fraction', {mass_ratio, spin1_parallel, spin2_parallel}, {'mass_ratio', 'spin1_parallel', 'spin2_parallel'}, '', opts);
end
