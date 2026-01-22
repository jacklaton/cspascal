PROGRAM randarray(output);
{ Create an array type and variable }
uses crt;
CONST
  SIZE = 40;
TYPE
  List = ARRAY[1..SIZE] OF INTEGER;
VAR
  arr : List;
  i, sum : INTEGER;
BEGIN
clrscr;
  Randomize;

  FOR i := 1 TO SIZE DO arr[i] := Random(100);

  { Write a FOR loop to print each element of the array }
  FOR i := round(SIZE/2) + 1 TO SIZE DO Writeln('Arr[',i,'] = ',arr[i]);

  sum := 0;
  FOR i := 1 TO SIZE DO sum := sum + arr[i];
  Writeln('Sum = ', sum);

  Read(arr[1]);
END.