with Ada.Numerics.Elementary_Functions;
with Ada.Text_IO;

procedure Nested_Functions is
   function Hypotenuse (Width, Height : Float) return Float is
      function Square (Value : Float) return Float is
      begin
         return Value * Value;
      end Square;
   begin
      return Ada.Numerics.Elementary_Functions.Sqrt
        (Square (Width) + Square (Height));
   end Hypotenuse;
begin
   Ada.Text_IO.Put_Line (Float'Image (Hypotenuse (3.0, 4.0)));
   Ada.Text_IO.Put_Line (Float'Image (Hypotenuse (5.0, 12.0)));
end Nested_Functions;
