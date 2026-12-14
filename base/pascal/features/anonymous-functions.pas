{$mode objfpc}{$H+}
{$modeswitch functionreferences}
{$modeswitch anonymousfunctions}
program AnonymousFunctions;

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
  AddFive, AddTen: TIntTransform;
begin
  AddFive := MakeAdder(5);
  AddTen := MakeAdder(10);
  WriteLn(AddFive(7));
  WriteLn(AddTen(3));
end.
