program strings;
uses crt;
var
  name, msg : string;
  age : integer;

begin
clrscr;
    Writeln('What is your name?');
    Readln(name);
    Writeln('How old are you?');
    Readln(age);
    msg := 'Greetings, ' + name + ', you are ';
    Writeln(msg, age,' years old.');
    Writeln('Your message is ', length(msg)55, ' characters long.');
    Readln(age);



end.
