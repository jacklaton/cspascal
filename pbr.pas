program passbyreference;

uses crt;

var
  m, n : integer;
  s1, s2 : string;
  c1, c2 : char;

procedure myupcase(var c : char);
  begin
    if (c >= 'a') and (c <= 'z') then
      c := chr(ord(c) - 32);
  end;
begin
clrscr;
  c1 := 'a';
  c2 := upcase(c1);
  Writeln(c1, ' -> ', c2);
  myupcase(c1);
  writeln(c1);
  s1 := '123';
  val('123', n, m);
  writeln(n, ' + 1 = ', n + 1);
  str(6741, s2);
  writeln('Your number was ' + s2);
  readln(m);
end.