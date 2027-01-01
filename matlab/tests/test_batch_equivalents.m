function test_batch_equivalents()
% Given the seven mapped batch operations, replay arrays from the oracle TSVs and check array errors.
  root = repo_root_();
  mappings = {
    'kerr', 'horizon_radius_rg';
    'kerr', 'isco_efficiency';
    'kerr', 'isco_radius_rg';
    'kerr', 'orbital_frequency_hz';
    'binary', 'gw_frequency_hz';
    'binary', 'strain_amplitude_face_on';
    'kerr', 'photon_orbit_radius_rg'
  };
  s = ricemath.blackhole.settings_from_text('', 'yaml');
  opts = struct('settings', s);
  changed = ricemath.blackhole.settings_get(s, 'constants.speed_of_light');
  changed = ricemath.blackhole.settings_set(s, 'constants.speed_of_light', changed(1) / 2);
  for k = 1:size(mappings, 1)
    module = mappings{k, 1}; short = mappings{k, 2};
    function_module = module;
    if strcmp(module, 'binary'), function_module = 'gw'; end
    fn = str2func(['ricemath.blackhole.' function_module '_' short]);
    n = nargin(fn) - 1;
    rows = read_tsv_(fullfile(root, 'tests', 'data', [module '.tsv']));
    inputs = cell(1, n); want = [];
    for r = 1:numel(rows)
      c = rows{r};
      if ~strcmp(c{1}, short), continue; end
      tail = c(n + 2:end); tail = tail(~cellfun(@isempty, tail));
      expected = str2double(tail{1});
      if ~isfinite(expected), continue; end
      for j = 1:n, inputs{j}(end + 1) = str2double(c{j + 1}); end
      want(end + 1) = expected;
    end
    assert(~isempty(want), '%s: no reference rows', short);
    got = fn(inputs{:}, opts);
    assert(isequal(size(got), size(want)), '%s: array shape', short);
    assert(all(abs(got - want) <= 1e-12 * max(abs(want), realmin())), '%s: array replay', short);
    cols = cellfun(@transpose, inputs, 'UniformOutput', false);
    assert(isequal(fn(cols{:}, opts), got.'), '%s: column shape', short);
    empty = repmat({[]}, 1, n);
    assert(isempty(fn(empty{:}, opts)), '%s: empty arrays', short);
    % A matrix, scalar broadcasting, and explicit changed settings agree with scalar calls.
    matrix = cellfun(@(a) repmat(a(1), 2, 2), inputs, 'UniformOutput', false);
    matrix{1}(2, :) = inputs{1}(end);
    for j = 2:n, matrix{j} = inputs{j}(1); end
    custom = struct('settings', changed);
    result = fn(matrix{:}, custom);
    assert(isequal(size(result), [2 2]), '%s: matrix shape', short);
    for i = 1:numel(result)
      scalar = matrix;
      scalar{1} = matrix{1}(i);
      assert(result(i) == fn(scalar{:}, custom), '%s: scalar broadcast/settings', short);
    end
    bad = inputs;
    for j = 1:n, bad{j} = repmat(inputs{j}(1), 1, 2); end
    bad{1}(2) = NaN;
    before = bad;
    scalar_bad = cellfun(@(a) a(2), bad, 'UniformOutput', false);
    scalar_kind = '';
    try
      fn(scalar_bad{:}, opts);
    catch err
      scalar_kind = err.identifier;
    end
    assert(~isempty(scalar_kind), '%s: invalid scalar accepted', short);
    caught = false;
    try
      fn(bad{:}, opts);
    catch err
      caught = true;
      assert(strcmp(err.identifier, scalar_kind), '%s: invalid element kind', short);
      assert(~isempty(strfind(err.message, 'element 2')), '%s: invalid element index', short);
    end
    assert(caught && isequaln(bad, before), '%s: error/input preservation', short);
    if n > 1
      bad{1} = zeros(1, 3);
      caught = false;
      try
        fn(bad{:}, opts);
      catch err
        caught = true;
        assert(strcmp(err.identifier, 'ricemath:blackhole:BadArgument'));
      end
      assert(caught, '%s: mismatched array lengths', short);
    end
  end
  printf('batch equivalents: seven array replays and edge cases passed\n');
end
