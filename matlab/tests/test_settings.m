function test_settings()
% Replays spec/config_cases.tsv, and tests the defaults, a file, the variables RICEMATH_BLACKHOLE_*,
% the default of the session, YAML text and describe_settings.
  root = repo_root_();
  rows = read_tsv_(fullfile(root, 'spec', 'config_cases.tsv'));
  count = 0;
  for i = 1:numel(rows)
    c = rows{i};
    if strncmp(c{1}, '#', 1) || numel(c) < 4, continue; end
    count = count + 1;
    text = unescape_(c{3});
    want = strsplit(c{4}, ' ');
    s = ricemath.blackhole.settings_from_text('', 'yaml');
    try
      [s, applied] = ricemath.blackhole.settings_from_text(text, c{2});
      assert(strcmp(want{1}, 'ok'), '%s: no error', c{1});
      ricemath.blackhole.settings_validate(s);
      assert(applied == str2double(want{2}), '%s: applied %d', c{1}, applied);
    catch err
      assert(~strcmp(want{1}, 'ok'), '%s: error %s', c{1}, err.message);
      assert(strcmp(err.identifier, ['ricemath:blackhole:' want{2}]), '%s: kind %s', c{1}, err.identifier);
      if str2double(want{3}) > 0
        assert(~isempty(strfind(err.message, sprintf('(line %d)', str2double(want{3})))), '%s: line', c{1});
      end
    end
    if numel(c) >= 5 && ~isempty(c{5})
      pairs = strsplit(c{5}, ';');
      for k = 1:numel(pairs)
        if isempty(pairs{k}), continue; end
        kv = strsplit(pairs{k}, '=');
        nums = str2double(strsplit(kv{2}, ' '));
        got = ricemath.blackhole.settings_get(s, kv{1});
        assert(all(abs(got - nums) <= 1e-12 * max(abs(nums), 1)), '%s: %s', c{1}, kv{1});
      end
    end
  end
  assert(count > 30, 'config cases: %d', count);
  % The validator accepts defaults and round-tripped settings without changing their bytes.
  s = ricemath.blackhole.settings_from_text('', 'yaml');
  before = s.block;
  ricemath.blackhole.settings_validate(s);
  assert(isequal(s.block, before));
  [copy, ~] = ricemath.blackhole.settings_from_text(ricemath.blackhole.settings_yaml(s), 'yaml');
  ricemath.blackhole.settings_validate(copy);
  % Malformed settings objects give a MATLAB error, never a process failure.
  invalid = {3, struct(), struct('block', uint8([])), struct('block', double(before)), ...
             struct('block', zeros(size(before), 'uint8'))};
  kinds = {'BadArgument', 'BadArgument', 'BadArgument', 'BadArgument', 'OutOfRange'};
  for k = 1:numel(invalid)
    caught = false;
    try
      ricemath.blackhole.settings_validate(invalid{k});
    catch err
      caught = true;
      assert(strcmp(err.identifier, ['ricemath:blackhole:' kinds{k}]));
    end
    assert(caught, 'invalid settings passed validation');
  end
  % Settings from a file.
  path = [tempname() '.yaml'];
  fid = fopen(path, 'w'); fprintf(fid, 'blackhole:\n  constants.speed_of_light: 3.0e8\n'); fclose(fid);
  s = ricemath.blackhole.settings_from_file(path);
  delete(path);
  g = ricemath.blackhole.settings_get(s, 'constants.speed_of_light');
  assert(g(1) == 3e8);
  try
    ricemath.blackhole.settings_from_file('/nonexistent/file.yaml');
    error('no error');
  catch err
    assert(strcmp(err.identifier, 'ricemath:blackhole:Io'));
  end
  % Settings from variables, and a bad variable names itself.
  s = ricemath.blackhole.settings_from_env({'RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT=3.0e8', 'HOME=/x'});
  g = ricemath.blackhole.settings_get(s, 'constants.speed_of_light');
  assert(g(1) == 3e8);
  try
    ricemath.blackhole.settings_from_env({'RICEMATH_BLACKHOLE_NO_SUCH_KEY=1'});
    error('no error');
  catch err
    assert(strncmp(err.identifier, 'ricemath:blackhole:', 19) && ~isempty(strfind(err.message, 'RICEMATH_BLACKHOLE_NO_SUCH_KEY')));
  end
  % Settings change a result; the default of the session changes it for all calls.
  base = ricemath.blackhole.kerr_gravitational_radius(1);
  other = ricemath.blackhole.kerr_gravitational_radius(1, struct('settings', s));
  assert(base ~= other);
  ricemath.blackhole.set_default_settings(s);
  assert(ricemath.blackhole.kerr_gravitational_radius(1) == other);
  ricemath.blackhole.set_default_settings(ricemath.blackhole.new_settings_());
  assert(ricemath.blackhole.kerr_gravitational_radius(1) == base);
  % YAML text and describe.
  t = ricemath.blackhole.settings_yaml(s);
  [s2, ~] = ricemath.blackhole.settings_from_text(t, 'yaml');
  assert(isequal(ricemath.blackhole.settings_yaml(s2), t));
  d = ricemath.blackhole.describe_settings();
  assert(numel(d) > 5 && ~isempty(d(1).key) && ~isempty(d(1).citation));
  try
    ricemath.blackhole.set_default_settings(3);
    error('no error');
  catch err
    assert(strcmp(err.identifier, 'ricemath:blackhole:BadArgument'));
  end
  printf('settings: %d cases ok\n', count);
end
function x = unescape_(x)
  x = strrep(x, '\n', "\n"); x = strrep(x, '\r', "\r"); x = strrep(x, '\t', "\t");
end
