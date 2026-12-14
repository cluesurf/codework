with Ada.Text_IO;

procedure Operator_Overloading is
   type Vec2 is record
      X : Integer;
      Y : Integer;
   end record;

   function "+" (Left, Right : Vec2) return Vec2 is
   begin
      return (X => Left.X + Right.X, Y => Left.Y + Right.Y);
   end "+";

   Sum : constant Vec2 := Vec2'(1, 2) + Vec2'(3, 4);
begin
   Ada.Text_IO.Put_Line
     ("(" & Integer'Image (Sum.X) & "," & Integer'Image (Sum.Y) & ")");
end Operator_Overloading;
