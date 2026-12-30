% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = subgrid_thermal_feedback_power_erg_s(accretion_rate_msun_yr, opts)
% eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off
% Units: Mdot in solar masses for each year; result in erg/s.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'accretion_rate_msun_yr', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('subgrid_thermal_feedback_power_erg_s', {accretion_rate_msun_yr}, {'accretion_rate_msun_yr'}, '', opts, nargout);
end
