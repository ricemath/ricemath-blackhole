function test_readme()
% The user page has the mark; its example gives the output that the page shows.
  text = fileread(fullfile(repo_root_(), 'matlab', 'README.md'));
  assert(~isempty(strfind(text, '<!-- user-page -->')), 'no user-page mark');
  tok = regexp(text, '## Example\n\n```matlab\n(.*?)```', 'tokens', 'once');
  code = tok{1};
  tok = regexp(text, '```text\n(.*?)```', 'tokens', 'once');
  want = tok{1};
  got = evalc(code);
  assert(strcmp(strtrim(got), strtrim(want)), 'README example output differs:\n%s\n--- page:\n%s', got, want);
  printf('readme: ok\n');
end
