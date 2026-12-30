% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = orbit_orbital_period_yr(mass_msun, semi_major_axis_au, opts)
% P = 2 pi sqrt(a^3 / (G M))
% Units: mass in solar masses, a in au; result in Julian years.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('orbit_orbital_period_yr', {mass_msun, semi_major_axis_au}, {'mass_msun', 'semi_major_axis_au'}, '', opts, nargout);
end
