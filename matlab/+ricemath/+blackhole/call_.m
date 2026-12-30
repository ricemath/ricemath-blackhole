function [value, unc] = call_(name, args, names, mode, opts, nout)
% The call path of the generated functions: checks, element by element call, error raising.
  if ~isstruct(opts), ricemath.blackhole.fail_('BadArgument', 'opts', 'must be a struct'); end
  s = ricemath.blackhole.settings_of_(opts);
  if ~ischar(mode) || (~isempty(mode) && size(mode, 1) ~= 1)
    ricemath.blackhole.fail_('BadArgument', 'mode_key', 'must be one text');
  end
  n = numel(args);
  count = 1; shape = [1 1]; empty_arg = false;
  for i = 1:n
    if ~isnumeric(args{i}) && ~islogical(args{i})
      ricemath.blackhole.fail_('BadArgument', names{i}, 'must be a numeric array');
    end
    args{i} = double(args{i});
    if isempty(args{i}), empty_arg = true; shape = size(args{i}); end
  end
  if ~empty_arg
    for i = 1:n
      if numel(args{i}) > count, count = numel(args{i}); shape = size(args{i}); end
    end
    for i = 1:n
      if numel(args{i}) ~= 1 && ~isequal(size(args{i}), shape)
        ricemath.blackhole.fail_('BadArgument', names{i}, 'must have one element or the size of the longest argument');
      end
    end
  end
  flat = cellfun(@(a) a(:).', args, 'UniformOutput', false);
  uncertain = nout >= 2 || isfield(opts, 'std_dev');
  sds = [];
  if uncertain
    if ~isfield(opts, 'std_dev'), opts.std_dev = struct(); end
    sds = ricemath.blackhole.sd_of_(opts, names, args);
  end
  res = ricemath.blackhole.check_(rmb_mex('call', name, s.block, mode, flat, sds));
  value = reshape(res{1}, shape);
  unc = [];
  if uncertain
    unc = struct('std_dev', reshape(res{2}, shape), 'warning', {reshape(res{3}, shape)});
  end
end
