{$mode objfpc}{$H+}
program RangePatterns;

function Grade(Score: Integer): string;
begin
  case Score of
    90..100: Result := 'A';
    80..89:  Result := 'B';
    0..79:   Result := 'C';
  else
    Result := 'Invalid';
  end;
end;

begin
  WriteLn(Grade(95));
  WriteLn(Grade(80));
  WriteLn(Grade(65));
end.
