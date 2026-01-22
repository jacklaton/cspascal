program testinsert;

uses csp, crt;

var
  mylist : list;

begin
  clrscr;
    append(mylist, 5);
    append(mylist, 8);
    append(mylist, 12);
    append(mylist, 20);
  writeln('The original list was;');
      PrintList(mylist);
    insert(mylist, 2, -3);
    insert(mylist, 20, 67);
    insert(mylist, -3, 41);
  writeln('The new list is;');
      PrintList(mylist);
    remove(mylist, 3);
  Writeln('The new remove list is;');
      Printlist(mylist);
  Writeln('The sum of the list is ', sum(mylist));
  Writeln('The average of the list is ', average(mylist));
  readln(mylist[1]);

end.