% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function [value, unc] = accretion_bondi_eigenvalue(adiabatic_index, opts)
% ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0
% Units: no unit.
% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.
  if nargin < 1
    ricemath.blackhole.fail_('BadArgument', 'adiabatic_index', 'missing argument');
  end
  if nargin < 2, opts = struct(); end
  [value, unc] = ricemath.blackhole.call_('accretion_bondi_eigenvalue', {adiabatic_index}, {'adiabatic_index'}, '', opts, nargout);
end
