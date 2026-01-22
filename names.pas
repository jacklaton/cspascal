program names;

uses crt;

var
  name : string;
  hobby : string;

begin

clrscr;

  name := 'Demarcus Cousins III';
  hobby := 'six seven pranks at McDonalds';
  Writeln('Hello, ',name, ', I also like ',hobby,'.');
  Readln(name);
end.