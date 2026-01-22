program lettergrader(input, output);
uses crt;

var
  Grade : integer;
  Letter : char;
  x, y : integer;

function ClassifyLetter(Grade : integer) : char;
  begin
    if (Grade <= 60) and (Grade >= 1) then ClassifyLetter := 'f'
    else if (Grade >= 61) and (Grade <= 70) then ClassifyLetter := 'd'
    else if (Grade >= 71) and (Grade <= 80) then ClassifyLetter := 'c'
    else if (Grade <= 81) and (Grade >= 90) then ClassifyLetter := 'b'
    else if (Grade >= 91) and (Grade <= 100) then ClassifyLetter := 'a'
    else if (Grade <= 1) or (Grade >= 101) then ClassifyLetter := 't'
  end;

procedure PrintLetterGrade(Letter : char);
  begin
    if Letter = 'f' then writeln('Your letter grade is an F.')
    else if Letter = 'd' then writeln('Your letter grade is a D.')
    else if Letter = 'c' then writeln('Your letter grade is a C.')
    else if Letter = 'b' then writeln('Your letter grade is a B.')
    else if Letter = 'a' then writeln('Your letter grade is an A.')
    else if Letter = 't' then writeln('Your input is invalid, nerd.')
  end;

begin
  clrscr;
    x := 1;
    y := 1;
  repeat
    writeln('What is your percent grade for period ',x,'?');
    readln(Grade);
    Letter := ClassifyLetter(Grade);
    PrintLetterGrade(Letter);

    if Letter = 't' then x := x
    else x := x + y
  until x = 8;
  writeln('Have fun being studious, twin!');
  readln(Grade);
  end.
