procedure Preconditions with SPARK_Mode => On is
   function Safe_Div (A, B : Integer) return Integer with
      Pre  => B /= 0 and then not (A = Integer'First and then B = -1),
      Post => Safe_Div'Result = A / B
   is
   begin
      return A / B;
   end Safe_Div;

   A      : constant Integer := 10;
   B      : constant Integer := 2;
   Result : Integer := 0;
begin
   if B /= 0 then
      Result := Safe_Div (A, B);
   end if;
   -- An unguarded Safe_Div (10, 0) fails SPARK precondition verification.
   pragma Assert (Result = 5);
end Preconditions;
