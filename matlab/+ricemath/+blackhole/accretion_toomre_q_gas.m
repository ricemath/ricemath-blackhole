% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_toomre_q_gas(sound_speed, epicyclic_frequency, surface_density, opts)
% Q = c_s kappa / (pi G Sigma)
% Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'sound_speed', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_toomre_q_gas', {sound_speed, epicyclic_frequency, surface_density}, {'sound_speed', 'epicyclic_frequency', 'surface_density'}, '', opts, nargout);
end
