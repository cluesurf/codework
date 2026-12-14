with Ada.Text_IO;

procedure Radix_Literals is
   Binary_Value : constant Integer := 2#101010#;
   Octal_Value  : constant Integer := 8#52#;
   Hex_Value    : constant Integer := 16#2A#;
   All_Equal    : constant Boolean :=
     Binary_Value = 42 and then Octal_Value = 42 and then Hex_Value = 42;
begin
   pragma Assert (All_Equal);
   Ada.Text_IO.Put_Line (Boolean'Image (All_Equal));
end Radix_Literals;
