% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = remnant_qnm_quality_factor(mode_key, spin_final, opts)
% Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f)
% Units: dimensionless.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 2
    ricemath.blackhole.fail_('BadArgument', 'mode_key', 'missing argument');
  end
  if nargin < 3, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('remnant_qnm_quality_factor', {spin_final}, {'spin_final'}, mode_key, opts, nargout);
end
