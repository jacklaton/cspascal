Program Graphics;
uses Graph, Crt;
type
  triangle = array[1..4] of PointType;
var
  Gd, Gm : Integer;
  c : Char;
  x, y, i : Integer;
  MyColor, NumColor : word;
  MyTri : Triangle;
begin
  Gd := Detect;
  InitGraph(Gd, Gm, 'C:\DOS\TP7\BGI');
  SetColor(Red);
  x := 0;
  y := 0;
  NumColor := GetMaxColor;
  Randomize;
  REPEAT
    for i := 1 to 3 do
    begin
      MyTri[i].X := random(640);
      MyTri[i].Y := Random(480);
    end;
    MyColor := Random(NumColor);
    SetColor(MyColor);
    MyTri[4] := MyTri[1];
    SetFillStyle(11, MyColor);
    FillPoly(4, MyTri);
  until KeyPressed;

  Repeat
    if KeyPressed then
    begin
      c := ReadKey;
      ClearDevice;
      case c of
        'w' : y := y - 5;
        's' : y := y + 5;
        'a' : x := x - 5;
        'd' : x := x + 5;
      end;
      Circle(x + 150, y + 150, 50);
    end;
  Until c = 'q';
  CloseGraph;
end.
