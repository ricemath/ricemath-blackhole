% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_thin_disc_temperature(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, opts)
% T = (F / sigma_SB)^(1/4), no colour correction
% Units: as thin_disc_flux; result in K.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 4
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 5, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_thin_disc_temperature', {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg}, {'mass_msun', 'accretion_rate_msun_yr', 'radius_rg', 'inner_radius_rg'}, '', opts, nargout);
end
