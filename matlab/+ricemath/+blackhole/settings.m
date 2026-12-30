function s = settings(varargin)
% A copy of the default settings. Pairs of key and value replace keys of the copy, for example
% settings('constants.speed_of_light', 3e8).
  s = ricemath.blackhole.state_();
  if nargin > 0, s = ricemath.blackhole.settings_set(s, varargin{:}); end
end
