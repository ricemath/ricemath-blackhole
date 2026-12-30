function t = settings_yaml(s)
% The settings as YAML text.
  if nargin < 1, s = ricemath.blackhole.state_(); end
  t = ricemath.blackhole.check_(rmb_mex('yaml', s.block));
end
