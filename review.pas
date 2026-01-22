program review;
uses crt;
type
  Fraction = record
    num : integer;
    den : integer;
  end;
var
  f1, f2 : Fraction;
function Frac2String(f : fraction) : string;
var
  s1, s2 : string;
begin
  str(f.num, s1);
  str(f.den, s2);
  frac2string := s1 + '/' + s2;
end;
begin
clrscr;
  f1.num := 2;
  f1.den := 3;
  f2.num := 4;
  f2.den := 5;

  writeln('f1 is ',frac2string(f1));
  writeln('f2 is ',frac2string(f2));
  writeln('f1 x f2 is ',(f1.num * f2.num) , '/', f1.den * f2.den);
  writeln('f1 + f2 is ',((f1.num * f2.den) + (f2.num * f1.den)), '/', f1.den * f2.den);

  readln;

end.