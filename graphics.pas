program grapics;
uses graph;
var
   gd, gm : integer;
begin
   gd := detect;
   initgraph(gd, gm, 'C:\TPWDB\BGI');

   setcolor(8);
   rectangle(100, 100, 350, 400);

   setcolor(8);
   rectangle(100, 400, 350, 3);

   readln(gd);
   closegraph;
end.