PROGRAM circles;  { Draw 10 circles with random center and random radius on screen }
USES graph;
VAR
  gm, gd, x : INTEGER;

BEGIN
  gd := Detect;
  x := 1;
  InitGraph(gd, gm, 'C:\TPWDB\BGI');
  randomize;

  for x := 0 to 10 do
  begin
  setcolor(random(16));
  circle(random(640), random(480), random(100));
  end;

  readln(x);
  CloseGraph;

END.
