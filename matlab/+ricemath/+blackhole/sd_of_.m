function sds = sd_of_(opts, names, args)
% The standard deviation of each argument from opts.std_dev (numbers in the order of the arguments, or a
% struct with the argument names); a missing one is 0.
  sds = cell(1, numel(names));
  for i = 1:numel(names)
    sds{i} = 0;
    if isstruct(opts.std_dev)
      if isfield(opts.std_dev, names{i}), sds{i} = opts.std_dev.(names{i}); end
    elseif isnumeric(opts.std_dev)
      if numel(opts.std_dev) == numel(names) && numel(args{i}) == 1
        sds{i} = opts.std_dev(i);
      elseif numel(names) == 1
        sds{i} = opts.std_dev;
      else
        ricemath.blackhole.fail_('BadArgument', 'std_dev', 'must be a struct with the argument names');
      end
    else
      ricemath.blackhole.fail_('BadArgument', 'std_dev', 'must be a struct or numbers');
    end
    if ~isnumeric(sds{i}), ricemath.blackhole.fail_('BadArgument', 'std_dev', 'must be numbers'); end
    sds{i} = double(sds{i}(:).');
    if numel(sds{i}) ~= 1 && numel(sds{i}) ~= numel(args{i})
      ricemath.blackhole.fail_('BadArgument', 'std_dev', 'must have one element or the size of the argument');
    end
  end
end
