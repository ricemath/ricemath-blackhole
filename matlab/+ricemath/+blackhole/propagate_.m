function [value, unc] = propagate_(name, args, names, mode, opts)
% The call path of the generated _propagate functions (one set of numbers, a correlation matrix).
  s = ricemath.blackhole.settings_of_(opts);
  n = numel(args);
  for i = 1:n
    if ~isnumeric(args{i}) || numel(args{i}) ~= 1
      ricemath.blackhole.fail_('BadArgument', names{i}, 'must be one number');
    end
  end
  if ~isfield(opts, 'std_dev'), opts.std_dev = struct(); end
  sds = ricemath.blackhole.sd_of_(opts, names, args);
  for i = 1:n
    if numel(sds{i}) ~= 1, ricemath.blackhole.fail_('BadArgument', 'std_dev', 'must be one number for each argument'); end
  end
  corr = [];
  if isfield(opts, 'correlation') && ~isempty(opts.correlation)
    if ~isequal(size(opts.correlation), [n n])
      ricemath.blackhole.fail_('BadCorrelation', 'correlation', 'must be a square matrix with one row for each argument');
    end
    corr = reshape(double(opts.correlation).', 1, []);
  end
  res = ricemath.blackhole.check_(rmb_mex('propagate', name, s.block, mode, cellfun(@double, args), ...
                                          cellfun(@double, sds), corr));
  value = res{1};
  unc = struct('std_dev', res{2}, 'gradient', res{4}, 'warning', res{3});
end
