program LocalInference;

{$APPTYPE CONSOLE}

function Summarize: Integer;
begin
  var Count := 42;
  var Scores := TArray<Double>.Create(1.5, 2.5);
  Result := Count + Length(Scores);
end;

begin
  WriteLn(Summarize);
end.
