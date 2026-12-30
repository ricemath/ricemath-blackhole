function s = state_(action, value)
% The default settings of the session: the defaults, then the file that RICEMATH_CONFIG names,
% then the variables RICEMATH_BLACKHOLE_*. No folder is searched.
  persistent current;
  if nargin >= 1 && strcmp(action, 'set')
    current = value;
  end
  if isempty(current)
    s = ricemath.blackhole.new_settings_();
    path = getenv('RICEMATH_CONFIG');
    if ~isempty(path)
      s = ricemath.blackhole.settings_from_file(path);
    end
    s = ricemath.blackhole.settings_from_env(ricemath.blackhole.environ_(), s);
    current = s;
  end
  s = current;
end
