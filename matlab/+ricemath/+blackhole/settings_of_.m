function s = settings_of_(opts)
% The settings of a call: opts.settings (a settings object or a cell array of key and value pairs) or the default.
  if ~isstruct(opts), ricemath.blackhole.fail_('BadArgument', 'opts', 'must be a struct'); end
  if ~isfield(opts, 'settings') || isempty(opts.settings)
    s = ricemath.blackhole.state_();
  elseif iscell(opts.settings)
    s = ricemath.blackhole.settings_set(ricemath.blackhole.state_(), opts.settings{:});
  elseif isstruct(opts.settings) && isfield(opts.settings, 'block')
    s = opts.settings;
  else
    ricemath.blackhole.fail_('BadArgument', 'settings', 'must be a settings object or a cell array of pairs');
  end
end
