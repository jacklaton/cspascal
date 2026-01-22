 PROGRAM userinput;
 const
   size = 7;
 type
   GradeList = Array[size] of integer;
 uses crt;
VAR
  n, times, i, sum, : INTEGER;
  grades : GradeList;

FUNCTION GetValue : INTEGER;
  VAR
    num : integer;
  FUNCTION Valid(a, low, high : INTEGER) : Boolean;
    BEGIN
      Valid := (a >= low) AND (a <= high) { in between 0 and 50 }
    END;
  BEGIN
    REPEAT
    Write('Enter a number between ', low, 'and ', high);
    Read(num);
    IF NOT Valid(num, low, high) THEN Writeln('Try again');
    UNTIL Valid(num, low, high);
    GetValue := num;
  END;

BEGIN
  clrscr;
{ Ask the user how many numbers they will enter }
{ Loop that many times }
{ Sum up all the numbers the user gives }
  Times := GetValue(4, 7);
  sum := 0;
  FOR i := 1 TO times DO
  BEGIN
    grades[i] := GetValue(0, 100);
  END;

  for i= 1 to times do sum := sum + grades[i];

  Writeln('The sum of all your numbers is ',sum);
  Writeln('The average is ', sum/times);
  Read(n);
END.