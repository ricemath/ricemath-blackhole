% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_final_mass_fraction(mass_ratio, spin1_parallel, spin2_parallel, opts)
% M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r))
% Units: dimensionless.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mass_ratio', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('remnant_final_mass_fraction', {mass_ratio, spin1_parallel, spin2_parallel}, {'mass_ratio', 'spin1_parallel', 'spin2_parallel'}, '', opts, nargout);
end
