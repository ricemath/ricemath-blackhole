% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = kerr_photon_orbit_radius_rg(spin, opts)
% 2 (1 + cos((2/3) arccos(-a)))
% Units: spin has no unit; result in G M / c^2.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'spin', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('kerr_photon_orbit_radius_rg', {spin}, {'spin'}, '', opts, nargout);
end
