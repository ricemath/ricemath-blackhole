% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = subgrid_black_hole_growth_rate_msun_yr(accretion_rate_msun_yr, opts)
% (1 - eps_r) Mdot
% Units: solar masses for each year.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'accretion_rate_msun_yr', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('subgrid_black_hole_growth_rate_msun_yr', {accretion_rate_msun_yr}, {'accretion_rate_msun_yr'}, '', opts, nargout);
end
