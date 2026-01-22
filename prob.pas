program probability;
uses crt;
var
  i : integer;
  p : integer;
begin
  clrscr;
  randomize;
  for i := 1 to 20 do
  begin
  p := random(10);

  if p >= 8 then writeln('red')
  else if p >= 3 then writeln('blue')
  else writeln ('yellow');
  end;

  readln;
end.