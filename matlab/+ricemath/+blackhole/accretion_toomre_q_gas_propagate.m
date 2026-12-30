% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_toomre_q_gas_propagate(sound_speed, epicyclic_frequency, surface_density, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'sound_speed', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('accretion_toomre_q_gas', {sound_speed, epicyclic_frequency, surface_density}, {'sound_speed', 'epicyclic_frequency', 'surface_density'}, '', opts);
end
