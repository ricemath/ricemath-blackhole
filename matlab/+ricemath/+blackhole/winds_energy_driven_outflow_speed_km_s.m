% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = winds_energy_driven_outflow_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index, opts)
% v_out = (gamma + 1)/2 times the shell speed
% Units: sigma in km/s; result in km/s.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'velocity_dispersion_km_s', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('winds_energy_driven_outflow_speed_km_s', {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index}, {'velocity_dispersion_km_s', 'eddington_ratio', 'gas_fraction_ratio', 'adiabatic_index'}, '', opts, nargout);
end
