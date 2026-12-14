program BooleanValues;

{$APPTYPE CONSOLE}

const
  IsReady: Boolean = True;
  HasError: Boolean = False;

begin
  WriteLn(IsReady and (not HasError));
  WriteLn((not IsReady) or HasError);
  WriteLn(False or (3 > 5));
  // var Flag: Boolean := 1; // Compile error: Incompatible types 'Boolean' and 'Integer'
end.
