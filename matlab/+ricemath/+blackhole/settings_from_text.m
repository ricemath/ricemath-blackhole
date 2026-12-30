function [s, applied] = settings_from_text(text, form, s)
% Applies YAML text (form 'yaml') or environment text (form 'env') to the defaults, or to the settings s.
  if nargin < 3, s = ricemath.blackhole.new_settings_(); end
  if ~ischar(text), ricemath.blackhole.fail_('BadArgument', 'text', 'must be text'); end
  cmd = 'apply_env_text';
  if strcmp(form, 'yaml'), cmd = 'apply_yaml'; end
  res = ricemath.blackhole.check_(rmb_mex(cmd, s.block, text));
  s = struct('block', res{1});
  applied = res{2};
end
