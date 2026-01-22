program testRandom;

uses csp, crt;
var
  myList : list;
  n : integer;

function smallest(alist : list) : integer;
var

  i, min : integer;
begin
  min := alist[1];
  for i := 2 to length(alist) do
  begin
  if alist[i] < min then min := alist[i]
  end;
  smallest := min

end;

begin
  clrscr;
  repeat
    writeln('How many elements do you want?');
    readln(n);
    if (n <= 0) or (n > 100) then
      writeln('Your answer should be between 0 and ', 100);
  until (n > 0) and (n <= 100);
  RandomList(myList, n);
  PrintList(myList);
  writeln('the smallest integer is ', smallest(mylist));
  writeln('The sorted list is;');
  BubbleSort(mylist);
  printlist(mylist);
  readln;
end.