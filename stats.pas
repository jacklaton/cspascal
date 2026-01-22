program stats;
uses csp, crt;
var
  alist : list;
  n : integer;
begin
  clrscr;
  repeat
  writeln('Enter the ammount of numbers you want.');
  readln(n);
  if (n > size) or (n <= 0) then
  writeln('Your number must be between 1 and 255.');
  until (n > 0) and (n <= size);
  randomlist(alist, n);
  writeln('Your list is; ');
  printlist(alist);
  writeln('You
  r sorted list is; ');
  Bubblesort(alist);
  printlist(alist);
  writeln('The sum of your list is; ');
  writeln(sum(alist));
  writeln('The average of your list is; ');
  writeln(average(alist):3:2);
  Writeln('The median of your list is; ');
  writeln(median(alist):3:2 );
  writeln('What number are you looking for?');
  readln(n);
  Writeln('Linear Search...');
  if
  readln;
end.