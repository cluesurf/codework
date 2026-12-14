program AssociativeArrays;

{$APPTYPE CONSOLE}

uses
  System.Generics.Collections;

var
  Scores: TDictionary<string, Integer>;
begin
  Scores := TDictionary<string, Integer>.Create;
  try
    Scores.Add('ada', 95);
    Scores.Add('lin', 88);
    Scores.Add('sam', 91);
    Scores['lin'] := 92;
    WriteLn(Scores['lin']);
    WriteLn(Scores['ada']);
  finally
    Scores.Free;
  end;
end.
