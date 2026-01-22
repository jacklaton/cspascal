program sub;

uses crt;

var
  s1, s2 : string;
  i, j : integer;

function substring(s : string; length : integer) : string;
  var
    i : integer;
    temps : string;
  begin
    for i := 1 to length do
      temps[i] := s[i + 2];
    temps[0] := chr(length);
    substring := temps;
  end;

begin

  clrscr;

    s1 := substring('HelloMrMurryYouSuck', 17);
    Writeln('HelloMrMurryYouSuck -> ', s1);
    read(i);
end.