function test_coverage()
% Each function of the C header has a file in matlab/, or README.md names it with a reason. The test
% also checks a copy of the package without one function: it must fail and name the function.
  root = ricemath_root_();
  header = fullfile(root, 'capi', 'include', 'ricemath_blackhole.h');
  missing = coverage_missing(header, fullfile(root, 'matlab'));
  assert(isempty(missing), 'coverage: not in matlab/: %s', strjoin(missing, ', '));
  tmp = tempname(); mkdir(tmp);
  cleanup = onCleanup(@() confirm_recursive_rmdir(false, 'local') | rmdir(tmp, 's'));
  copyfile(fullfile(root, 'matlab', '+ricemath'), fullfile(tmp, '+ricemath'));
  delete(fullfile(tmp, '+ricemath', '+blackhole', 'tde_tidal_radius.m'));
  gone = coverage_missing(header, tmp);
  assert(any(strcmp(gone, 'tde_tidal_radius')), 'coverage: the removed function is not named');
  delete(fullfile(tmp, '+ricemath', '+blackhole', 'kerr_isco_radius_rg_propagate.m'));
  gone = coverage_missing(header, tmp);
  assert(any(strcmp(gone, 'kerr_isco_radius_rg_propagate')), 'coverage: the removed form is not named');
  delete(fullfile(tmp, '+ricemath', '+blackhole', 'kerr_horizon_radius_rg.m'));
  gone = coverage_missing(header, tmp);
  assert(any(strcmp(gone, 'batch_horizon_radius_rg')), 'coverage: the removed batch equivalent is not named');
  delete(fullfile(tmp, '+ricemath', '+blackhole', 'settings_validate.m'));
  gone = coverage_missing(header, tmp);
  assert(any(strcmp(gone, 'settings_validate')), 'coverage: the removed validator is not named');
  % "not written yet" is no reason.
  fid = fopen(fullfile(tmp, 'README.md'), 'w');
  fprintf(fid, '- `tde_tidal_radius`: not written yet\n');
  fclose(fid);
  assert(any(strcmp(coverage_missing(header, tmp), 'tde_tidal_radius')), 'coverage: "not written yet" was accepted');
  fid = fopen(fullfile(tmp, 'README.md'), 'w');
  fprintf(fid, '- `tde_tidal_radius`: needs a table that has no MATLAB form\n');
  fclose(fid);
  assert(~any(strcmp(coverage_missing(header, tmp), 'tde_tidal_radius')), 'coverage: a reason was refused');
  printf('coverage: ok\n');
end
function r = ricemath_root_()
  r = repo_root_();
end
