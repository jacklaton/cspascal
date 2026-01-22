program datatypes;

uses crt;

var
  s : shortint;
  b : byte;
  c : char;
  i : integer;

begin
clrscr;
  c := 'C';
  Writeln(c, ' = ', ord(c));
  b := $FF;
  Writeln('b = ', b);
  b := b + 1;
  writeln('b = ', b);
  s := 127;
  Writeln('s = ', s);
  s := s + 1;
  writeln('s = ', s);
  i := $7FFF;
  Writeln('i = ',i);
  i := i + 1;
  writeln('i = ',i);

  readln(c);
end.