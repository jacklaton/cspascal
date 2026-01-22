unit csp;

interface

const
  size = 255;

type
  list = array[0..size] of integer;

{string functions}
function Pow(n, p : integer) : integer;
function len(s : string) : integer;
function concat(s1, s2 : string) : string;
function Reverse(s : string) : string;
function Prefix(s : string; n : integer) : string;
function Substring(s : string; start, n : integer) : string;
function Length(aList : list) : integer;

{list functions\procedures for CSP exam}
procedure Append(var aList : list; value : integer);
procedure PrintList(alist : list);
procedure insert(var aList : list; i, value : integer);
procedure Remove(var aList : list; i : integer);
function Sum(aList : list) : integer;
function Average(var aList : list) : real;
procedure RandomList(var aList : list; n : integer);
procedure BubbleSort(var alist : list);
function Median(var alist : list) : real;
function IsIncreasing(alist : list) : boolean;
function BinarySearch(alist : list; value : integer) : boolean;
function LinearSearch(alist : list; value : integer) : boolean;
procedure swap(var a, b : integer);
procedure Selectionsort(var alist : list);

implementation

procedure Selectionsort(var alist : list);
var
  i, j, min : integer;
begin
  for i := 1 to length(alist) - 1 do
  begin
    min := i;
    for j := i + 1 to length(alist) do
    begin
      if alist[j] < alist[min] then
      min := alist[j];
    end;
    swap(alist[i], alist[min]);
  end;
end;

procedure swap(var a, b : integer);
var
  temp := integer;
begin
  temp := a;
  a := b;
  b := temp;
end;

function LinearSearch(alist : list; value : integer): boolean;
  var
    i, count : integer;
    found : boolean;
  begin
    found := false;
    count := 0;
    for i := 1 to length(alist) do
    begin
      count := count + 1;
      if alist[i] = value then
      begin
        found := true;
        break;
      end;
    end;
    writeln('number of searches = ', count);
    linearsearch := found;
  end;

function BinarySearch(alist : list; value : integer) : boolean;
  var
    l, r, mid, count : integer;
    found : boolean;
  begin
    found := false;
    l := 1;
    r := length(alist);
    count := 0;
    repeat
      count := count + 1;
      mid := (1 + r) div 2;
      if alist[mid] = value then
        begin
          found := true;
          break;
        end
      else if alist[mid] < value then l := mid + 1
      else r := mid - 1;
    until l > r;
  writeln('Number of searches = ', count);
  BinarySearch := found;
end;

function IsIncreasing(alist : list) : boolean;
var
  i : integer;
  b : boolean;
  begin
    for i := 1 to (length(alist) - 1) do
      begin
        if (alist[i] <= alist[i + 1]) then
        b := true
        else if (alist[i] > alist[i + 1]) then
        b := false;
        break;
      end;
        IsIncreasing := b;
  end;

function Median(var alist : list) : real;
  var
    mid : integer;
  begin
    bubblesort(alist);
    if length(alist) mod 2 = 0 then
      median := (alist[(length(alist) div 2)] + alist[((length(alist) div 2) + 1)])/2
    else
      median := alist[(length(alist) div 2) + 1]
  end;

procedure BubbleSort(var alist : list);
var
  i, j : integer;
 begin
 for i := 1 to length(alist) - 1 do
    begin
      for j := 1 to length(alist) - i do
        if alist[j] > alist[j + 1] then
        begin
          swap(alist[j], alist[j + 1];
        end;
    end;
 end;

procedure RandomList(var aList : list; n : integer);
var
  i : integer;
begin
  randomize;
  for i := 1 to n do
    append(aList, random(100));
end;

function Average(var aList : list) : real;
begin;
Average := Sum(aList)/Length(alist);
end;

function sum(aList : list) : integer;
var
  i, total : integer;
begin
  total := 0;
  for i := 1 to length(aList) do
  total := total + (alist[i]);
  sum := total;
end;

procedure remove(var aList : list; i : integer);
 var
  index : integer;
begin
  if (i <= length(alist)) and (i > 0) then
  for index := i downto (length(alist) - 1) do
  alist[index] := alist[index + 1];
  aList[0] := length(alist) - 1;
end;

procedure insert(var aList : list; i, value : integer);
var
  index : integer;

begin
  if (i > length(aList)) then append(aList, value)
  else if i > 0 then
  begin
    alist[0] := alist[0] + 1;
    for index := length(alist) downto i do
      alist[index] := alist[index - 1];
    alist[i] := value;
  end;
end;

procedure PrintList(alist : list);
var
  i : integer;
   begin
     for i := 1 to length(alist)
  do writeln('Element ', i, ', = ',alist[i], ' ');
   end;

procedure Append(var aList: list; value : integer);
  begin
    aList[0] := Length(aList) + 1;
    aList[ Length(aList) ] := value
  end;

function Length(aList : list) : integer;
  begin
    length := aList[0];
  end;

function Substring(s : string; start, n : integer) : string;
  var
    i : integer;
    temps : string;
  begin
  if n > len(s) then n := len(s);
    temps[0] := chr(n);
    for i := 1 to n do
      temps[i] := s[i + start - 1];
      substring := temps;
  end;

function Prefix(s : string; n : integer) : string;
  var
    i : integer;
  begin
  if n > len(s) then n := len(s);
  prefix[0] := chr(n);
  for i := 1 to n do
    prefix[i] := s[i];
  end;

function Reverse(s : string) : string;
  var
    i : integer;
    temps : string;
  begin
  temps[0] := s[0];
    for i := 1 to Len(s) do
      temps[i] := s[(len(s) + 1) - i];

    Reverse := temps
  end;

function concat(s1, s2: string) : string;
  begin
    concat := s1 + s2;
  end;

function len(s : string) : integer;
  begin
    Len := ord(s[0]);
  end;

Function Pow(n, p : integer) : integer;
  var
    prod, i : integer;
  begin
  if p < 0 then prod := 0
  else
  begin
    prod := 1;
    for i := 1 to p do
    prod := prod*n;
  end;
  pow := prod
end;

end.