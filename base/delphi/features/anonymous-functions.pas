program AnonymousFunctions;

{$APPTYPE CONSOLE}

type
  TIntTransform = reference to function(Value: Integer): Integer;

function MakeAdder(Step: Integer): TIntTransform;
begin
  Result := function(Value: Integer): Integer
    begin
      Result := Value + Step;
    end;
end;

var
  AddFive: TIntTransform;
begin
  AddFive := MakeAdder(5);
  WriteLn(AddFive(7));
  WriteLn(MakeAdder(10)(3));
end.
