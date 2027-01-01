% Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit.
function settings_validate(s)
% Validate a settings object; raise a ricemath:blackhole error on failure.
  if ~isstruct(s) || ~isscalar(s) || ~isfield(s, 'block')
    ricemath.blackhole.fail_('BadArgument', 'settings', 'must be a settings object');
  end
  ricemath.blackhole.check_(rmb_mex('validate', s.block));
end
