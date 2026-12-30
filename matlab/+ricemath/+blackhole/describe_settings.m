function d = describe_settings(s)
% A struct array with key, value, std_dev, unit, citation, locator and text for each key.
  if nargin < 1, s = ricemath.blackhole.state_(); end
  info = ricemath.blackhole.check_(rmb_mex('info'));
  d = struct('key', {}, 'value', {}, 'std_dev', {}, 'unit', {}, 'citation', {}, 'locator', {}, 'text', {});
  for i = 1:size(info, 1)
    r = rmb_mex('get', s.block, info{i, 1});
    if isstruct(r), r = [NaN NaN]; end
    d(i) = struct('key', info{i, 1}, 'value', r(1), 'std_dev', r(2), 'unit', info{i, 2}, ...
                  'citation', info{i, 3}, 'locator', info{i, 4}, 'text', info{i, 5});
  end
end
