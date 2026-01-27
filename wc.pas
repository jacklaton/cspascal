program wc;
uses CopyUnit;

var
  nc, nl, nw : integer;
  c : character;
  inword : boolean;

begin
  nc := 0;
  nl := 0;
  nw := 0;
  inword := false;
  while(getc(c) <> ENDFILE) DO
  BEGIN
    nc := nc + 1;
    if c = NEWLINE then nl := nl + 1;

    if (c = BLANK) or (c = NEWLINE) or (c = TAB) then inword := false
    else if inword = false then
    begin
      nw := nw + 1;
      inword := true;
    end;

  END;
  Writeln('Number of characters: ', nc);
  Writeln('Number of lines:      ', nl);
  Writeln('Number of words:      ', nw);
end.
