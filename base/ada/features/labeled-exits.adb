with Ada.Text_IO;

procedure Labeled_Exits is
   type Matrix is array (Natural range <>, Natural range <>) of Integer;

   procedure Find
     (Grid      : Matrix;
      Target    : Integer;
      Found_Row : out Integer;
      Found_Col : out Integer)
   is
   begin
      Found_Row := -1;
      Found_Col := -1;
      Outer :
      for Row in Grid'Range (1) loop
         for Col in Grid'Range (2) loop
            if Grid (Row, Col) = Target then
               Found_Row := Row;
               Found_Col := Col;
               exit Outer;
            end if;
         end loop;
      end loop Outer;
   end Find;

   Grid : constant Matrix (0 .. 1, 0 .. 2) := ((1, 2, 3), (4, 5, 6));
   R, C : Integer;
begin
   Find (Grid, 5, R, C);
   Ada.Text_IO.Put_Line (Integer'Image (R) & "," & Integer'Image (C));
   Find (Grid, 9, R, C);
   Ada.Text_IO.Put_Line (Integer'Image (R) & "," & Integer'Image (C));
end Labeled_Exits;
