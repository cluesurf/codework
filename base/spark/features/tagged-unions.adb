procedure Tagged_Unions with SPARK_Mode => On is
   type Shape_Tag is (Circle, Rect);

   type Shape (Tag : Shape_Tag := Circle) is record
      case Tag is
         when Circle =>
            Radius : Long_Float := 0.0;
         when Rect =>
            Width  : Long_Float := 0.0;
            Height : Long_Float := 0.0;
      end case;
   end record;

   Pi : constant Long_Float := 3.141592653589793;

   function Area (S : Shape) return Long_Float is
      (case S.Tag is
          when Circle => Pi * S.Radius * S.Radius,
          when Rect   => S.Width * S.Height);

   C : constant Shape := (Tag => Circle, Radius => 2.0);
   R : constant Shape := (Tag => Rect, Width => 3.0, Height => 4.0);
begin
   pragma Assert (abs (Area (C) - 12.56637) < 1.0e-5);
   pragma Assert (Area (R) = 12.0);
end Tagged_Unions;
