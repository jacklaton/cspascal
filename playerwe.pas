program AverageWeight;

uses crt;

CONST
  MAXSIZE = 20;

Type
  List = array[1..MAXSIZE] of real;

VAR
  weights : List;
  teamSize : integer;
  average : real;
  sum : real;
  i, x : integer;

BEGIN
clrscr;
  Writeln('How many players are on your team?');
  Readln(teamSize);
  for i := 1 to teamSize do
    BEGIN
    Writeln('What is the weight of player ',i,'?');
    Readln(weights[i]);
    END;
    sum := 0;
    for i := 1 to teamsize do
    sum := weights[i] + sum;
    Writeln('The total weight of your players is ',sum,'.');
    Writeln('The average weight of your players is ',sum / teamsize,'.');
    readln(x);
END.