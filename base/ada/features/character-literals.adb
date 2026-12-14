with Ada.Text_IO;

procedure Character_Literals is
   Letter : constant Character := 'A';
   Omega  : constant Wide_Wide_Character := 'Ω';
begin
   Ada.Text_IO.Put_Line (Integer'Image (Character'Pos (Letter)));
   Ada.Text_IO.Put_Line (Integer'Image (Wide_Wide_Character'Pos (Omega)));
end Character_Literals;
