% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = gw_gw_frequency_hz(orbital_period_yr, redshift, opts)
% f = 2 / (P (1 + z))
% Units: period in years (frame of the source), result in hertz.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'orbital_period_yr', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('gw_gw_frequency_hz', {orbital_period_yr, redshift}, {'orbital_period_yr', 'redshift'}, '', opts, nargout);
end
