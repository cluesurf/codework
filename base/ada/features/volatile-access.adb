with Ada.Text_IO;
with Interfaces;

procedure Volatile_Access is
   Status_Register : Interfaces.Unsigned_32 := 0
     with Volatile;

   First_Read  : Interfaces.Unsigned_32;
   Second_Read : Interfaces.Unsigned_32;
begin
   Status_Register := 16#1#;
   Status_Register := 16#2#;
   First_Read := Status_Register;
   Second_Read := Status_Register;
   Ada.Text_IO.Put_Line
     (Interfaces.Unsigned_32'Image (First_Read) &
      Interfaces.Unsigned_32'Image (Second_Read));
end Volatile_Access;
