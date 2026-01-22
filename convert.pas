program convert;
uses crt;
var
  i : integer;
  c : char;
  s : string;

function isDigit(c : CHAR) : BOOLEAN;
  begin
    if (c >= '0') and (c <= '9') then isDigit := true
    else isDigit := false;
  end;

function ctoi(c : char) : integer;
  begin
    if isDigit(c) then
      ctoi := ord(c) - 48
    else
      ctoi := -1;
  end;

function atoi(s : string) : integer;
  var
    i, val : integer;
  begin
    i := 0;
    while not (isDigit(s[i])) and (i <= length(s)) do
      i := i + 1;
    val := 0;
    while (isDigit(s[i])) and (i <= length(s)) do
    begin
      val := ctoi(s[i]) + 10*val;
      i := i + 1;
    end;
    atoi := val;
  end;

function itoa(val : integer) : string;
var
  s : string;
begin
  s := '';
  repeat
    s := chr(val MOD 10 + 48) + s;
    val := val div 10
    until val = 0;
  itoa := s;
end;

begin
  clrscr;
  writeln(atoi('41'));
  writeln(itoa(67));
  Readln;
end.