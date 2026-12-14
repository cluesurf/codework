procedure Postconditions with SPARK_Mode => On is
   function Abs_Val (X : Integer) return Integer with
      Pre  => X > Integer'First,
      Post => Abs_Val'Result >= 0
              and then (Abs_Val'Result = X or else Abs_Val'Result = -X)
   is
   begin
      if X < 0 then
         return -X;
      else
         return X;
      end if;
   end Abs_Val;
begin
   pragma Assert (Abs_Val (-7) = 7);
   pragma Assert (Abs_Val (4) = 4);
end Postconditions;
