program teststrings;
uses csp, crt;
  var
    s : string;
begin
  if prefix('hello', 10) = 'hello' then writeln('pass')
  else writeln('fail');
  if substring('hello', 3, 10) = 'llo' then writeln('pass')
  else writeln('fail');
  if substring('hello', 7, 3) = '' then writeln('pass')
  else writeln('fail');
  readln(s);
end.