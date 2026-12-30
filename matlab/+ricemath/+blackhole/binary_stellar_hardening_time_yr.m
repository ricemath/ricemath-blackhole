% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = binary_stellar_hardening_time_yr(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate, opts)
% a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma
% Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'semi_major_axis_pc', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('binary_stellar_hardening_time_yr', {semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate}, {'semi_major_axis_pc', 'stellar_density_msun_pc3', 'velocity_dispersion_km_s', 'hardening_rate'}, '', opts, nargout);
end
