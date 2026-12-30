% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = kerr_gravitational_radius(mass_msun, opts)
% r_g = G M / c^2, G M = solar_mass_parameter * mass_msun
% Units: mass in solar masses; result in metres.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('kerr_gravitational_radius', {mass_msun}, {'mass_msun'}, '', opts, nargout);
end
