function s = settings_from_env(environ, s)
% The defaults with the variables RICEMATH_BLACKHOLE_* applied. environ is a cell array of NAME=value text
% (the default is the process environment).
  if nargin < 1 || isempty(environ), environ = ricemath.blackhole.environ_(); end
  if nargin < 2, s = ricemath.blackhole.new_settings_(); end
  prefix = 'RICEMATH_BLACKHOLE_';
  names = {}; values = {};
  for i = 1:numel(environ)
    k = strfind(environ{i}, '=');
    if isempty(k) || ~strncmp(environ{i}, prefix, numel(prefix)), continue; end
    names{end + 1} = environ{i}(1:k(1) - 1); %#ok<AGROW>
    values{end + 1} = environ{i}(k(1) + 1:end); %#ok<AGROW>
  end
  % A value before its _SD, a set before its coefficients.
  order = zeros(1, numel(names));
  for i = 1:numel(names)
    order(i) = 2 * ~isempty(strfind(names{i}, '__')) + (numel(names{i}) > 3 && strcmp(names{i}(end - 2:end), '_SD'));
  end
  [~, idx] = sort(names);
  idx = idx(:).';
  [~, ord2] = sort(order(idx), 'ascend');
  idx = idx(ord2);
  for i = idx
    try
      s = struct('block', ricemath.blackhole.check_(rmb_mex('apply_env_var', s.block, names{i}, values{i})));
    catch err
      parts = strsplit(err.identifier, ':');
      ricemath.blackhole.fail_(parts{end}, names{i}, err.message);
    end
  end
end
