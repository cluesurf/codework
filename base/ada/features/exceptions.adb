with Ada.Text_IO;

procedure Exceptions is
   Non_Positive_Error : exception;

   function Parse_Positive (Text : String) return Positive is
      Value : constant Integer := Integer'Value (Text);
   begin
      if Value <= 0 then
         raise Non_Positive_Error;
      end if;
      return Positive (Value);
   end Parse_Positive;

   function Safe_Positive (Text : String) return Natural is
   begin
      return Parse_Positive (Text);
   exception
      when Non_Positive_Error | Constraint_Error =>
         return 0;
   end Safe_Positive;
begin
   Ada.Text_IO.Put_Line (Natural'Image (Safe_Positive ("12")));
   Ada.Text_IO.Put_Line (Natural'Image (Safe_Positive ("-4")));
end Exceptions;
