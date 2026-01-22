program userinput;

  uses crt;

  var
    number, i, x, y : integer;


  Function GetValue : integer;
    var
      number : integer;
   function Valid(a :integer) : boolean;
     begin
      Valid := (number <= 50) and (number >= 0);
     end;
   begin
    repeat
      Writeln('Type a number between 0 and 50.');
       Readln(number);
        if (number <= -1) or (number >= 51)
         then writeln('Incorrect Input.')
          else writeln('YAY.');
    end;
begin

  clrscr;
  Writeln('How many numbers will you enter? :P');
  read(x)
  for i := 1 to x do
  y := GetValue;
    readln(number);

end.