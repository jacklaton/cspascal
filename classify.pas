program ageclassifier(input, output);
uses crt;

var
  age : integer;
  class : char;
  x, y : integer;

function ClassifyAge(age : integer) : char;
  begin
    if (age <= 12) and (age >= 1) then ClassifyAge := 'c'
    else if (age >= 13) and (age <= 19) then ClassifyAge := 't'
    else if (age >= 20) and (age <= 120) then ClassifyAge := 'a'
    else if (age <= 0) or (age >= 121) then ClassifyAge := 'd'
  end;

procedure PrintAgeClass(Class : char);
  begin
    if class = 'c' then writeln('You are a lil bro. Inputs left = ',x)
    else if class = 't' then writeln('You are a twin, twin. Inputs left = ',x)
    else if class = 'a' then writeln('You are an unc. Inputs left = ' ,x)
    else if class = 'd' then writeln('False Input, Try again. Inputs left = ' ,x)
  end;

begin
  clrscr;
    x := 0;
    y := 1;
  repeat
    writeln('What is your age?');
    readln(age);
    class := ClassifyAge(age);
    PrintAgeClass(class);

    if class = 'd' then x := x
    else x := x + y
  until x = 5;
  writeln('Thanks for participating, twin!');
  readln(age);
  end.
