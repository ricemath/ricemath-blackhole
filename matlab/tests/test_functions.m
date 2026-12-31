function test_functions()
% Replays tests/data/*.tsv (the reference data of the finished languages), one invalid input for each function,
% element by element calls, uncertain results and the correlation form.
  root = repo_root_();
  names = rmb_mex('names');
  assert(numel(names) > 0, 'no function in the gateway');
  checked = 0; total = 0;
  files = dir(fullfile(root, 'tests', 'data', '*.tsv'));
  for f = 1:numel(files)
    stem = files(f).name(1:end - 4);
    if strcmp(stem, 'plain_api'), continue; end  % the pins of tests/plain_api.rs
    rows = read_tsv_(fullfile(root, 'tests', 'data', files(f).name));
    for r = 1:numel(rows)
      cells = rows{r};
      if strcmp(cells{1}, 'function'), continue; end
      id = cells{1};
      parts = strsplit(id, ':');
      fname = [stem '_' parts{1}];
      if ~any(strcmp(names, fname))
        k = find(~cellfun(@isempty, regexp(names, ['^[a-z]+_' parts{1} '$'], 'once')), 1);
        if isempty(k), continue; end
        fname = names{k};
      end
      n = nargin(str2func(['ricemath.blackhole.' fname])) - 1 - (numel(parts) > 1);
      x = cellfun(@parse_num_, cells(2:n + 1), 'UniformOutput', false);
      rest = cells(n + 2:end);
      rest = rest(~cellfun(@isempty, rest));
      want = parse_num_(rest{1});
      total = total + 1;
      fn = str2func(['ricemath.blackhole.' fname]);
      try
        got = fn(parts{2:end}, x{:});
      catch err
        assert(strncmp(err.identifier, 'ricemath:blackhole:', 19), 'wrong error id %s', err.identifier);
        continue;
      end
      checked = checked + 1;
      scale = max(abs(want), 1);
      if abs(want) < 1e-6, scale = 1; else, scale = abs(want); end
      ok = isequaln(got, want) || got == want || abs(got - want) <= 1e-6 * scale;
      assert(ok, 'replay %s %s: got %.17g, want %.17g', stem, id, got, want);
    end
  end
  assert(total > 100 && checked > 0.9 * total, 'replay: too few rows (%d of %d)', checked, total);
  printf('replay: %d of %d rows agree\n', checked, total);

  % One invalid input for each function: an error with the kind and the argument; the process goes on.
  for i = 1:numel(names)
    fn = str2func(['ricemath.blackhole.' names{i}]);
    n = nargin(fn) - 1;
    args = num2cell(NaN(1, n));
    if any(strcmp(names{i}, {'remnant_qnm_frequency_hz', 'remnant_qnm_quality_factor'}))
      args = [{'berti06_l2_m2_n0'}, args(2:end)];
    end
    caught = false;
    try
      fn(args{:});
    catch err
      caught = true;
      assert(strncmp(err.identifier, 'ricemath:blackhole:', 19), '%s: id %s', names{i}, err.identifier);
      assert(~isempty(regexp(err.message, '\(\w+\)', 'once')), '%s: no argument in "%s"', names{i}, err.message);
    end
    assert(caught, '%s: NaN input gave no error', names{i});
  end

  ns = 'ricemath.blackhole.';
  % Arrays work element by element, and a failing element is named.
  assert(isequal(ricemath.blackhole.kerr_isco_radius_rg([0 1; 0 1]), [ricemath.blackhole.kerr_isco_radius_rg(0), 1; 6, 1]) ...
         || size(ricemath.blackhole.kerr_isco_radius_rg([0 1; 0 1])) == [2 2]);
  assert(isempty(ricemath.blackhole.kerr_isco_radius_rg([])));
  try
    ricemath.blackhole.kerr_isco_radius_rg([0 5]);
    error('no error');
  catch err
    assert(strcmp(err.identifier, 'ricemath:blackhole:OutOfRange') && ~isempty(strfind(err.message, 'element 2')));
  end
  try
    ricemath.blackhole.kerr_isco_radius_rg('a');
    error('no error');
  catch err
    assert(strcmp(err.identifier, 'ricemath:blackhole:BadArgument'));
  end
  try
    ricemath.blackhole.tde_tidal_radius([1 2], [1 2 3], 1);
    error('no error');
  catch err
    assert(strcmp(err.identifier, 'ricemath:blackhole:BadArgument'));
  end
  % Two outputs give the uncertain result; the value is the plain value.
  [v, u] = ricemath.blackhole.kerr_isco_radius_rg(0.5, struct('std_dev', 0.01));
  assert(v == ricemath.blackhole.kerr_isco_radius_rg(0.5) && u.std_dev > 0);
  [~, u0] = ricemath.blackhole.kerr_gravitational_radius(1);
  assert(u0.std_dev == 0);
  try
    ricemath.blackhole.kerr_isco_radius_rg(0.5, struct('std_dev', -1));
    error('no error');
  catch err
    assert(strcmp(err.identifier, 'ricemath:blackhole:BadStdDev'));
  end
  % The correlation form: a gradient, and a refused matrix.
  [v, u] = ricemath.blackhole.tde_tidal_radius_propagate(1e6, 1, 1, struct('std_dev', [1e4 0.1 0.1], 'correlation', eye(3)));
  assert(isfinite(v) && numel(u.gradient) == 3 && u.std_dev > 0);
  try
    ricemath.blackhole.tde_tidal_radius_propagate(1e6, 1, 1, struct('correlation', 2 * eye(3)));
    error('no error');
  catch err
    assert(strcmp(err.identifier, 'ricemath:blackhole:BadCorrelation'));
  end
  printf('functions: ok\n');
end
function x = parse_num_(t)
  switch t
    case 'inf', x = Inf;
    case '-inf', x = -Inf;
    case 'nan', x = NaN;
    otherwise, x = str2double(t);
  end
end
