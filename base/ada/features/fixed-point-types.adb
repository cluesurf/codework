with Ada.Text_IO;

procedure Fixed_Point_Types is
   type Money is delta 0.01 digits 6 range 0.00 .. 1000.00;

   Sum     : constant Money := Money'(12.50) + Money'(3.75);
   Doubled : constant Money := Money'(10.00) * 2;
begin
   Ada.Text_IO.Put_Line (Money'Image (Sum));
   Ada.Text_IO.Put_Line (Money'Image (Doubled));
end Fixed_Point_Types;
