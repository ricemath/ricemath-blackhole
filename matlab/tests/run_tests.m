% Runs all tests; any failure stops with an error. The folder of rmb_mex is the first argument of the shell script.
here = fileparts(mfilename('fullpath'));
addpath(here);
addpath(fileparts(here));
test_coverage();
test_functions();
test_batch_equivalents();
test_settings();
test_readme();
printf('matlab package: tests passed\n');
