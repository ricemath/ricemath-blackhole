% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_eddington_luminosity_erg_s(mass_msun, opts)
% L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s
% Units: mass in solar masses; result in erg/s.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'mass_msun', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_eddington_luminosity_erg_s', {mass_msun}, {'mass_msun'}, '', opts, nargout);
end
