procedure Assertions with SPARK_Mode => On is
   function Positive_Ratio (Numerator, Denominator : Integer) return Integer with
      Pre => Denominator > 0
   is
   begin
      pragma Assert (Denominator > 0);
      return Numerator / Denominator;
   end Positive_Ratio;
begin
   pragma Assert (Positive_Ratio (10, 2) = 5);
end Assertions;
