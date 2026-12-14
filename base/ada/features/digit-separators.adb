with Ada.Text_IO;

procedure Digit_Separators is
   One_Million : constant Integer := 1_000_000;
   Matches     : constant Boolean := One_Million = 1000000;
begin
   pragma Assert (Matches);
   Ada.Text_IO.Put_Line (Boolean'Image (Matches));
end Digit_Separators;
