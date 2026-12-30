% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = subgrid_rotation_limited_accretion_factor_propagate(sound_speed, rotation_speed, viscosity_parameter, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'sound_speed', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('subgrid_rotation_limited_accretion_factor', {sound_speed, rotation_speed, viscosity_parameter}, {'sound_speed', 'rotation_speed', 'viscosity_parameter'}, '', opts);
end
