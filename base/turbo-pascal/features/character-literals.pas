program CharacterLiterals;
var
  letter, omega: Char;
  omegaUnicode: Word;
begin
  letter := 'A';
  omega := #234; { CP437 Greek omega }
  omegaUnicode := $03A9;
  WriteLn(letter, ' -> ', Ord(letter));
  WriteLn(Ord(omega), ' (Unicode ', omegaUnicode, ')');
end.
