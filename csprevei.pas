program scpreview;
uses crt;
const
  size = 20;
type
  list = array[0..size] of integer;
var
  mylist, mylist2 : list;
  i, j, n : integer;
begin
  clrscr;
  randomize;
  for i := 1 to size do
    myList[i] := random(50);
  myList[0] := size;
  for i := 1 to size do
    writeln('MyList[', i, '] = ',mylist[i]);

  n := 0;
  for i := 1 to size do
    n := n + mylist[i];
    writeln(n);

  readln;
end.