pragma Assertion_Policy (Check);

with Ada.Assertions;
with Ada.Text_IO;

procedure Assertions is
   function Positive_Ratio (Numerator, Denominator : Integer) return Integer is
   begin
      pragma Assert (Denominator > 0, "denominator must be positive");
      return Numerator / Denominator;
   end Positive_Ratio;
begin
   Ada.Text_IO.Put_Line (Integer'Image (Positive_Ratio (10, 2)));
   begin
      Ada.Text_IO.Put_Line (Integer'Image (Positive_Ratio (10, 0)));
   exception
      when Ada.Assertions.Assertion_Error =>
         Ada.Text_IO.Put_Line ("assertion failure");
   end;
end Assertions;
