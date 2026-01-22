program sort;
uses csp, crt;
var
  alist : list;
  i, j, temp : integer;

begin
  clrscr;
  randomList(alist, 10);
  writeln('Unsorted;');
  printlist(alist);
  readln;
  writeln('Sorted;');
  bubblesort(alist);
  printlist(alist);
  readln;
end.