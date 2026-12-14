procedure Floating_Point_Numbers with SPARK_Mode => On is
   function Circle_Area (Radius : Long_Float) return Long_Float is
      (3.141592653589793 * Radius * Radius)
   with
      Pre => Radius in 0.0 .. 1_000.0;

   -- SPARK proves finite floats free of NaN/Inf; Ada inspects IEEE-754 specials.
   procedure Check_IEEE_Specials with SPARK_Mode => Off is
      Zero : constant Long_Float := 0.0;
      Inf  : constant Long_Float := 1.0 / Zero;
      Nan  : constant Long_Float := Zero / Zero;
   begin
      pragma Assert (Inf > 1.0e300);
      pragma Assert (Nan /= Nan);
   end Check_IEEE_Specials;

   Area : constant Long_Float := Circle_Area (2.5);
begin
   pragma Assert (abs (Area - 19.634954084936208) < 1.0e-12);
   Check_IEEE_Specials;
end Floating_Point_Numbers;
