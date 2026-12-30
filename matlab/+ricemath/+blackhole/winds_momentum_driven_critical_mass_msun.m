% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = winds_momentum_driven_critical_mass_msun(velocity_dispersion_km_s, gas_fraction, opts)
% M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e)
% Units: sigma in km/s; result in solar masses.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'velocity_dispersion_km_s', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('winds_momentum_driven_critical_mass_msun', {velocity_dispersion_km_s, gas_fraction}, {'velocity_dispersion_km_s', 'gas_fraction'}, '', opts, nargout);
end
