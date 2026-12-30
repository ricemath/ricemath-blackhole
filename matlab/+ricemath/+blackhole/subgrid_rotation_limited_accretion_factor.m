% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = subgrid_rotation_limited_accretion_factor(sound_speed, rotation_speed, viscosity_parameter, opts)
% min(1, (c_s / V_phi)^3 / C_visc)
% Units: speeds in one unit; no unit for the result.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'sound_speed', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('subgrid_rotation_limited_accretion_factor', {sound_speed, rotation_speed, viscosity_parameter}, {'sound_speed', 'rotation_speed', 'viscosity_parameter'}, '', opts, nargout);
end
