program SoftballHeights(input, output);

USES crt;

const
  MAXSIZE = 22;
Type
  List = array[1..MAXSIZE] of integer;
var
  Heights : List;
  TeamNum, sum, i, read : integer;
  Average : real;


begin
clrscr;
  Writeln('How many players are on your team?');
  Readln(TeamNum);
  For i := 1 to TeamNum DO
  begin;
  Writeln('What is the height of player ',i,', in feet?');
  Readln(Heights[i]);
  end;
  For i := 1 to TeamNum do
  Begin;
  Writeln('The height of player ',i,' is ',Heights[i],'.');
  end;
  sum := 0;
  for i := 1 to TeamNum do
  sum := Heights[i] + sum;
  Writeln('The total height of your team is ',sum,' feet.');
  Writeln('The average height of your team is ',sum/TeamNum,' feet.');
  Readln(read);
end.