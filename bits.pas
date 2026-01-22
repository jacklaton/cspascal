program bits;

var
  i : word;

begin;
  i := 1;
  while i <> 0 do
    begin
      writeln(i);
      i:= i + 1;
    end;
  Writeln('Out of loop, i = ',i);
  readln(i)
end.