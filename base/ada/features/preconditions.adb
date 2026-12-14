pragma Assertion_Policy (Check);

with Ada.Assertions;
with Ada.Text_IO;

procedure Preconditions is
   function Safe_Div (A, B : Integer) return Integer
     with Pre => B /= 0;

   function Safe_Div (A, B : Integer) return Integer is
   begin
      return A / B;
   end Safe_Div;

   Divisor : constant Integer := 2;
begin
   if Divisor /= 0 then
      Ada.Text_IO.Put_Line (Integer'Image (Safe_Div (10, Divisor)));
   end if;
   begin
      Ada.Text_IO.Put_Line (Integer'Image (Safe_Div (10, 0)));
   exception
      when Ada.Assertions.Assertion_Error =>
         Ada.Text_IO.Put_Line ("precondition violation");
   end;
end Preconditions;
