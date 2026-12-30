function set_default_settings(s)
% Sets the default settings of the session.
  if ~isstruct(s) || ~isfield(s, 'block')
    ricemath.blackhole.fail_('BadArgument', 'settings', 'must be a settings object');
  end
  ricemath.blackhole.state_('set', s);
end
