with Ada.Command_Line;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Text_IO;
with Code;

procedure Test is
   function Img (Value : Long_Long_Integer) return String is
   begin
      return Ada.Strings.Fixed.Trim (Long_Long_Integer'Image (Value), Ada.Strings.Left);
   end Img;

   Limit_Val : Long_Long_Integer := 1_000_000;
   Count     : Long_Long_Integer := 0;
   Last_P    : Long_Long_Integer := 0;
   Sum       : Long_Long_Integer := 0;
begin
   if Ada.Command_Line.Argument_Count >= 1 then
      Limit_Val := Long_Long_Integer'Value (Ada.Command_Line.Argument (1));
   end if;

   Code (Limit_Val, Count, Last_P, Sum);
   Ada.Text_IO.Put_Line (Img (Count) & " " & Img (Last_P) & " " & Img (Sum));
end Test;
