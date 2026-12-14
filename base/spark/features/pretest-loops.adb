procedure Pretest_Loops with SPARK_Mode => On is
   function Halvings (N : Positive) return Natural is
      Value : Positive := N;
      Steps : Natural := 0;
   begin
      while Value > 1 loop
         pragma Loop_Variant (Decreases => Value);
         Value := Value / 2;
         Steps := Steps + 1;
      end loop;
      return Steps;
   end Halvings;
begin
   pragma Assert (Halvings (16) = 4);
   pragma Assert (Halvings (1) = 0);
end Pretest_Loops;
