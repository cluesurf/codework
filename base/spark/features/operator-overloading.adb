procedure Operator_Overloading with SPARK_Mode => On is
   type Vec2 is record
      X : Integer;
      Y : Integer;
   end record;

   function "+" (Left, Right : Vec2) return Vec2 is
      (X => Left.X + Right.X, Y => Left.Y + Right.Y)
   with
      Pre => Left.X in -10_000 .. 10_000 and then Right.X in -10_000 .. 10_000
             and then Left.Y in -10_000 .. 10_000 and then Right.Y in -10_000 .. 10_000;

   Sum : constant Vec2 := (X => 1, Y => 2) + (X => 3, Y => 4);
begin
   pragma Assert (Sum = (X => 4, Y => 6));
end Operator_Overloading;
