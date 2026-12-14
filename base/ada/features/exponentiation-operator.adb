with Ada.Text_IO;

procedure Exponentiation_Operator is
   -- Ada requires explicit parentheses for chained **; unary minus binds looser.
   Power_Tower   : constant Integer := 2 ** (3 ** 2);
   Neg_Square    : constant Integer := -2 ** 2;
   Three_To_Four : constant Integer := 3 ** 4;
begin
   Ada.Text_IO.Put_Line (Integer'Image (Power_Tower));
   Ada.Text_IO.Put_Line (Integer'Image (Neg_Square));
   Ada.Text_IO.Put_Line (Integer'Image (Three_To_Four));
end Exponentiation_Operator;
