procedure Conditional_Expressions with SPARK_Mode => On is
   function Classify (Temp : Integer) return String is
      Tier : constant String :=
        (if Temp >= 30 then "hot"
         elsif Temp >= 15 then "mild"
         else "cold");
   begin
      return Tier;
   end Classify;
begin
   pragma Assert (Classify (32) = "hot");
   pragma Assert (Classify (20) = "mild");
   pragma Assert (Classify (5) = "cold");
end Conditional_Expressions;
