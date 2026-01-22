program RandList;
uses csp, crt;
var
  mylist : list;
  i : integer;
begin
  clrscr;
  randomize;
  for i := 1 to 20 do
    append(mylist, random(67) + 1);
  printlist(mylist);

  for i := 1 to 20 do
  if mylist[i] = 67 then
  writeln('67 DIDDY BLUD MANGO!!!!')
  else write('');
  readln;
end.