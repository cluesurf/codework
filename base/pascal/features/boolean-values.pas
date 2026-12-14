{$mode objfpc}{$H+}
program BooleanValues;

var
  IsReady, HasError: Boolean;
begin
  IsReady := True;
  HasError := False;
  WriteLn(IsReady and (not HasError));
  WriteLn((not IsReady) or HasError);
  WriteLn(HasError or (3 > 5));
  // if 1 then WriteLn('invalid'); // Compile error: Boolean expression expected
end.
