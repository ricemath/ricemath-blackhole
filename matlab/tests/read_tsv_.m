function rows = read_tsv_(path)
% The lines of a tab separated file as a cell array of cell arrays of text (empty cells kept).
  text = fileread(path);
  lines = strsplit(text, "\n");
  rows = {};
  for i = 1:numel(lines)
    if isempty(lines{i}), continue; end
    rows{end + 1} = strsplit(lines{i}, "\t", 'CollapseDelimiters', false); %#ok<AGROW>
  end
end
