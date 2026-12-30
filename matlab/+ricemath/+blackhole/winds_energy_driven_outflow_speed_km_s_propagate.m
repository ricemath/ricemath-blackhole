% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = winds_energy_driven_outflow_speed_km_s_propagate(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index, opts)
% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.
% unc has the fields std_dev, gradient and warning.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'velocity_dispersion_km_s', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.propagate_('winds_energy_driven_outflow_speed_km_s', {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index}, {'velocity_dispersion_km_s', 'eddington_ratio', 'gas_fraction_ratio', 'adiabatic_index'}, '', opts);
end
