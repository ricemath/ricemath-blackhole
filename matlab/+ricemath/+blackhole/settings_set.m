function s = settings_set(s, varargin)
% Replaces keys: settings_set(s, key, value, ...). A value is a number, [value std_dev], or the text of a set key.
  if mod(numel(varargin), 2) ~= 0
    ricemath.blackhole.fail_('BadArgument', 'settings', 'keys and values come in pairs');
  end
  for i = 1:2:numel(varargin)
    key = varargin{i}; v = varargin{i + 1};
    if ~ischar(key), ricemath.blackhole.fail_('BadArgument', 'key', 'must be text'); end
    if ischar(v)
      res = rmb_mex('set_named', s.block, key, v);
    else
      sd = 0;
      if numel(v) > 1, sd = v(2); end
      res = rmb_mex('set', s.block, key, double(v(1)), double(sd));
    end
    s = struct('block', ricemath.blackhole.check_(res));
  end
end
