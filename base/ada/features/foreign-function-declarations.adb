with Ada.Text_IO;
with Interfaces.C;

procedure Foreign_Function_Declarations is
   use Interfaces.C;

   function C_Abs (Value : int) return int
     with Import,
          Convention    => C,
          External_Name => "abs";
begin
   Ada.Text_IO.Put_Line (int'Image (C_Abs (-42)));
   Ada.Text_IO.Put_Line (int'Image (C_Abs (17)));
end Foreign_Function_Declarations;
