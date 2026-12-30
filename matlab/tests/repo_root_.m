function r = repo_root_()
% The repository root: the folder above matlab/.
  here = fileparts(mfilename('fullpath'));
  r = fileparts(fileparts(here));
end
