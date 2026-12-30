function s = new_settings_()
% The settings of the C library without file and environment.
  s = struct('block', ricemath.blackhole.check_(rmb_mex('default')));
end
