% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_eddington_accretion_rate_msun_yr(mass_msun, opts)
% Mdot = L_Edd / (eta c^2), in solar masses for each Julian year
% Units: mass in solar masses; result in solar masses for each year.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_eddington_accretion_rate_msun_yr', {mass_msun}, {'mass_msun'}, '', opts, nargout);
end
