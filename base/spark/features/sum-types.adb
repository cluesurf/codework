procedure Sum_Types with SPARK_Mode => On is
   type Shape_Kind is (Circle, Rectangle);

   type Shape (Kind : Shape_Kind := Circle) is record
      case Kind is
         when Circle =>
            Radius : Float := 0.0;
         when Rectangle =>
            Width  : Float := 0.0;
            Height : Float := 0.0;
      end case;
   end record;

   Pi : constant Float := 3.14159265;

   function Area (S : Shape) return Float is
   begin
      case S.Kind is
         when Circle =>
            return Pi * S.Radius * S.Radius;
         when Rectangle =>
            return S.Width * S.Height;
      end case;
   end Area;

   C : constant Shape := (Kind => Circle, Radius => 2.0);
   R : constant Shape := (Kind => Rectangle, Width => 3.0, Height => 4.0);
begin
   pragma Assert (abs (Area (C) - 12.56637) < 1.0e-4);
   pragma Assert (Area (R) = 12.0);
end Sum_Types;
