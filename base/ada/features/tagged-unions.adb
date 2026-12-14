with Ada.Numerics;
with Ada.Text_IO;

procedure Tagged_Unions is
   type Shape_Kind is (Circle, Rect);

   type Shape (Kind : Shape_Kind) is record
      case Kind is
         when Circle =>
            Radius : Long_Float;
         when Rect =>
            Width  : Long_Float;
            Height : Long_Float;
      end case;
   end record;

   function Area (Item : Shape) return Long_Float is
   begin
      case Item.Kind is
         when Circle =>
            return Ada.Numerics.Pi * Item.Radius ** 2;
         when Rect =>
            return Item.Width * Item.Height;
      end case;
   end Area;

   Disc : constant Shape := (Kind => Circle, Radius => 2.0);
   Box  : constant Shape := (Kind => Rect, Width => 3.0, Height => 4.0);
begin
   Ada.Text_IO.Put_Line (Long_Float'Image (Area (Disc)));
   Ada.Text_IO.Put_Line (Long_Float'Image (Area (Box)));
end Tagged_Unions;
