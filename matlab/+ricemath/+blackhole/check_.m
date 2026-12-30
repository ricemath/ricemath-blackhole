function res = check_(res)
% Turns a failure struct of the gateway into the error ricemath:blackhole:<kind>; gives other results back.
  if ~isstruct(res), return; end
  kinds = containers.Map({1, 2, 3, 4, 10, 11, 20, 21, 22, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39}, ...
    {'NullPointer', 'Internal', 'BadArgument', 'BufferTooSmall', 'OutOfRange', 'NotFinite', 'BadStdDev', ...
     'BadCorrelation', 'Unavailable', 'UnknownKey', 'UnknownSet', 'BadNumber', 'OutOfRange', 'NegativeStdDev', ...
     'BadSyntax', 'TooDeep', 'DuplicateKey', 'DuplicateSection', 'NotSupported'});
  if isKey(kinds, res.status)
    kind = kinds(res.status);
  else
    kind = sprintf('Status%d', res.status);
  end
  ricemath.blackhole.fail_(kind, res.argument, res.reason, res.index, res.line);
end
