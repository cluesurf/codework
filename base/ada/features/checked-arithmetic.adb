with Ada.Text_IO;

procedure Checked_Arithmetic is
   type Checked_Byte is range 0 .. 255
     with Size => 8;

   function Checked_Add (Left, Right : Checked_Byte) return Checked_Byte is
   begin
      return Left + Right;
   end Checked_Add;
begin
   Ada.Text_IO.Put_Line (Checked_Byte'Image (Checked_Add (200, 50)));
   begin
      Ada.Text_IO.Put_Line (Checked_Byte'Image (Checked_Add (250, 10)));
   exception
      when Constraint_Error =>
         Ada.Text_IO.Put_Line ("overflow detected");
   end;
end Checked_Arithmetic;
