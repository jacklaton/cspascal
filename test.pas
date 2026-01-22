program test;
uses csp, crt;

var
  i : integer;
  s : string;
  myList : List;

begin
  clrscr;
  Writeln('Concat("Mr", "Murry") = ', Concat('Mr','Murry'));
  Writeln('Concat("Hello ", "World!") = ', Concat('Hello ','World!'));
  Writeln('Concat("Mcintosh", "High School") = ', Concat('Mcintosh','High School'));
  Writeln('Pow(2,2) = ', Pow(2,2));
  Writeln('Pow(3,3) = ', Pow(3,3));
  Writeln('Pow(4,2) = ', Pow(4,2));
  Writeln('Pow(5,1) = ', Pow(5,1));
  Writeln('Pow(2,0) = ', Pow(2,0));
  Writeln('Pow(2,-2) = ', Pow(2,-2));
  Writeln('Len("murry") = ', Len('murry'));
  Writeln('Len("McIntosh") = ', Len('McIntosh'));
  Writeln('Len("") = ', Len(''));
  Writeln('Reverse("Hello") = ', reverse('Hello'));
  Writeln('Reverse("October") = ', reverse('October'));
  Writeln('Reverse("Mcintosh") = ', reverse('Mcintosh'));
  Writeln('Prefix("Minecraft", 4) = ', prefix('Minecraft', 4));
  Writeln('Prefix("Murry", 3) = ', prefix('Murry', 3));
  Writeln('Prefix("McIntosh", 5) = ', prefix('Mcintosh', 5));
  Writeln('Substring("Watermelon", 2, 6) = ', Substring('Watermelon', 2, 6));
  Writeln('Substring("McIntosh", 2, 3) = ', Substring('McIntosh', 2, 3));
  Writeln('Substring("Mango", 2, 3) = ', Substring('Mango', 2, 3));
  Writeln('Length = ', Length(myList));
  append(mylist, 5);
  append(mylist, 8);
  append(mylist, -50);
  append(mylist, 16);
  writeln('Length of list = ', length(mylist));

   printlist(mylist);

  append(mylist, 67);
  append(mylist, 3);

  printlist(mylist);
  Writeln('Sorted list;');
  BubbleSort(mylist);
  printlist(mylist);

  readln(s);
end.