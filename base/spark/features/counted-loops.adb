procedure Counted_Loops with SPARK_Mode => On is
   function Sum_Squares (First, Last : Natural) return Natural with
      Pre => First <= Last and then Last <= 100
   is
      Total : Natural := 0;
   begin
      for I in First .. Last loop
         pragma Loop_Invariant (Total <= (I - First) * Last * Last);
         Total := Total + I * I;
      end loop;
      return Total;
   end Sum_Squares;
begin
   pragma Assert (Sum_Squares (1, 5) = 55);
   pragma Assert (Sum_Squares (1, 3) = 14);
end Counted_Loops;
