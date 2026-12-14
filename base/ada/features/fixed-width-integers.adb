with Ada.Text_IO;
with Interfaces;

procedure Fixed_Width_Integers is
   Small   : constant Interfaces.Integer_8 := 127;
   Port    : constant Interfaces.Unsigned_16 := 65535;
   Counter : constant Interfaces.Integer_64 := 1_000_000_000_000;
begin
   Ada.Text_IO.Put_Line
     (Interfaces.Integer_8'Image (Small) &
      " bytes=" & Integer'Image (Interfaces.Integer_8'Size / 8));
   Ada.Text_IO.Put_Line
     (Interfaces.Unsigned_16'Image (Port) &
      " bytes=" & Integer'Image (Interfaces.Unsigned_16'Size / 8));
   Ada.Text_IO.Put_Line
     (Interfaces.Integer_64'Image (Counter) &
      " bytes=" & Integer'Image (Interfaces.Integer_64'Size / 8));
end Fixed_Width_Integers;
