{$mode objfpc}{$H+}
program ConditionalExpressions;

uses
  StrUtils;

function Classify(Temperature: Integer): string;
begin
  Result := IfThen(Temperature >= 30, 'hot',
            IfThen(Temperature >= 15, 'mild', 'cold'));
end;

begin
  WriteLn(Classify(32));
  WriteLn(Classify(20));
  WriteLn(Classify(5));
end.
