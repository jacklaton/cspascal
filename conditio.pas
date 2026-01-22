program conditionals;

var
   num, guess, i : integer;

begin
   randomize;
   num := random(10);

   repeat
     write('Guess a number between 0 and 10. ');
     read(guess);

     if num = guess then writeln('You got it! :)')
     else if num < guess then writeln('Try again, too high.')
     else if num > guess then writeln('Try again, too low.');
   until num = guess;

   read(guess);
end.