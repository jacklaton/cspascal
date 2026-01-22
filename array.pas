program arrays;

type
  list = array [1..10] of integer;

var
  mylist : list;

  i : integer;

  max, min : integer;

function minlist(alist :list) : integer;

  var
    min, i : integer;

  begin
    min := mylist[1];
    for i := 2 to 10 do
      if min > mylist[i] then min := mylist[i];

    minlist := min;
  end;
begin;
  randomize;
  for i := 1 to 10 do
    readln(mylist[i]);

  max := mylist[1];
  min := mylist[1];

  for i := 1 to 10 do

  begin
    if max <  mylist[i] then max := mylist[i];
    write(mylist[i], ' ');
  end;

  writeln(' ');
  writeln('Max of list is ', max);
  writeln('Min of list is ', minlist(mylist) );
  readln(i);
end.