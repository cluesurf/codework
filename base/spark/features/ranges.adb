procedure Ranges with SPARK_Mode => On is
   function Sum_Even_Range
     (First, Last : Natural;
      Step        : Positive) return Natural with
      Pre => First <= Last and then Last <= 1_000
   is
      Total : Natural := 0;
   begin
      for Value in First .. Last loop
         pragma Loop_Invariant (Total <= (Value - First) * Last);
         if (Value - First) mod Step = 0 then
            Total := Total + Value;
         end if;
      end loop;
      return Total;
   end Sum_Even_Range;
begin
   pragma Assert (Sum_Even_Range (2, 10, 2) = 30);
end Ranges;
