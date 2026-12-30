function v = settings_get(s, key)
% The value and the standard deviation of a key: [value std_dev].
  v = ricemath.blackhole.check_(rmb_mex('get', s.block, key));
end
