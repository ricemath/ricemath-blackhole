% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = kerr_radial_epicyclic_frequency_hz(mass_msun, spin, radius_rg, opts)
% orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO
% Units: mass in solar masses; radius in G M / c^2; result in hertz.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('kerr_radial_epicyclic_frequency_hz', {mass_msun, spin, radius_rg}, {'mass_msun', 'spin', 'radius_rg'}, '', opts, nargout);
end
