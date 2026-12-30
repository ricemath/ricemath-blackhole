function fail_(kind, argument, reason, index, line)
% Raises the error ricemath:blackhole:<kind>. The message names the argument.
  if nargin < 4, index = 0; end
  if nargin < 5, line = 0; end
  where = '';
  if index > 0, where = sprintf(' (element %d)', index); end
  if line > 0, where = [where sprintf(' (line %d)', line)]; end
  arg = '';
  if ~isempty(argument), arg = sprintf(' (%s)', argument); end
  error(['ricemath:blackhole:' kind], '%s: %s%s%s', kind, reason, arg, where);
end
