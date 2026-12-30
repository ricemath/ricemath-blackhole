function e = environ_()
% The variables RICEMATH_BLACKHOLE_* of the process as a cell array of NAME=value text.
  e = rmb_mex('environ');
end
