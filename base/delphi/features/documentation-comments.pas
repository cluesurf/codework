program DocumentationComments;

{$APPTYPE CONSOLE}

/// <summary>Doubles the supplied integer.</summary>
/// <param name="N">The integer value to multiply by 2.</param>
/// <returns>The value 2 * N.</returns>
function Double(N: Integer): Integer;
begin
  Result := N * 2;
end;

begin
  WriteLn(Double(6));
end.
