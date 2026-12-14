with Ada.Numerics.Elementary_Functions;

procedure Nested_Functions with SPARK_Mode => On is
   function Hypotenuse (Width, Height : Float) return Float with
      Pre => Width in 0.0 .. 1_000.0 and then Height in 0.0 .. 1_000.0
   is
      function Square (Value : Float) return Float is (Value * Value);
   begin
      return Ada.Numerics.Elementary_Functions.Sqrt
        (Square (Width) + Square (Height));
   end Hypotenuse;
begin
   pragma Assert (abs (Hypotenuse (3.0, 4.0) - 5.0) < 1.0e-5);
   pragma Assert (abs (Hypotenuse (5.0, 12.0) - 13.0) < 1.0e-5);
end Nested_Functions;
