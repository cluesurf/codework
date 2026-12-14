with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Text_IO;

procedure Overload_Resolution is
   function Trim_Int (Value : Integer) return String is
   begin
      return Ada.Strings.Fixed.Trim (Integer'Image (Value), Ada.Strings.Left);
   end Trim_Int;

   function Describe (Value : Integer) return String is
   begin
      return "int: " & Trim_Int (Value);
   end Describe;

   function Describe (Value : String) return String is
   begin
      return "text: " & Value;
   end Describe;

   function Describe (First, Second : Integer) return String is
   begin
      return "pair: " & Trim_Int (First + Second);
   end Describe;
begin
   Ada.Text_IO.Put_Line (Describe (42));
   Ada.Text_IO.Put_Line (Describe ("hi"));
   Ada.Text_IO.Put_Line (Describe (3, 4));
end Overload_Resolution;
