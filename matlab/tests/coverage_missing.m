function missing = coverage_missing(header, matlab_dir)
% The forms of the C header that matlab_dir has no file for and that matlab/README.md does not name with a
% reason. The names come from the header; a header with no function is an error.
  text = fileread(header);
  names = regexp(text, '^int32_t rm_blackhole_(\w+)\(', 'tokens', 'lineanchors');
  names = cellfun(@(t) t{1}, names, 'UniformOutput', false);
  names = names(cellfun(@isempty, regexp(names, '^settings_', 'once')) | strcmp(names, 'settings_validate'));
  if isempty(names), error('coverage: no function found in the header %s', header); end
  readme = '';
  if exist(fullfile(matlab_dir, 'README.md'), 'file'), readme = fileread(fullfile(matlab_dir, 'README.md')); end
  missing = {};
  for i = 1:numel(names)
    n = names{i};
    mapped = n;
    if strcmp(n, 'batch_gw_frequency_hz_with'), mapped = 'binary_gw_frequency_hz'; end
    if strcmp(n, 'batch_horizon_radius_rg'), mapped = 'kerr_horizon_radius_rg'; end
    if strcmp(n, 'batch_isco_efficiency'), mapped = 'kerr_isco_efficiency'; end
    if strcmp(n, 'batch_isco_radius_rg'), mapped = 'kerr_isco_radius_rg'; end
    if strcmp(n, 'batch_orbital_frequency_hz_with'), mapped = 'kerr_orbital_frequency_hz'; end
    if strcmp(n, 'batch_photon_orbit_radius_rg'), mapped = 'kerr_photon_orbit_radius_rg'; end
    if strcmp(n, 'batch_strain_amplitude_face_on_with'), mapped = 'binary_strain_amplitude_face_on'; end

    if ~strcmp(mapped, n)
      file = [mapped '.m'];
    elseif numel(n) > 10 && strcmp(n(end - 9:end), '_propagate')
      file = [mapped '.m'];
    elseif numel(n) > 5 && strcmp(n(end - 4:end), '_with')
      file = [n(1:end - 5) '.m'];
    elseif numel(n) > 2 && strcmp(n(end - 1:end), '_u')
      file = [n(1:end - 2) '.m'];
    else
      file = [mapped '.m'];
    end
    if exist(fullfile(matlab_dir, '+ricemath', '+blackhole', file), 'file'), continue; end
    % README line: "- `name`: reason"; "not written yet" is never a reason.
    tok = regexp(readme, ['^- `' regexptranslate('escape', n) '`: (.*)$'], 'tokens', 'lineanchors', 'once');
    if ~isempty(tok) && ~isempty(strtrim(tok{1})) && isempty(regexpi(tok{1}, 'not written yet', 'once')), continue; end
    missing{end + 1} = n; %#ok<AGROW>
  end
end
