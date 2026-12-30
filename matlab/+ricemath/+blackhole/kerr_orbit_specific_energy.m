% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = kerr_orbit_specific_energy(spin, radius_rg, opts)
% (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a))
% Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'spin', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('kerr_orbit_specific_energy', {spin, radius_rg}, {'spin', 'radius_rg'}, '', opts, nargout);
end
