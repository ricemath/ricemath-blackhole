function s = settings_from_file(path)
% The defaults with the YAML file of spec/settings.md applied.
  if ~ischar(path) || ~exist(path, 'file')
    ricemath.blackhole.fail_('Io', 'file', 'cannot read the file');
  end
  fid = fopen(path, 'r');
  text = fread(fid, Inf, 'uint8=>char').';
  fclose(fid);
  s = ricemath.blackhole.settings_from_text(text, 'yaml');
end
