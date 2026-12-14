procedure Loop_Invariants with SPARK_Mode => On is
   function Sum_Up_To (N : Natural) return Natural with
      Pre  => N <= 10_000,
      Post => Sum_Up_To'Result = Integer (N) * (Integer (N) - 1) / 2
   is
      I     : Natural := 0;
      Total : Natural := 0;
   begin
      while I < N loop
         Total := Total + I;
         I := I + 1;
         pragma Loop_Invariant (I in 0 .. N);
         pragma Loop_Invariant (Total = Integer (I) * (Integer (I) - 1) / 2);
         pragma Loop_Variant (Increases => I);
      end loop;
      return Total;
   end Sum_Up_To;
begin
   pragma Assert (Sum_Up_To (5) = 10);
   pragma Assert (Sum_Up_To (0) = 0);
end Loop_Invariants;
