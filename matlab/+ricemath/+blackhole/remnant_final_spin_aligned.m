% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_final_spin_aligned(mass_ratio, spin1_parallel, spin2_parallel, opts)
% a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign
% Units: dimensionless; negative is opposite to L.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 3
    ricemath.blackhole.fail_('BadArgument', 'mass_ratio', 'missing argument');
  end
  if nargin < 4, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('remnant_final_spin_aligned', {mass_ratio, spin1_parallel, spin2_parallel}, {'mass_ratio', 'spin1_parallel', 'spin2_parallel'}, '', opts, nargout);
end
