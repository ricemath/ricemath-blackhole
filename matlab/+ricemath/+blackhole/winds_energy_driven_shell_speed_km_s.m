% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = winds_energy_driven_shell_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, opts)
% v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g
% Units: sigma in km/s; result in km/s.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'velocity_dispersion_km_s', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('winds_energy_driven_shell_speed_km_s', {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio}, {'velocity_dispersion_km_s', 'eddington_ratio', 'gas_fraction_ratio'}, '', opts, nargout);
end
