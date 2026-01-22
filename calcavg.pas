program CalcAvg;

uses crt;

CONST
  MAXSIZE = 20;

TYPE
  List = array[1..MAXSIZE] of integer;

VAR
  Assignments, x, i, sum : integer;
  Grades : List;
  average : real;
  LetterGrade : char;

function GetLetter(Average : REAL) : char;
  begin;
  If (Average >= 0) and (Average <= 59) then LetterGrade := 'F'
  Else If (Average >= 60) and (Average <= 69) then LetterGrade := 'D'
  Else If (Average >= 70) and (Average <= 79) then LetterGrade := 'C'
  Else If (Average >= 80) and (Average <= 89) then LetterGrade := 'B'
  Else LetterGrade := 'A';
  If (LetterGrade = 'A') or (LetterGrade = 'F') then Writeln('Your Letter Grade is an ',LetterGrade,' for this class!')
  Else Writeln('Your letter grade is a ',LetterGrade,' for this class.');
  end;

Begin
Clrscr;
  sum := 0;
  Writeln('How many assignments have you had?');
  Readln(Assignments);
  For i := 1 to Assignments Do
  Begin;
  Repeat
  Writeln('What is the grade for assignment ',i,'? Round to the nearest whole number.');
  Readln(Grades[i]);
  if (Grades[i] < 0) or (Grades[i] > 100) then writeln('Incorrect input nerd. (No grades above 100.)');
  until (Grades[i] >= 0) and (Grades[i] <= 100);
  sum := sum + Grades[i];
  end;
  Average := sum/Assignments;
  Writeln('The average of your grades are',Average,'.');
  GetLetter(Average);
  Readln(x)
end.